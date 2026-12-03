/**
 * Decants: lo que se tiene en pequeño (un decant, una muestra, el probador del
 * aeropuerto), contra PostgreSQL. Se salta solo si no hay `DATABASE_URL`.
 *
 * Se guardan con su ficha y sus marcas, van en su propia pestaña de la
 * coleccion y entran en las sugerencias hasta que se acaban. Del mismo
 * perfume se tiene el frasco o el decant, nunca los dos.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);

cuando('decants', () => {
  let db: import('@/db').Db;
  let esquema: typeof import('@/db/schema');
  let orm: typeof import('drizzle-orm');
  let perfumes: typeof import('@/servicios/perfumes');
  let consultas: typeof import('@/servicios/consultas');
  let usos: typeof import('@/servicios/usos');
  let userId: string;
  let contextoId: string;

  const alta = (
    extra: Partial<import('@/servicios/perfumes').DatosPerfume> = {},
  ): import('@/servicios/perfumes').DatosPerfume => ({
    nombre: `Aventus ${RONDA}`,
    marca: 'Creed',
    concentracion: 'EDP',
    estado: 'DECANT',
    volumenMl: 10,
    fragranticaUrl: `https://www.fragrantica.es/perfume/Creed/Aventus-${RONDA}.html`,
    notas: [
      { nombre: 'Piña', nivel: 'SALIDA' },
      { nombre: 'Abedul', nivel: 'CORAZON' },
      { nombre: 'Almizcle', nivel: 'FONDO' },
    ],
    familiaIds: [],
    contextoIds: [contextoId],
    estaciones: ['PRIMAVERA', 'VERANO'],
    momentos: ['DIA'],
    ...extra,
  });

  const sugeridos = async () => {
    const { recomendar } = await import('@/dominio/recomendacion');
    const candidatos = await consultas.candidatosParaRecomendar(userId);
    return recomendar({
      coleccion: candidatos,
      momento: 'DIA',
      contextoId,
      estacionesCompatibles: ['VERANO'],
      contextoAtemporal: false,
      hoy: '2026-12-03',
      descartados: [],
      nombreContexto: 'Oficina',
      limite: 10,
    }).recomendaciones.map((r) => r.perfume.id);
  };

  const estadoDe = async (id: string) => (await consultas.fichaDePerfume(userId, id))?.perfume.estado;

  let decant: string;

  beforeAll(async () => {
    db = (await import('@/db')).crearDb();
    esquema = await import('@/db/schema');
    orm = await import('drizzle-orm');
    perfumes = await import('@/servicios/perfumes');
    consultas = await import('@/servicios/consultas');
    usos = await import('@/servicios/usos');
    const [u] = await db
      .insert(esquema.usuario)
      .values({ email: `decants-${RONDA}@ejemplo.com`, passwordHash: '!' })
      .returning({ id: esquema.usuario.id });
    userId = u!.id;
    await db.execute(orm.sql`select sembrar_usuario(${userId}::uuid)`);
    contextoId = (await consultas.listarContextos(userId))[0]!.id;
    decant = await perfumes.crearPerfume(userId, alta());
  });

  afterAll(async () => {
    if (!userId) return;
    await db.delete(esquema.uso).where(orm.eq(esquema.uso.userId, userId));
    await db.delete(esquema.perfume).where(orm.eq(esquema.perfume.userId, userId));
    await db.delete(esquema.ficha).where(orm.like(esquema.ficha.nombre, `%${RONDA}%`));
    await db.delete(esquema.usuario).where(orm.eq(esquema.usuario.id, userId));
  });

  it('se guarda con su ficha y sus marcas, en la pestaña de decants y no en la de frascos', async () => {
    const ficha = await consultas.fichaDePerfume(userId, decant);
    expect(ficha?.perfume.estado).toBe('DECANT');
    expect(ficha?.perfume.volumenMl).toBe(10);
    expect(ficha?.notas.map((n) => n.nombre)).toEqual(['Piña', 'Abedul', 'Almizcle']);
    expect(ficha?.estaciones).toEqual(['PRIMAVERA', 'VERANO']);

    const frascos = await consultas.listarColeccion(userId);
    expect(frascos.map((p) => p.id)).not.toContain(decant);
    const decants = await consultas.listarColeccion(userId, { tipo: 'decants' });
    expect(decants.map((p) => p.id)).toEqual([decant]);
    // Un estado de la otra pestaña no mezcla las listas.
    const cruzado = await consultas.listarColeccion(userId, { estado: 'DECANT' });
    expect(cruzado.map((p) => p.id)).not.toContain(decant);
  });

  it('entra en las sugerencias', async () => {
    expect(await sugeridos()).toContain(decant);
  });

  it('se registra su uso y se busca desde Hoy marcado como decant', async () => {
    const resultado = await usos.registrarUso(userId, {
      perfumeId: decant,
      fecha: '2026-12-03',
      momento: 'DIA',
      contextoId,
      estacionesForzadas: ['VERANO'],
    } as import('@/servicios/usos').DatosUso);
    expect(resultado.idoneidad.pct).toBe(100);

    const paraRegistro = await consultas.coleccionParaRegistro(userId);
    expect(paraRegistro.find((p) => p.id === decant)?.decant).toBe(true);
    // La tarjeta del uso sabe que es un decant, para preguntar si se ha acabado.
    const delDia = await usos.usosDelDia(userId, '2026-12-03');
    expect(delDia.find((u) => u.perfumeId === decant)?.estadoPerfume).toBe('DECANT');
  });

  it('otro decant del mismo perfume reutiliza el que hay', async () => {
    expect(await perfumes.crearPerfume(userId, alta())).toBe(decant);
  });

  it('al acabarse sale de las sugerencias, sigue en su pestaña y conserva sus usos', async () => {
    expect(await perfumes.marcarDecantGastado(userId, decant, true)).toBe(true);
    expect(await estadoDe(decant)).toBe('DECANT_GASTADO');
    expect(await sugeridos()).not.toContain(decant);

    const gastados = await consultas.listarColeccion(userId, {
      tipo: 'decants',
      estado: 'DECANT_GASTADO',
    });
    expect(gastados.map((p) => p.id)).toEqual([decant]);
    expect((await consultas.fichaDePerfume(userId, decant))?.historial).toHaveLength(1);

    // Deshacer lo devuelve a las sugerencias.
    await perfumes.marcarDecantGastado(userId, decant, false);
    expect(await estadoDe(decant)).toBe('DECANT');
    expect(await sugeridos()).toContain(decant);
  });

  it('un decant nuevo de uno gastado lo reactiva, sin crear otro', async () => {
    await perfumes.marcarDecantGastado(userId, decant, true);
    expect(await perfumes.crearPerfume(userId, alta({ volumenMl: 5 }))).toBe(decant);
    expect(await estadoDe(decant)).toBe('DECANT');
  });

  it('marcar como gastado no toca los frascos', async () => {
    const frasco = await perfumes.crearPerfume(
      userId,
      alta({
        nombre: `Khamrah ${RONDA}`,
        marca: 'Lattafa',
        estado: 'LO_TENGO',
        fragranticaUrl: null,
      }),
    );
    expect(await perfumes.marcarDecantGastado(userId, frasco, true)).toBe(false);
    expect(await estadoDe(frasco)).toBe('LO_TENGO');
    // Y «lo tuve» no convierte un decant en frasco.
    await perfumes.cambiarEstado(userId, decant, 'LO_TUVE');
    expect(await estadoDe(decant)).toBe('DECANT');
  });

  it('un decant de lo que ya tengo en frasco registra el uso con el frasco', async () => {
    const frasco = await perfumes.crearPerfume(
      userId,
      alta({ nombre: `Layton ${RONDA}`, marca: 'PdM', estado: 'LO_TENGO', fragranticaUrl: null }),
    );
    const otroDecant = await perfumes.crearPerfume(
      userId,
      alta({ nombre: `Layton ${RONDA}`, marca: 'PdM', fragranticaUrl: null }),
    );
    expect(otroDecant).toBe(frasco);
    expect(await estadoDe(frasco)).toBe('LO_TENGO');
  });

  it('al comprarlo, el decant pasa a ser el frasco con su historial', async () => {
    // El catálogo no lo da por «ya lo tengo»: el alta es la que lo convierte.
    const [enCatalogo] = await consultas.buscarEnCatalogo(userId, `aventus ${RONDA}`);
    expect(enCatalogo?.miPerfumeId).toBeNull();

    const comprado = await perfumes.crearPerfume(
      userId,
      alta({ estado: 'LO_TENGO', volumenMl: 100, fichaId: enCatalogo!.id }),
    );
    expect(comprado).toBe(decant);
    const ficha = await consultas.fichaDePerfume(userId, comprado);
    expect(ficha?.perfume.estado).toBe('LO_TENGO');
    expect(ficha?.perfume.volumenMl).toBe(100);
    expect(ficha?.historial).toHaveLength(1);
    expect((await consultas.listarColeccion(userId)).map((p) => p.id)).toContain(comprado);
    expect(
      (await consultas.listarColeccion(userId, { tipo: 'decants' })).map((p) => p.id),
    ).not.toContain(comprado);
  });
});
