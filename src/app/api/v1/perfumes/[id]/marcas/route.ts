/**
 * Propuestas de recategorizacion de un perfume (seccion 10.3).
 *
 * POST { eje, valor, accion } → 204
 *   accion «añadir» o «quitar» aplica la propuesta; «rechazar» la aparta una
 *   temporada. eje: contexto | momento | estacion.
 */
import { z } from 'zod';
import { conSesion, cuerpo, ErrorApi, esquemaId, sinContenido, validar } from '@/servicios/api-v1';
import { ErrorValidacion } from '@/servicios/perfumes';
import { ajustarMarca, rechazarPropuesta } from '@/servicios/recategorizacion';
import { hoyIso } from '@/servicios/usos';

export const dynamic = 'force-dynamic';

const esquema = z.object({
  eje: z.enum(['contexto', 'momento', 'estacion']),
  valor: z.string().min(1).max(64),
  accion: z.enum(['añadir', 'quitar', 'rechazar']),
});

export const POST = conSesion<{ id: string }>(async ({ peticion, params, userId, zona }) => {
  const perfumeId = validar(esquemaId, params.id);
  const { eje, valor, accion } = await cuerpo(peticion, esquema);
  if (accion === 'rechazar') {
    await rechazarPropuesta(userId, perfumeId, eje, valor, hoyIso(zona));
    return sinContenido();
  }
  try {
    await ajustarMarca(userId, perfumeId, eje, valor, accion);
  } catch (error) {
    // El eje se quedaria vacio, o el perfume no es de la cuenta.
    if (error instanceof ErrorValidacion) throw new ErrorApi(422, 'DATOS_NO_VALIDOS', error.message);
    throw error;
  }
  return sinContenido();
});
