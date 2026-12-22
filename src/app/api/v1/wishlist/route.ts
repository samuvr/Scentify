/**
 * Wishlist.
 *
 * GET ?orden=prioridad|antiguedad → { deseos, conseguidos }
 *   Cada deseo con sus notas de fondo, su foto y su `valoracion` automatica
 *   (null si no tiene ficha); los conseguidos ya estan en la coleccion.
 * POST { fichaId | ficha, prioridad, precioObjetivo?, notas?, contextoIds? }
 *   → 201 { id, aviso, valoracion }
 *   El perfume se elige del catalogo (`GET /catalogo?q=`). Con `ficha` se crea
 *   de paso. aviso: si se parece a algo que ya tienes (10.2). 409 DUPLICADO
 *   con `deseoId` si ya estaba en la wishlist.
 */
import { esquemaDeseo } from '@/dominio/esquemas';
import { consulta, conSesion, cuerpo, json } from '@/servicios/api-v1';
import { crearDeseo, loQueSeDiceDelDeseo, pantallaWishlist } from '@/servicios/wishlist';
import { conErroresDeDeseo } from './errores';

export const dynamic = 'force-dynamic';

export const GET = conSesion(async ({ peticion, userId }) =>
  json(
    await pantallaWishlist(
      userId,
      consulta(peticion).orden === 'antiguedad' ? 'antiguedad' : 'prioridad',
    ),
  ),
);

export const POST = conSesion(async ({ peticion, userId }) => {
  const datos = await cuerpo(peticion, esquemaDeseo);
  const id = await conErroresDeDeseo(() => crearDeseo(userId, datos));
  return json({ id, ...(await loQueSeDiceDelDeseo(userId, id)) }, 201);
});
