/**
 * Carga del catalogo precargado contra PostgreSQL. Se salta solo si no hay
 * `DATABASE_URL`.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { leerLote, sqlDeLote } from '@/dominio/catalogo';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);

function migracion(fichas: object[]): string {
  const r = leerLote(JSON.stringify(fichas));
  if (!r.ok) throw new Error(r.errores.join('\n'));
  return sqlDeLote('lote-prueba', r.fichas);
}

const ficha = (nombre: string, extra: object = {}) => ({
  nombre,
  marca: `Casa ${RONDA}`,
  concentracion: 'EDP',
  anio: 2019,
  notas: { salida: ['Bergamota', `Nota rara ${RONDA}`], corazon: ['Iris'], fondo: ['Vainilla'] },
  familias: ['floral', 'dulce'],
  estaciones: ['OTONO', 'INVIERNO'],
  momentos: ['NOCHE'],
  resumen: 'Resumen propio.',
  fuentes: ['https://casa.example.com'],
  ...extra,
});

cuando('catálogo precargado', () => {
  let db: import('@/db').Db;
  let esquema: typeof import('@/db/schema');
  let orm: typeof import('drizzle-orm');
  let consultas: typeof import('@/servicios/consultas');
  let perfumes: typeof import('@/servicios/perfumes');
  let USUARIO: string;

  beforeAll(async () => {
    db = (await import('@/db')).crearDb();
    esquema = await import('@/db/schema');
    orm = await import('drizzle-orm');
    consultas = await import('@/servicios/consultas');
    perfumes = await import('@/servicios/perfumes');
    USUARIO = await crearUsuarioDePruebas('catalogo');
  });

  afterAll(async () => {
    await borrarUsuarioDePruebas(USUARIO);
    await db.delete(esquema.ficha).where(orm.like(esquema.ficha.marca, `%${RONDA}`));
  });

  async function fichaDe(nombre: string) {
    const [f] = await db
      .select()
      .from(esquema.ficha)
      .where(orm.and(orm.eq(esquema.ficha.nombre, nombre), orm.eq(esquema.ficha.marca, `Casa ${RONDA}`)));
    return f;
  }

  it('crea la ficha con piramide, familias y sugerencias, y el alta las usa', async () => {
    await db.execute(orm.sql.raw(migracion([ficha('Uno')])));
    const f = await fichaDe('Uno');
    expect(f).toMatchObject({
      deCatalogo: true,
      anioLanzamiento: 2019,
      estacionesSugeridas: ['OTONO', 'INVIERNO'],
      momentosSugeridos: ['NOCHE'],
      fuentes: ['https://casa.example.com'],
    });
    const alta = await consultas.fichaParaAlta(f!.id);
    expect(alta!.notas.map((n) => [n.nombre, n.nivel])).toEqual([
      ['Bergamota', 'SALIDA'],
      [`Nota rara ${RONDA}`, 'SALIDA'],
      ['Iris', 'CORAZON'],
      ['Vainilla', 'FONDO'],
    ]);
    expect(alta!.familiaIds).toHaveLength(2);
    expect(alta!.estaciones).toEqual(['OTONO', 'INVIERNO']);
    expect(alta!.momentos).toEqual(['NOCHE']);

    const encontradas = await consultas.buscarEnCatalogo(USUARIO, `uno casa ${RONDA}`);
    expect(encontradas.map((e) => e.id)).toContain(f!.id);
  });

  it('cargar dos veces deja lo mismo, y recargar corregida la reescribe', async () => {
    const sql = migracion([ficha('Dos')]);
    await db.execute(orm.sql.raw(sql));
    await db.execute(orm.sql.raw(sql));
    const antes = await fichaDe('Dos');
    const notas = await db.select().from(esquema.fichaNota).where(orm.eq(esquema.fichaNota.fichaId, antes!.id));
    expect(notas).toHaveLength(4);

    await db.execute(
      orm.sql.raw(migracion([ficha('Dos', { anio: 2021, notas: { salida: ['Limón'], corazon: ['Rosa'], fondo: ['Cedro'] } })])),
    );
    const despues = await fichaDe('Dos');
    expect(despues!.id).toBe(antes!.id);
    expect(despues!.anioLanzamiento).toBe(2021);
    const alta = await consultas.fichaParaAlta(despues!.id);
    expect(alta!.notas.map((n) => n.nombre)).toEqual(['Limón', 'Rosa', 'Cedro']);
  });

  it('no toca lo que alguien dio de alta a mano: solo rellena lo que falta', async () => {
    const contextos = (await consultas.listarContextos(USUARIO)).map((c) => c.id);
    const perfumeId = await perfumes.crearPerfume(USUARIO, {
      nombre: 'Tres',
      marca: `Casa ${RONDA}`,
      concentracion: 'EDP',
      estado: 'LO_TENGO',
      notas: [{ nombre: 'Rosa', nivel: 'CORAZON' }],
      familiaIds: [],
      contextoIds: [contextos[0]!],
      estaciones: ['VERANO'],
      momentos: ['DIA'],
    });
    await db.execute(orm.sql.raw(migracion([ficha('Tres')])));
    const f = await fichaDe('Tres');
    expect(f!.deCatalogo).toBe(false);
    expect(f!.anioLanzamiento).toBe(2019);
    expect(f!.estacionesSugeridas).toEqual(['OTONO', 'INVIERNO']);
    const alta = await consultas.fichaParaAlta(f!.id);
    // La piramide es la suya, y estacion y momento siguen siendo los de su frasco.
    expect(alta!.notas.map((n) => n.nombre)).toEqual(['Rosa']);
    expect(alta!.estaciones).toEqual(['VERANO']);
    expect(perfumeId).toBeTruthy();
  });

  it('el buscador pone primero lo que empieza por lo escrito, y el original antes que sus flankers', async () => {
    const palabra = `Zq${RONDA}`;
    await db.execute(
      orm.sql.raw(migracion([ficha(`Eau ${palabra}`), ficha(`${palabra} Elixir`), ficha(palabra)])),
    );
    const r = await consultas.buscarEnCatalogo(USUARIO, palabra);
    expect(r.map((e) => e.nombre)).toEqual([palabra, `${palabra} Elixir`, `Eau ${palabra}`]);
  });
});
