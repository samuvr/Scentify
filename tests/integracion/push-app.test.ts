/**
 * Avisos de la app nativa: alta de tokens por la API, su vida atada a la
 * sesion, y el envio a Expo con un `fetch` falso. Contra PostgreSQL; se salta
 * sola sin `DATABASE_URL`.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { eq } from 'drizzle-orm';
import { llamar } from './api-v1';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const R = crypto.randomUUID().replace(/-/g, '').slice(0, 16);
const TOKEN = `ExponentPushToken[uno${R}]`;
const OTRO = `ExponentPushToken[dos${R}]`;

/** Un Expo de mentira: responde a cada mensaje con lo que diga `ticket`. */
function expoFalso(ticket: (to: string, i: number) => object, recibos: Record<string, object> = {}) {
  const llamadas: { url: string; cuerpo: any }[] = [];
  const pedir = (async (url: string, init: RequestInit) => {
    const cuerpo = JSON.parse(String(init.body));
    llamadas.push({ url, cuerpo });
    if (url.endsWith('/getReceipts')) {
      const data = Object.fromEntries(
        (cuerpo.ids as string[]).filter((id) => recibos[id]).map((id) => [id, recibos[id]]),
      );
      return Response.json({ data });
    }
    return Response.json({ data: (cuerpo as { to: string }[]).map((m, i) => ticket(m.to, i)) });
  }) as unknown as typeof fetch;
  return { pedir, llamadas };
}

/** Solo los tokens de sus moviles. */
async function tokensDe(userId: string) {
  const { movilesAppDe } = await import('@/servicios/push-app');
  return (await movilesAppDe(userId)).map((m) => m.token);
}

cuando('Avisos de la app nativa', () => {
  const yo = { id: '', token: '', sesion: '' };
  const otra = { id: '', token: '' };
  let ruta: typeof import('@/app/api/v1/push/route');

  beforeAll(async () => {
    const { crearToken, sesionDeToken } = await import('@/servicios/tokens');
    yo.id = await crearUsuarioDePruebas('push');
    yo.token = (await crearToken(yo.id, 'iPhone de pruebas')).token;
    yo.sesion = (await sesionDeToken(yo.token))!.tokenId;
    otra.id = await crearUsuarioDePruebas('push-otra');
    otra.token = (await crearToken(otra.id)).token;
    ruta = await import('@/app/api/v1/push/route');
  });

  afterAll(async () => {
    const { crearDb, schema } = await import('@/db');
    const db = crearDb();
    for (const t of [TOKEN, OTRO]) {
      await db.delete(schema.pushReciboPendiente).where(eq(schema.pushReciboPendiente.token, t));
    }
    await borrarUsuarioDePruebas(yo.id);
    await borrarUsuarioDePruebas(otra.id);
  });

  it('alta: valida el token y guarda la zona del móvil para el recordatorio', async () => {
    const { leerRecordatorio } = await import('@/servicios/recordatorio');

    const sin = await llamar(ruta.PUT, { metodo: 'PUT', cuerpo: { token: TOKEN, plataforma: 'ios' } });
    expect(sin.estado).toBe(401);
    const malo = await llamar(ruta.PUT, {
      metodo: 'PUT',
      token: yo.token,
      cuerpo: { token: 'no-es-de-expo', plataforma: 'ios' },
    });
    expect(malo.estado).toBe(400);
    const plataforma = await llamar(ruta.PUT, {
      metodo: 'PUT',
      token: yo.token,
      cuerpo: { token: TOKEN, plataforma: 'web' },
    });
    expect(plataforma.estado).toBe(400);

    const peticion = () => new Request('http://localhost/api/v1/push', {
      method: 'PUT',
      headers: {
        authorization: `Bearer ${yo.token}`,
        'content-type': 'application/json',
        'x-zona-horaria': 'America/Mexico_City',
      },
      body: JSON.stringify({ token: TOKEN, plataforma: 'ios' }),
    });
    const r = await ruta.PUT(peticion(), { params: Promise.resolve({}) });
    expect(r.status).toBe(204);
    expect(await tokensDe(yo.id)).toEqual([TOKEN]);
    expect((await leerRecordatorio(yo.id)).zona).toBe('America/Mexico_City');

    // Repetirlo (cada arranque de la app) no duplica nada.
    await ruta.PUT(peticion(), { params: Promise.resolve({}) });
    expect(await tokensDe(yo.id)).toEqual([TOKEN]);
  });

  it('el mismo móvil con otra cuenta: el token pasa a la nueva', async () => {
    await llamar(ruta.PUT, {
      metodo: 'PUT',
      token: otra.token,
      cuerpo: { token: TOKEN, plataforma: 'android' },
    });
    expect(await tokensDe(otra.id)).toEqual([TOKEN]);
    expect(await tokensDe(yo.id)).toEqual([]);

    // Y la baja solo vale para el dueño.
    const ajena = await llamar(ruta.DELETE, { metodo: 'DELETE', token: yo.token, cuerpo: { token: TOKEN } });
    expect(ajena.estado).toBe(204);
    expect(await tokensDe(otra.id)).toEqual([TOKEN]);
    await llamar(ruta.DELETE, { metodo: 'DELETE', token: otra.token, cuerpo: { token: TOKEN } });
    expect(await tokensDe(otra.id)).toEqual([]);
  });

  it('guarda el canal de Android; una versión que no lo dice vuelve al anterior', async () => {
    const { movilesAppDe } = await import('@/servicios/push-app');
    const alta = (extra: object) =>
      llamar(ruta.PUT, {
        metodo: 'PUT',
        token: yo.token,
        cuerpo: { token: TOKEN, plataforma: 'android', ...extra },
      });
    expect((await alta({ canal: 'recordatorio-2' })).estado).toBe(204);
    expect(await movilesAppDe(yo.id)).toEqual([{ token: TOKEN, canal: 'recordatorio-2' }]);
    expect((await alta({ canal: 'inventado' })).estado).toBe(400);
    expect((await alta({})).estado).toBe(204);
    expect(await movilesAppDe(yo.id)).toEqual([{ token: TOKEN, canal: null }]);
  });

  it('cerrar sesión en el móvil se lleva su token', async () => {
    const { guardarTokenApp } = await import('@/servicios/push-app');
    const { crearToken, sesionDeToken, revocarToken } = await import('@/servicios/tokens');
    const segunda = (await crearToken(yo.id, 'Android')).token;
    const sesion = (await sesionDeToken(segunda))!;
    await guardarTokenApp(sesion, OTRO, 'android');
    await guardarTokenApp({ userId: yo.id, tokenId: yo.sesion }, TOKEN, 'ios');
    expect((await tokensDe(yo.id)).sort()).toEqual([TOKEN, OTRO].sort());
    await revocarToken(sesion.tokenId);
    expect(await tokensDe(yo.id)).toEqual([TOKEN]);
  });

  it('una sesión caducada no recibe avisos aunque su token siga en la tabla', async () => {
    const { crearDb, schema } = await import('@/db');
    const { guardarTokenApp } = await import('@/servicios/push-app');
    const { crearToken, sesionDeToken } = await import('@/servicios/tokens');
    const vieja = (await sesionDeToken((await crearToken(yo.id, 'Viejo')).token))!;
    await guardarTokenApp(vieja, OTRO, 'android');
    await crearDb()
      .update(schema.tokenApi)
      .set({ caducaEn: new Date(Date.now() - 1000) })
      .where(eq(schema.tokenApi.id, vieja.tokenId));
    expect(await tokensDe(yo.id)).toEqual([TOKEN]);
    // La limpieza del cron se la lleva con la sesion.
    const { borrarTokensCaducados } = await import('@/servicios/tokens');
    await borrarTokensCaducados();
    const [fila] = await crearDb()
      .select()
      .from(schema.pushTokenApp)
      .where(eq(schema.pushTokenApp.token, OTRO));
    expect(fila).toBeUndefined();
  });

  it('envío: los ok quedan pendientes de recibo; los muertos se borran al momento', async () => {
    const { crearDb, schema } = await import('@/db');
    const { enviarAExpo, guardarTokenApp } = await import('@/servicios/push-app');
    const { mensajeExpo } = await import('@/dominio/aviso-app');
    const { decidirAviso } = await import('@/dominio/aviso-diario');
    await guardarTokenApp({ userId: yo.id, tokenId: yo.sesion }, OTRO, 'android');
    const aviso = decidirAviso({ hoy: '2026-12-18', usosDeHoy: [], ayer: null, habitual: null, preguntarCierre: true })!;

    const expo = expoFalso((to) =>
      to === OTRO
        ? { status: 'error', message: 'x', details: { error: 'DeviceNotRegistered' } }
        : { status: 'ok', id: `ticket-${R}` },
    );
    const r = await enviarAExpo([mensajeExpo({ token: TOKEN, canal: null }, aviso), mensajeExpo({ token: OTRO, canal: null }, aviso)], expo.pedir);
    expect(r).toEqual({ enviados: 1, olvidados: 1, errores: [] });
    expect(expo.llamadas[0]!.url).toBe('https://exp.host/--/api/v2/push/send');
    expect(await tokensDe(yo.id)).toEqual([TOKEN]);
    const [pendiente] = await crearDb()
      .select()
      .from(schema.pushReciboPendiente)
      .where(eq(schema.pushReciboPendiente.ticketId, `ticket-${R}`));
    expect(pendiente?.token).toBe(TOKEN);

    // Si Expo falla entero, se anota y no rompe nada.
    const caido = (async () => new Response('caído', { status: 503 })) as unknown as typeof fetch;
    const r2 = await enviarAExpo([mensajeExpo({ token: TOKEN, canal: null }, aviso)], caido);
    expect(r2.enviados).toBe(0);
    expect(r2.errores[0]).toMatch(/Expo 503/);
  });

  it('recibos: el que dice DeviceNotRegistered borra el token; se esperan 15 minutos', async () => {
    const { crearDb, schema } = await import('@/db');
    const { comprobarRecibos } = await import('@/servicios/push-app');
    const expo = expoFalso(() => ({}), {
      [`ticket-${R}`]: { status: 'error', details: { error: 'DeviceNotRegistered' } },
    });

    // Recien enviado: aun no se pregunta.
    const pronto = await comprobarRecibos(new Date(), expo.pedir);
    expect(expo.llamadas.some((l) => l.cuerpo.ids?.includes(`ticket-${R}`))).toBe(false);
    expect(pronto.olvidados).toBe(0);

    const luego = new Date(Date.now() + 20 * 60 * 1000);
    const r = await comprobarRecibos(luego, expo.pedir);
    expect(r.olvidados).toBeGreaterThanOrEqual(1);
    expect(await tokensDe(yo.id)).toEqual([]);
    const quedan = await crearDb()
      .select()
      .from(schema.pushReciboPendiente)
      .where(eq(schema.pushReciboPendiente.ticketId, `ticket-${R}`));
    expect(quedan).toEqual([]);
  });

  it('sin claves VAPID y sin app no se anota el día como avisado', async () => {
    const { crearDb, schema } = await import('@/db');
    const { and } = await import('drizzle-orm');
    const { guardarAjuste } = await import('@/servicios/ajustes');
    const { enviarRecordatoriosPendientes } = await import('@/servicios/recordatorio');
    // La otra cuenta no tiene la app: solo podria avisarsele en el navegador.
    await guardarAjuste(otra.id, 'recordatorio', { activo: true, hora: 0, zona: 'Europe/Madrid' });
    const vapid = [process.env.VAPID_PUBLIC_KEY, process.env.VAPID_PRIVATE_KEY];
    delete process.env.VAPID_PUBLIC_KEY;
    delete process.env.VAPID_PRIVATE_KEY;
    try {
      const expo = expoFalso((_to, i) => ({ status: 'ok', id: `nada-${R}-${i}` }));
      await enviarRecordatoriosPendientes(new Date('2031-03-04T12:00:00Z'), expo.pedir);
      const anotado = await crearDb()
        .select()
        .from(schema.recordatorioEnviado)
        .where(
          and(
            eq(schema.recordatorioEnviado.userId, otra.id),
            eq(schema.recordatorioEnviado.fecha, '2031-03-04'),
          ),
        );
      expect(anotado).toEqual([]);
    } finally {
      if (vapid[0]) process.env.VAPID_PUBLIC_KEY = vapid[0];
      if (vapid[1]) process.env.VAPID_PRIVATE_KEY = vapid[1];
      await guardarAjuste(otra.id, 'recordatorio', { activo: false, hora: 21 });
    }
  });

  it('el recordatorio llega a la app aunque no haya claves VAPID', async () => {
    const { guardarAjuste } = await import('@/servicios/ajustes');
    const { guardarTokenApp } = await import('@/servicios/push-app');
    const { enviarRecordatoriosPendientes } = await import('@/servicios/recordatorio');
    await guardarTokenApp({ userId: yo.id, tokenId: yo.sesion }, TOKEN, 'ios');
    await guardarAjuste(yo.id, 'recordatorio', { activo: true, hora: 0, zona: 'Europe/Madrid' });

    const vapid = [process.env.VAPID_PUBLIC_KEY, process.env.VAPID_PRIVATE_KEY];
    delete process.env.VAPID_PUBLIC_KEY;
    delete process.env.VAPID_PRIVATE_KEY;
    try {
      const expo = expoFalso((_to, i) => ({ status: 'ok', id: `rec-${R}-${i}` }));
      // Un dia en que nadie ha registrado nada a mediodia: toca avisar.
      const r = await enviarRecordatoriosPendientes(new Date('2031-03-03T12:00:00Z'), expo.pedir);
      const mios = expo.llamadas
        .flatMap((l) => (Array.isArray(l.cuerpo) ? l.cuerpo : []))
        .filter((m: { to: string }) => m.to === TOKEN);
      expect(mios).toHaveLength(1);
      expect(mios[0]).toMatchObject({ title: '¿Qué te has puesto hoy?', categoryId: 'registrar' });
      expect(r.enviadosApp).toBeGreaterThanOrEqual(1);
      expect(r.omitidos.some((o) => o.includes('VAPID'))).toBe(true);
    } finally {
      if (vapid[0]) process.env.VAPID_PUBLIC_KEY = vapid[0];
      if (vapid[1]) process.env.VAPID_PRIVATE_KEY = vapid[1];
      await guardarAjuste(yo.id, 'recordatorio', { activo: false, hora: 21 });
    }
  });
});
