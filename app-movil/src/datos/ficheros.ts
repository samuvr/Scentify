/**
 * Lo que la app deja en el disco del movil fuera de la cache de datos: las
 * fotos ya vistas, las exportaciones y los temporales de la camara.
 */
import { Directory, File, Paths } from 'expo-file-system';
import { Image } from 'expo-image';
import { Platform } from 'react-native';

/** Las carpetas de `expo-image-picker` y `expo-image-manipulator` en la cache. */
const TEMPORALES = ['ImagePicker', 'ImageManipulator'];

/** Cada cosa por su lado: que una falle no deja las demas sin borrar. */
async function sinFallar(paso: () => unknown): Promise<void> {
  try {
    await paso();
  } catch {
    // Es limpieza: si algo no se puede borrar, se sale igual.
  }
}

/** Las exportaciones anteriores (`scentify-*` en la cache). */
export async function borrarExportaciones(): Promise<void> {
  if (Platform.OS === 'web') return;
  await sinFallar(() => {
    for (const f of new Directory(Paths.cache).list()) {
      if (f instanceof File && /^scentify-[\w.-]+\.(csv|json)$/.test(f.name)) f.delete();
    }
  });
}

/**
 * Al cerrar sesion. No se vacia la cache entera: ahi guardan lo suyo el
 * sistema y otros modulos.
 */
export async function olvidarFicheros(): Promise<void> {
  if (Platform.OS === 'web') return;
  await sinFallar(() => Image.clearMemoryCache());
  await sinFallar(() => Image.clearDiskCache());
  await borrarExportaciones();
  for (const nombre of TEMPORALES) {
    await sinFallar(() => {
      const carpeta = new Directory(Paths.cache, nombre);
      if (carpeta.exists) carpeta.delete();
    });
  }
}
