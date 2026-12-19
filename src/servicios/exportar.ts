/**
 * Las descargas de la seccion 9 (CSV de coleccion, CSV de usos y JSON para
 * IA), compartidas por la web (`/api/exportar/:que`, con cookie) y la app
 * (`/api/v1/exportar/:que`, con token): mismos bytes, mismo nombre de archivo.
 */
import 'server-only';
import { leerConfiguracion } from './ajustes';
import { exportarColeccionCsv, exportarColeccionIa, exportarUsosCsv } from './datos';

export const EXPORTACIONES = ['coleccion', 'usos', 'ia'] as const;
export type Exportacion = (typeof EXPORTACIONES)[number];

export function esExportacion(que: string): que is Exportacion {
  return (EXPORTACIONES as readonly string[]).includes(que);
}

function descarga(cuerpo: string, nombre: string, tipo: string): Response {
  return new Response(cuerpo, {
    headers: {
      'content-type': `${tipo}; charset=utf-8`,
      'content-disposition': `attachment; filename="${nombre}"`,
      'cache-control': 'no-store',
    },
  });
}

/** La descarga lista para devolver. `hoy` ('YYYY-MM-DD') va en el nombre y en el JSON. */
export async function descargaDeExportacion(
  userId: string,
  que: Exportacion,
  hoy: string,
): Promise<Response> {
  switch (que) {
    case 'coleccion':
      return descarga(await exportarColeccionCsv(userId), `scentify-coleccion-${hoy}.csv`, 'text/csv');
    case 'usos':
      return descarga(await exportarUsosCsv(userId), `scentify-usos-${hoy}.csv`, 'text/csv');
    case 'ia': {
      // Si la ubicacion automatica no se ha podido detectar, mejor no decir
      // nada que mandar a la IA a mirar el tiempo de la ciudad por defecto.
      const { ubicacion, ubicacionDetectada } = await leerConfiguracion(userId);
      return descarga(
        JSON.stringify(
          await exportarColeccionIa(userId, ubicacionDetectada ? ubicacion.etiqueta : null, hoy),
          null,
          2,
        ),
        `scentify-coleccion-ia-${hoy}.json`,
        'application/json',
      );
    }
  }
}
