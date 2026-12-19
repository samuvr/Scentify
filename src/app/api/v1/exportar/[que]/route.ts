/**
 * GET → una descarga de la seccion 9, la misma que la web: `coleccion` (CSV),
 * `usos` (CSV) o `ia` (JSON para adjuntar en un asistente). No es JSON de la
 * API: son los bytes del archivo con su `Content-Type` y su
 * `Content-Disposition`, para pasarlos tal cual a la hoja de compartir.
 *
 * El dia del nombre del archivo (y del JSON para IA) es el de `X-Zona-Horaria`.
 */
import { conSesion, noEncontrado } from '@/servicios/api-v1';
import { descargaDeExportacion, esExportacion } from '@/servicios/exportar';
import { hoyIso } from '@/servicios/usos';

export const dynamic = 'force-dynamic';

export const GET = conSesion<{ que: string }>(async ({ userId, zona, params }) => {
  if (!esExportacion(params.que)) noEncontrado('No existe esa exportación.');
  return descargaDeExportacion(userId, params.que, hoyIso(zona));
});
