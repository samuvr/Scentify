/**
 * API de la app nativa: sesion por token. Contra PostgreSQL; se salta sola
 * sin `DATABASE_URL`.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { llamar } from './api-v1';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);
const EMAIL = `api-${RONDA}@ejemplo.com`;
const CLAVE = 'clave-de-la-app-123';

cuando('API v1: sesión', () => {
  let sesion: typeof import('@/app/api/v1/sesion/route');
  let registro: typeof import('@/app/api/v1/registro/route');
  let yo: typeof import('@/app/api/v1/yo/route');
  let tutorial: typeof import('@/app/api/v1/yo/tutorial/route');
  let userId: string;

  beforeAll(async () => {
    sesion = await import('@/app/api/v1/sesion/route');
    registro = await import('@/app/api/v1/registro/route');
    yo = await import('@/app/api/v1/yo/route');
    tutorial = await import('@/app/api/v1/yo/tutorial/route');
  });

  afterAll(async () => {
    const { borrarUsuarioDePruebas } = await import('./usuario');
    if (userId) await borrarUsuarioDePruebas(userId);
  });

  it('registrarse devuelve un token que abre la sesión', async () => {
    const r = await llamar(registro.POST, {
      metodo: 'POST',
      cuerpo: { email: EMAIL, password: CLAVE, dispositivo: 'Test' },
    });
    expect(r.estado).toBe(201);
    expect(r.datos.token).toMatch(/^sct_/);
    expect(r.datos.usuario.email).toBe(EMAIL);
    userId = r.datos.usuario.id;
    const quien = await llamar(yo.GET, { token: r.datos.token });
    expect(quien).toEqual({ estado: 200, datos: {
        id: userId,
        email: EMAIL,
        tieneContrasena: true,
        conGoogle: false,
        tutorialVisto: false,
      },
    });
    expect((await llamar(tutorial.POST, { metodo: 'POST', token: r.datos.token })).estado).toBe(204);
    expect((await llamar(yo.GET, { token: r.datos.token })).datos.tutorialVisto).toBe(true);
  });

  it('el registro no pide código (y uno de una app vieja se ignora), y rechaza el correo repetido', async () => {
    const { borrarUsuarioDePruebas } = await import('./usuario');
    const vieja = await llamar(registro.POST, {
      metodo: 'POST',
      cuerpo: { email: `otro-${EMAIL}`, password: CLAVE, codigo: 'cualquiera' },
    });
    expect(vieja.estado).toBe(201);
    await borrarUsuarioDePruebas(vieja.datos.usuario.id);
    const repetido = await llamar(registro.POST, {
      metodo: 'POST',
      cuerpo: { email: EMAIL, password: CLAVE },
    });
    expect(repetido.estado).toBe(409);
  });

  it('iniciar sesión: con la clave buena, token; con la mala, 401', async () => {
    const mala = await llamar(sesion.POST, { metodo: 'POST', cuerpo: { email: EMAIL, password: 'x' } });
    expect(mala.estado).toBe(401);
    expect(mala.datos.error.codigo).toBe('CREDENCIALES_INCORRECTAS');
    const buena = await llamar(sesion.POST, {
      metodo: 'POST',
      cuerpo: { email: EMAIL.toUpperCase(), password: CLAVE },
    });
    expect(buena.estado).toBe(201);
    expect((await llamar(yo.GET, { token: buena.datos.token })).estado).toBe(200);
  });

  it('sin token, con uno inventado o con un cuerpo que no es JSON, errores claros', async () => {
    expect((await llamar(yo.GET)).estado).toBe(401);
    expect((await llamar(yo.GET, { token: 'sct_inventado' })).estado).toBe(401);
    const roto = await llamar(sesion.POST, { metodo: 'POST', cuerpo: '{no es json' });
    expect(roto.estado).toBe(400);
    expect(roto.datos.error.codigo).toBe('DATOS_NO_VALIDOS');
  });

  it('cerrar sesión revoca solo ese dispositivo; con todas=1, todos', async () => {
    const abrir = async () =>
      (await llamar(sesion.POST, { metodo: 'POST', cuerpo: { email: EMAIL, password: CLAVE } })).datos
        .token as string;
    const a = await abrir();
    const b = await abrir();
    expect((await llamar(sesion.DELETE, { metodo: 'DELETE', token: a })).estado).toBe(204);
    expect((await llamar(yo.GET, { token: a })).estado).toBe(401);
    expect((await llamar(yo.GET, { token: b })).estado).toBe(200);
    await llamar(sesion.DELETE, { metodo: 'DELETE', token: b, ruta: '/api/v1/sesion?todas=1' });
    expect((await llamar(yo.GET, { token: b })).estado).toBe(401);
  });

  it('en la base solo está el resumen del token, no el token', async () => {
    const { token } = (
      await llamar(sesion.POST, { metodo: 'POST', cuerpo: { email: EMAIL, password: CLAVE } })
    ).datos;
    const { crearDb, schema } = await import('@/db');
    const { eq } = await import('drizzle-orm');
    const filas = await crearDb().select().from(schema.tokenApi).where(eq(schema.tokenApi.userId, userId));
    expect(filas.length).toBeGreaterThan(0);
    expect(filas.some((f) => f.hash === token || f.hash.includes(token.slice(4)))).toBe(false);
  });
});
