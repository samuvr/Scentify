/**
 * «He olvidado la contraseña» de punta a punta, contra PostgreSQL. Se salta
 * solo si no hay `DATABASE_URL`. Los correos no salen: se quedan en un buzon
 * de mentira (`fijarEmisorDeCorreo`) y de ahi se saca el enlace.
 */
import { afterAll, beforeAll, beforeEach, describe, expect, it, vi } from 'vitest';
import { llamar } from './api-v1';

// Fuera de una peticion no hay cookies: un almacen en memoria para ver que
// la sesion de la web se cierra al cambiar la contraseña.
const galletas = new Map<string, string>();
vi.mock('next/headers', () => ({
  cookies: async () => ({
    get: (nombre: string) =>
      galletas.has(nombre) ? { name: nombre, value: galletas.get(nombre)! } : undefined,
    set: (nombre: string, valor: string) => void galletas.set(nombre, valor),
    delete: (nombre: string) => void galletas.delete(nombre),
  }),
}));

// Para simular que la transaccion del cambio falla (la base se cae a medias).
const fallos = vi.hoisted(() => ({ transaccion: false }));
vi.mock('@/db', async (importOriginal) => {
  const original = await importOriginal<typeof import('@/db')>();
  return {
    ...original,
    enUnaTransaccion: async (construir: Parameters<typeof original.enUnaTransaccion>[0]) => {
      if (fallos.transaccion) throw new Error('la base se ha caído');
      return original.enUnaTransaccion(construir);
    },
  };
});

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const BASE = 'https://scentify.ejemplo';
const RAPIDO = { esperaMinimaMs: 0 };

/** Una IP distinta por prueba, para que los limites de una no pisen a otra. */
const ipNueva = () =>
  `10.${Math.floor(Math.random() * 250)}.${Math.floor(Math.random() * 250)}.${Math.floor(Math.random() * 250)}`;

cuando('recuperar la contraseña', () => {
  let recuperar: typeof import('@/servicios/recuperar-clave');
  let correo: typeof import('@/servicios/correo');
  let auth: typeof import('@/servicios/auth');
  let tokens: typeof import('@/servicios/tokens');
  let cuenta: typeof import('@/servicios/cuenta');
  let usuarios: typeof import('./usuario');
  let db: import('@/db').Db;
  let esquema: typeof import('@/db/schema');
  let orm: typeof import('drizzle-orm');
  const buzon: import('@/servicios/correo').Correo[] = [];
  const creados: string[] = [];

  async function cuentaNueva(): Promise<{ id: string; email: string }> {
    const id = await usuarios.crearUsuarioDePruebas('recuperar');
    creados.push(id);
    const [fila] = await db
      .select({ email: esquema.usuario.email })
      .from(esquema.usuario)
      .where(orm.eq(esquema.usuario.id, id));
    return { id, email: fila!.email };
  }

  /** El token del ultimo correo mandado a esa direccion. */
  function tokenDelCorreo(email: string): string {
    const recibido = buzon.filter((c) => c.para === email).at(-1);
    expect(recibido).toBeDefined();
    const enlace = recibido!.texto.match(/(https:\S+\/restablecer\?token=([A-Za-z0-9_-]+))/);
    expect(enlace?.[1]?.startsWith(`${BASE}/restablecer?token=`)).toBe(true);
    return enlace![2]!;
  }

  const enlacesDe = (userId: string) =>
    db.select().from(esquema.enlaceRestablecer).where(orm.eq(esquema.enlaceRestablecer.userId, userId));

  beforeAll(async () => {
    process.env.AUTH_SECRET ??= 'secreto-de-pruebas';
    recuperar = await import('@/servicios/recuperar-clave');
    correo = await import('@/servicios/correo');
    auth = await import('@/servicios/auth');
    tokens = await import('@/servicios/tokens');
    cuenta = await import('@/servicios/cuenta');
    usuarios = await import('./usuario');
    esquema = await import('@/db/schema');
    orm = await import('drizzle-orm');
    db = (await import('@/db')).crearDb();
    correo.fijarEmisorDeCorreo(async (c) => void buzon.push(c));
  });

  beforeEach(() => {
    buzon.length = 0;
  });

  afterAll(async () => {
    correo?.fijarEmisorDeCorreo(null);
    for (const id of creados) await usuarios.borrarUsuarioDePruebas(id);
  });

  it('un correo sin cuenta recibe la misma respuesta y no se manda nada', async () => {
    const r = await recuperar.pedirRestablecimiento(
      `nadie-${crypto.randomUUID()}@ejemplo.com`,
      ipNueva(),
      BASE,
      RAPIDO,
    );
    expect(r).toEqual({ ok: true });
    expect(buzon).toHaveLength(0);

    const { email } = await cuentaNueva();
    expect(await recuperar.pedirRestablecimiento(email, ipNueva(), BASE, RAPIDO)).toEqual({ ok: true });
    expect(buzon).toHaveLength(1);
  });

  it('con y sin cuenta tarda parecido (hay un tiempo mínimo de respuesta)', async () => {
    const { email } = await cuentaNueva();
    const medir = async (quien: string) => {
      const inicio = performance.now();
      await recuperar.pedirRestablecimiento(quien, ipNueva(), BASE, { esperaMinimaMs: 300 });
      return performance.now() - inicio;
    };
    const conCuenta = await medir(email);
    const sinCuenta = await medir(`nadie-${crypto.randomUUID()}@ejemplo.com`);
    expect(conCuenta).toBeGreaterThanOrEqual(295);
    expect(sinCuenta).toBeGreaterThanOrEqual(295);
    expect(Math.abs(conCuenta - sinCuenta)).toBeLessThan(250);
  });

  it('en la base solo queda el hash del token, que caduca a la hora', async () => {
    const { id, email } = await cuentaNueva();
    const antes = Date.now();
    await recuperar.pedirRestablecimiento(email.toUpperCase(), ipNueva(), BASE, RAPIDO);
    const token = tokenDelCorreo(email);
    expect(Buffer.from(token, 'base64url')).toHaveLength(32);
    const [enlace] = await enlacesDe(id);
    expect(enlace!.hash).not.toContain(token);
    expect(enlace!.hash).toMatch(/^[0-9a-f]{64}$/);
    const duracion = enlace!.caducaEn.getTime() - antes;
    expect(duracion).toBeGreaterThan(59 * 60_000);
    expect(duracion).toBeLessThanOrEqual(61 * 60_000);
  });

  it('flujo completo: nueva contraseña, la vieja no vale y se cierran todas las sesiones', async () => {
    const { id, email } = await cuentaNueva();
    const ip = ipNueva();
    // Una contraseña conocida, una sesion web abierta y un token de la app.
    await db
      .update(esquema.usuario)
      .set({ passwordHash: await auth.hashearPassword('la vieja 123') })
      .where(orm.eq(esquema.usuario.id, id));
    galletas.clear();
    expect((await auth.iniciarSesion(email, 'la vieja 123', ip)).ok).toBe(true);
    expect(await auth.usuarioActual()).toBe(id);
    const { token: tokenApp } = await tokens.crearToken(id, 'Test');
    expect(await tokens.sesionDeToken(tokenApp)).not.toBeNull();
    await new Promise((r) => setTimeout(r, 5));

    await recuperar.pedirRestablecimiento(email, ip, BASE, RAPIDO);
    const r = await recuperar.restablecerClave(tokenDelCorreo(email), 'la nueva 456', ip);
    expect(r).toEqual({ ok: true, userId: id });

    expect((await auth.entrar(email, 'la vieja 123', ip)).ok).toBe(false);
    expect((await auth.entrar(email, 'la nueva 456', ip)).ok).toBe(true);
    // La cookie de antes ya no vale…
    expect(await auth.usuarioActual()).toBeNull();
    // …ni el token de la app (ni la API lo acepta).
    expect(await tokens.sesionDeToken(tokenApp)).toBeNull();
    const yo = await import('@/app/api/v1/yo/route');
    expect((await llamar(yo.GET, { token: tokenApp })).estado).toBe(401);
    // Una sesion nueva si.
    galletas.clear();
    expect((await auth.iniciarSesion(email, 'la nueva 456', ip)).ok).toBe(true);
    expect(await auth.usuarioActual()).toBe(id);
  });

  it('el enlace sirve una sola vez', async () => {
    const { email } = await cuentaNueva();
    await recuperar.pedirRestablecimiento(email, ipNueva(), BASE, RAPIDO);
    const token = tokenDelCorreo(email);
    expect((await recuperar.restablecerClave(token, 'primera nueva')).ok).toBe(true);
    const otra = await recuperar.restablecerClave(token, 'segunda nueva');
    expect(otra).toMatchObject({ ok: false, motivo: 'USADO' });
    if (!otra.ok) expect(otra.mensaje).toMatch(/ya se ha usado/);
  });

  it('pedir otro enlace invalida el anterior', async () => {
    const { email } = await cuentaNueva();
    const ip = ipNueva();
    await recuperar.pedirRestablecimiento(email, ip, BASE, RAPIDO);
    const viejo = tokenDelCorreo(email);
    await recuperar.pedirRestablecimiento(email, ip, BASE, RAPIDO);
    const nuevo = tokenDelCorreo(email);
    expect(nuevo).not.toBe(viejo);
    expect(await recuperar.restablecerClave(viejo, 'una clave larga')).toMatchObject({ motivo: 'NO_VALIDO' });
    expect((await recuperar.restablecerClave(nuevo, 'una clave larga')).ok).toBe(true);
  });

  it('un enlace caducado no sirve, y el cron lo borra', async () => {
    const { id, email } = await cuentaNueva();
    await recuperar.pedirRestablecimiento(email, ipNueva(), BASE, RAPIDO);
    const token = tokenDelCorreo(email);
    const dentroDeDosHoras = new Date(Date.now() + 2 * 3_600_000);
    const r = await recuperar.restablecerClave(token, 'una clave larga', null, dentroDeDosHoras);
    expect(r).toMatchObject({ ok: false, motivo: 'CADUCADO' });
    if (!r.ok) expect(r.mensaje).toMatch(/caducado/);
    expect(await enlacesDe(id)).toHaveLength(1);
    await recuperar.limpiarEnlacesCaducados(dentroDeDosHoras);
    expect(await enlacesDe(id)).toHaveLength(0);
  });

  it('la contraseña nueva cumple la misma regla que en el registro', async () => {
    const { email } = await cuentaNueva();
    await recuperar.pedirRestablecimiento(email, ipNueva(), BASE, RAPIDO);
    const token = tokenDelCorreo(email);
    const corta = await recuperar.restablecerClave(token, 'corta');
    expect(corta).toMatchObject({ ok: false, motivo: 'CLAVE' });
    // El enlace no se ha gastado.
    expect((await recuperar.restablecerClave(token, 'ahora sí larga')).ok).toBe(true);
  });

  it('un token inventado no sirve', async () => {
    expect(await recuperar.restablecerClave('inventado', 'una clave larga')).toMatchObject({
      ok: false,
      motivo: 'NO_VALIDO',
    });
  });

  it('límite de intentos por correo y por IP, exista o no la cuenta', async () => {
    const { email } = await cuentaNueva();
    for (let i = 0; i < 3; i++) {
      expect(await recuperar.pedirRestablecimiento(email, ipNueva(), BASE, RAPIDO)).toEqual({ ok: true });
    }
    const cuarta = await recuperar.pedirRestablecimiento(email, ipNueva(), BASE, RAPIDO);
    expect(cuarta.ok).toBe(false);
    if (!cuarta.ok) expect(cuarta.esperar).toBeGreaterThan(0);
    expect(buzon).toHaveLength(3);

    const sinCuenta = `nadie-${crypto.randomUUID()}@ejemplo.com`;
    for (let i = 0; i < 3; i++) await recuperar.pedirRestablecimiento(sinCuenta, ipNueva(), BASE, RAPIDO);
    expect((await recuperar.pedirRestablecimiento(sinCuenta, ipNueva(), BASE, RAPIDO)).ok).toBe(false);

    const ip = ipNueva();
    for (let i = 0; i < 10; i++) {
      const r = await recuperar.pedirRestablecimiento(`ip-${i}-${crypto.randomUUID()}@ejemplo.com`, ip, BASE, RAPIDO);
      expect(r.ok).toBe(true);
    }
    expect((await recuperar.pedirRestablecimiento(`ip-x-${crypto.randomUUID()}@ejemplo.com`, ip, BASE, RAPIDO)).ok).toBe(
      false,
    );
  });

  it('probar tokens a ciegas desde una IP acaba en espera', async () => {
    const ip = ipNueva();
    for (let i = 0; i < 20; i++) {
      expect(await recuperar.restablecerClave(`inventado-${i}`, 'una clave larga', ip)).toMatchObject({
        motivo: 'NO_VALIDO',
      });
    }
    expect(await recuperar.restablecerClave('inventado-otro', 'una clave larga', ip)).toMatchObject({
      motivo: 'ESPERA',
    });
  });

  it('la base del enlace es solo el origen: nada de lo que venga tras el host en una cabecera llega al correo', async () => {
    const { email } = await cuentaNueva();
    const malicioso = `${BASE}/"><a href="https://malo.example/c?x=`;
    expect(await recuperar.pedirRestablecimiento(email, ipNueva(), malicioso, RAPIDO)).toEqual({ ok: true });
    const recibido = buzon.at(-1)!;
    expect(recibido.texto).not.toContain('malo.example');
    expect(recibido.html).not.toContain('malo.example');
    expect(recibido.html).toMatch(new RegExp(`<a href="${BASE}/restablecer\\?token=[A-Za-z0-9_-]+">`));
    tokenDelCorreo(email);

    expect(recuperar.baseDeEnlaces('https://scentify.ejemplo:8443/x?y#z')).toBe('https://scentify.ejemplo:8443');
    expect(() => recuperar.baseDeEnlaces('https://malo.example/c?x=://scentify.ejemplo')).not.toThrow();
    expect(recuperar.baseDeEnlaces('https://malo.example/c?x=://scentify.ejemplo')).toBe('https://malo.example');
    expect(() => recuperar.baseDeEnlaces('javascript:alert(1)')).toThrow();
    expect(() => recuperar.baseDeEnlaces('no es una url')).toThrow();
    expect(() => recuperar.baseDeEnlaces(null)).toThrow();
  });

  it('con SCENTIFY_URL manda ella; en producción sin ella no se manda el enlace', async () => {
    const { email } = await cuentaNueva();
    const error = vi.spyOn(console, 'error').mockImplementation(() => undefined);
    try {
      vi.stubEnv('SCENTIFY_URL', `${BASE}/`);
      expect(recuperar.baseDeEnlaces('https://malo.example')).toBe(BASE);
      await recuperar.pedirRestablecimiento(email, ipNueva(), 'https://malo.example', RAPIDO);
      tokenDelCorreo(email);

      buzon.length = 0;
      vi.stubEnv('SCENTIFY_URL', '');
      vi.stubEnv('NODE_ENV', 'production');
      expect(() => recuperar.baseDeEnlaces(BASE)).toThrow(/SCENTIFY_URL/);
      // La respuesta es la de siempre (no delata la cuenta), pero no sale nada.
      expect(await recuperar.pedirRestablecimiento(email, ipNueva(), 'https://malo.example', RAPIDO)).toEqual({
        ok: true,
      });
      expect(buzon).toHaveLength(0);
      expect(error).toHaveBeenCalled();
    } finally {
      vi.unstubAllEnvs();
      error.mockRestore();
    }
  });

  it('si el cambio falla a medias, la contraseña no cambia y el enlace sigue valiendo', async () => {
    const { id, email } = await cuentaNueva();
    await recuperar.pedirRestablecimiento(email, ipNueva(), BASE, RAPIDO);
    const token = tokenDelCorreo(email);
    const [antes] = await db
      .select({ hash: esquema.usuario.passwordHash })
      .from(esquema.usuario)
      .where(orm.eq(esquema.usuario.id, id));
    fallos.transaccion = true;
    try {
      await expect(recuperar.restablecerClave(token, 'una clave larga')).rejects.toThrow(/caído/);
    } finally {
      fallos.transaccion = false;
    }
    const [despues] = await db
      .select({ hash: esquema.usuario.passwordHash })
      .from(esquema.usuario)
      .where(orm.eq(esquema.usuario.id, id));
    expect(despues!.hash).toBe(antes!.hash);
    expect((await enlacesDe(id))[0]!.usadoEn).toBeNull();
    expect((await recuperar.restablecerClave(token, 'una clave larga')).ok).toBe(true);
  });

  it('el corte de las sesiones es de cuando se escribe, no de cuando empezó la petición', async () => {
    const { id, email } = await cuentaNueva();
    await recuperar.pedirRestablecimiento(email, ipNueva(), BASE, RAPIDO);
    const token = tokenDelCorreo(email);
    // Una peticion que empezo hace un rato (como si scrypt hubiera tardado).
    const empezo = new Date(Date.now() - 10_000);
    const justoAntes = Date.now();
    expect((await recuperar.restablecerClave(token, 'una clave larga', null, empezo)).ok).toBe(true);
    const [fila] = await db
      .select({ desde: esquema.usuario.sesionesDesde })
      .from(esquema.usuario)
      .where(orm.eq(esquema.usuario.id, id));
    expect(fila!.desde!.getTime()).toBeGreaterThanOrEqual(justoAntes);
  });

  it('al pasarse del límite, el mensaje dice cuánto esperar y que el último enlace sigue valiendo', async () => {
    const { email } = await cuentaNueva();
    for (let i = 0; i < 3; i++) await recuperar.pedirRestablecimiento(email, ipNueva(), BASE, RAPIDO);
    const cuarta = await recuperar.pedirRestablecimiento(email, ipNueva(), BASE, RAPIDO);
    expect(cuarta.ok).toBe(false);
    // El ultimo correo, aunque lo pidiera otro, vale mientras dura el bloqueo.
    expect((await recuperar.restablecerClave(tokenDelCorreo(email), 'una clave larga')).ok).toBe(true);
    const { mensajeEsperaRecuperar } = await import('@/dominio/esquemas');
    expect(mensajeEsperaRecuperar(3000)).toMatch(/último correo.*dentro de 50 minutos/);
    expect(mensajeEsperaRecuperar(30)).toMatch(/en un minuto/);
    expect(mensajeEsperaRecuperar(20 * 3600)).toMatch(/menos de una hora.*dentro de 20 horas/);
  });

  it('borrar la cuenta borra también sus enlaces', async () => {
    const { id, email } = await cuentaNueva();
    await recuperar.pedirRestablecimiento(email, ipNueva(), BASE, RAPIDO);
    expect(await enlacesDe(id)).toHaveLength(1);
    await cuenta.borrarTodoDe(id);
    expect(await enlacesDe(id)).toHaveLength(0);
  });

  it('sin emisor ni Resend configurado, fuera de producción solo se escribe en la consola', async () => {
    correo.fijarEmisorDeCorreo(null);
    const info = vi.spyOn(console, 'info').mockImplementation(() => undefined);
    const antes = { clave: process.env.RESEND_API_KEY, remitente: process.env.SCENTIFY_CORREO_REMITENTE };
    delete process.env.RESEND_API_KEY;
    delete process.env.SCENTIFY_CORREO_REMITENTE;
    try {
      await correo.enviarCorreo({ para: 'a@ejemplo.com', asunto: 'Prueba', texto: `${BASE}/restablecer?token=abc` });
      expect(info).toHaveBeenCalledWith(expect.stringContaining('/restablecer?token=abc'));
      vi.stubEnv('NODE_ENV', 'production');
      await expect(correo.enviarCorreo({ para: 'a@ejemplo.com', asunto: 'Prueba', texto: 'x' })).rejects.toThrow(
        /RESEND_API_KEY/,
      );
    } finally {
      vi.unstubAllEnvs();
      info.mockRestore();
      if (antes.clave !== undefined) process.env.RESEND_API_KEY = antes.clave;
      if (antes.remitente !== undefined) process.env.SCENTIFY_CORREO_REMITENTE = antes.remitente;
      correo.fijarEmisorDeCorreo(async (c) => void buzon.push(c));
    }
  });

  it('con Resend configurado, un POST a su API con la clave y el remitente', async () => {
    correo.fijarEmisorDeCorreo(null);
    vi.stubEnv('RESEND_API_KEY', 're_prueba');
    vi.stubEnv('SCENTIFY_CORREO_REMITENTE', 'Scentify <hola@ejemplo.com>');
    const pedido = vi.fn(async () => new Response('{"id":"1"}', { status: 200 }));
    vi.stubGlobal('fetch', pedido);
    try {
      await correo.enviarCorreo({ para: 'a@ejemplo.com', asunto: 'Asunto', texto: 'Texto', html: '<p>Texto</p>' });
      expect(pedido).toHaveBeenCalledTimes(1);
      const [url, opciones] = pedido.mock.calls[0] as unknown as [string, RequestInit];
      expect(url).toBe('https://api.resend.com/emails');
      expect((opciones.headers as Record<string, string>).authorization).toBe('Bearer re_prueba');
      expect(JSON.parse(String(opciones.body))).toMatchObject({
        from: 'Scentify <hola@ejemplo.com>',
        to: ['a@ejemplo.com'],
        subject: 'Asunto',
        text: 'Texto',
        html: '<p>Texto</p>',
      });
      pedido.mockResolvedValueOnce(new Response('mal', { status: 422 }));
      await expect(correo.enviarCorreo({ para: 'a@ejemplo.com', asunto: 'x', texto: 'x' })).rejects.toThrow(/422/);
    } finally {
      vi.unstubAllGlobals();
      vi.unstubAllEnvs();
      correo.fijarEmisorDeCorreo(async (c) => void buzon.push(c));
    }
  });

  describe('API v1', () => {
    let apiRecuperar: typeof import('@/app/api/v1/recuperar/route');
    let apiRestablecer: typeof import('@/app/api/v1/restablecer/route');

    beforeAll(async () => {
      apiRecuperar = await import('@/app/api/v1/recuperar/route');
      apiRestablecer = await import('@/app/api/v1/restablecer/route');
    });

    it('POST /recuperar: 202 haya o no cuenta, 400 con un correo mal escrito y 429 al pasarse', async () => {
      const { email } = await cuentaNueva();
      const pedir = (cuerpo: unknown) => llamar(apiRecuperar.POST, { metodo: 'POST', ruta: '/api/v1/recuperar', cuerpo });
      const con = await pedir({ email });
      const sin = await pedir({ email: `nadie-${crypto.randomUUID()}@ejemplo.com` });
      expect(con).toEqual(sin);
      expect(con.estado).toBe(202);
      expect(con.datos.mensaje).toMatch(/Si hay una cuenta con ese correo/);
      expect(buzon).toHaveLength(1);
      expect(buzon[0]!.texto).toContain('http://localhost/restablecer?token=');

      const malo = await pedir({ email: 'no-es-un-correo' });
      expect(malo.estado).toBe(400);
      expect(malo.datos.error.codigo).toBe('DATOS_NO_VALIDOS');

      await pedir({ email });
      await pedir({ email });
      const demasiados = await pedir({ email });
      expect(demasiados.estado).toBe(429);
      expect(demasiados.datos.error.codigo).toBe('DEMASIADOS_INTENTOS');
      expect(demasiados.datos.error.reintentarEn).toBeGreaterThan(0);
      expect(demasiados.datos.error.mensaje).toMatch(/último correo/);
    }, 20_000);

    it('POST /restablecer: 204, luego 410 ENLACE_USADO; caducado 410; inventado 400; corta 400', async () => {
      const { id, email } = await cuentaNueva();
      const restablecer = (cuerpo: unknown) =>
        llamar(apiRestablecer.POST, { metodo: 'POST', ruta: '/api/v1/restablecer', cuerpo });

      await recuperar.pedirRestablecimiento(email, ipNueva(), BASE, RAPIDO);
      const token = tokenDelCorreo(email);
      const corta = await restablecer({ token, password: 'corta' });
      expect(corta.estado).toBe(400);
      expect(corta.datos.error.codigo).toBe('DATOS_NO_VALIDOS');
      expect(await restablecer({ token, password: 'la de la app 789' })).toEqual({ estado: 204, datos: null });
      expect((await auth.entrar(email, 'la de la app 789', ipNueva())).ok).toBe(true);
      const otraVez = await restablecer({ token, password: 'la de la app 789' });
      expect(otraVez.estado).toBe(410);
      expect(otraVez.datos.error.codigo).toBe('ENLACE_USADO');

      await recuperar.pedirRestablecimiento(email, ipNueva(), BASE, RAPIDO);
      const caducado = tokenDelCorreo(email);
      await db
        .update(esquema.enlaceRestablecer)
        .set({ caducaEn: new Date(Date.now() - 1000) })
        .where(orm.eq(esquema.enlaceRestablecer.userId, id));
      const tarde = await restablecer({ token: caducado, password: 'una clave larga' });
      expect(tarde.estado).toBe(410);
      expect(tarde.datos.error.codigo).toBe('ENLACE_CADUCADO');

      const inventado = await restablecer({ token: 'inventado', password: 'una clave larga' });
      expect(inventado.estado).toBe(400);
      expect(inventado.datos.error.codigo).toBe('ENLACE_NO_VALIDO');
      // Mal copiado (vacio, solo espacios o larguisimo): tambien ENLACE_NO_VALIDO.
      for (const malo of ['', '   ', 'x'.repeat(250)]) {
        const r = await restablecer({ token: malo, password: 'una clave larga' });
        expect(r.estado).toBe(400);
        expect(r.datos.error.codigo).toBe('ENLACE_NO_VALIDO');
      }
      const sinToken = await restablecer({ password: 'una clave larga' });
      expect(sinToken.estado).toBe(400);
      expect(sinToken.datos.error.codigo).toBe('DATOS_NO_VALIDOS');
    });
  });
});
