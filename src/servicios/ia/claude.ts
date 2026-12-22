/**
 * El cliente de Claude y lo comun a sus dos usos: contar tokens y traducir sus
 * errores. Sin reintentos: cada uno se pagaria, y quien espera puede repetir.
 */
import 'server-only';
import Anthropic from '@anthropic-ai/sdk';
import type { TokensPeticion } from '@/dominio/coste-ia';
import { configIa, ErrorIa } from './config';

export function clienteClaude(): Anthropic {
  return new Anthropic({ apiKey: configIa().claveClaude, maxRetries: 0 });
}

export function tokensDe(uso: Anthropic.Usage): TokensPeticion {
  return {
    entrada: uso.input_tokens,
    cacheLectura: uso.cache_read_input_tokens ?? 0,
    cacheEscritura: uso.cache_creation_input_tokens ?? 0,
    salida: uso.output_tokens,
  };
}

/** El texto final. El modelo puede devolver antes bloques de razonamiento. */
export function textoDe(contenido: Anthropic.ContentBlock[]): string {
  return contenido.flatMap((b) => (b.type === 'text' ? [b.text] : [])).join('\n');
}

/** Por que se paro antes de terminar, en claro. */
export function errorDeParada(motivo: Anthropic.StopReason | null): ErrorIa {
  if (motivo === 'refusal') return new ErrorIa('RECHAZADA', 'La IA no ha querido responder a esto.');
  if (motivo === 'max_tokens' || motivo === 'model_context_window_exceeded') {
    return new ErrorIa('PROVEEDOR', 'La respuesta de la IA se ha cortado por larga. Prueba otra vez.');
  }
  return new ErrorIa('PROVEEDOR', 'La IA ha terminado sin respuesta. Prueba otra vez.');
}

/** Lo que se enseña y se guarda de un fallo. Nunca el error en crudo. */
export function comoErrorIa(error: unknown): ErrorIa {
  if (error instanceof ErrorIa) return error;
  if (error instanceof Anthropic.APIConnectionTimeoutError) {
    return new ErrorIa('TIEMPO', 'La IA ha tardado demasiado. Prueba otra vez.');
  }
  if (error instanceof Anthropic.AuthenticationError || error instanceof Anthropic.PermissionDeniedError) {
    return new ErrorIa('PROVEEDOR', 'Claude no acepta la clave: revisa ANTHROPIC_API_KEY.');
  }
  if (error instanceof Anthropic.RateLimitError) {
    return new ErrorIa('PROVEEDOR', 'Claude ha llegado a su límite de peticiones. Espera un minuto.');
  }
  if (error instanceof Anthropic.APIError) {
    console.error('[ia] Claude', error.status, error.message);
    return new ErrorIa('PROVEEDOR', `Claude ha fallado (${error.status ?? 'sin conexión'}). Prueba más tarde.`);
  }
  console.error('[ia]', error);
  return new ErrorIa('PROVEEDOR', 'No se ha podido completar. Prueba otra vez.');
}
