/**
 * Entrar o registrarse con Google (OpenID Connect, flujo de codigo con PKCE).
 *
 * El mismo camino sirve para la web y para la app:
 *
 *   1. `/api/auth/google` guarda en una cookie firmada el `state`, el `nonce`
 *      y el verificador de PKCE, y manda a Google.
 *   2. Google vuelve a `/api/auth/google/callback` con un codigo, que el
 *      servidor cambia por el `id_token` hablando directamente con Google.
 *   3. En la web se abre la cookie de sesion. La app (que lo hizo en el
 *      navegador del sistema) recibe por `scentify://google` un codigo de dos
 *      minutos y lo cambia por su token en `POST /api/v1/sesion/google`. Ese
 *      codigo no vale sin el secreto que genero la app al empezar (`reto`): si
 *      otra app se queda con la vuelta de una entrada que empezo la nuestra, no
 *      puede usarlo. Lo que NO evita es que esa otra app empiece ella la
 *      entrada con su propio `reto` y registre `scentify://`: eso solo se
 *      cierra volviendo por un enlace https verificado (App Links).
 *
 * Sin `GOOGLE_CLIENT_ID` y `GOOGLE_CLIENT_SECRET` no hay boton y todo lo demas
 * funciona igual.
 */
import 'server-only';
import { createHash, randomBytes } from 'node:crypto';
import { and, eq, isNull } from 'drizzle-orm';
import { crearDb, enUnaTransaccion, schema } from '@/db';
import { crearCuenta, SIN_CLAVE } from './auth';
import { baseDeEnlaces } from './recuperar-clave';
import { abrirSello, sellar } from './sellos';

const URL_AUTORIZAR = 'https://accounts.google.com/o/oauth2/v2/auth';
const URL_TOKEN = 'https://oauth2.googleapis.com/token';
const EMISORES = ['https://accounts.google.com', 'accounts.google.com'];

export const COOKIE_GOOGLE = 'scentify_google';
export const DURACION_IDA_MS = 10 * 60_000;
const DURACION_CODIGO_APP_MS = 2 * 60_000;

/** El SHA-256 en base64url: 43 caracteres. */
const ES_RETO = /^[A-Za-z0-9_-]{43}$/;
const aleatorio = () => randomBytes(32).toString('base64url');
const resumen = (texto: string) => createHash('sha256').update(texto).digest('base64url');

function credenciales(): { id: string; secreto: string } | null {
  const id = process.env.GOOGLE_CLIENT_ID?.trim();
  const secreto = process.env.GOOGLE_CLIENT_SECRET?.trim();
  return id && secreto ? { id, secreto } : null;
}

/** ¿Se enseña el boton? En produccion hace falta ademas `SCENTIFY_URL`. */
export function googleDisponible(): boolean {
  if (!credenciales()) return false;
  return process.env.NODE_ENV !== 'production' || Boolean(process.env.SCENTIFY_URL?.trim());
}

const urlDeVuelta = (origen: string) => `${baseDeEnlaces(origen)}/api/auth/google/callback`;

/** Lo que se recuerda mientras la persona esta en Google. */
export interface Ida {
  estado: string;
  nonce: string;
  verificador: string;
  siguiente?: string;
  /** Solo si empezo en la app. */
  reto?: string;
}

export function esReto(valor: string | null): valor is string {
  return valor !== null && ES_RETO.test(valor);
}

/** La direccion de Google a la que mandar y la cookie que hay que dejar. */
export function empezarConGoogle(
  origen: string,
  { siguiente, reto }: { siguiente?: string; reto?: string } = {},
): { url: string; cookie: string } {
  const c = credenciales();
  if (!c) throw new Error('Faltan GOOGLE_CLIENT_ID y GOOGLE_CLIENT_SECRET.');
  const ida: Ida = {
    estado: aleatorio(),
    nonce: aleatorio(),
    verificador: aleatorio(),
    siguiente,
    reto,
  };
  const url = new URL(URL_AUTORIZAR);
  url.search = new URLSearchParams({
    client_id: c.id,
    redirect_uri: urlDeVuelta(origen),
    response_type: 'code',
    scope: 'openid email',
    state: ida.estado,
    nonce: ida.nonce,
    code_challenge: resumen(ida.verificador),
    code_challenge_method: 'S256',
    prompt: 'select_account',
  }).toString();
  return { url: url.toString(), cookie: sellar('google-ida', ida, DURACION_IDA_MS) };
}

export const leerIda = (cookie: string | undefined) => abrirSello<Ida>('google-ida', cookie);

export interface IdentidadGoogle {
  sub: string;
  email: string;
  /**
   * Google responde de que el correo es suyo hoy: es de Gmail o de un dominio
   * de Workspace. En los demas (una cuenta de Google abierta con un correo de
   * otro proveedor) solo lo comprobo al crearla, y el buzon puede haber
   * cambiado de manos.
   */
  autoritativo: boolean;
}

/** Cambia el codigo por la identidad. Null si Google no la confirma. */
export async function identidadDeGoogle(
  codigo: string,
  ida: Ida,
  origen: string,
): Promise<IdentidadGoogle | null> {
  const c = credenciales();
  if (!c) return null;
  const respuesta = await fetch(URL_TOKEN, {
    method: 'POST',
    headers: { 'content-type': 'application/x-www-form-urlencoded' },
    body: new URLSearchParams({
      code: codigo,
      client_id: c.id,
      client_secret: c.secreto,
      redirect_uri: urlDeVuelta(origen),
      grant_type: 'authorization_code',
      code_verifier: ida.verificador,
    }),
    signal: AbortSignal.timeout(10_000),
    cache: 'no-store',
  });
  if (!respuesta.ok) {
    console.error('[google] El cambio del código ha fallado:', respuesta.status, await respuesta.text());
    return null;
  }
  const { id_token: idToken } = (await respuesta.json()) as { id_token?: string };
  return idToken ? leerIdToken(idToken, c.id, ida.nonce) : null;
}

/**
 * El contenido del `id_token`, comprobado. La firma no se mira porque no pasa
 * por el navegador: llega de Google por TLS en la respuesta de arriba (OpenID
 * Connect Core, 3.1.3.7, punto 6). No usar con uno que mande un cliente.
 */
function leerIdToken(idToken: string, clientId: string, nonce: string): IdentidadGoogle | null {
  let c: Record<string, unknown>;
  try {
    c = JSON.parse(Buffer.from(idToken.split('.')[1] ?? '', 'base64url').toString());
  } catch {
    return null;
  }
  const valido =
    EMISORES.includes(String(c.iss)) &&
    c.aud === clientId &&
    c.nonce === nonce &&
    Number(c.exp) * 1000 > Date.now() &&
    typeof c.sub === 'string' &&
    c.sub !== '' &&
    typeof c.email === 'string' &&
    c.email_verified === true;
  if (!valido) return null;
  const email = (c.email as string).trim().toLowerCase();
  return {
    sub: c.sub as string,
    email,
    autoritativo: email.endsWith('@gmail.com') || (typeof c.hd === 'string' && c.hd !== ''),
  };
}

export type ResultadoGoogle =
  | { ok: true; userId: string; contrasenaAnulada: boolean }
  /** Hay cuenta con ese correo y no se puede dar por hecho que sea suya. */
  | { ok: false; motivo: 'CORREO_OCUPADO' };

/**
 * La cuenta de esa identidad: la que ya la tiene, la que hay con ese correo
 * (y se vincula) o una nueva.
 *
 * Al vincular hay una trampa. Los correos no se comprueban al registrarse:
 * cualquiera puede crear una cuenta con el tuyo y su contraseña, y esperar a
 * que tu entres con Google para leer lo que apuntes. Por eso, si el correo de
 * esa cuenta no estaba comprobado, se le quita la contraseña y se cierran sus
 * sesiones. Si era tuya de verdad, no pierdes nada: entras con Google, y con
 * «He olvidado la contraseña» pones otra.
 */
export async function cuentaDeGoogle(quien: IdentidadGoogle): Promise<ResultadoGoogle> {
  const nueva = { ok: true as const, contrasenaAnulada: false };
  const suya = await buscarPorSub(quien.sub);
  if (suya) return { ...nueva, userId: suya };

  const ahora = new Date();
  const creada = await crearCuenta({
    email: quien.email,
    passwordHash: SIN_CLAVE,
    googleSub: quien.sub,
    correoVerificadoEn: ahora,
  });
  if (creada) return { ...nueva, userId: creada };

  // No se ha creado: o el correo ya tiene cuenta, o dos peticiones a la vez.
  const recien = await buscarPorSub(quien.sub);
  if (recien) return { ...nueva, userId: recien };

  const db = crearDb();
  const [cuenta] = await db
    .select()
    .from(schema.usuario)
    .where(eq(schema.usuario.email, quien.email))
    .limit(1);
  if (!cuenta || cuenta.googleSub || !quien.autoritativo) {
    return { ok: false, motivo: 'CORREO_OCUPADO' };
  }

  const fiable = cuenta.correoVerificadoEn !== null;
  const deEsta = and(eq(schema.usuario.id, cuenta.id), isNull(schema.usuario.googleSub));
  await enUnaTransaccion((tx) =>
    fiable
      ? [tx.update(schema.usuario).set({ googleSub: quien.sub }).where(deEsta)]
      : [
          tx
            .update(schema.usuario)
            .set({
              googleSub: quien.sub,
              correoVerificadoEn: ahora,
              passwordHash: SIN_CLAVE,
              sesionesDesde: new Date(),
            })
            .where(deEsta),
          tx.delete(schema.tokenApi).where(eq(schema.tokenApi.userId, cuenta.id)),
          tx.delete(schema.pushSuscripcion).where(eq(schema.pushSuscripcion.userId, cuenta.id)),
        ],
  );
  return {
    ok: true,
    userId: cuenta.id,
    contrasenaAnulada: !fiable && cuenta.passwordHash !== SIN_CLAVE,
  };
}

async function buscarPorSub(sub: string): Promise<string | null> {
  const [fila] = await crearDb()
    .select({ id: schema.usuario.id })
    .from(schema.usuario)
    .where(eq(schema.usuario.googleSub, sub))
    .limit(1);
  return fila?.id ?? null;
}

/* -------------------------------------------------------------------- app */

interface CodigoApp {
  userId: string;
  reto: string;
  contrasenaAnulada: boolean;
}

export const codigoParaLaApp = (datos: CodigoApp) =>
  sellar('google-app', datos, DURACION_CODIGO_APP_MS);

/** De quien es el codigo, si quien lo trae es la app que empezo. */
export function canjearCodigoDeApp(
  codigo: string,
  verificador: string,
): Omit<CodigoApp, 'reto'> | null {
  const datos = abrirSello<CodigoApp>('google-app', codigo);
  if (!datos || resumen(verificador) !== datos.reto) return null;
  return { userId: datos.userId, contrasenaAnulada: datos.contrasenaAnulada };
}
