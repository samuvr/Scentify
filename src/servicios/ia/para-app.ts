/**
 * La IA del alta por `/api/v1`, para la app: mismos servicios, permisos y
 * topes que la web, con los errores y la sesion de la API.
 */
import 'server-only';
import { fotoDeFicha } from '@/dominio/foto';
import { ErrorApi, respuestaDeError } from '../api-v1';
import type { CandidatoDelCatalogo } from './catalogo';
import { ErrorIa, mensajeDeErrorIa, puedeUsarIa } from './config';

/** iOS corta a los 60 s sin recibir nada, y buscar una ficha puede tardar mas. */
const LATIDO_MS = 5_000;

async function comoErrorApi(error: unknown, userId: string): Promise<unknown> {
  if (!(error instanceof ErrorIa)) return error;
  const mensaje = await mensajeDeErrorIa(error, userId);
  if (error.codigo === 'SIN_PERMISO') return new ErrorApi(404, 'NO_ENCONTRADO', mensaje);
  if (error.codigo === 'TOPE') return new ErrorApi(429, 'TOPE_IA', mensaje);
  return new ErrorApi(error.estadoHttp, 'IA_NO_DISPONIBLE', mensaje);
}

/** Antes de leer el cuerpo: a quien no puede usarla no se le cuenta que existe. */
export async function exigirPermisoIa(userId: string): Promise<void> {
  if (!(await puedeUsarIa(userId))) throw new ErrorApi(404, 'NO_ENCONTRADO', 'No encontrado.');
}

/**
 * Responde ya y va mandando espacios (que JSON ignora) hasta tener el
 * resultado. Como el 200 sale antes de saber como acaba, un fallo va en el
 * cuerpo con la forma de siempre, `{ error: { codigo, mensaje } }`.
 */
export function conLatido(
  userId: string,
  hacer: () => Promise<unknown>,
  cadaMs = LATIDO_MS,
): Response {
  const codificar = new TextEncoder();
  let latido: ReturnType<typeof setInterval> | undefined;
  const cuerpo = new ReadableStream<Uint8Array>({
    async start(control) {
      const mandar = (texto: string) => {
        try {
          control.enqueue(codificar.encode(texto));
        } catch {
          // La app ya no escucha: la llamada se acaba y se apunta igual.
        }
      };
      mandar(' ');
      latido = setInterval(() => mandar(' '), cadaMs);
      try {
        mandar(JSON.stringify(await hacer()));
      } catch (error) {
        mandar(await respuestaDeError(await comoErrorApi(error, userId)).text());
      } finally {
        clearInterval(latido);
        try {
          control.close();
        } catch {
          // Ya estaba cerrada.
        }
      }
    },
    cancel() {
      clearInterval(latido);
    },
  });
  return new Response(cuerpo, {
    headers: {
      // No `application/json`: se comprimiria por el camino, y los espacios
      // esperarian a que hubiera bastante que comprimir.
      'content-type': 'application/octet-stream',
      'cache-control': 'no-store, no-transform',
    },
  });
}

/** Con la foto de cada ficha ya resuelta, como en `GET /catalogo`. */
export const conFotoUrl = (candidatos: CandidatoDelCatalogo[]) =>
  candidatos.map((c) => ({ ...c, fotoUrl: fotoDeFicha(c, 'miniatura') }));
