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
  | 'DATOS_NO_VALIDOS'
  | 'NO_ENCONTRADO'
  | 'DUPLICADO'
  | 'CONFLICTO'
  | 'PROHIBIDO'
  | 'DEMASIADOS_INTENTOS'
  | 'ENLACE_NO_VALIDO'
  | 'ENLACE_USADO'
  | 'ENLACE_CADUCADO'
  | 'TOPE_IA'
  | 'IA_NO_DISPONIBLE'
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

async function cabeceras(conCuerpo: boolean, token: string | null): Promise<Record<string, string>> {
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
 * Lo que se espera a que conteste el servidor, y luego a que llegue entera la
 * respuesta. En Android, OkHttp viene sin limite: con una red que acepta la
 * conexion pero se queda muda, la peticion no acabaria nunca (ni se
 * encolaria), y la cola se quedaria parada detras de ella.
 */
const ESPERA_MS = 15_000;

const sinConexion = () => new ErrorApi(0, 'SIN_CONEXION', 'Sin conexión: no se ha podido completar. Inténtalo cuando vuelva la red.');

interface Respuesta {
  estado: number;
  cabeceras: Headers;
  texto: string;
}

/** La respuesta tal cual (para descargas): lanza ErrorApi si no es 2xx. */
export async function pedirTexto(
  metodo: Metodo,
  ruta: string,
  cuerpo?: unknown,
  esperaMs: number = ESPERA_MS,
): Promise<Respuesta> {
  if (!URL_API) throw new ErrorApi(0, 'SIN_CONEXION', 'Falta EXPO_PUBLIC_API_URL.');
  const control = new AbortController();
  /** Un plazo para cada paso. Ademas de abortar, deja de esperar por su cuenta. */
  const conPlazo = async <T>(paso: Promise<T>): Promise<T> => {
    let temporizador: ReturnType<typeof setTimeout> | undefined;
    const limite = new Promise<never>((_, rechazar) => {
      temporizador = setTimeout(() => {
        rechazar(sinConexion());
        control.abort();
      }, esperaMs);
    });
    try {
      return await Promise.race([paso, limite]);
    } finally {
      clearTimeout(temporizador);
    }
  };

  let respuesta: Response;
  let token: string | null = null;
  try {
    token = await leerToken();
    const envio = {
      method: metodo,
      headers: await cabeceras(cuerpo !== undefined, token),
      body: cuerpo === undefined ? undefined : JSON.stringify(cuerpo),
      signal: control.signal,
    };
    respuesta = await conPlazo(fetch(`${URL_API}/api/v1${ruta}`, envio));
  } catch {
    // Sin red o sin respuesta a tiempo. Reintentar es seguro: POST /usos
    // lleva su id y PATCH, PUT y DELETE son idempotentes.
    throw sinConexion();
  }

  let texto = '';
  try {
    if (respuesta.status !== 204) texto = await conPlazo(respuesta.text());
  } catch {
    // De un error basta el estado: un 401 no es «sin conexion».
    if (respuesta.ok) throw sinConexion();
  }
  if (respuesta.ok) return { estado: respuesta.status, cabeceras: respuesta.headers, texto };

  let datos: { error?: { codigo?: CodigoError; mensaje?: string } & Record<string, unknown> } = {};
  try {
    datos = JSON.parse(texto);
  } catch {
    // Un 502 de Vercel, por ejemplo, no trae JSON.
  }
  const { codigo = 'ERROR_INTERNO', mensaje = 'Algo ha fallado. Inténtalo otra vez.', ...extra } =
    datos.error ?? {};
  if (respuesta.status === 401 && codigo === 'NO_AUTENTICADO') {
    // Una respuesta que llega tarde puede ser de la sesion anterior: si ya se
    // ha entrado otra vez, la de ahora no se toca.
    const actual = await leerToken().catch(() => token);
    if (actual === token) alPerderSesion();
  }
  throw new ErrorApi(respuesta.status, codigo, mensaje, extra);
}

/**
 * Cierra en el servidor una sesion que ya no es la de la app (se salio sin
 * red). True si ya no hay nada que cerrar; false si hay que volver a probar.
 */
export async function cerrarSesionDe(token: string, esperaMs = ESPERA_MS): Promise<boolean> {
  if (!URL_API) return false;
  const control = new AbortController();
  const temporizador = setTimeout(() => control.abort(), esperaMs);
  try {
    const { status } = await fetch(`${URL_API}/api/v1/sesion`, {
      method: 'DELETE',
      headers: { accept: 'application/json', authorization: `Bearer ${token}` },
      signal: control.signal,
    });
    return status === 204 || status === 401;
  } catch {
    return false;
  } finally {
    clearTimeout(temporizador);
  }
}

export async function api<T>(metodo: Metodo, ruta: string, cuerpo?: unknown, esperaMs?: number): Promise<T> {
  const { texto } = await pedirTexto(metodo, ruta, cuerpo, esperaMs);
  if (!texto) return undefined as T;
  try {
    return JSON.parse(texto) as T;
  } catch {
    // Un 200 con HTML: una wifi con portal cautivo, no el servidor.
    throw sinConexion();
  }
}

/**
 * Para lo que tarda minutos (la IA): el servidor contesta 200 enseguida, manda
 * espacios para que no se corte y al final el JSON, que puede ser un error.
 */
export async function apiLarga<T>(ruta: string, cuerpo: unknown, esperaMs: number): Promise<T> {
  const datos = await api<unknown>('POST', ruta, cuerpo, esperaMs);
  const error = (datos as { error?: { codigo?: CodigoError; mensaje?: string } } | undefined)?.error;
  // Sin cuerpo: el servidor se ha cortado a medias.
  if (!datos || error) {
    throw new ErrorApi(
      502,
      error?.codigo ?? 'ERROR_INTERNO',
      error?.mensaje ?? 'No se ha podido completar. Inténtalo otra vez.',
    );
  }
  return datos as T;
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
