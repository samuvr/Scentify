/**
 * Un deseo de la wishlist.
 *
 * PUT { ...deseo } → 200 { id, aviso, valoracion }
 * DELETE           → 204
 */
import { esquemaDeseo } from '@/dominio/esquemas';
import { conSesion, cuerpo, esquemaId, json, noEncontrado, sinContenido, validar } from '@/servicios/api-v1';
import { actualizarDeseo, borrarDeseo, loQueSeDiceDelDeseo } from '@/servicios/wishlist';
import { conErroresDeDeseo } from '../errores';

export const dynamic = 'force-dynamic';

export const PUT = conSesion<{ id: string }>(async ({ peticion, params, userId }) => {
  const id = validar(esquemaId, params.id);
  const datos = await cuerpo(peticion, esquemaDeseo);
  if (!(await conErroresDeDeseo(() => actualizarDeseo(userId, id, datos)))) {
    noEncontrado('Ese deseo no existe.');
  }
  return json({ id, ...(await loQueSeDiceDelDeseo(userId, id)) });
});

export const DELETE = conSesion<{ id: string }>(async ({ params, userId }) => {
  if (!(await borrarDeseo(userId, validar(esquemaId, params.id)))) noEncontrado('Ese deseo no existe.');
  return sinContenido();
});
