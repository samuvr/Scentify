/**
 * API de la app nativa: modo viaje y busqueda de destino. Contra PostgreSQL;
 * se salta sola sin `DATABASE_URL`. Open-Meteo no se llama nunca: `fetch` se
 * sustituye por uno que contesta un tiempo fijo y apunta las URL pedidas.
 */
import { afterAll, afterEach, beforeAll, describe, expect, it, vi } from 'vitest';
import { llamar } from './api-v1';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);

const MS_DIA = 86_400_000;
/**
 * Fechas futuras: lo futuro es prevision y no se guarda en `clima_diario`, asi
 * que el tiempo de mentira no se queda en la cache compartida.
 */
const dentroDe = (dias: number) => new Date(Date.now() + dias * MS_DIA).toISOString().slice(0, 10);

/** Un `fetch` que contesta como Open-Meteo, con un calor de verano. */
function fetchDeMentira(urls: string[]) {
  return vi.fn(async (entrada: string | URL | Request) => {
    const url = String(entrada instanceof Request ? entrada.url : entrada);
    urls.push(url);
    const q = new URL(url).searchParams;
    const dias: string[] = [];
    for (let d = q.get('start_date'); d && d <= q.get('end_date')!; ) {
      dias.push(d);
      d = new Date(Date.parse(`${d}T00:00:00Z`) + 86_400_000).toISOString().slice(0, 10);
    }
    const cuerpo = url.includes('geocoding-api')
      ? {
          results: [
            { name: 'Sevilla', latitude: 37.38283, longitude: -5.97317, admin1: 'Andalucía', country: 'España' },
          ],
        }
      : {
          daily: {
            time: dias,
            temperature_2m_max: dias.map(() => 36),
            temperature_2m_min: dias.map(() => 26),
            relative_humidity_2m_mean: dias.map(() => 40),
          },
        };
    return { ok: true, json: async () => cuerpo } as Response;
  });
}

cuando('API v1: modo viaje', () => {
  const yo = { id: '', token: '', dia: '', noche: '' };
  const otra = { id: '', token: '', contexto: '' };
  let verano = '';
  let invierno = '';
  let rutas: Record<string, any>;
  let urls: string[] = [];

  beforeAll(async () => {
    const { crearToken } = await import('@/servicios/tokens');
    const { listarContextos } = await import('@/servicios/consultas');
    const { crearPerfume } = await import('@/servicios/perfumes');
    yo.id = await crearUsuarioDePruebas('api-viaje');
    yo.token = (await crearToken(yo.id)).token;
    const contextos = await listarContextos(yo.id);
    // Contextos con momento (no atemporales) para que la estacion cuente.
    const conMomento = contextos.filter((c) => !c.atemporal);
    yo.dia = conMomento.find((c) => c.momentos.includes('DIA'))!.id;
    yo.noche = conMomento.find((c) => c.momentos.includes('NOCHE'))!.id;
    otra.id = await crearUsuarioDePruebas('api-viaje-otra');
    otra.token = (await crearToken(otra.id)).token;
    otra.contexto = (await listarContextos(otra.id))[0]!.id;

    const base = {
      marca: 'Casa Viaje',
      concentracion: 'EDP' as const,
      estado: 'LO_TENGO' as const,
      notas: [],
      familiaIds: [],
      contextoIds: contextos.map((c) => c.id),
      momentos: ['DIA', 'NOCHE'] as ('DIA' | 'NOCHE')[],
    };
    verano = await crearPerfume(yo.id, { ...base, nombre: `Verano ${RONDA}`, estaciones: ['VERANO'] });
    invierno = await crearPerfume(yo.id, { ...base, nombre: `Invierno ${RONDA}`, estaciones: ['INVIERNO'] });

    rutas = {
      viaje: await import('@/app/api/v1/viaje/route'),
      lugares: await import('@/app/api/v1/viaje/lugares/route'),
    };
  });

  afterEach(() => vi.unstubAllGlobals());

  afterAll(async () => {
    await borrarUsuarioDePruebas(yo.id);
    await borrarUsuarioDePruebas(otra.id);
  });

  function conTiempoDeMentira() {
    urls = [];
    vi.stubGlobal('fetch', fetchDeMentira(urls));
  }

  it('el plan con el tiempo del destino: días, estación de cada día y la maleta', async () => {
    conTiempoDeMentira();
    const desde = dentroDe(2);
    const hasta = dentroDe(4);
    const r = await llamar(rutas.viaje.GET, {
      token: yo.token,
      ruta: `/api/v1/viaje?desde=${desde}&hasta=${hasta}&dia=${yo.dia}&noche=${yo.noche}&lat=37.38283&lon=-5.97317&lugar=Sevilla`,
    });
    expect(r.estado).toBe(200);
    expect(r.datos).toMatchObject({ desde, hasta, dias: 3, diasCalculados: 3, minimo: null, tope: null });
    expect(r.datos.contextosDia).toEqual([yo.dia]);
    expect(r.datos.contextosNoche).toEqual([yo.noche]);
    // Redondeadas a dos decimales, en la respuesta y en lo que se manda fuera.
    expect(r.datos.destino).toEqual({ lat: 37.38, lon: -5.97, etiqueta: 'Sevilla' });
    // Una sola peticion para todo el viaje.
    expect(urls.length).toBe(1);
    for (const url of urls) {
      const q = new URL(url).searchParams;
      expect(q.get('latitude')).toBe('37.38');
      expect(q.get('longitude')).toBe('-5.97');
    }

    expect(r.datos.diasDelViaje).toHaveLength(3);
    const primero = r.datos.diasDelViaje[0];
    expect(primero.fecha).toBe(desde);
    expect(primero.conPrevision).toBe(true);
    expect(primero.DIA.estaciones).toEqual(['VERANO']);
    expect(primero.DIA.origen).not.toBe('CALENDARIO');
    expect(typeof primero.NOCHE.explicacion).toBe('string');
    expect(r.datos.tramos.DIA).toEqual([['VERANO']]);
    expect(r.datos.resumenTiempo).toContain('Sevilla');

    const ids = r.datos.resultado.frascos.map((f: { perfume: { id: string } }) => f.perfume.id);
    expect(ids).toEqual([verano]);
    expect(ids).not.toContain(invierno);
    expect(r.datos.resultado.sinCubrir).toEqual([]);
    expect(r.datos.resultado.frascos[0].cubre.length).toBeGreaterThan(0);
  });

  it('sin contextos no hay maleta ni se pide el tiempo; sin destino, casa', async () => {
    conTiempoDeMentira();
    const r = await llamar(rutas.viaje.GET, { token: yo.token, ruta: '/api/v1/viaje' });
    expect(r.estado).toBe(200);
    expect(r.datos.resultado).toBeNull();
    expect(r.datos.diasDelViaje).toBeNull();
    expect(r.datos.dias).toBe(1);
    expect(r.datos.desde).toBe(r.datos.hoy);
    expect(r.datos.contextos.length).toBeGreaterThan(0);
    expect(r.datos.destino.etiqueta).toBeTruthy();
    expect(urls).toEqual([]);
  });

  it('una vuelta antes de la ida es un viaje de un día; el tope manda', async () => {
    conTiempoDeMentira();
    const desde = dentroDe(3);
    const r = await llamar(rutas.viaje.GET, {
      token: yo.token,
      ruta: `/api/v1/viaje?desde=${desde}&hasta=${dentroDe(1)}&dia=${yo.dia}&minimo=2&tope=1&lat=40.4168&lon=-3.7038`,
    });
    expect(r.estado).toBe(200);
    expect(r.datos).toMatchObject({ desde, hasta: desde, dias: 1, minimo: 2, tope: 1 });
    expect(r.datos.destino).toEqual({ lat: 40.42, lon: -3.7, etiqueta: 'Destino' });
    expect(r.datos.resultado.frascos.length).toBeLessThanOrEqual(1);
  });

  it('los contextos de otra cuenta no existen: 404', async () => {
    conTiempoDeMentira();
    const ajeno = await llamar(rutas.viaje.GET, {
      token: yo.token,
      ruta: `/api/v1/viaje?dia=${otra.contexto}`,
    });
    expect(ajeno.estado).toBe(404);
    expect(ajeno.datos.error.codigo).toBe('NO_ENCONTRADO');
    const alReves = await llamar(rutas.viaje.GET, {
      token: otra.token,
      ruta: `/api/v1/viaje?dia=${yo.dia}`,
    });
    expect(alReves.estado).toBe(404);
    expect(urls).toEqual([]);

    // Y la colección de una cuenta no sale en la maleta de la otra.
    const suya = await llamar(rutas.viaje.GET, {
      token: otra.token,
      ruta: `/api/v1/viaje?dia=${otra.contexto}&desde=${dentroDe(2)}`,
    });
    expect(suya.estado).toBe(200);
    expect(suya.datos.resultado.frascos).toEqual([]);
    expect(suya.datos.contextos.map((c: { id: string }) => c.id)).not.toContain(yo.dia);
  });

  it('parámetros que no valen: 400', async () => {
    conTiempoDeMentira();
    const malas = [
      '/api/v1/viaje?desde=2026-02-30',
      '/api/v1/viaje?hasta=mañana',
      '/api/v1/viaje?dia=oficina',
      '/api/v1/viaje?minimo=0',
      '/api/v1/viaje?tope=2.5',
      '/api/v1/viaje?lat=40.4',
      // Un espacio no es la coordenada 0: es no mandarla, y lat sola no vale.
      '/api/v1/viaje?lat=40.4&lon=%20',
      `/api/v1/viaje?dia=${Array.from({ length: 31 }, () => crypto.randomUUID()).join(',')}`,
      '/api/v1/viaje?lat=91&lon=0',
      '/api/v1/viaje?lat=abc&lon=0',
      `/api/v1/viaje?lugar=${'x'.repeat(121)}`,
    ];
    for (const ruta of malas) {
      const r = await llamar(rutas.viaje.GET, { token: yo.token, ruta });
      expect(r.estado, ruta).toBe(400);
      expect(r.datos.error.codigo).toBe('DATOS_NO_VALIDOS');
    }
    expect(urls).toEqual([]);
    expect((await llamar(rutas.viaje.GET, { ruta: '/api/v1/viaje' })).estado).toBe(401);
  });

  it('buscar destino: lugares con coordenadas redondeadas, y validando q', async () => {
    conTiempoDeMentira();
    const r = await llamar(rutas.lugares.GET, { token: yo.token, ruta: '/api/v1/viaje/lugares?q=Sevilla' });
    expect(r.estado).toBe(200);
    expect(r.datos.lugares).toEqual([{ lat: 37.38, lon: -5.97, etiqueta: 'Sevilla, Andalucía, España' }]);

    vi.stubGlobal('fetch', vi.fn(async () => ({ ok: false, json: async () => ({}) }) as Response));
    const caido = await llamar(rutas.lugares.GET, { token: yo.token, ruta: '/api/v1/viaje/lugares?q=Sevilla' });
    expect(caido.estado).toBe(200);
    expect(caido.datos.lugares).toBeNull();

    for (const ruta of ['/api/v1/viaje/lugares', '/api/v1/viaje/lugares?q=S', `/api/v1/viaje/lugares?q=${'x'.repeat(101)}`]) {
      expect((await llamar(rutas.lugares.GET, { token: yo.token, ruta })).estado, ruta).toBe(400);
    }
    expect((await llamar(rutas.lugares.GET, { ruta: '/api/v1/viaje/lugares?q=Sevilla' })).estado).toBe(401);
  });
});
