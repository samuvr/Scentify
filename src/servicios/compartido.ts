/**
 * «Compartir → Scentify» (`/compartir`, Web Share Target), convertido en el
 * destino del alta.
 *
 * Lo que se comparte es la respuesta del agente de IA al prompt de la ficha:
 * en el movil, en vez de copiarla y volver a la app, se comparte desde la app
 * del agente. De todo el texto solo viaja el JSON, compacto, y el formulario
 * lo lee al abrirse igual que si se hubiera pegado.
 */
import 'server-only';
import { jsonDeRespuesta } from '@/dominio/ficha-por-prompt';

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
