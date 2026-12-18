/**
 * Wishlist.
 *
 * GET ?orden=prioridad|antiguedad → { deseos, conseguidos }
 *   Cada deseo con sus notas de fondo; los conseguidos ya estan en la coleccion.
 * POST { nombre, marca, prioridad, precioObjetivo?, notas?, notasFondo? }
 *   → 201 { id, aviso? }   aviso: si se parece a algo que ya tienes (10.2)
 */
import { esquemaDeseo } from '@/dominio/esquemas';
import { consulta, conSesion, cuerpo, json } from '@/servicios/api-v1';
import { listarWishlist } from '@/servicios/consultas';
import { avisoDeSolapamiento, crearDeseo, notasFondoDeDeseo } from '@/servicios/wishlist';

export const dynamic = 'force-dynamic';

export const GET = conSesion(async ({ peticion, userId }) => {
  const orden = consulta(peticion).orden === 'antiguedad' ? 'antiguedad' : 'prioridad';
  const todos = await listarWishlist(userId, orden);
  const deseos = todos.filter((d) => !d.convertidoAPerfumeId);
  const fondos = await Promise.all(deseos.map((d) => notasFondoDeDeseo(d.id)));
  return json({
    deseos: deseos.map((d, i) => ({ ...d, notasFondo: fondos[i] ?? [] })),
    conseguidos: todos.filter((d) => d.convertidoAPerfumeId),
  });
});

export const POST = conSesion(async ({ peticion, userId }) => {
  const datos = await cuerpo(peticion, esquemaDeseo);
  const id = await crearDeseo(userId, datos);
  const aviso = await avisoDeSolapamiento(userId, datos.notasFondo ?? []);
  return json({ id, aviso }, 201);
});
