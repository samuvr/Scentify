/**
 * GET → los ajustes de la cuenta: umbrales de estacion, ubicacion (modo y la
 * resuelta para esta peticion), contextos con sus ajustes y recordatorio.
 */
import { conSesion, json } from '@/servicios/api-v1';
import { leerConfiguracion } from '@/servicios/ajustes';
import { listarContextos } from '@/servicios/consultas';
import { HORA_MAXIMA_RECORDATORIO, leerRecordatorio } from '@/servicios/recordatorio';

export const dynamic = 'force-dynamic';

export const GET = conSesion(async ({ userId }) => {
  const [configuracion, contextos, recordatorio] = await Promise.all([
    leerConfiguracion(userId),
    listarContextos(userId),
    leerRecordatorio(userId),
  ]);
  return json({
    ...configuracion,
    contextos,
    recordatorio: { ...recordatorio, horaMaxima: HORA_MAXIMA_RECORDATORIO },
  });
});
