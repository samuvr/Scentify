/**
 * La wishlist con su ficha del catálogo: se elige (o se crea) y la valoración
 * sale sola. Y los umbrales, que son de todos y solo los cambia quien
 * administra. Contra PostgreSQL; se salta sin `DATABASE_URL`.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { llamar } from './api-v1';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);

cuando('wishlist con ficha del catálogo', () => {
  const yo = { id: '', token: '', contexto: '' };
  let catalogo: typeof import('@/app/api/v1/catalogo/route');
  let evaluarFicha: typeof import('@/app/api/v1/evaluar/ficha/route');
  let wishlist: typeof import('@/app/api/v1/wishlist/route');
  let deseo: typeof import('@/app/api/v1/wishlist/[id]/route');
  let umbrales: typeof import('@/app/api/v1/ajustes/umbrales/route');
  let perfumeId = '';

  const notas = ['Vainilla', 'Ámbar', 'Pachulí'].map((nombre) => ({ nombre, nivel: 'FONDO' }));
  const ficha = (nombre: string) => ({
    nombre: `${nombre} ${RONDA}`,
    marca: 'Casa Deseo',
    concentracion: 'EDP',
    anioLanzamiento: 2020,
    notas,
    familiaIds: [],
    estaciones: ['INVIERNO'],
    momentos: ['NOCHE'],
  });

  beforeAll(async () => {
    const { crearToken } = await import('@/servicios/tokens');
    const { listarContextos } = await import('@/servicios/consultas');
    const { crearPerfume } = await import('@/servicios/perfumes');
    catalogo = await import('@/app/api/v1/catalogo/route');
    evaluarFicha = await import('@/app/api/v1/evaluar/ficha/route');
    wishlist = await import('@/app/api/v1/wishlist/route');
    deseo = await import('@/app/api/v1/wishlist/[id]/route');
    umbrales = await import('@/app/api/v1/ajustes/umbrales/route');
    yo.id = await crearUsuarioDePruebas('wishlist-ficha');
    yo.token = (await crearToken(yo.id)).token;
    yo.contexto = (await listarContextos(yo.id))[0]!.id;
    perfumeId = await crearPerfume(yo.id, {
      nombre: `Mío ${RONDA}`,
      marca: 'Casa Deseo',
      estado: 'LO_TENGO',
      notas: notas as { nombre: string; nivel: 'FONDO' }[],
      familiaIds: [],
      contextoIds: [yo.contexto],
      estaciones: ['INVIERNO'],
      momentos: ['NOCHE'],
    });
  });

  afterAll(() => borrarUsuarioDePruebas(yo.id));

  it('crea la ficha sin darla de alta, la valora y la guarda como deseo', async () => {
    const creada = await llamar(catalogo.POST, { metodo: 'POST', token: yo.token, cuerpo: ficha('Quiero') });
    expect(creada.estado).toBe(201);
    const fichaId = creada.datos.ficha.id;
    // La misma otra vez es la misma ficha.
    const otraVez = await llamar(catalogo.POST, { metodo: 'POST', token: yo.token, cuerpo: ficha('Quiero') });
    expect(otraVez.datos.ficha.id).toBe(fichaId);

    const v = await llamar(evaluarFicha.GET, { token: yo.token, ruta: `/api/v1/evaluar/ficha?id=${fichaId}` });
    expect(v.estado).toBe(200);
    expect(v.datos.miFrascoId).toBeNull();
    // Los contextos salen del perfume que se le parece.
    expect(v.datos.valoracion.supuesto).toMatchObject({ contextosSegun: 'parecidos', contextoIds: [yo.contexto] });
    expect(v.datos.valoracion.evaluacion.parecidos[0].perfumeId).toBe(perfumeId);

    const alta = await llamar(wishlist.POST, {
      metodo: 'POST',
      token: yo.token,
      cuerpo: { fichaId, prioridad: 'LO_QUIERO', precioObjetivo: 80 },
    });
    expect(alta.estado).toBe(201);
    const lista = await llamar(wishlist.GET, { token: yo.token });
    expect(lista.datos.deseos).toHaveLength(1);
    expect(lista.datos.deseos[0]).toMatchObject({ fichaId, nombre: `Quiero ${RONDA}`, marca: 'Casa Deseo' });
    expect(lista.datos.deseos[0].notasFondo).toHaveLength(3);
    expect(lista.datos.deseos[0].valoracion.parecidos[0].perfumeId).toBe(perfumeId);

    // Repetirlo no lo duplica.
    const repetido = await llamar(wishlist.POST, {
      metodo: 'POST',
      token: yo.token,
      cuerpo: { fichaId, prioridad: 'LO_QUIERO' },
    });
    expect(repetido).toMatchObject({ estado: 409, datos: { error: { codigo: 'DUPLICADO', deseoId: alta.datos.id } } });

    // Una versión anterior de la app edita sin ficha: no la pierde.
    await llamar(deseo.PUT, {
      metodo: 'PUT',
      token: yo.token,
      params: { id: alta.datos.id },
      cuerpo: { nombre: `Quiero ${RONDA}`, marca: 'Casa Deseo', prioridad: 'LO_NECESITO' },
    });
    const despues = await llamar(wishlist.GET, { token: yo.token });
    expect(despues.datos.deseos[0]).toMatchObject({ fichaId, prioridad: 'LO_NECESITO' });
  });

  it('una ficha que no existe no se puede desear ni valorar', async () => {
    const nadie = crypto.randomUUID();
    const r = await llamar(wishlist.POST, {
      metodo: 'POST',
      token: yo.token,
      cuerpo: { fichaId: nadie, prioridad: 'LO_QUIERO' },
    });
    expect(r.estado).toBeGreaterThanOrEqual(400);
    expect(r.estado).toBeLessThan(500);
    const v = await llamar(evaluarFicha.GET, { token: yo.token, ruta: `/api/v1/evaluar/ficha?id=${nadie}` });
    expect(v.estado).toBe(404);
  });

  it('los umbrales solo los cambia quien administra, y valen para todos', async () => {
    const { leerUmbrales } = await import('@/servicios/ajustes');
    const { crearDb, schema } = await import('@/db');
    const db = crearDb();
    const antes = process.env.SCENTIFY_ADMINS;
    const filas = await db.select().from(schema.ajusteGlobal);
    const actuales = await leerUmbrales();
    // Uno que no cambia la estación de nadie mientras corren otros tests.
    const nuevos = { ...actuales, bochornoHumedadPct: actuales.bochornoHumedadPct + 1 };
    try {
      process.env.SCENTIFY_ADMINS = '';
      const poner = (cuerpo: unknown) => llamar(umbrales.PUT, { metodo: 'PUT', token: yo.token, cuerpo });
      expect((await poner(nuevos)).estado).toBe(403);
      expect(await leerUmbrales()).toEqual(actuales);

      process.env.SCENTIFY_ADMINS = yo.id;
      expect((await poner({ ...actuales, umbralVerano: -50 })).estado).toBe(422);
      expect((await poner(nuevos)).estado).toBe(204);
      expect(await leerUmbrales()).toEqual(nuevos);
    } finally {
      if (antes === undefined) delete process.env.SCENTIFY_ADMINS;
      else process.env.SCENTIFY_ADMINS = antes;
      await db.delete(schema.ajusteGlobal);
      if (filas.length > 0) await db.insert(schema.ajusteGlobal).values(filas);
    }
  });
});
