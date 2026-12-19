/**
 * API de la app nativa: lecturas de las pantallas y ajustes. Contra
 * PostgreSQL; se salta sola sin `DATABASE_URL`.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { llamar } from './api-v1';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);

cuando('API v1: lecturas y ajustes', () => {
  const yo = { id: '', token: '', contexto: '' };
  const otra = { id: '', token: '' };
  let perfumeId = '';
  let rutas: Record<string, any>;

  beforeAll(async () => {
    const { crearToken } = await import('@/servicios/tokens');
    const { listarContextos } = await import('@/servicios/consultas');
    const { crearPerfume } = await import('@/servicios/perfumes');
    yo.id = await crearUsuarioDePruebas('api-lee');
    yo.token = (await crearToken(yo.id)).token;
    const contextos = await listarContextos(yo.id);
    // Uno que exista de dia y de noche, para que haya sugerencia a cualquier hora.
    yo.contexto = (contextos.find((c) => c.momentos.length === 2) ?? contextos[0]!).id;
    otra.id = await crearUsuarioDePruebas('api-lee-otra');
    otra.token = (await crearToken(otra.id)).token;
    perfumeId = await crearPerfume(yo.id, {
      nombre: `Lectura ${RONDA}`,
      marca: 'Casa Lectura',
      concentracion: 'EDP',
      estado: 'LO_TENGO',
      notas: [{ nombre: 'Bergamota', nivel: 'SALIDA' }],
      familiaIds: [],
      contextoIds: contextos.map((c) => c.id),
      estaciones: ['PRIMAVERA', 'VERANO', 'OTONO', 'INVIERNO'],
      momentos: ['DIA', 'NOCHE'],
    });
    rutas = {
      hoy: await import('@/app/api/v1/hoy/route'),
      recomendacion: await import('@/app/api/v1/recomendacion/route'),
      perfumes: await import('@/app/api/v1/perfumes/route'),
      perfume: await import('@/app/api/v1/perfumes/[id]/route'),
      foto: await import('@/app/api/v1/perfumes/[id]/foto/route'),
      vocabulario: await import('@/app/api/v1/vocabulario/route'),
      catalogo: await import('@/app/api/v1/catalogo/route'),
      idoneidad: await import('@/app/api/v1/idoneidad/route'),
      estadisticas: await import('@/app/api/v1/estadisticas/route'),
      wishlist: await import('@/app/api/v1/wishlist/route'),
      ajustes: await import('@/app/api/v1/ajustes/route'),
      umbrales: await import('@/app/api/v1/ajustes/umbrales/route'),
      contextos: await import('@/app/api/v1/ajustes/contextos/route'),
      recordatorio: await import('@/app/api/v1/ajustes/recordatorio/route'),
    };
  });

  afterAll(async () => {
    await borrarUsuarioDePruebas(yo.id);
    await borrarUsuarioDePruebas(otra.id);
  });

  it('Hoy: el día de la zona del móvil y una sugerencia', async () => {
    const r = await llamar(rutas.hoy.GET, { token: yo.token });
    expect(r.estado).toBe(200);
    expect(r.datos.hoy).toMatch(/^\d{4}-\d{2}-\d{2}$/);
    expect(r.datos.estacion.estaciones.length).toBeGreaterThan(0);
    expect(r.datos.contextos.length).toBeGreaterThan(0);
    expect(r.datos.coleccion.some((p: { id: string }) => p.id === perfumeId)).toBe(true);
    expect(Array.isArray(r.datos.sugerencias)).toBe(true);
    // Sin usos en los ultimos 30 dias no hay «lo de siempre», pero la clave va.
    expect(r.datos).toHaveProperty('habitual');
  });

  it('Sugerir: con contexto y estaciones a mano, y validando los parámetros', async () => {
    const r = await llamar(rutas.recomendacion.GET, {
      token: yo.token,
      ruta: `/api/v1/recomendacion?momento=NOCHE&contextoId=${yo.contexto}&estaciones=VERANO&manana=1`,
    });
    expect(r.estado).toBe(200);
    expect(r.datos).toMatchObject({ paraManana: true, momento: 'NOCHE', estacionesCompatibles: ['VERANO'] });
    expect(r.datos.recomendaciones[0]?.perfume.id).toBe(perfumeId);
    expect(r.datos.recomendaciones[0]?.perfume).toHaveProperty('fotoUrl');
    const malo = await llamar(rutas.recomendacion.GET, {
      token: yo.token,
      ruta: '/api/v1/recomendacion?estaciones=MONZON',
    });
    expect(malo.estado).toBe(400);
  });

  it('Colección y ficha; la de otra cuenta, 404', async () => {
    const lista = await llamar(rutas.perfumes.GET, { token: yo.token, ruta: '/api/v1/perfumes?q=Lectura' });
    expect(lista.datos.perfumes.map((p: { id: string }) => p.id)).toEqual([perfumeId]);
    expect(lista.datos.perfumes[0]).toHaveProperty('fotoUrl', null);
    const decants = await llamar(rutas.perfumes.GET, { token: yo.token, ruta: '/api/v1/perfumes?tipo=decants' });
    expect(decants.datos.perfumes).toEqual([]);

    const ficha = await llamar(rutas.perfume.GET, { token: yo.token, params: { id: perfumeId } });
    expect(ficha.estado).toBe(200);
    expect(ficha.datos.perfume.nombre).toBe(`Lectura ${RONDA}`);
    expect(ficha.datos.notas[0].nombre).toBe('Bergamota');
    expect(Array.isArray(ficha.datos.propuestas)).toBe(true);
    expect((await llamar(rutas.perfume.GET, { token: otra.token, params: { id: perfumeId } })).estado).toBe(404);
    expect((await llamar(rutas.foto.GET, { token: yo.token, params: { id: perfumeId } })).estado).toBe(404);
  });

  it('vocabulario, catálogo, idoneidad, estadísticas y wishlist', async () => {
    const voc = await llamar(rutas.vocabulario.GET, { token: yo.token });
    expect(voc.datos.marcas).toContain('Casa Lectura');
    expect(voc.datos.familias.length).toBeGreaterThan(0);

    const cat = await llamar(rutas.catalogo.GET, { token: yo.token, ruta: `/api/v1/catalogo?q=Lectura ${RONDA}` });
    expect(cat.datos.resultados.length).toBeGreaterThan(0);

    const id = await llamar(rutas.idoneidad.GET, {
      token: yo.token,
      ruta: `/api/v1/idoneidad?perfumeId=${perfumeId}&fecha=2026-12-01&momento=NOCHE&contextoId=${yo.contexto}`,
    });
    expect(id.estado).toBe(200);
    const ajena = await llamar(rutas.idoneidad.GET, {
      token: otra.token,
      ruta: `/api/v1/idoneidad?perfumeId=${perfumeId}&fecha=2026-12-01&momento=NOCHE&contextoId=${yo.contexto}`,
    });
    expect(ajena.estado).toBe(404);

    const est = await llamar(rutas.estadisticas.GET, { token: yo.token, ruta: '/api/v1/estadisticas?periodo=90d' });
    expect(est.estado).toBe(200);
    expect(est.datos.estadisticas.totalColeccion).toBe(1);

    const w = await llamar(rutas.wishlist.GET, { token: yo.token });
    expect(w.datos).toEqual({ deseos: [], conseguidos: [] });
  });

  it('ajustes: leer, umbrales, contextos y recordatorio', async () => {
    const a = await llamar(rutas.ajustes.GET, { token: yo.token });
    expect(a.datos.umbrales.umbralVerano).toBeTypeOf('number');
    expect(a.datos.recordatorio.horaMaxima).toBeTypeOf('number');

    const desordenados = { ...a.datos.umbrales, umbralVerano: -50 };
    const malo = await llamar(rutas.umbrales.PUT, { metodo: 'PUT', token: yo.token, cuerpo: desordenados });
    expect(malo.estado).toBe(422);
    const bueno = await llamar(rutas.umbrales.PUT, {
      metodo: 'PUT',
      token: yo.token,
      cuerpo: { ...a.datos.umbrales, umbralVerano: a.datos.umbrales.umbralVerano + 1 },
    });
    expect(bueno.estado).toBe(204);

    const contexto = a.datos.contextos.find((c: { id: string }) => c.id === yo.contexto);
    const ctx = await llamar(rutas.contextos.PUT, {
      metodo: 'PUT',
      token: yo.token,
      cuerpo: [{ id: contexto.id, atemporal: false, momentos: ['DIA', 'NOCHE'], usosSemana: 3.25, pctNoche: 40 }],
    });
    expect(ctx.estado).toBe(204);
    const sinMomento = await llamar(rutas.contextos.PUT, {
      metodo: 'PUT',
      token: yo.token,
      cuerpo: [{ id: contexto.id, atemporal: false, momentos: [], usosSemana: null, pctNoche: 50 }],
    });
    expect(sinMomento.estado).toBe(400);

    const rec = await llamar(rutas.recordatorio.PATCH, {
      metodo: 'PATCH',
      token: yo.token,
      cuerpo: { activo: true, hora: 20 },
    });
    expect(rec.datos).toMatchObject({ activo: true, hora: 20 });
    expect(
      (await llamar(rutas.recordatorio.PATCH, { metodo: 'PATCH', token: yo.token, cuerpo: { hora: 23 } })).estado,
    ).toBe(400);

    const despues = await llamar(rutas.ajustes.GET, { token: yo.token });
    expect(despues.datos.umbrales.umbralVerano).toBe(a.datos.umbrales.umbralVerano + 1);
    expect(despues.datos.contextos.find((c: { id: string }) => c.id === yo.contexto)).toMatchObject({
      usosSemana: 3.3,
      pctNoche: 40,
    });
  });
});
