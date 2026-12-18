/**
 * Foto propia del frasco: con la camara o de la galeria, recortada a 3:4 y en
 * JPEG, como data URL. La API la recibe dentro del formulario del perfume
 * (`foto` en `PUT /perfumes/:id`) y no admite mas de `MAXIMO_FOTO` caracteres.
 */
import { ImageManipulator, SaveFormat } from 'expo-image-manipulator';
import * as ImagePicker from 'expo-image-picker';
import { Linking, Platform } from 'react-native';
import { confirmar } from './acciones';

/** El tope de `esquemaFoto` (src/dominio/foto.ts: MAXIMO_FOTO). */
export const MAXIMO_FOTO = 400_000;
/** Lado mayor al que se reduce (LADO_FOTO de la web), donde se puede. */
const LADO_FOTO = 600;

export class ErrorFoto extends Error {}

export type Origen = 'camara' | 'galeria';

/** Pide permiso si hace falta; si esta denegado, ofrece ir a Ajustes. */
async function conPermiso(origen: Origen): Promise<boolean> {
  if (Platform.OS === 'web') return true;
  const pedir =
    origen === 'camara' ? ImagePicker.requestCameraPermissionsAsync : ImagePicker.requestMediaLibraryPermissionsAsync;
  const permiso = await pedir();
  if (permiso.granted) return true;
  if (!permiso.canAskAgain) {
    const ir = await confirmar(
      origen === 'camara' ? 'Sin acceso a la cámara' : 'Sin acceso a las fotos',
      'Puedes darlo en los ajustes del sistema.',
      'Abrir Ajustes',
    );
    if (ir) void Linking.openSettings();
  }
  return false;
}

/** La foto elegida como data URL, o null si se cancela. */
export async function elegirFoto(origen: Origen): Promise<string | null> {
  if (!(await conPermiso(origen))) return null;
  const opciones: ImagePicker.ImagePickerOptions = {
    mediaTypes: ['images'],
    allowsEditing: true,
    aspect: [3, 4],
    // En el movil se reduce despues (a 600 px); en la vista web hace falta
    // el base64 para el lienzo.
    quality: 0.9,
    base64: Platform.OS === 'web',
    exif: false,
  };
  const resultado =
    origen === 'camara' ? await ImagePicker.launchCameraAsync(opciones) : await ImagePicker.launchImageLibraryAsync(opciones);
  if (resultado.canceled || !resultado.assets[0]) return null;
  const asset = resultado.assets[0];
  if (Platform.OS !== 'web') return comprobar(await reducirEnElMovil(asset));
  let dataUrl: string | null = asset.base64
    ? `data:${asset.mimeType === 'image/png' ? 'image/png' : 'image/jpeg'};base64,${asset.base64}`
    : asset.uri.startsWith('data:')
      ? asset.uri
      : null;
  if (!dataUrl) throw new ErrorFoto('No se ha podido leer la foto. Prueba con otra.');
  return comprobar(await reducirEnNavegador(dataUrl));
}

function comprobar(original: string): string {
  const dataUrl = original.replace(/\s/g, '');
  if (!/^data:image\/(jpeg|png|webp);base64,[A-Za-z0-9+/]+=*$/.test(dataUrl)) {
    throw new ErrorFoto('Ese formato de foto no vale. Prueba con una foto normal (JPEG).');
  }
  if (dataUrl.length > MAXIMO_FOTO) {
    throw new ErrorFoto('La foto es demasiado grande. Al elegirla, recorta solo el frasco y vuelve a probar.');
  }
  return dataUrl;
}

/** Como la web: a 600 px de lado mayor, en JPEG al 82 %. */
async function reducirEnElMovil(asset: ImagePicker.ImagePickerAsset): Promise<string> {
  try {
    const escala = Math.min(1, LADO_FOTO / Math.max(asset.width, asset.height));
    const contexto = ImageManipulator.manipulate(asset.uri);
    if (escala < 1) contexto.resize({ width: Math.round(asset.width * escala) });
    const imagen = await contexto.renderAsync();
    const guardada = await imagen.saveAsync({ base64: true, compress: 0.82, format: SaveFormat.JPEG });
    if (!guardada.base64) throw new Error('sin base64');
    return `data:image/jpeg;base64,${guardada.base64}`;
  } catch {
    throw new ErrorFoto('No se ha podido leer la foto. Prueba con otra.');
  }
}

/** En la vista web: como la web, a 600 px de lado mayor en JPEG. */
async function reducirEnNavegador(dataUrl: string): Promise<string> {
  if (typeof document === 'undefined') return dataUrl;
  const imagen = new window.Image();
  imagen.src = dataUrl;
  await imagen.decode();
  const escala = Math.min(1, LADO_FOTO / Math.max(imagen.naturalWidth, imagen.naturalHeight));
  const lienzo = document.createElement('canvas');
  lienzo.width = Math.round(imagen.naturalWidth * escala);
  lienzo.height = Math.round(imagen.naturalHeight * escala);
  lienzo.getContext('2d')?.drawImage(imagen, 0, 0, lienzo.width, lienzo.height);
  return lienzo.toDataURL('image/jpeg', 0.82);
}
