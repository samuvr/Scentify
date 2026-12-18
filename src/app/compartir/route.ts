/**
 * Destino de «Compartir → Scentify» (Web Share Target).
 *
 * Lo que se comparte es la respuesta del agente de IA al prompt de la ficha,
 * desde su app: ahorra copiarla, cambiar de aplicacion y pegarla. Ver
 * `servicios/compartido.ts`.
 *
 * Es POST con multipart, no GET: la respuesta entera puede pasar de lo que
 * cabe comodamente en una query.
 */
import { NextResponse } from 'next/server';
import { usuarioActual } from '@/servicios/auth';
import { jsonDeRespuesta } from '@/dominio/ficha-por-prompt';
import { destinoDeCompartido, respuestaDeVarios } from '@/servicios/compartido';
import { CLAVE_RESPUESTA_VARIOS } from '@/dominio/navegacion';

export const dynamic = 'force-dynamic';

async function manejar(peticion: Request): Promise<Response> {
  const origen = new URL(peticion.url);

  let title: string | undefined;
  let text: string | undefined;
  let url: string | undefined;

  if (peticion.method === 'POST') {
    const datos = await peticion.formData();
    const leer = (clave: string) => {
      const valor = datos.get(clave);
      return typeof valor === 'string' ? valor : undefined;
    };
    title = leer('title');
    text = leer('text');
    url = leer('url');
  } else {
    // Tras el login, lo compartido vuelve por GET.
    title = origen.searchParams.get('title') ?? undefined;
    text = origen.searchParams.get('text') ?? undefined;
    url = origen.searchParams.get('url') ?? undefined;
  }

  const a = (ruta: string) => NextResponse.redirect(new URL(ruta, origen), 303);

  const userId = await usuarioActual();
  if (!userId) {
    // Sin sesion no se pierde lo compartido: viaja solo el JSON, compacto,
    // por el login, y vuelve aqui por GET.
    const json = jsonDeRespuesta(text ?? '') ?? jsonDeRespuesta(title ?? '');
    const destino = json ? `/compartir?${new URLSearchParams({ text: json })}` : '/compartir';
    return a(`/login?siguiente=${encodeURIComponent(destino)}`);
  }

  const varios = respuestaDeVarios({ title, text });
  if (varios) return entregarVarios(varios);

  return a(destinoDeCompartido({ title, text, url }));
}

/**
 * Varios perfumes son demasiado para una URL: una pagina minima deja el JSON
 * en `sessionStorage` y salta a «Varios a la vez», que lo lee al abrirse.
 */
function entregarVarios(json: string): Response {
  // JSON.stringify dos veces: una cadena JS segura; `<` escapado para que
  // nada dentro cierre el <script>.
  const literal = JSON.stringify(json).replace(/</g, '\\u003c');
  const clave = JSON.stringify(CLAVE_RESPUESTA_VARIOS);
  const html = `<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width"><title>Scentify</title><script>try{sessionStorage.setItem(${clave},${literal})}catch(e){}location.replace('/coleccion/varios?compartido=1')</script>`;
  return new Response(html, {
    headers: { 'content-type': 'text/html; charset=utf-8', 'cache-control': 'no-store' },
  });
}

export async function POST(peticion: Request) {
  return manejar(peticion);
}

export async function GET(peticion: Request) {
  return manejar(peticion);
}
