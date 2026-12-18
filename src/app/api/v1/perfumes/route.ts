/**
 * Perfumes de la coleccion.
 *
 * POST { ...perfume, deseoId? } → 201 { id, deseoConvertido }
 *   El mismo cuerpo que el alta de la web (`esquemaPerfume`). Si ya tengo un
 *   frasco de esa ficha, 409 DUPLICADO con su `perfumeId`; para darlo de alta
 *   igual, `confirmarDuplicado: true`.
 */
import { esquemaPerfume } from '@/dominio/esquemas';
import { conSesion, cuerpo, json } from '@/servicios/api-v1';
import { crearPerfume, type DatosPerfume } from '@/servicios/perfumes';
import { marcarConvertido } from '@/servicios/wishlist';

export const dynamic = 'force-dynamic';

export const POST = conSesion(async ({ peticion, userId }) => {
  const { deseoId, ...datos } = await cuerpo(peticion, esquemaPerfume);
  const id = await crearPerfume(userId, datos as DatosPerfume);
  if (deseoId) await marcarConvertido(userId, deseoId, id);
  return json({ id, deseoConvertido: Boolean(deseoId) }, 201);
});
