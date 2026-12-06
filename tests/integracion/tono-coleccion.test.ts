/**
 * El filete de color de la lista de la coleccion, contra PostgreSQL. Se salta
 * solo si no hay `DATABASE_URL`.
 *
 * La lista trae las familias de cada perfume por relevancia, para pintar la
 * primera que tenga tono. Antes traia solo la primera: un perfume cuya familia
 * principal no tenia tono (Avainillado, que entro con una copia restaurada) se
 * quedaba sin filete aunque las siguientes si lo tuvieran.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { tonoDeFamilia, tonoDePerfume } from '@/componentes/tono-familia';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);

cuando('tono de la coleccion', () => {
  let db: import('@/db').Db;
  let esquema: typeof import('@/db/schema');
  let orm: typeof import('drizzle-orm');
  let consultas: typeof import('@/servicios/consultas');
  let userId: string;
  let familiaNueva: string;
  const ids: Record<string, string> = {};

  beforeAll(async () => {
    db = (await import('@/db')).crearDb();
    esquema = await import('@/db/schema');
    orm = await import('drizzle-orm');
    consultas = await import('@/servicios/consultas');
    const perfumes = await import('@/servicios/perfumes');

    const [u] = await db
      .insert(esquema.usuario)
      .values({ email: `tono-${RONDA}@ejemplo.com`, passwordHash: '!' })
      .returning({ id: esquema.usuario.id });
    userId = u!.id;
    await db.execute(orm.sql`select sembrar_usuario(${userId}::uuid)`);
    const contextoId = (await consultas.listarContextos(userId))[0]!.id;

    // Una familia que no esta en las migraciones, como las de una copia.
    const [nueva] = await db
      .insert(esquema.familia)
      .values({ slug: `rara-${RONDA}`, nombre: `Rara ${RONDA}` })
      .returning({ id: esquema.familia.id });
    familiaNueva = nueva!.id;
    const familias = await db.select().from(esquema.familia);
    const id = (slug: string) => familias.find((f) => f.slug === slug)!.id;

    const alta = (nombre: string, familiaIds: string[]) =>
      perfumes.crearPerfume(userId, {
        nombre: `${nombre} ${RONDA}`,
        marca: 'Pruebas',
        estado: 'LO_TENGO',
        notas: [],
        familiaIds,
        contextoIds: [contextoId],
        estaciones: ['VERANO'],
        momentos: ['DIA'],
      });

    ids.citrico = await alta('Citrico', [id('citrico'), id('amaderado')]);
    ids.rara = await alta('Rara', [familiaNueva, id('amaderado')]);
    ids.sin = await alta('Sin familias', []);
  });

  afterAll(async () => {
    if (!userId) return;
    await db.delete(esquema.perfume).where(orm.eq(esquema.perfume.userId, userId));
    await db.delete(esquema.ficha).where(orm.like(esquema.ficha.nombre, `%${RONDA}%`));
    await db.delete(esquema.familia).where(orm.eq(esquema.familia.id, familiaNueva));
    await db.delete(esquema.usuario).where(orm.eq(esquema.usuario.id, userId));
  });

  it('trae las familias en orden de relevancia', async () => {
    const lista = await consultas.listarColeccion(userId);
    const de = (id: string) => lista.find((p) => p.id === id)!;
    expect(de(ids.citrico!).familias.map((f) => f.slug)).toEqual(['citrico', 'amaderado']);
    expect(de(ids.rara!).familias.map((f) => f.slug)).toEqual([`rara-${RONDA}`, 'amaderado']);
    expect(de(ids.sin!).familias).toEqual([]);
  });

  it('pinta la primera familia con tono', async () => {
    const lista = await consultas.listarColeccion(userId);
    const tono = (id: string) => tonoDePerfume(lista.find((p) => p.id === id)!.familias);
    const amaderado = tonoDeFamilia({ slug: 'amaderado', nombre: 'Amaderado' });
    expect(tono(ids.citrico!)).toBe(tonoDeFamilia({ slug: 'citrico', nombre: 'Cítrico' }));
    expect(tono(ids.rara!)).toBe(amaderado);
    expect(tono(ids.sin!)).toBeNull();
  });
});
