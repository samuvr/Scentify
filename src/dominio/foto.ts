/**
 * Foto del frasco: la propia, si se ha subido, y si no la de Fragrantica.
 *
 * La propia se guarda como data URL en `perfume.foto` y se sirve por
 * `/api/perfumes/[id]/foto`. La direccion lleva la fecha de la ultima edicion
 * para que una foto nueva no se quede tapada por la cacheada.
 */
import { fotoDelFrasco } from '@/dominio/fragrantica';

/** Lado mayor, en pixeles, al que se reduce la foto antes de enviarla. */
export const LADO_FOTO = 600;

/** Tope del data URL que se acepta. Un JPEG de 600 px ronda los 40-80 kB. */
export const MAXIMO_FOTO = 400_000;

const DATA_URL = /^data:(image\/(?:jpeg|png|webp));base64,([A-Za-z0-9+/]+=*)$/;

/** El tipo y los bytes de un data URL de imagen, o null si no lo es. */
export function decodificarFoto(dataUrl: string): { tipo: string; bytes: Buffer } | null {
  const partes = DATA_URL.exec(dataUrl);
  if (!partes) return null;
  return { tipo: partes[1]!, bytes: Buffer.from(partes[2]!, 'base64') };
}

export function urlDeFotoPropia(
  perfumeId: string,
  version: Date | string | null,
  /** La app la pide con su token, por la API; la web, con la cookie. */
  para: 'web' | 'app' = 'web',
): string {
  const v = version ? new Date(version).getTime() : 0;
  return `/api${para === 'app' ? '/v1' : ''}/perfumes/${perfumeId}/foto?v=${v}`;
}

/** La foto que se enseña de un perfume: la propia antes que la de Fragrantica. */
export function fotoDePerfume(
  perfume: {
    id: string;
    tieneFoto: boolean;
    actualizadoEn: Date | string | null;
    fragranticaUrl: string | null;
  },
  tamano: 'grande' | 'miniatura',
  para: 'web' | 'app' = 'web',
): string | null {
  if (perfume.tieneFoto) return urlDeFotoPropia(perfume.id, perfume.actualizadoEn, para);
  return fotoDelFrasco(perfume.fragranticaUrl, tamano);
}
