/**
 * Lo comun a todas las rutas de `/api/v1`, la API de la app nativa.
 *
 * - La sesion es un token en `Authorization: Bearer` (`servicios/tokens.ts`),
 *   nunca la cookie de la web: la app no tiene cookies y, sin ellas, tampoco
 *   hay CSRF del que preocuparse.
 * - Lo que entra se valida con zod; lo que sale es JSON, sin cache.
 * - Los errores tienen siempre la misma forma, `{ error: { codigo, mensaje } }`,
 *   con el estado HTTP que toca, para que la app sepa que hacer sin leer textos.
 */
import 'server-only';
import { z } from 'zod';
import { ErrorDuplicado, ErrorValidacion } from './perfumes';
import { elegirZona } from '@/dominio/zona';
import { sesionDeToken, type SesionApi } from './tokens';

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
  /** La IA del alta: se ha llegado al limite de hoy, o no ha podido. */
  | 'TOPE_IA'
  | 'IA_NO_DISPONIBLE'
  | 'ERROR_INTERNO';

/** Un error que ya sabe con que estado y codigo responder. */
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

const CABECERAS = { 'cache-control': 'no-store' };

export function json(datos: unknown, estado = 200): Response {
  return Response.json(datos, { status: estado, headers: CABECERAS });
}

export function sinContenido(): Response {
  return new Response(null, { status: 204, headers: CABECERAS });
}

/** 429 con `Retry-After` y los mismos segundos en el cuerpo. */
export function demasiadosIntentos(
  segundos: number,
  mensaje = 'Demasiados intentos. Espera unos minutos.',
): never {
  throw new ErrorApi(429, 'DEMASIADOS_INTENTOS', mensaje, {
    reintentarEn: segundos,
  });
}

export function respuestaDeError(error: unknown): Response {
  if (error instanceof ErrorApi) {
    const respuesta = json(
      { error: { codigo: error.codigo, mensaje: error.message, ...error.extra } },
      error.estado,
    );
    if (error.codigo === 'DEMASIADOS_INTENTOS' && typeof error.extra.reintentarEn === 'number') {
      respuesta.headers.set('retry-after', String(error.extra.reintentarEn));
    }
    return respuesta;
  }
  if (error instanceof ErrorDuplicado) {
    return json(
      { error: { codigo: 'DUPLICADO', mensaje: error.message, perfumeId: error.perfumeId } },
      409,
    );
  }
  if (error instanceof ErrorValidacion) {
    return json({ error: { codigo: 'DATOS_NO_VALIDOS', mensaje: error.message } }, 422);
  }
  console.error('[api/v1]', error);
  return json({ error: { codigo: 'ERROR_INTERNO', mensaje: 'Algo ha fallado.' } }, 500);
}

/** El token de la cabecera, o null. */
function tokenDe(peticion: Request): string | null {
  const cabecera = peticion.headers.get('authorization') ?? '';
  const [tipo, token] = cabecera.split(' ');
  return tipo?.toLowerCase() === 'bearer' && token ? token.trim() : null;
}

/** Valida con zod; si no cuadra, 400 con el primer motivo. */
export function validar<T extends z.ZodTypeAny>(esquema: T, entrada: unknown): z.infer<T> {
  const analisis = esquema.safeParse(entrada);
  if (!analisis.success) {
    const problema = analisis.error.issues[0];
    throw new ErrorApi(400, 'DATOS_NO_VALIDOS', problema?.message ?? 'Datos no válidos.', {
      campo: problema?.path.join('.') || undefined,
    });
  }
  return analisis.data;
}

/** El cuerpo JSON validado. Un cuerpo que no es JSON es un 400, no un 500. */
export async function cuerpo<T extends z.ZodTypeAny>(peticion: Request, esquema: T): Promise<z.infer<T>> {
  let entrada: unknown;
  try {
    entrada = await peticion.json();
  } catch {
    throw new ErrorApi(400, 'DATOS_NO_VALIDOS', 'El cuerpo no es JSON.');
  }
  return validar(esquema, entrada);
}

/** Los parametros de la URL como objeto, para validarlos igual que un cuerpo. */
export function consulta(peticion: Request): Record<string, string> {
  return Object.fromEntries(new URL(peticion.url).searchParams);
}

export const esquemaId = z.string().uuid('Identificador no válido.');

export function noEncontrado(que = 'No existe.'): never {
  throw new ErrorApi(404, 'NO_ENCONTRADO', que);
}

type Params = Record<string, string>;

interface Contexto<P extends Params> {
  peticion: Request;
  params: P;
  /**
   * La zona horaria del movil, en `X-Zona-Horaria` (IANA, «Europe/Madrid»).
   * Decide que dia es «hoy». Sin ella, la que deduzca Vercel por la IP.
   */
  zona: string;
}

/** Una ruta publica (iniciar sesion, registrarse): solo el manejo de errores. */
export function publica<P extends Params = Params>(
  manejar: (c: Contexto<P>) => Promise<Response>,
) {
  return async (peticion: Request, { params }: { params: Promise<P> }): Promise<Response> => {
    try {
      const zona = elegirZona(
        peticion.headers.get('x-zona-horaria'),
        peticion.headers.get('x-vercel-ip-timezone'),
      );
      return await manejar({ peticion, params: await params, zona });
    } catch (error) {
      return respuestaDeError(error);
    }
  };
}

/** Una ruta con sesion: sin token valido, 401 antes de tocar nada. */
export function conSesion<P extends Params = Params>(
  manejar: (c: Contexto<P> & SesionApi) => Promise<Response>,
) {
  return publica<P>(async (contexto) => {
    const token = tokenDe(contexto.peticion);
    const sesion = token ? await sesionDeToken(token) : null;
    if (!sesion) throw new ErrorApi(401, 'NO_AUTENTICADO', 'Inicia sesión.');
    return manejar({ ...contexto, ...sesion });
  });
}
