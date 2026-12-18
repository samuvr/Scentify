/**
 * Wishlist.
 *
 * POST { nombre, marca, prioridad, precioObjetivo?, notas?, notasFondo? }
 *   → 201 { id, aviso? }   aviso: si se parece a algo que ya tienes (10.2)
 */
import { esquemaDeseo } from '@/dominio/esquemas';
import { conSesion, cuerpo, json } from '@/servicios/api-v1';
import { avisoDeSolapamiento, crearDeseo } from '@/servicios/wishlist';

export const dynamic = 'force-dynamic';

export const POST = conSesion(async ({ peticion, userId }) => {
  const datos = await cuerpo(peticion, esquemaDeseo);
  const id = await crearDeseo(userId, datos);
  const aviso = await avisoDeSolapamiento(userId, datos.notasFondo ?? []);
  return json({ id, aviso }, 201);
});
