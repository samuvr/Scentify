/**
 * API de la app nativa: las descargas de la seccion 9 (`/api/v1/exportar/:que`).
 * Contra PostgreSQL; se salta sola sin `DATABASE_URL`.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);

cuando('API v1: exportar', () => {
  const yo = { id: '', token: '' };
  const otra = { id: '', token: '' };
  let ruta: typeof import('@/app/api/v1/exportar/[que]/route');
  let datos: typeof import('@/servicios/datos');

  /** Llama a la ruta y devuelve la respuesta cruda: no siempre es JSON. */
  const pedir = (que: string, token?: string, zona?: string) =>
    ruta.GET(
      new Request(`http://localhost/api/v1/exportar/${que}`, {
        headers: {
          ...(token ? { authorization: `Bearer ${token}` } : {}),
          ...(zona ? { 'x-zona-horaria': zona } : {}),
        },
      }),
      { params: Promise.resolve({ que }) },
    );

  beforeAll(async () => {
    const { crearToken } = await import('@/servicios/tokens');
    const { listarContextos } = await import('@/servicios/consultas');
    const { crearPerfume } = await import('@/servicios/perfumes');
    ruta = await import('@/app/api/v1/exportar/[que]/route');
    datos = await import('@/servicios/datos');
    yo.id = await crearUsuarioDePruebas('api-exporta');
    yo.token = (await crearToken(yo.id)).token;
    otra.id = await crearUsuarioDePruebas('api-exporta-otra');
    otra.token = (await crearToken(otra.id)).token;
    const contextos = await listarContextos(yo.id);
    await crearPerfume(yo.id, {
      nombre: `Exportable ${RONDA}`,
      marca: 'Casa Exporta',
      concentracion: 'EDP',
      estado: 'LO_TENGO',
      notas: [{ nombre: 'Bergamota', nivel: 'SALIDA' }],
      familiaIds: [],
      contextoIds: contextos.map((c) => c.id),
      estaciones: ['PRIMAVERA', 'VERANO'],
      momentos: ['DIA'],
    });
  });

  afterAll(async () => {
    await borrarUsuarioDePruebas(yo.id);
    await borrarUsuarioDePruebas(otra.id);
  });

  it('sin token, 401', async () => {
    const r = await pedir('coleccion');
    expect(r.status).toBe(401);
    expect((await r.json()).error.codigo).toBe('NO_AUTENTICADO');
  });

  it('la colección en CSV: los mismos bytes que la web, como adjunto', async () => {
    const r = await pedir('coleccion', yo.token, 'Europe/Madrid');
    expect(r.status).toBe(200);
    expect(r.headers.get('content-type')).toBe('text/csv; charset=utf-8');
    expect(r.headers.get('content-disposition')).toMatch(
      /^attachment; filename="scentify-coleccion-\d{4}-\d{2}-\d{2}\.csv"$/,
    );
    expect(r.headers.get('cache-control')).toBe('no-store');
    const texto = await r.text();
    expect(texto).toBe(await datos.exportarColeccionCsv(yo.id));
    expect(texto).toContain(`Exportable ${RONDA}`);
  });

  it('los usos en CSV, con su cabecera aunque no haya ninguno', async () => {
    const r = await pedir('usos', yo.token);
    expect(r.status).toBe(200);
    expect(r.headers.get('content-type')).toBe('text/csv; charset=utf-8');
    expect(r.headers.get('content-disposition')).toMatch(/filename="scentify-usos-\d{4}-\d{2}-\d{2}\.csv"/);
    expect(await r.text()).toBe(await datos.exportarUsosCsv(yo.id));
  });

  it('el JSON para IA, con el día de la zona del móvil en el nombre', async () => {
    // Kiritimati va 14 horas por delante: casi siempre es otro día que en UTC.
    const zona = 'Pacific/Kiritimati';
    const hoy = new Intl.DateTimeFormat('en-CA', { timeZone: zona }).format(new Date());
    const r = await pedir('ia', yo.token, zona);
    expect(r.status).toBe(200);
    expect(r.headers.get('content-type')).toBe('application/json; charset=utf-8');
    expect(r.headers.get('content-disposition')).toBe(
      `attachment; filename="scentify-coleccion-ia-${hoy}.json"`,
    );
    const doc = JSON.parse(await r.text());
    expect(JSON.stringify(doc)).toContain(`Exportable ${RONDA}`);
  });

  it('cada cuenta exporta solo lo suyo', async () => {
    const r = await pedir('coleccion', otra.token);
    expect(r.status).toBe(200);
    const texto = await r.text();
    expect(texto).not.toContain(`Exportable ${RONDA}`);
    expect(texto).toBe(await datos.exportarColeccionCsv(otra.id));
  });

  it('lo que no se exporta, 404', async () => {
    for (const que of ['copia', 'nada', 'COLECCION']) {
      const r = await pedir(que, yo.token);
      expect(r.status).toBe(404);
      expect((await r.json()).error.codigo).toBe('NO_ENCONTRADO');
    }
  });
});
