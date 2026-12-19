/**
 * Cliente de /api/v1 (ver docs/api-v1.md en la raiz). Lleva en cada peticion
 * el token, la zona horaria del movil y la ubicacion aproximada, y convierte
 * los errores `{ error: { codigo, mensaje } }` en `ErrorApi`, cuyo mensaje ya
 * esta en español y se puede enseñar tal cual.
 */
import { getCalendars } from 'expo-localization';
import { leerToken } from '~/sesion/token';
import { cabeceraUbicacion } from '~/ubicacion/ubicacion';

export const URL_API = (process.env.EXPO_PUBLIC_API_URL ?? '').replace(/\/$/, '');

export type CodigoError =
  | 'NO_AUTENTICADO'
  | 'CREDENCIALES_INCORRECTAS'
  | 'REGISTRO_CERRADO'
  | 'CODIGO_INVITACION'
  | 'DATOS_NO_VALIDOS'
  | 'NO_ENCONTRADO'
  | 'DUPLICADO'
  | 'CONFLICTO'
  | 'PROHIBIDO'
  | 'DEMASIADOS_INTENTOS'
  | 'ENLACE_NO_VALIDO'
  | 'ENLACE_USADO'
  | 'ENLACE_CADUCADO'
  | 'ERROR_INTERNO'
  /** No se ha llegado al servidor. */
  | 'SIN_CONEXION';

export class ErrorApi extends Error {
  constructor(
    readonly estado: number,
    readonly codigo: CodigoError,
    mensaje: string,
    readonly extra: Record<string, unknown> = {},
  ) {
    super(mensaje);
  }
}

export const esSinConexion = (e: unknown) => e instanceof ErrorApi && e.codigo === 'SIN_CONEXION';

/** Se avisa al perder la sesion (401): la app vuelve a la entrada. */
let alPerderSesion: () => void = () => undefined;
export function cuandoSePierdaLaSesion(fn: () => void) {
  alPerderSesion = fn;
}

export function zonaDelMovil(): string {
  return getCalendars()[0]?.timeZone ?? 'Europe/Madrid';
}

type Metodo = 'GET' | 'POST' | 'PUT' | 'PATCH' | 'DELETE';

async function cabeceras(conCuerpo: boolean): Promise<Record<string, string>> {
  const token = await leerToken();
  const ubicacion = await cabeceraUbicacion();
  return {
    accept: 'application/json',
    'x-zona-horaria': zonaDelMovil(),
    ...(ubicacion ? { 'x-ubicacion': ubicacion } : {}),
    ...(token ? { authorization: `Bearer ${token}` } : {}),
    ...(conCuerpo ? { 'content-type': 'application/json' } : {}),
  };
}

/**
 * Lo que se espera a que conteste el servidor. En Android, OkHttp viene sin
 * limite: con una red que acepta la conexion pero no contesta, la peticion no
 * acabaria nunca (ni se encolaria).
 */
const ESPERA_MS = 15_000;

const sinConexion = () => new ErrorApi(0, 'SIN_CONEXION', 'Sin conexión. Se intentará de nuevo.');

/** La peticion en bruto (para descargas): lanza ErrorApi si no es 2xx. */
export async function pedirCrudo(
  metodo: Metodo,
  ruta: string,
  cuerpo?: unknown,
  esperaMs: number = ESPERA_MS,
): Promise<Response> {
  if (!URL_API) throw new ErrorApi(0, 'SIN_CONEXION', 'Falta EXPO_PUBLIC_API_URL.');
  let respuesta: Response;
  const control = new AbortController();
  const temporizador = setTimeout(() => control.abort(), esperaMs);
  try {
    respuesta = await fetch(`${URL_API}/api/v1${ruta}`, {
      method: metodo,
      headers: await cabeceras(cuerpo !== undefined),
      body: cuerpo === undefined ? undefined : JSON.stringify(cuerpo),
      signal: control.signal,
    });
  } catch {
    // Sin red o sin respuesta a tiempo. Reintentar es seguro: POST /usos
    // lleva su id y PATCH, PUT y DELETE son idempotentes.
    throw sinConexion();
  } finally {
    clearTimeout(temporizador);
  }
  if (respuesta.ok) return respuesta;

  let datos: { error?: { codigo?: CodigoError; mensaje?: string } & Record<string, unknown> } = {};
  try {
    datos = await respuesta.json();
  } catch {
    // Un 502 de Vercel, por ejemplo, no trae JSON.
  }
  const { codigo = 'ERROR_INTERNO', mensaje = 'Algo ha fallado. Inténtalo otra vez.', ...extra } =
    datos.error ?? {};
  if (respuesta.status === 401 && codigo === 'NO_AUTENTICADO') alPerderSesion();
  throw new ErrorApi(respuesta.status, codigo, mensaje, extra);
}

export async function api<T>(metodo: Metodo, ruta: string, cuerpo?: unknown, esperaMs?: number): Promise<T> {
  const respuesta = await pedirCrudo(metodo, ruta, cuerpo, esperaMs);
  if (respuesta.status === 204) return undefined as T;
  let texto: string;
  try {
    texto = await respuesta.text();
  } catch {
    throw sinConexion();
  }
  if (!texto) return undefined as T;
  try {
    return JSON.parse(texto) as T;
  } catch {
    // Un 200 con HTML: una wifi con portal cautivo, no el servidor.
    throw sinConexion();
  }
}

export const get = <T>(ruta: string) => api<T>('GET', ruta);

/** «?a=1&b=2», sin las claves vacias. */
export function consulta(parametros: Record<string, string | number | boolean | null | undefined>): string {
  const pares = Object.entries(parametros).filter(
    ([, v]) => v !== undefined && v !== null && v !== '' && v !== false,
  );
  if (pares.length === 0) return '';
  return `?${pares.map(([k, v]) => `${encodeURIComponent(k)}=${encodeURIComponent(String(v))}`).join('&')}`;
}

/** Una URL relativa del servidor (`/api/fichas/…/foto`) hecha absoluta. */
export function urlAbsoluta(url: string | null | undefined): string | null {
  if (!url) return null;
  return url.startsWith('/') ? `${URL_API}${url}` : url;
}
