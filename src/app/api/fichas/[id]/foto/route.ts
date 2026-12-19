/**
 * La foto de una ficha del catalogo (ver `ficha.foto`). Publica, sin cookie
 * ni token: es la foto del perfume, no de nadie, y asi la web y la app la
 * piden igual. La direccion lleva `?v=` con la fecha de la foto, asi que se
 * cachea para siempre: una foto nueva cambia la direccion.
 */
import { esUuid } from '@/dominio/navegacion';
import { fotoDeFichaGuardada } from '@/servicios/admin';

export const dynamic = 'force-dynamic';

export async function GET(_peticion: Request, contexto: { params: Promise<{ id: string }> }) {
  const { id } = await contexto.params;
  if (!esUuid(id)) return new Response('No encontrado', { status: 404 });

  const foto = await fotoDeFichaGuardada(id);
  if (!foto) return new Response('No encontrado', { status: 404 });

  return new Response(new Uint8Array(foto.bytes), {
    headers: {
      'Content-Type': foto.tipo,
      'Cache-Control': 'public, max-age=31536000, immutable',
      'X-Content-Type-Options': 'nosniff',
      'Content-Security-Policy': "default-src 'none'",
    },
  });
}
