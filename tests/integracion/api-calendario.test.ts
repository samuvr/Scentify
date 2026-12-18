/**
 * API de la app nativa: el calendario de registros (mes y dia). Contra
 * PostgreSQL; se salta sola sin `DATABASE_URL`.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { llamar } from './api-v1';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);

// Un mes ya pasado, para que ningun dia sea FUTURO: noviembre de 2025 empieza
// en sabado (cinco huecos con la semana en lunes) y tiene 30 dias.
const MES = '2025-11';

cuando('API v1: calendario', () => {
  const yo = { id: '', token: '' };
  const otra = { id: '', token: '' };
  let perfumeId = '';
  let rutas: Record<string, any>;

  beforeAll(async () => {
    const { crearToken } = await import('@/servicios/tokens');
    const { listarContextos } = await import('@/servicios/consultas');
    const { crearPerfume } = await import('@/servicios/perfumes');
    const { registrarUso } = await import('@/servicios/usos');
    yo.id = await crearUsuarioDePruebas('api-cal');
    yo.token = (await crearToken(yo.id)).token;
    otra.id = await crearUsuarioDePruebas('api-cal-otra');
    otra.token = (await crearToken(otra.id)).token;
    const contextos = await listarContextos(yo.id);
    const contexto = (contextos.find((c) => c.momentos.length === 2) ?? contextos[0]!).id;
    perfumeId = await crearPerfume(yo.id, {
      nombre: `Calendario ${RONDA}`,
      marca: 'Casa Calendario',
      concentracion: 'EDP',
      estado: 'LO_TENGO',
      notas: [],
      familiaIds: [],
      contextoIds: contextos.map((c) => c.id),
      estaciones: ['PRIMAVERA', 'VERANO', 'OTONO', 'INVIERNO'],
      momentos: ['DIA', 'NOCHE'],
    });
    const base = { perfumeId, contextoId: contexto, estacionesForzadas: ['OTONO' as const] };
    await registrarUso(yo.id, { ...base, fecha: `${MES}-03`, momento: 'DIA', sprays: 3 });
    await registrarUso(yo.id, { ...base, fecha: `${MES}-03`, momento: 'NOCHE' });
    await registrarUso(yo.id, { ...base, fecha: `${MES}-20`, momento: 'DIA' });
    rutas = {
      mes: await import('@/app/api/v1/calendario/route'),
      dia: await import('@/app/api/v1/calendario/[fecha]/route'),
    };
  });

  afterAll(async () => {
    await borrarUsuarioDePruebas(yo.id);
    await borrarUsuarioDePruebas(otra.id);
  });

  it('sin token, 401', async () => {
    expect((await llamar(rutas.mes.GET)).estado).toBe(401);
    expect((await llamar(rutas.dia.GET, { params: { fecha: `${MES}-03` } })).estado).toBe(401);
  });

  it('un mes: cada día con su estado, los recuentos y la navegación', async () => {
    const r = await llamar(rutas.mes.GET, { token: yo.token, ruta: `/api/v1/calendario?mes=${MES}` });
    expect(r.estado).toBe(200);
    expect(r.datos).toMatchObject({
      mes: MES,
      anterior: '2025-10',
      siguiente: '2025-12',
      diaSemanaInicial: 5,
      registrados: 2,
      sinRegistro: 28,
    });
    expect(r.datos).not.toHaveProperty('semanas');
    expect(r.datos.dias).toHaveLength(30);
    expect(r.datos.dias[0]).toMatchObject({ fecha: `${MES}-01`, estado: 'SIN_REGISTRO', usos: 0 });
    expect(r.datos.dias[2]).toMatchObject({ fecha: `${MES}-03`, estado: 'REGISTRADO', usos: 2 });
    expect(r.datos.dias[19]).toMatchObject({ fecha: `${MES}-20`, estado: 'REGISTRADO', usos: 1 });
  });

  it('sin mes, el de hoy; el que viene, todo FUTURO', async () => {
    const r = await llamar(rutas.mes.GET, { token: yo.token, ruta: '/api/v1/calendario' });
    expect(r.estado).toBe(200);
    expect(r.datos.hoy).toMatch(/^\d{4}-\d{2}-\d{2}$/);
    expect(r.datos.mes).toBe(r.datos.hoy.slice(0, 7));
    expect(r.datos.mesActual).toBe(r.datos.mes);
    expect(r.datos.dias.find((d: { fecha: string }) => d.fecha === r.datos.hoy)).toMatchObject({
      esHoy: true,
    });

    const futuro = await llamar(rutas.mes.GET, {
      token: yo.token,
      ruta: `/api/v1/calendario?mes=${r.datos.siguiente}`,
    });
    expect(futuro.datos.registrados).toBe(0);
    expect(futuro.datos.sinRegistro).toBe(0);
    expect(futuro.datos.dias.every((d: { estado: string }) => d.estado === 'FUTURO')).toBe(true);
  });

  it('otra cuenta no ve mis registros', async () => {
    const r = await llamar(rutas.mes.GET, { token: otra.token, ruta: `/api/v1/calendario?mes=${MES}` });
    expect(r.estado).toBe(200);
    expect(r.datos.registrados).toBe(0);
    expect(r.datos.sinRegistro).toBe(30);

    const dia = await llamar(rutas.dia.GET, { token: otra.token, params: { fecha: `${MES}-03` } });
    expect(dia.estado).toBe(200);
    expect(dia.datos.usos).toEqual([]);
  });

  it('un día: lo registrado con la forma de la tarjeta y los vecinos', async () => {
    const r = await llamar(rutas.dia.GET, { token: yo.token, params: { fecha: `${MES}-03` } });
    expect(r.estado).toBe(200);
    expect(r.datos).toMatchObject({
      fecha: `${MES}-03`,
      esHoy: false,
      pasado: true,
      anterior: `${MES}-02`,
      siguiente: `${MES}-04`,
    });
    expect(r.datos.usos).toHaveLength(2);
    const deDia = r.datos.usos.find((u: { momento: string }) => u.momento === 'DIA');
    expect(deDia).toMatchObject({
      perfumeId,
      nombre: `Calendario ${RONDA}`,
      marca: 'Casa Calendario',
      sprays: 3,
      estadoPerfume: 'LO_TENGO',
    });
    expect(deDia).toHaveProperty('id');
    expect(deDia).toHaveProperty('contexto');
    expect(deDia).toHaveProperty('idoneidadPct');
    expect(deDia).toHaveProperty('estacionEfectiva');

    const fin = await llamar(rutas.dia.GET, { token: yo.token, params: { fecha: '2025-12-31' } });
    expect(fin.datos).toMatchObject({ anterior: '2025-12-30', siguiente: '2026-01-01', usos: [] });
  });

  it('hoy y mañana: esHoy y pasado', async () => {
    const mes = await llamar(rutas.mes.GET, { token: yo.token, ruta: '/api/v1/calendario' });
    const hoy = mes.datos.hoy as string;
    const r = await llamar(rutas.dia.GET, { token: yo.token, params: { fecha: hoy } });
    expect(r.datos).toMatchObject({ fecha: hoy, hoy, esHoy: true, pasado: true });
    const manana = await llamar(rutas.dia.GET, { token: yo.token, params: { fecha: r.datos.siguiente } });
    expect(manana.datos).toMatchObject({ esHoy: false, pasado: false });
  });

  it('hoy sale de X-Zona-Horaria', async () => {
    // Kiritimati (UTC+14) y Pago Pago (UTC-11) estan siempre en dias distintos.
    const hoyEn = async (zona: string) => {
      const peticion = new Request('http://localhost/api/v1/calendario/2025-11-03', {
        headers: { authorization: `Bearer ${yo.token}`, 'x-zona-horaria': zona },
      });
      const respuesta = await rutas.dia.GET(peticion, { params: Promise.resolve({ fecha: `${MES}-03` }) });
      expect(respuesta.status).toBe(200);
      return ((await respuesta.json()) as { hoy: string }).hoy;
    };
    const delante = await hoyEn('Pacific/Kiritimati');
    const detras = await hoyEn('Pacific/Pago_Pago');
    expect(delante > detras).toBe(true);
  });

  it('mes o fecha no válidos, 400', async () => {
    for (const mes of ['2025-13', '2025-1', 'noviembre', '2025-11-03']) {
      const r = await llamar(rutas.mes.GET, { token: yo.token, ruta: `/api/v1/calendario?mes=${mes}` });
      expect(r.estado, mes).toBe(400);
      expect(r.datos.error.codigo).toBe('DATOS_NO_VALIDOS');
    }
    for (const fecha of ['2025-02-30', '2025-11-3', 'ayer', '2025-11']) {
      const r = await llamar(rutas.dia.GET, { token: yo.token, params: { fecha } });
      expect(r.estado, fecha).toBe(400);
    }
  });
});
