/**
 * El freno de intentos fallidos: entrar, registrarse y borrar la cuenta.
 * Contra PostgreSQL; se salta solo sin `DATABASE_URL`.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { eq, like } from 'drizzle-orm';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const R = crypto.randomUUID().slice(0, 8);
const CLAVE = 'una-clave-larga-de-prueba';
// IPs de documentacion (RFC 5737) con la ronda, para no chocar con otras corridas.
const ip = (n: number) => `192.0.2.${n}-${R}`;

async function pedir(
  manejador: (p: Request, c: { params: Promise<Record<string, string>> }) => Promise<Response>,
  cuerpo: unknown,
  cabeceras: Record<string, string> = {},
  token?: string,
) {
  const respuesta = await manejador(
    new Request('http://localhost/api/v1/x', {
      method: token ? 'DELETE' : 'POST',
      headers: {
        'content-type': 'application/json',
        ...(token ? { authorization: `Bearer ${token}` } : {}),
        ...cabeceras,
      },
      body: JSON.stringify(cuerpo),
    }),
    { params: Promise.resolve({}) },
  );
  const texto = await respuesta.text();
  return {
    estado: respuesta.status,
    reintentar: respuesta.headers.get('retry-after'),
    datos: texto ? JSON.parse(texto) : null,
  };
}

describe('ipDe', () => {
  it('prefiere x-real-ip, luego el primero de x-forwarded-for, si no null', async () => {
    const { ipDe } = await import('@/servicios/intentos');
    const de = (c: Record<string, string>) => ipDe((n) => c[n] ?? null);
    expect(de({ 'x-real-ip': '1.1.1.1', 'x-forwarded-for': '2.2.2.2' })).toBe('1.1.1.1');
    expect(de({ 'x-forwarded-for': ' 2.2.2.2 , 3.3.3.3' })).toBe('2.2.2.2');
    expect(de({})).toBeNull();
  });
});

cuando('Freno de intentos', () => {
  let userId = '';
  let email = '';
  let sesion: typeof import('@/app/api/v1/sesion/route');
  let registro: typeof import('@/app/api/v1/registro/route');
  let yo: typeof import('@/app/api/v1/yo/route');
  const codigoAntes = process.env.SCENTIFY_CODIGO_INVITACION;

  beforeAll(async () => {
    const { crearDb, schema } = await import('@/db');
    const { hashearPassword } = await import('@/servicios/auth');
    userId = await crearUsuarioDePruebas('intentos');
    const [fila] = await crearDb()
      .update(schema.usuario)
      .set({ passwordHash: await hashearPassword(CLAVE) })
      .where(eq(schema.usuario.id, userId))
      .returning({ email: schema.usuario.email });
    email = fila!.email;
    process.env.SCENTIFY_CODIGO_INVITACION = `codigo-${R}`;
    sesion = await import('@/app/api/v1/sesion/route');
    registro = await import('@/app/api/v1/registro/route');
    yo = await import('@/app/api/v1/yo/route');
  });

  afterAll(async () => {
    const { crearDb, schema } = await import('@/db');
    process.env.SCENTIFY_CODIGO_INVITACION = codigoAntes;
    await crearDb().delete(schema.intentoFallido).where(like(schema.intentoFallido.clave, `%${R}%`));
    await crearDb()
      .delete(schema.intentoFallido)
      .where(like(schema.intentoFallido.clave, `%${userId}%`));
    await borrarUsuarioDePruebas(userId);
  });

  async function fallosDe(clave: string) {
    const { crearDb, schema } = await import('@/db');
    return (
      await crearDb().select().from(schema.intentoFallido).where(eq(schema.intentoFallido.clave, clave))
    ).length;
  }

  it('al entrar bien se olvidan los fallos del correo', async () => {
    for (let i = 0; i < 3; i++) {
      const r = await pedir(sesion.POST, { email, password: 'mal' }, { 'x-real-ip': ip(1) });
      expect(r.estado).toBe(401);
    }
    expect(await fallosDe(`login:correo:${email}`)).toBe(3);
    expect(await fallosDe(`login:ip:${ip(1)}`)).toBe(3);
    const bien = await pedir(sesion.POST, { email: email.toUpperCase(), password: CLAVE }, { 'x-real-ip': ip(1) });
    expect(bien.estado).toBe(201);
    expect(await fallosDe(`login:correo:${email}`)).toBe(0);
    // Los de la IP se quedan: otra cuenta acertada no limpia lo que se probo.
    expect(await fallosDe(`login:ip:${ip(1)}`)).toBe(3);
  });

  it('tras 10 fallos de un correo, 429 aunque la contraseña sea buena', async () => {
    for (let i = 0; i < 10; i++) {
      // Cada vez desde una IP distinta: el limite es del correo.
      await pedir(sesion.POST, { email, password: `mal-${i}` }, { 'x-real-ip': ip(100 + i) });
    }
    const r = await pedir(sesion.POST, { email, password: CLAVE }, { 'x-real-ip': ip(2) });
    expect(r.estado).toBe(429);
    expect(r.datos.error.codigo).toBe('DEMASIADOS_INTENTOS');
    expect(Number(r.reintentar)).toBeGreaterThan(0);
    expect(Number(r.reintentar)).toBeLessThanOrEqual(15 * 60);
    expect(r.datos.error.reintentarEn).toBe(Number(r.reintentar));
    const { crearDb, schema } = await import('@/db');
    await crearDb()
      .delete(schema.intentoFallido)
      .where(eq(schema.intentoFallido.clave, `login:correo:${email}`));
  });

  it('tras 30 fallos desde una IP, 429 para cualquier correo', async () => {
    for (let i = 0; i < 30; i++) {
      await pedir(sesion.POST, { email: `nadie-${i}-${R}@ejemplo.com`, password: 'x' }, { 'x-real-ip': ip(3) });
    }
    const r = await pedir(sesion.POST, { email, password: CLAVE }, { 'x-forwarded-for': `${ip(3)}, 10.0.0.1` });
    expect(r.estado).toBe(429);
    // Desde otra IP, el mismo correo entra.
    expect((await pedir(sesion.POST, { email, password: CLAVE }, { 'x-real-ip': ip(4) })).estado).toBe(201);
  });

  it('el registro frena tras 10 codigos malos desde la misma IP', async () => {
    for (let i = 0; i < 10; i++) {
      const r = await pedir(
        registro.POST,
        { email: `nuevo-${i}-${R}@ejemplo.com`, password: 'una clave larga', codigo: `malo-${i}` },
        { 'x-real-ip': ip(5) },
      );
      expect(r.estado).toBe(403);
    }
    const r = await pedir(
      registro.POST,
      { email: `nuevo-bien-${R}@ejemplo.com`, password: 'una clave larga', codigo: `codigo-${R}` },
      { 'x-real-ip': ip(5) },
    );
    expect(r.estado).toBe(429);
    expect(r.reintentar).not.toBeNull();
  });

  it('borrar la cuenta frena tras 5 contraseñas malas', async () => {
    const { crearToken } = await import('@/servicios/tokens');
    const { datosDeUsuario } = await import('@/servicios/auth');
    const { token } = await crearToken(userId, 'Pruebas');
    for (let i = 0; i < 5; i++) {
      const r = await pedir(yo.DELETE, { password: `mal-${i}` }, {}, token);
      expect(r.estado).toBe(403);
    }
    const r = await pedir(yo.DELETE, { password: CLAVE }, {}, token);
    expect(r.estado).toBe(429);
    expect(await datosDeUsuario(userId)).not.toBeNull();
  });

  it('el cron borra los fallos de hace mas de un dia', async () => {
    const { anotarFallo, limpiarIntentosViejos, LIMITES } = await import('@/servicios/intentos');
    const clave = `viejo:${R}`;
    await anotarFallo([[clave, LIMITES.cuenta]], new Date(Date.now() - 2 * 86_400_000));
    await anotarFallo([[clave, LIMITES.cuenta]]);
    expect(await limpiarIntentosViejos()).toBeGreaterThanOrEqual(1);
    expect(await fallosDe(clave)).toBe(1);
  });
});
