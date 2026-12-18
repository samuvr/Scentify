/**
 * GET → la foto propia del frasco (imagen), o 404. La direccion que dan las
 * demas rutas lleva `?v=`, asi que se puede cachear para siempre.
 */
import { conSesion, esquemaId, noEncontrado, validar } from '@/servicios/api-v1';
import { fotoPropia } from '@/servicios/perfumes';

export const dynamic = 'force-dynamic';

export const GET = conSesion<{ id: string }>(async ({ params, userId }) => {
  const foto = await fotoPropia(userId, validar(esquemaId, params.id));
  if (!foto) noEncontrado('Este perfume no tiene foto propia.');
  return new Response(new Uint8Array(foto.bytes), {
    headers: {
      'Content-Type': foto.tipo,
      'Cache-Control': 'private, max-age=31536000, immutable',
      'X-Content-Type-Options': 'nosniff',
    },
  });
});
