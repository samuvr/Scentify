/**
 * Portal de administracion: permiso por correo, listas, foto de ficha y su
 * orden frente a la propia y la de Fragrantica. Contra PostgreSQL; se salta
 * sola sin `DATABASE_URL`.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { eq } from 'drizzle-orm';
import { llamar } from './api-v1';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);
// Un JPEG minimo valido (1×1) en data URL.
const JPEG =
  'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEASABIAAD/2wBDAP//////////////////////////////////////////////////////////////////////////////////////wgALCAABAAEBAREA/8QAFBABAAAAAAAAAAAAAAAAAAAAAP/aAAgBAQABPxA=';

cuando('Portal de administración', () => {
  let userId = '';
  let perfumeId = '';
  let fichaId = '';
  let huerfana = '';
  let token = '';

  beforeAll(async () => {
    const { crearDb, schema } = await import('@/db');
    const { crearToken } = await import('@/servicios/tokens');
    const { listarContextos } = await import('@/servicios/consultas');
    const { crearPerfume } = await import('@/servicios/perfumes');
    userId = await crearUsuarioDePruebas('admin');
    token = (await crearToken(userId)).token;
    const contextos = await listarContextos(userId);
    perfumeId = await crearPerfume(userId, {
      nombre: `Revisable ${RONDA}`,
      marca: 'Casa Portal',
      concentracion: 'EDP',
      fragranticaUrl: 'https://www.fragrantica.es/perfume/Casa/Revisable-99999.html',
      estado: 'LO_TENGO',
      notas: [{ nombre: 'Bergamota', nivel: 'SALIDA' }],
      familiaIds: [],
      contextoIds: [contextos[0]!.id],
      estaciones: ['VERANO'],
      momentos: ['DIA'],
    });
    const db = crearDb();
    const [p] = await db
      .select({ fichaId: schema.perfume.fichaId })
      .from(schema.perfume)
      .where(eq(schema.perfume.id, perfumeId));
    fichaId = p!.fichaId;
    const [h] = await db
      .insert(schema.ficha)
      .values({ nombre: `Huérfana ${RONDA}`, marca: 'Casa Portal', busquedaNormalizada: `huerfana ${RONDA} casa portal` })
      .returning({ id: schema.ficha.id });
    huerfana = h!.id;
  });

  afterAll(async () => {
    const { crearDb, schema } = await import('@/db');
    await crearDb().delete(schema.ficha).where(eq(schema.ficha.id, huerfana));
    await borrarUsuarioDePruebas(userId);
  });

  it('el permiso va por id de usuario, no por correo', async () => {
    const { idsAdmin, esAdmin } = await import('@/servicios/admin');
    const { datosDeUsuario } = await import('@/servicios/auth');
    const a = '00000000-0000-4000-8000-00000000000A';
    expect([...idsAdmin(` ${a}, ,yo@ejemplo.com,no-es-id `)]).toEqual([a.toLowerCase()]);
    expect(idsAdmin(undefined).size).toBe(0);

    const antes = process.env.SCENTIFY_ADMINS;
    try {
      delete process.env.SCENTIFY_ADMINS;
      expect(await esAdmin(userId)).toBe(false);
      process.env.SCENTIFY_ADMINS = `${a},${userId.toUpperCase()}`;
      expect(await esAdmin(userId)).toBe(true);
      // El correo de la cuenta no da permiso: no esta verificado.
      const { email } = (await datosDeUsuario(userId))!;
      process.env.SCENTIFY_ADMINS = email;
      expect(await esAdmin(userId)).toBe(false);
    } finally {
      if (antes === undefined) delete process.env.SCENTIFY_ADMINS;
      else process.env.SCENTIFY_ADMINS = antes;
    }
  });

  // Se repite si falla: el contador es de todo el catalogo, y otro test que
  // corra a la vez puede dar de alta una ficha justo en medio.
  it('la ficha dada de alta a mano sale en nuevas hasta revisarla', { retry: 4 }, async () => {
    const { fichasNuevas, marcarRevisada, resumenDelPortal } = await import('@/servicios/admin');
    await marcarRevisada(fichaId, false);
    const nuevas = await fichasNuevas();
    const mia = nuevas.find((f) => f.id === fichaId);
    expect(mia).toMatchObject({ frascos: 1, deCatalogo: false, fotoEn: null });
    const antes = await resumenDelPortal();

    expect(await marcarRevisada(fichaId)).toBe(true);
    expect((await fichasNuevas()).some((f) => f.id === fichaId)).toBe(false);
    expect((await resumenDelPortal()).nuevas).toBe(antes.nuevas - 1);

    // Y se puede deshacer.
    await marcarRevisada(fichaId, false);
    expect((await fichasNuevas()).some((f) => f.id === fichaId)).toBe(true);
    expect(await marcarRevisada(crypto.randomUUID())).toBe(false);
  });

  it('foto de ficha: se pone, se sirve en público y manda sobre Fragrantica', async () => {
    const { fichasSinFoto, ponerFotoDeFicha, fichaParaRevisar } = await import('@/servicios/admin');
    const { listarColeccion, fichaDePerfume } = await import('@/servicios/consultas');
    const { fotoDePerfume } = await import('@/dominio/foto');
    const ruta = await import('@/app/api/fichas/[id]/foto/route');

    expect((await fichasSinFoto()).length).toBeGreaterThan(0);
    // Sin foto de ficha: la de Fragrantica.
    let [enLista] = (await listarColeccion(userId)).filter((p) => p.id === perfumeId);
    expect(fotoDePerfume(enLista!, 'miniatura')).toContain('99999');

    await expect(ponerFotoDeFicha(fichaId, 'data:image/jpeg;base64,!!')).rejects.toThrow();
    expect(await ponerFotoDeFicha(crypto.randomUUID(), JPEG)).toBe(false);
    expect(await ponerFotoDeFicha(fichaId, JPEG)).toBe(true);

    [enLista] = (await listarColeccion(userId)).filter((p) => p.id === perfumeId);
    const url = fotoDePerfume(enLista!, 'miniatura', 'app');
    expect(url).toMatch(new RegExp(`^/api/fichas/${fichaId}/foto\\?v=\\d+$`));
    const ficha = await fichaDePerfume(userId, perfumeId);
    expect(fotoDePerfume(ficha!.perfume, 'grande')).toBe(url);
    expect((await fichaParaRevisar(fichaId))?.fotoEn).not.toBeNull();
    expect((await fichasSinFoto()).some((f) => f.id === fichaId)).toBe(false);

    // La ruta es publica: sin cookie ni token.
    const respuesta = await ruta.GET(new Request(`http://localhost${url}`), {
      params: Promise.resolve({ id: fichaId }),
    });
    expect(respuesta.status).toBe(200);
    expect(respuesta.headers.get('content-type')).toBe('image/jpeg');
    expect(respuesta.headers.get('cache-control')).toContain('public');
    expect(new Uint8Array(await respuesta.arrayBuffer())[0]).toBe(0xff);
    const otra = await ruta.GET(new Request('http://localhost/x'), {
      params: Promise.resolve({ id: huerfana }),
    });
    expect(otra.status).toBe(404);
    const rara = await ruta.GET(new Request('http://localhost/x'), {
      params: Promise.resolve({ id: 'no-es-un-id' }),
    });
    expect(rara.status).toBe(404);

    // La API de la app la da igual en la coleccion.
    const lista = await import('@/app/api/v1/perfumes/route');
    const r = await llamar(lista.GET, { token });
    expect(r.datos.perfumes.find((p: { id: string }) => p.id === perfumeId)?.fotoUrl).toBe(url);
  });

  it('la foto propia del frasco manda sobre la de la ficha', async () => {
    const { actualizarPerfume } = await import('@/servicios/perfumes');
    const { fichaDePerfume } = await import('@/servicios/consultas');
    const { fotoDePerfume } = await import('@/dominio/foto');
    const { listarContextos } = await import('@/servicios/consultas');
    const contextos = await listarContextos(userId);
    await actualizarPerfume(userId, perfumeId, {
      nombre: `Revisable ${RONDA}`,
      marca: 'Casa Portal',
      concentracion: 'EDP',
      estado: 'LO_TENGO',
      foto: JPEG,
      notas: [{ nombre: 'Bergamota', nivel: 'SALIDA' }],
      familiaIds: [],
      contextoIds: [contextos[0]!.id],
      estaciones: ['VERANO'],
      momentos: ['DIA'],
    });
    const ficha = await fichaDePerfume(userId, perfumeId);
    expect(fotoDePerfume(ficha!.perfume, 'grande')).toMatch(`/api/perfumes/${perfumeId}/foto`);
  });

  it('quitar la foto de ficha vuelve a Fragrantica', async () => {
    const { ponerFotoDeFicha, fichaParaRevisar } = await import('@/servicios/admin');
    expect(await ponerFotoDeFicha(fichaId, null)).toBe(true);
    expect((await fichaParaRevisar(fichaId))?.fotoEn).toBeNull();
  });

  it('al cambiar qué perfume es, la ficha pierde la foto y vuelve a nuevas', async () => {
    const { ponerFotoDeFicha, marcarRevisada, fichaParaRevisar } = await import('@/servicios/admin');
    const { actualizarPerfume } = await import('@/servicios/perfumes');
    const { listarContextos } = await import('@/servicios/consultas');
    const contextos = await listarContextos(userId);
    const datos = (nombre: string, concentracion: 'EDP' | 'EDT') => ({
      nombre,
      marca: 'Casa Portal',
      concentracion,
      estado: 'LO_TENGO' as const,
      notas: [{ nombre: 'Bergamota', nivel: 'SALIDA' as const }],
      familiaIds: [],
      contextoIds: [contextos[0]!.id],
      estaciones: ['VERANO' as const],
      momentos: ['DIA' as const],
    });
    await ponerFotoDeFicha(fichaId, JPEG);
    await marcarRevisada(fichaId);
    process.env.SCENTIFY_ADMINS = userId;

    // Guardar sin cambiar la clave no toca nada.
    await actualizarPerfume(userId, perfumeId, datos(`Revisable ${RONDA}`, 'EDP'));
    let ficha = await fichaParaRevisar(fichaId);
    expect(ficha?.fotoEn).not.toBeNull();
    expect(ficha?.revisadaEn).not.toBeNull();

    // Otra concentracion: el mismo frasco, pero hay que volver a mirarla.
    await actualizarPerfume(userId, perfumeId, datos(`Revisable ${RONDA}`, 'EDT'));
    ficha = await fichaParaRevisar(fichaId);
    expect(ficha?.fotoEn).not.toBeNull();
    expect(ficha?.revisadaEn).toBeNull();

    // Otro nombre: la foto era de otro perfume.
    await marcarRevisada(fichaId);
    await actualizarPerfume(userId, perfumeId, datos(`Renombrado ${RONDA}`, 'EDT'));
    ficha = await fichaParaRevisar(fichaId);
    expect(ficha?.nombre).toBe(`Renombrado ${RONDA}`);
    expect(ficha?.fotoEn).toBeNull();
    expect(ficha?.revisadaEn).toBeNull();
    const { fotoDeFichaGuardada } = await import('@/servicios/admin');
    expect(await fotoDeFichaGuardada(fichaId)).toBeNull();
    delete process.env.SCENTIFY_ADMINS;
  });

  it('una ficha sin frascos se borra tal cual', async () => {
    const { borrarFicha, fichaParaRevisar } = await import('@/servicios/admin');
    expect(await borrarFicha(huerfana, 0)).toBe('borrada');
    expect(await fichaParaRevisar(huerfana)).toBeNull();
    expect(await borrarFicha(huerfana, 0)).toBe('no-existe');
  });

  it('con frascos se borra para todos, con usos y deseos conseguidos', async () => {
    const { crearDb, schema } = await import('@/db');
    const { alcanceDeBorrar, borrarFicha, fichaParaRevisar } = await import('@/servicios/admin');
    const { listarContextos } = await import('@/servicios/consultas');
    const db = crearDb();
    const otra = await crearUsuarioDePruebas('admin-otra');
    try {
      const [suyo] = await db
        .insert(schema.perfume)
        .values({ userId: otra, fichaId })
        .returning({ id: schema.perfume.id });
      const [ajeno] = await db
        .insert(schema.ficha)
        .values({ nombre: `Ajena ${RONDA}`, marca: 'Casa Portal', busquedaNormalizada: `ajena ${RONDA}`, creadaPor: otra })
        .returning({ id: schema.ficha.id });
      const [queSeQueda] = await db
        .insert(schema.perfume)
        .values({ userId: otra, fichaId: ajeno!.id })
        .returning({ id: schema.perfume.id });
      const [contexto] = await listarContextos(otra);
      const uso = {
        userId: otra,
        momento: 'DIA' as const,
        contextoId: contexto!.id,
        idoneidadPct: 100,
        idoneidadDetalle: { momento: true, contexto: true, estacion: true },
        estacionEfectiva: 'VERANO' as const,
        estacionesEfectivas: ['VERANO' as const],
      };
      await db.insert(schema.uso).values([
        { ...uso, perfumeId: suyo!.id },
        { ...uso, perfumeId: suyo!.id },
        { ...uso, perfumeId: queSeQueda!.id },
      ]);
      const deseo = { nombre: `Revisable ${RONDA}`, marca: 'Casa Portal', fichaId };
      const [pendiente] = await db
        .insert(schema.wishlist)
        .values([
          { ...deseo, userId },
          { ...deseo, userId: otra, convertidoAPerfumeId: suyo!.id },
        ])
        .returning({ id: schema.wishlist.id });

      expect(await alcanceDeBorrar(fichaId)).toEqual({ frascos: 2, cuentas: 2, usos: 2 });
      // Se confirmo con un frasco y ahora hay dos: no se toca nada.
      expect(await borrarFicha(fichaId, 1)).toBe('sin-confirmar');
      expect(await alcanceDeBorrar(fichaId)).toEqual({ frascos: 2, cuentas: 2, usos: 2 });

      expect(await borrarFicha(fichaId, 2)).toBe('borrada');
      expect(await fichaParaRevisar(fichaId)).toBeNull();
      const usos = await db.select().from(schema.uso).where(eq(schema.uso.userId, otra));
      expect(usos.map((u) => u.perfumeId)).toEqual([queSeQueda!.id]);
      const frascos = await db.select().from(schema.perfume).where(eq(schema.perfume.userId, otra));
      expect(frascos.map((p) => p.id)).toEqual([queSeQueda!.id]);
      expect(await db.select().from(schema.wishlist).where(eq(schema.wishlist.userId, otra))).toEqual([]);
      const [queda] = await db.select().from(schema.wishlist).where(eq(schema.wishlist.id, pendiente!.id));
      expect(queda).toMatchObject({ fichaId: null, nombre: `Revisable ${RONDA}` });
    } finally {
      await borrarUsuarioDePruebas(otra);
    }
  });
});
