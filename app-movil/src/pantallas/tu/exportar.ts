/**
 * Exportar (`GET /exportar/:que`): el archivo tal cual lo da el servidor. En
 * el móvil se guarda en la caché y se pasa a la hoja de compartir del sistema
 * (Archivos, Mail, AirDrop, Drive…); en la vista web se descarga.
 */
import { File, Paths } from 'expo-file-system';
import * as Sharing from 'expo-sharing';
import { Platform } from 'react-native';
import { pedirTexto } from '~/api/cliente';
import { borrarExportaciones } from '~/datos/ficheros';
import { hoyMovil } from './fechas';

export type QueExportar = 'coleccion' | 'usos' | 'ia';

const POR_DEFECTO: Record<QueExportar, { nombre: string; tipo: string; uti: string }> = {
  coleccion: { nombre: 'scentify-coleccion', tipo: 'text/csv', uti: 'public.comma-separated-values-text' },
  usos: { nombre: 'scentify-usos', tipo: 'text/csv', uti: 'public.comma-separated-values-text' },
  ia: { nombre: 'scentify-coleccion-ia', tipo: 'application/json', uti: 'public.json' },
};

function nombreDeArchivo(cabecera: string | null, que: QueExportar): string {
  const encontrado = cabecera?.match(/filename="?([^";]+)"?/i)?.[1];
  // Solo un nombre plano: nada de rutas.
  if (encontrado && /^[\w.-]+$/.test(encontrado)) return encontrado;
  const extension = que === 'ia' ? 'json' : 'csv';
  return `${POR_DEFECTO[que].nombre}-${hoyMovil()}.${extension}`;
}

/** Devuelve el nombre del archivo exportado. Lanza ErrorApi si falla. */
export async function exportar(que: QueExportar, titulo: string): Promise<string> {
  // Generar una exportacion grande puede tardar mas que una peticion normal.
  const { cabeceras, texto: contenido } = await pedirTexto('GET', `/exportar/${que}`, undefined, 60_000);
  const nombre = nombreDeArchivo(cabeceras.get('content-disposition'), que);
  const { tipo, uti } = POR_DEFECTO[que];

  if (Platform.OS === 'web') {
    const url = URL.createObjectURL(new Blob([contenido], { type: `${tipo};charset=utf-8` }));
    const enlace = document.createElement('a');
    enlace.href = url;
    enlace.download = nombre;
    document.body.appendChild(enlace);
    enlace.click();
    enlace.remove();
    setTimeout(() => URL.revokeObjectURL(url), 10_000);
    return nombre;
  }

  // La anterior ya se compartio: no hace falta que se quede en el movil.
  await borrarExportaciones();
  const archivo = new File(Paths.cache, nombre);
  if (archivo.exists) archivo.delete();
  archivo.create();
  await archivo.write(contenido);
  if (!(await Sharing.isAvailableAsync())) {
    throw new Error('Este móvil no permite compartir archivos.');
  }
  await Sharing.shareAsync(archivo.uri, { mimeType: tipo, UTI: uti, dialogTitle: titulo });
  return nombre;
}
