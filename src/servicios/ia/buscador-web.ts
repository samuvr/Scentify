/**
 * Busqueda en Google a traves de Serper (serper.dev). Solo devuelve titulo,
 * enlace y fragmento; las paginas las abre Claude con su propia herramienta.
 */
import 'server-only';
import { z } from 'zod';
import { configIa, ErrorIa } from './config';

export interface ResultadoWeb {
  titulo: string;
  url: string;
  fragmento: string;
}

const respuesta = z.object({
  organic: z
    .array(
      z.object({
        title: z.string().catch(''),
        link: z.string().url(),
        snippet: z.string().catch(''),
      }).nullable().catch(null),
    )
    .catch([]),
  credits: z.number().int().positive().catch(1),
});

/** Un fallo puntual: se le dice al modelo y sigue. Los de clave o saldo cortan. */
export class BusquedaFallida extends Error {}

export async function buscarEnInternet(
  consulta: string,
  plazoMs: number,
): Promise<{ resultados: ResultadoWeb[]; creditos: number }> {
  let r: Response;
  try {
    r = await fetch('https://google.serper.dev/search', {
      method: 'POST',
      headers: {
        'X-API-KEY': configIa().claveSerper ?? '',
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({ q: consulta.slice(0, 300), gl: 'es', hl: 'es' }),
      signal: AbortSignal.timeout(Math.max(1, Math.floor(Math.min(plazoMs, 15_000)))),
      cache: 'no-store',
    });
  } catch {
    throw new BusquedaFallida('El buscador no responde.');
  }
  if (!r.ok) {
    const detalle = (await r.text().catch(() => '')).slice(0, 200);
    console.error('[ia] Serper', r.status, detalle);
    if (r.status === 401 || r.status === 403) {
      throw new ErrorIa('PROVEEDOR', 'Serper no acepta la clave: revisa SERPER_API_KEY.');
    }
    if (/credit/i.test(detalle)) {
      throw new ErrorIa('PROVEEDOR', 'Se han agotado las búsquedas de Serper. Hay que recargar el saldo.');
    }
    throw new BusquedaFallida(`El buscador ha fallado (${r.status}).`);
  }
  const analisis = respuesta.safeParse(await r.json().catch(() => null));
  if (!analisis.success) throw new BusquedaFallida('El buscador ha devuelto algo que no se entiende.');
  return {
    resultados: analisis.data.organic
      .filter((o) => o !== null)
      .slice(0, 10)
      .map((o) => ({ titulo: o.title, url: o.link, fragmento: o.snippet })),
    creditos: analisis.data.credits,
  };
}
