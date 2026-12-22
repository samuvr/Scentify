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

describe('claveDeIp', () => {
  it('IPv4 tal cual; IPv6 por su /64; IPv4 mapeada como IPv4', async () => {
    const { claveDeIp } = await import('@/servicios/intentos');
    expect(claveDeIp('203.0.113.7')).toBe('203.0.113.7');
    expect(claveDeIp('2001:db8:85a3:0:0:8a2e:370:7334')).toBe('2001:db8:85a3:0::/64');
    expect(claveDeIp('2001:DB8:85a3::1')).toBe('2001:db8:85a3:0::/64');
    expect(claveDeIp('2001:db8::')).toBe('2001:db8:0:0::/64');
    expect(claveDeIp('fe80::1%eth0')).toBe('fe80:0:0:0::/64');
    expect(claveDeIp('::ffff:198.51.100.4')).toBe('198.51.100.4');
  });
});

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
    sesion = await import('@/app/api/v1/sesion/route');
    registro = await import('@/app/api/v1/registro/route');
    yo = await import('@/app/api/v1/yo/route');
  });

  afterAll(async () => {
    const { crearDb, schema } = await import('@/db');
    await crearDb().delete(schema.intentoFallido).where(like(schema.intentoFallido.clave, `%${R}%`));
    await crearDb()
      .delete(schema.intentoFallido)
      .where(like(schema.intentoFallido.clave, `%${userId}%`));
    await crearDb().delete(schema.intentoFallido).where(like(schema.intentoFallido.clave, `%${email}%`));
    await borrarUsuarioDePruebas(userId);
  });

  async function fallosDe(clave: string) {
    const { crearDb, schema } = await import('@/db');
    return (
      await crearDb().select().from(schema.intentoFallido).where(eq(schema.intentoFallido.clave, clave))
    ).length;
  }

  it('al entrar bien se olvidan los fallos del correo desde ese sitio', async () => {
    for (let i = 0; i < 3; i++) {
      const r = await pedir(sesion.POST, { email, password: 'mal' }, { 'x-real-ip': ip(1) });
      expect(r.estado).toBe(401);
    }
    expect(await fallosDe(`login:correo-ip:${email}:${ip(1)}`)).toBe(3);
    expect(await fallosDe(`login:ip:${ip(1)}`)).toBe(3);
    const bien = await pedir(sesion.POST, { email: email.toUpperCase(), password: CLAVE }, { 'x-real-ip': ip(1) });
    expect(bien.estado).toBe(201);
    expect(await fallosDe(`login:correo-ip:${email}:${ip(1)}`)).toBe(0);
    // Los de la IP se quedan (el acierto no cuenta): una cuenta acertada no
    // limpia lo que se probo con otras.
    expect(await fallosDe(`login:ip:${ip(1)}`)).toBe(3);
  });

  it('tras 10 fallos de un correo desde un sitio, 429 ahi; el dueño entra desde otro', async () => {
    for (let i = 0; i < 10; i++) {
      await pedir(sesion.POST, { email, password: `mal-${i}` }, { 'x-real-ip': ip(2) });
    }
    const r = await pedir(sesion.POST, { email, password: CLAVE }, { 'x-real-ip': ip(2) });
    expect(r.estado).toBe(429);
    expect(r.datos.error.codigo).toBe('DEMASIADOS_INTENTOS');
    expect(Number(r.reintentar)).toBeGreaterThan(0);
    expect(Number(r.reintentar)).toBeLessThanOrEqual(15 * 60);
    expect(r.datos.error.reintentarEn).toBe(Number(r.reintentar));
    // Un rechazo no alarga el castigo: no queda apuntado.
    expect(await fallosDe(`login:correo-ip:${email}:${ip(2)}`)).toBe(10);
    // Quien falla a proposito no deja fuera al dueño en su movil.
    expect((await pedir(sesion.POST, { email, password: CLAVE }, { 'x-real-ip': ip(6) })).estado).toBe(201);
  });

  it('muchas peticiones a la vez no se saltan el limite', async () => {
    const resultados = await Promise.all(
      Array.from({ length: 25 }, (_, i) =>
        pedir(sesion.POST, { email, password: `a-la-vez-${i}` }, { 'x-real-ip': ip(7) }),
      ),
    );
    const comprobadas = resultados.filter((r) => r.estado === 401).length;
    expect(comprobadas).toBeLessThanOrEqual(10);
    expect(resultados.every((r) => r.estado === 401 || r.estado === 429)).toBe(true);
    expect(await fallosDe(`login:correo-ip:${email}:${ip(7)}`)).toBe(comprobadas);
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

  it('el registro frena tras 10 intentos desde la misma IP, salgan bien o mal', async () => {
    const pedirRegistro = (correo: string) =>
      pedir(registro.POST, { email: correo, password: 'una clave larga' }, { 'x-real-ip': ip(5) });
    expect((await pedirRegistro(`nuevo-${R}@ejemplo.com`)).estado).toBe(201);
    for (let i = 0; i < 9; i++) expect((await pedirRegistro(email)).estado).toBe(409);
    const r = await pedirRegistro(`otro-nuevo-${R}@ejemplo.com`);
    expect(r.estado).toBe(429);
    expect(r.reintentar).not.toBeNull();
    const { crearDb, schema } = await import('@/db');
    const [creada] = await crearDb()
      .select({ id: schema.usuario.id })
      .from(schema.usuario)
      .where(eq(schema.usuario.email, `nuevo-${R}@ejemplo.com`));
    await borrarUsuarioDePruebas(creada?.id);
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

  it('borrar la cuenta olvida sus intentos de entrar', async () => {
    const { crearDb, schema } = await import('@/db');
    const { borrarCuenta } = await import('@/servicios/cuenta');
    const otro = await crearUsuarioDePruebas('intentos-borrar');
    const { hashearPassword } = await import('@/servicios/auth');
    const [fila] = await crearDb()
      .update(schema.usuario)
      .set({ passwordHash: await hashearPassword(CLAVE) })
      .where(eq(schema.usuario.id, otro))
      .returning({ email: schema.usuario.email });
    await pedir(sesion.POST, { email: fila!.email, password: 'mal' }, { 'x-real-ip': ip(8) });
    expect(await fallosDe(`login:correo-ip:${fila!.email}:${ip(8)}`)).toBe(1);
    expect(await borrarCuenta(otro, CLAVE)).toEqual({ resultado: 'borrada' });
    expect(await fallosDe(`login:correo-ip:${fila!.email}:${ip(8)}`)).toBe(0);
    expect(await fallosDe(`login:cuenta:${fila!.email}`)).toBe(0);
    expect(await fallosDe(`cuenta:${otro}`)).toBe(0);
  });

  it('una cuenta probada desde muchos sitios frena, salvo donde el dueño ya entro', async () => {
    // El dueño entra desde casa: ese sitio queda de confianza.
    expect((await pedir(sesion.POST, { email, password: CLAVE }, { 'x-real-ip': ip(9) })).estado).toBe(201);
    expect(await fallosDe(`login:confiable:${email}:${ip(9)}`)).toBe(1);
    // 50 fallos, cada 5 desde un sitio distinto (ninguno pasa su limite propio).
    for (let i = 0; i < 50; i++) {
      await pedir(sesion.POST, { email, password: `mal-${i}` }, { 'x-real-ip': ip(200 + Math.floor(i / 5)) });
    }
    const nuevo = await pedir(sesion.POST, { email, password: CLAVE }, { 'x-real-ip': ip(10) });
    expect(nuevo.estado).toBe(429);
    // Desde casa, el dueño sigue entrando.
    expect((await pedir(sesion.POST, { email, password: CLAVE }, { 'x-real-ip': ip(9) })).estado).toBe(201);
    const { olvidarFallos, claves } = await import('@/servicios/intentos');
    await olvidarFallos([claves.loginCuenta(email)]);
  });

  it('si algo revienta tras la reserva, no cuenta como fallo', async () => {
    const { conReserva, reservarIntento, LIMITES } = await import('@/servicios/intentos');
    const clave = `revienta:${R}`;
    const reserva = await reservarIntento([[clave, LIMITES.cuenta]]);
    if ('esperar' in reserva) throw new Error('no deberia esperar');
    await expect(
      conReserva(reserva, async () => {
        throw new Error('la base se ha caido');
      }),
    ).rejects.toThrow('la base se ha caido');
    expect(await fallosDe(clave)).toBe(0);
  });

  it('el cron borra los fallos de hace mas de un dia', async () => {
    const { reservarIntento, limpiarIntentosViejos, LIMITES } = await import('@/servicios/intentos');
    const clave = `viejo:${R}`;
    await reservarIntento([[clave, LIMITES.cuenta]], new Date(Date.now() - 2 * 86_400_000));
    await reservarIntento([[clave, LIMITES.cuenta]]);
    expect(await limpiarIntentosViejos()).toBeGreaterThanOrEqual(1);
    expect(await fallosDe(clave)).toBe(1);
  });
});
