/**
 * «Compartir → Scentify» (`/compartir`, Web Share Target), convertido en el
 * destino del alta.
 *
 * Lo que se comparte es la respuesta del agente de IA al prompt de la ficha:
 * en el movil, en vez de copiarla y volver a la app, se comparte desde la app
 * del agente. De todo el texto solo viaja el JSON, compacto, y el formulario
 * lo lee al abrirse igual que si se hubiera pegado.
 *
 * La respuesta al prompt de varios no cabe en una URL: va a «Varios a la vez»
 * por `sessionStorage` (ver `app/compartir/route.ts`).
 */
import 'server-only';
import { esRespuestaDeVarios, jsonDeRespuesta } from '@/dominio/ficha-por-prompt';

/** Tope del JSON que viaja en la redireccion; una ficha normal ronda 1 kB. */
const MAXIMO_EN_URL = 6000;

export interface Compartido {
  title?: string;
  text?: string;
  url?: string;
}

/** A donde ir con lo compartido: el alta con la respuesta, o el alta sin nada. */
export function destinoDeCompartido({ title, text }: Compartido): string {
  // Segun la app, el texto llega en `text` o, a veces, en el titulo.
  const json = jsonDeRespuesta(text ?? '') ?? jsonDeRespuesta(title ?? '');
  if (!json || json.length > MAXIMO_EN_URL) return '/coleccion/nuevo?compartido=no-reconocido';
  return `/coleccion/nuevo?${new URLSearchParams({ respuesta: json })}`;
}

/** El JSON de una respuesta de varios perfumes, o null si es de uno o no es. */
export function respuestaDeVarios({ title, text }: Compartido): string | null {
  const json = jsonDeRespuesta(text ?? '') ?? jsonDeRespuesta(title ?? '');
  return json && esRespuestaDeVarios(json) ? json : null;
}
