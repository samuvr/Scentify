/**
 * Un deseo de la wishlist.
 *
 * PUT { ...deseo } → 200 { id, aviso? }
 * DELETE           → 204
 */
import { esquemaDeseo } from '@/dominio/esquemas';
import { conSesion, cuerpo, esquemaId, json, noEncontrado, sinContenido, validar } from '@/servicios/api-v1';
import { actualizarDeseo, avisoDeSolapamiento, borrarDeseo } from '@/servicios/wishlist';

export const dynamic = 'force-dynamic';

export const PUT = conSesion<{ id: string }>(async ({ peticion, params, userId }) => {
  const id = validar(esquemaId, params.id);
  const datos = await cuerpo(peticion, esquemaDeseo);
  if (!(await actualizarDeseo(userId, id, datos))) noEncontrado('Ese deseo no existe.');
  return json({ id, aviso: await avisoDeSolapamiento(userId, datos.notasFondo ?? []) });
});

export const DELETE = conSesion<{ id: string }>(async ({ params, userId }) => {
  if (!(await borrarDeseo(userId, validar(esquemaId, params.id)))) noEncontrado('Ese deseo no existe.');
  return sinContenido();
});
