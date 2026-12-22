/**
 * Entrar con Google, de la ida a la vuelta, con la respuesta de Google
 * simulada. Contra PostgreSQL; se salta sin `DATABASE_URL`.
 */
import { createHash, randomBytes } from 'node:crypto';
import { afterAll, beforeAll, beforeEach, describe, expect, it, vi } from 'vitest';
import { eq } from 'drizzle-orm';
import { llamar } from './api-v1';
import { borrarUsuarioDePruebas } from './usuario';

const galletas = new Map<string, string>();
vi.mock('next/headers', () => ({
  cookies: async () => ({
    get: (n: string) => (galletas.has(n) ? { name: n, value: galletas.get(n)! } : undefined),
    set: (n: string, v: string) => void galletas.set(n, v),
    delete: (n: string | { name: string }) => void galletas.delete(typeof n === 'string' ? n : n.name),
  }),
}));

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const R = randomBytes(4).toString('hex');
const CLIENTE = 'cliente-de-pruebas';

cuando('Entrar con Google', () => {
  let ida: typeof import('@/app/api/auth/google/route');
  let vuelta: typeof import('@/app/api/auth/google/callback/route');
  let auth: typeof import('@/servicios/auth');
  let db: import('@/db').Db;
  let schema: typeof import('@/db/schema');
  const creados = new Set<string>();

  beforeAll(async () => {
    vi.stubEnv('GOOGLE_CLIENT_ID', CLIENTE);
    vi.stubEnv('GOOGLE_CLIENT_SECRET', 'secreto');
    vi.stubEnv('SCENTIFY_URL', 'https://scentify.example');
    process.env.AUTH_SECRET ??= 'secreto-de-pruebas';
    ida = await import('@/app/api/auth/google/route');
    vuelta = await import('@/app/api/auth/google/callback/route');
    auth = await import('@/servicios/auth');
    schema = await import('@/db/schema');
    db = (await import('@/db')).crearDb();
  });
  beforeEach(() => galletas.clear());
  afterAll(async () => {
    vi.unstubAllEnvs();
    vi.unstubAllGlobals();
    for (const id of creados) await borrarUsuarioDePruebas(id);
  });

  const usuarioDe = async (email: string) => {
    const [u] = await db.select().from(schema.usuario).where(eq(schema.usuario.email, email));
    if (u) creados.add(u.id);
    return u;
  };

  /** Va a Google y vuelve con esa identidad. Devuelve a donde se acaba. */
  async function entrar(
    datos: Record<string, unknown>,
    { consulta = '', estado }: { consulta?: string; estado?: string } = {},
  ): Promise<string> {
    const salida = await ida.GET(new Request(`https://otro.example/api/auth/google${consulta}`));
    const google = new URL(salida.headers.get('location')!);
    const p = google.searchParams;
    expect(google.origin).toBe('https://accounts.google.com');
    // La vuelta sale de SCENTIFY_URL, no de la peticion.
    expect(p.get('redirect_uri')).toBe('https://scentify.example/api/auth/google/callback');
    vi.stubGlobal('fetch', async (_url: string, opciones: { body: URLSearchParams }) => {
      const verificador = opciones.body.get('code_verifier')!;
      expect(createHash('sha256').update(verificador).digest('base64url')).toBe(p.get('code_challenge'));
      const contenido = {
        iss: 'https://accounts.google.com',
        aud: CLIENTE,
        nonce: p.get('nonce'),
        exp: Math.floor(Date.now() / 1000) + 3600,
        email_verified: true,
        ...datos,
      };
      return Response.json({
        id_token: `x.${Buffer.from(JSON.stringify(contenido)).toString('base64url')}.x`,
      });
    });
    const r = await vuelta.GET(
      new Request(`https://scentify.example/api/auth/google/callback?code=c&state=${estado ?? p.get('state')}`),
    );
    return r.headers.get('location')!;
  }

  it('la primera vez crea la cuenta sembrada, sin contraseña, y va al tutorial', async () => {
    const email = `nueva-${R}@gmail.com`;
    expect(await entrar({ sub: `n-${R}`, email })).toBe('/bienvenida');
    const u = (await usuarioDe(email))!;
    expect(u).toMatchObject({ googleSub: `n-${R}`, passwordHash: '!' });
    expect(u.correoVerificadoEn).not.toBeNull();
    expect(await auth.usuarioActual()).toBe(u.id);
    const contextos = await db.select().from(schema.contexto).where(eq(schema.contexto.userId, u.id));
    expect(contextos).toHaveLength(6);
    // Ni con el centinela se entra por contraseña.
    expect(await auth.comprobarCredenciales(email, '!')).toBeNull();

    // Otra vez, con otro correo en Google: la misma cuenta.
    await auth.marcarTutorialVisto(u.id);
    const otra = await entrar({ sub: `n-${R}`, email: `cambiado-${R}@gmail.com` }, { consulta: '?siguiente=/evaluar' });
    expect(otra).toBe('/evaluar');
    expect(await auth.usuarioActual()).toBe(u.id);
    expect(await usuarioDe(`cambiado-${R}@gmail.com`)).toBeUndefined();
  });

  it('sin contraseña, borrar la cuenta se confirma con el correo', async () => {
    const email = `borrar-${R}@gmail.com`;
    await entrar({ sub: `b-${R}`, email });
    const u = (await usuarioDe(email))!;
    const { borrarCuenta } = await import('@/servicios/cuenta');
    expect((await borrarCuenta(u.id, '!')).resultado).toBe('contrasena-incorrecta');
    expect((await borrarCuenta(u.id, email.toUpperCase())).resultado).toBe('borrada');
  });

  it('si el correo no estaba comprobado, vincula y echa a quien tuviera la contraseña', async () => {
    const email = `ocupada-${R}@gmail.com`;
    const r = await auth.registrarUsuario(email, 'clave del intruso');
    if (!r.ok) throw new Error('No se pudo crear la cuenta.');
    const { crearToken, sesionDeToken } = await import('@/servicios/tokens');
    const { token } = await crearToken(r.userId, 'Intruso');
    const cookieDelIntruso = new Map(galletas);
    await new Promise((s) => setTimeout(s, 5));

    expect(await entrar({ sub: `o-${R}`, email })).toBe('/mas/cuenta?google=vinculada');
    expect((await usuarioDe(email))!.id).toBe(r.userId);
    expect(await auth.usuarioActual()).toBe(r.userId);
    expect(await auth.comprobarCredenciales(email, 'clave del intruso')).toBeNull();
    expect(await sesionDeToken(token)).toBeNull();
    galletas.clear();
    for (const [k, v] of cookieDelIntruso) galletas.set(k, v);
    expect(await auth.usuarioActual()).toBeNull();
  });

  it('si ya estaba comprobado, vincula y conserva la contraseña', async () => {
    const email = `mia-${R}@gmail.com`;
    const r = await auth.registrarUsuario(email, 'mi clave larga');
    if (!r.ok) throw new Error('No se pudo crear la cuenta.');
    await db.update(schema.usuario).set({ correoVerificadoEn: new Date() }).where(eq(schema.usuario.id, r.userId));
    expect(await entrar({ sub: `m-${R}`, email })).toBe('/bienvenida');
    expect((await usuarioDe(email))!.googleSub).toBe(`m-${R}`);
    expect(await auth.comprobarCredenciales(email, 'mi clave larga')).toBe(r.userId);
  });

  it('un correo de otro proveedor no se queda con una cuenta que ya existe', async () => {
    const email = `ajena-${R}@ejemplo.com`;
    await auth.registrarUsuario(email, 'mi clave larga');
    galletas.clear();
    expect(await entrar({ sub: `a-${R}`, email })).toBe('/login?google=correo');
    expect((await usuarioDe(email))!.googleSub).toBeNull();
    expect(await auth.usuarioActual()).toBeNull();
    // En un dominio de Workspace si responde Google.
    expect(await entrar({ sub: `a-${R}`, email, hd: 'ejemplo.com' })).toBe('/mas/cuenta?google=vinculada');
  });

  it.each([
    ['otro destinatario', { aud: 'otro' }],
    ['otro emisor', { iss: 'https://malo.example' }],
    ['otro nonce', { nonce: 'x' }],
    ['caducado', { exp: 1 }],
    ['correo sin verificar', { email_verified: false }],
  ])('no entra con un id_token no válido: %s', async (_que, cambio) => {
    const email = `mala-${R}@gmail.com`;
    expect(await entrar({ sub: `x-${R}`, email, ...cambio })).toBe('/login?google=error');
    expect(await usuarioDe(email)).toBeUndefined();
  });

  it('con otro state, o sin haber empezado aquí, no entra', async () => {
    const email = `csrf-${R}@gmail.com`;
    expect(await entrar({ sub: `c-${R}`, email }, { estado: 'otro' })).toBe('/login?google=error');
    galletas.clear();
    const r = await vuelta.GET(new Request('https://scentify.example/api/auth/google/callback?code=c&state='));
    expect(r.headers.get('location')).toBe('/login?google=error');
    expect(await usuarioDe(email)).toBeUndefined();
  });

  it('la app recibe un código que solo vale con su secreto', async () => {
    const { POST } = await import('@/app/api/v1/sesion/google/route');
    const verificador = randomBytes(32).toString('base64url');
    const reto = createHash('sha256').update(verificador).digest('base64url');
    const email = `app-${R}@gmail.com`;
    const fin = new URL(await entrar({ sub: `app-${R}`, email }, { consulta: `?reto=${reto}` }));
    await usuarioDe(email);
    expect(fin.protocol).toBe('scentify:');
    // En el navegador no queda sesion.
    expect(await auth.usuarioActual()).toBeNull();

    const codigo = fin.searchParams.get('codigo')!;
    const pedir = (cuerpo: object) => llamar(POST, { metodo: 'POST', cuerpo });
    expect((await pedir({ codigo, verificador: 'x'.repeat(43) })).estado).toBe(401);
    expect((await pedir({ codigo: `${codigo}x`, verificador })).estado).toBe(401);
    const bien = await pedir({ codigo, verificador, dispositivo: 'Test' });
    expect(bien.estado).toBe(201);
    expect(bien.datos.token).toMatch(/^sct_/);
    expect(bien.datos).toMatchObject({
      contrasenaAnulada: false,
      usuario: { email, tieneContrasena: false, conGoogle: true, tutorialVisto: false },
    });
  });

  it('un reto mal formado se rechaza, y sin configurar no hay botón', async () => {
    const r = await ida.GET(new Request('https://scentify.example/api/auth/google?reto=corto'));
    expect(r.headers.get('location')).toBe('scentify://google?error=error');
    const { googleDisponible } = await import('@/servicios/google');
    expect(googleDisponible()).toBe(true);
    vi.stubEnv('GOOGLE_CLIENT_SECRET', '');
    expect(googleDisponible()).toBe(false);
    vi.stubEnv('GOOGLE_CLIENT_SECRET', 'secreto');
  });
});
