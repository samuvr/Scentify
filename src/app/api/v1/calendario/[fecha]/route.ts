/**
 * GET /calendario/:fecha (YYYY-MM-DD)
 *   → { fecha, hoy, esHoy, pasado, anterior, siguiente, usos }  lo registrado
 * ese dia, con la misma forma que pinta `TarjetaUso` en `/mas/calendario/:fecha`.
 * Ver `servicios/pantalla-calendario.ts`.
 */
import { z } from 'zod';
import { esFechaIso } from '@/dominio/navegacion';
import { conSesion, json, validar } from '@/servicios/api-v1';
import { datosDelDia } from '@/servicios/pantalla-calendario';

export const dynamic = 'force-dynamic';

const esquema = z.object({
  fecha: z.string().refine(esFechaIso, 'La fecha va en AAAA-MM-DD.'),
});

export const GET = conSesion<{ fecha: string }>(async ({ params, userId, zona }) => {
  const { fecha } = validar(esquema, params);
  return json(await datosDelDia(userId, zona, fecha));
});
