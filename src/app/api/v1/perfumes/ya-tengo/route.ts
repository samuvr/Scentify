/**
 * Que perfumes de una lista ya estan en la coleccion, antes de guardar un lote.
 *
 * POST [ { nombre, marca, concentracion? } ] → 200 { perfumes: [{ id, estado } | null] }
 */
import { conSesion, cuerpo, json } from '@/servicios/api-v1';
import { esquemaConsultaLote, loQueYaTengo } from '@/servicios/lote';

export const dynamic = 'force-dynamic';

export const POST = conSesion(async ({ peticion, userId }) => {
  return json({ perfumes: await loQueYaTengo(userId, await cuerpo(peticion, esquemaConsultaLote)) });
});
