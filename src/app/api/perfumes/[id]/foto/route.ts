/**
 * La foto propia de un frasco (ver `perfume.foto`). Solo para su dueño.
 *
 * La direccion lleva `?v=` con la fecha de la ultima edicion, asi que la
 * respuesta se puede cachear sin miedo: una foto nueva cambia la direccion.
 * La app nativa tiene la suya, con token, en `/api/v1/perfumes/:id/foto`.
 */
import { usuarioActual } from '@/servicios/auth';
import { esUuid } from '@/dominio/navegacion';
import { fotoPropia } from '@/servicios/perfumes';

export async function GET(_peticion: Request, contexto: { params: Promise<{ id: string }> }) {
  const userId = await usuarioActual();
  if (!userId) return new Response('No autenticado', { status: 401 });

  const { id } = await contexto.params;
  if (!esUuid(id)) return new Response('No encontrado', { status: 404 });

  const foto = await fotoPropia(userId, id);
  if (!foto) return new Response('No encontrado', { status: 404 });

  return new Response(new Uint8Array(foto.bytes), {
    headers: {
      'Content-Type': foto.tipo,
      'Cache-Control': 'private, max-age=31536000, immutable',
      'X-Content-Type-Options': 'nosniff',
    },
  });
}
