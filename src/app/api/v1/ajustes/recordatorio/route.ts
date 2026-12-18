/**
 * PATCH { activo?, hora?, cierre? } → 200 { ...recordatorio }
 *   Solo cambia lo que llega. La zona horaria se guarda con el ajuste: el
 *   cron no tiene peticion de la que sacarla.
 */
import { z } from 'zod';
import { conSesion, cuerpo, json } from '@/servicios/api-v1';
import { guardarAjuste } from '@/servicios/ajustes';
import { HORA_MAXIMA_RECORDATORIO, leerRecordatorio } from '@/servicios/recordatorio';

export const dynamic = 'force-dynamic';

const esquema = z
  .object({
    activo: z.boolean().optional(),
    hora: z
      .number()
      .int()
      .min(0)
      .max(HORA_MAXIMA_RECORDATORIO, `El aviso sale como tarde a las ${HORA_MAXIMA_RECORDATORIO}:00.`)
      .optional(),
    cierre: z.boolean().optional(),
  })
  .strict();

export const PATCH = conSesion(async ({ peticion, userId, zona }) => {
  const cambios = await cuerpo(peticion, esquema);
  const nuevo = { ...(await leerRecordatorio(userId)), ...cambios, zona };
  await guardarAjuste(userId, 'recordatorio', nuevo);
  return json(nuevo);
});
