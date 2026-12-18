/**
 * API de la app nativa: «¿Merece la pena?» (`/api/v1/evaluar`). Contra
 * PostgreSQL; se salta sola sin `DATABASE_URL`.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { llamar } from './api-v1';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);
// Un id de Fragrantica que no choque con fichas de otras corridas.
const URL_FICHA = `https://www.fragrantica.com/perfume/Casa-Evaluar/Evaluar-${RONDA}-9${Date.now() % 1e8}.html`;

cuando('API v1: evaluar compra', () => {
  const yo = { id: '', token: '', contexto: '' };
  const otra = { id: '', token: '', contexto: '' };
  let perfumeId = '';
  let deseoConFicha = '';
  let deseoSinFicha = '';
  let rutas: { evaluar: typeof import('@/app/api/v1/evaluar/route') };

  const candidato = (contextoId: string) => ({
    nombre: 'Candidato',
    marca: 'Casa Nueva',
    contextoIds: [contextoId],
    estaciones: ['PRIMAVERA', 'VERANO', 'OTONO', 'INVIERNO'],
    momentos: ['DIA', 'NOCHE'],
    notas: [{ nombre: 'Bergamota', nivel: 'SALIDA' }],
    recuerdaA: [{ nombre: `Evaluar ${RONDA}`, marca: 'Casa Evaluar' }],
  });

  beforeAll(async () => {
    const { crearToken } = await import('@/servicios/tokens');
    const { listarContextos } = await import('@/servicios/consultas');
    const { crearPerfume } = await import('@/servicios/perfumes');
    const { crearDeseo } = await import('@/servicios/wishlist');
    yo.id = await crearUsuarioDePruebas('api-evaluar');
    yo.token = (await crearToken(yo.id)).token;
    const contextos = await listarContextos(yo.id);
    yo.contexto = contextos[0]!.id;
    otra.id = await crearUsuarioDePruebas('api-evaluar-otra');
    otra.token = (await crearToken(otra.id)).token;
    otra.contexto = (await listarContextos(otra.id))[0]!.id;

    perfumeId = await crearPerfume(yo.id, {
      nombre: `Evaluar ${RONDA}`,
      marca: 'Casa Evaluar',
      concentracion: 'EDP',
      estado: 'LO_TENGO',
      fragranticaUrl: URL_FICHA,
      notas: [
        { nombre: 'Bergamota', nivel: 'SALIDA' },
        { nombre: 'Ámbar', nivel: 'FONDO' },
      ],
      familiaIds: [],
      contextoIds: contextos.map((c) => c.id),
      estaciones: ['PRIMAVERA', 'VERANO', 'OTONO', 'INVIERNO'],
      momentos: ['DIA', 'NOCHE'],
    });
    deseoConFicha = await crearDeseo(yo.id, {
      nombre: `Evaluar ${RONDA}`,
      marca: 'Casa Evaluar',
      prioridad: 'LO_QUIERO',
      fragranticaUrl: URL_FICHA,
      notasFondo: ['Ámbar'],
    });
    deseoSinFicha = await crearDeseo(yo.id, {
      nombre: `Deseo ${RONDA}`,
      marca: 'Casa Deseo',
      prioridad: 'EN_EL_RADAR',
    });
    rutas = { evaluar: await import('@/app/api/v1/evaluar/route') };
  });

  afterAll(async () => {
    await borrarUsuarioDePruebas(yo.id);
    await borrarUsuarioDePruebas(otra.id);
  });

  it('sin token, 401', async () => {
    expect((await llamar(rutas.evaluar.GET, { ruta: '/api/v1/evaluar' })).estado).toBe(401);
    expect((await llamar(rutas.evaluar.POST, { metodo: 'POST', cuerpo: candidato(yo.contexto) })).estado).toBe(401);
  });

  it('llegada desde un deseo: lo que dice el deseo, y si ya lo tengo', async () => {
    const r = await llamar(rutas.evaluar.GET, {
      token: yo.token,
      ruta: `/api/v1/evaluar?deseoId=${deseoConFicha}`,
    });
    expect(r.estado).toBe(200);
    expect(r.datos.iniciales).toEqual({
      nombre: `Evaluar ${RONDA}`,
      marca: 'Casa Evaluar',
      fragranticaUrl: URL_FICHA,
    });
    expect(r.datos.deseo).toMatchObject({ id: deseoConFicha, prioridad: 'LO_QUIERO', notasFondo: ['Ámbar'] });
    // Ya esta en la coleccion: se avisa y no se propone la ficha.
    expect(r.datos.miFrascoId).toBe(perfumeId);
    expect(r.datos.ficha).toBeNull();
    expect(typeof r.datos.sinFrecuencia).toBe('boolean');

    const sin = await llamar(rutas.evaluar.GET, {
      token: yo.token,
      ruta: `/api/v1/evaluar?deseoId=${deseoSinFicha}&nombre=Otro`,
    });
    expect(sin.estado).toBe(200);
    expect(sin.datos.iniciales).toEqual({ nombre: `Deseo ${RONDA}`, marca: 'Casa Deseo', fragranticaUrl: '' });
    expect(sin.datos.miFrascoId).toBeNull();
    expect(sin.datos.ficha).toBeNull();
  });

  it('llegada con una URL: la ficha del catálogo para otra cuenta, que no lo tiene', async () => {
    const r = await llamar(rutas.evaluar.GET, {
      token: otra.token,
      ruta: `/api/v1/evaluar?url=${encodeURIComponent(URL_FICHA)}&nombre=X&marca=Y`,
    });
    expect(r.estado).toBe(200);
    expect(r.datos.deseo).toBeNull();
    expect(r.datos.iniciales).toEqual({ nombre: 'X', marca: 'Y', fragranticaUrl: URL_FICHA });
    expect(r.datos.miFrascoId).toBeNull();
    expect(r.datos.ficha).toMatchObject({ nombre: `Evaluar ${RONDA}`, marca: 'Casa Evaluar' });
    expect(r.datos.ficha.notas.map((n: { nombre: string }) => n.nombre)).toContain('Bergamota');
    expect(r.datos.ficha).toHaveProperty('fotoUrl');

    const vacia = await llamar(rutas.evaluar.GET, { token: otra.token, ruta: '/api/v1/evaluar?url=&deseoId=' });
    expect(vacia.datos).toMatchObject({
      iniciales: { nombre: '', marca: '', fragranticaUrl: '' },
      deseo: null,
      miFrascoId: null,
      ficha: null,
    });
  });

  it('el deseo de otra cuenta, 404; y la consulta mal formada, 400', async () => {
    const ajeno = await llamar(rutas.evaluar.GET, {
      token: otra.token,
      ruta: `/api/v1/evaluar?deseoId=${deseoConFicha}`,
    });
    expect(ajeno.estado).toBe(404);
    expect(ajeno.datos.error.codigo).toBe('NO_ENCONTRADO');

    const malId = await llamar(rutas.evaluar.GET, { token: yo.token, ruta: '/api/v1/evaluar?deseoId=abc' });
    expect(malId.estado).toBe(400);
    expect(malId.datos.error.campo).toBe('deseoId');
    const malaUrl = await llamar(rutas.evaluar.GET, { token: yo.token, ruta: '/api/v1/evaluar?url=nada' });
    expect(malaUrl.estado).toBe(400);
  });

  it('veredicto: el mismo cálculo que la web, con lo que se le parece', async () => {
    const r = await llamar(rutas.evaluar.POST, {
      metodo: 'POST',
      token: yo.token,
      cuerpo: candidato(yo.contexto),
    });
    expect(r.estado).toBe(200);
    const { evaluacion, nombres, recuento, titulo, resumen } = r.datos;
    // La frase y el titulo, los mismos que pinta la web.
    const { resumenEvaluacion, TITULO_VEREDICTO } = await import('@/dominio/resumen-evaluacion');
    expect(titulo).toBe(TITULO_VEREDICTO[evaluacion.veredicto as 'merece']);
    expect(resumen).toBe(resumenEvaluacion(evaluacion));
    expect(['merece', 'aporta', 'prescindible', 'sin-datos']).toContain(evaluacion.veredicto);
    expect(nombres[yo.contexto]).toEqual(expect.any(String));
    expect(recuento).toHaveProperty('vacia');
    const parecido = evaluacion.parecidos.find((p: { perfumeId: string }) => p.perfumeId === perfumeId);
    expect(parecido).toMatchObject({ segunFicha: true, nombre: `Evaluar ${RONDA}` });
    for (const c of evaluacion.casillas) {
      expect(c.competidores.map((x: { id: string }) => x.id)).toContain(perfumeId);
    }

    // El servicio de la web da lo mismo.
    const { evaluarCompraDe } = await import('@/servicios/pantalla-evaluar');
    const web = await evaluarCompraDe(yo.id, candidato(yo.contexto) as never);
    expect(JSON.parse(JSON.stringify(web))).toEqual({ evaluacion, nombres });
  });

  it('otra cuenta no ve mi colección, y mis contextos no cuentan para ella', async () => {
    const r = await llamar(rutas.evaluar.POST, {
      metodo: 'POST',
      token: otra.token,
      cuerpo: candidato(yo.contexto),
    });
    expect(r.estado).toBe(200);
    expect(r.datos.evaluacion.parecidos).toEqual([]);
    expect(r.datos.evaluacion.casillas).toEqual([]);
    expect(r.datos.evaluacion.veredicto).toBe('sin-datos');
    expect(r.datos.nombres[yo.contexto]).toBeUndefined();

    const propia = await llamar(rutas.evaluar.POST, {
      metodo: 'POST',
      token: otra.token,
      cuerpo: candidato(otra.contexto),
    });
    expect(propia.datos.evaluacion.parecidos).toEqual([]);
    for (const c of propia.datos.evaluacion.casillas) expect(c.competidores).toEqual([]);
  });

  it('cuerpo no válido, 400', async () => {
    const sinContextos = await llamar(rutas.evaluar.POST, {
      metodo: 'POST',
      token: yo.token,
      cuerpo: { ...candidato(yo.contexto), contextoIds: [] },
    });
    expect(sinContextos.estado).toBe(400);
    expect(sinContextos.datos.error.campo).toBe('contextoIds');
    const noJson = await llamar(rutas.evaluar.POST, { metodo: 'POST', token: yo.token, cuerpo: '{' });
    expect(noJson.estado).toBe(400);
    const malaEstacion = await llamar(rutas.evaluar.POST, {
      metodo: 'POST',
      token: yo.token,
      cuerpo: { ...candidato(yo.contexto), estaciones: ['MONZON'] },
    });
    expect(malaEstacion.estado).toBe(400);
  });
});
