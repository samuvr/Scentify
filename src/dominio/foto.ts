/**
 * Foto del frasco, por este orden: la propia, si se ha subido; la de la ficha
 * del catalogo, si un administrador le ha puesto una; la de Fragrantica (solo
 * durante la beta); y si no hay ninguna, el hueco.
 *
 * La propia se guarda como data URL en `perfume.foto` y se sirve por
 * `/api/perfumes/[id]/foto`, solo a su dueño. La de la ficha, en `ficha.foto`
 * y por `/api/fichas/[id]/foto`, publica: es del perfume y no de nadie. Las
 * dos direcciones llevan la fecha de la foto para que una nueva no se quede
 * tapada por la cacheada.
 */
import { fotoDelFrasco } from '@/dominio/fragrantica';

/** Lado mayor, en pixeles, al que se reduce la foto antes de enviarla. */
export const LADO_FOTO = 600;

/** Tope del data URL que se acepta. Un JPEG de 600 px ronda los 40-80 kB. */
export const MAXIMO_FOTO = 400_000;

/**
 * La foto que lee la IA para reconocer el frasco. Aparte de la que se guarda:
 * hace falta mas detalle para leer la etiqueta, y esta no se guarda nunca.
 * 1568 es lo maximo que mira Haiku: con 1200, una foto vertical del movil se
 * queda en unos 550 px de ancho y la letra pequeña no se lee.
 */
export const LADO_FOTO_IA = 1568;
export const MAXIMO_FOTO_IA = 1_500_000;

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

/**
 * La foto de una ficha del catalogo. Es la misma para la web y para la app:
 * la ruta es publica, sin cookie ni token.
 */
export function urlDeFotoDeFicha(fichaId: string, version: Date | string): string {
  return `/api/fichas/${fichaId}/foto?v=${new Date(version).getTime()}`;
}

/**
 * La foto de una ficha sin frasco de por medio (catalogo, wishlist, portal):
 * la suya y si no la de Fragrantica.
 */
export function fotoDeFicha(
  ficha: { id: string; fotoEn: Date | string | null; fragranticaUrl: string | null },
  tamano: 'grande' | 'miniatura',
): string | null {
  if (ficha.fotoEn) return urlDeFotoDeFicha(ficha.id, ficha.fotoEn);
  return fotoDelFrasco(ficha.fragranticaUrl, tamano);
}

/** La foto que se enseña de un frasco: propia → la de la ficha → Fragrantica. */
export function fotoDePerfume(
  perfume: {
    id: string;
    tieneFoto: boolean;
    /** Cuando se puso la foto propia. Editar el resto no la vuelve a descargar. */
    fotoEn: Date | string | null;
    fichaId: string;
    /** Cuando se puso la foto de la ficha, o null si no tiene. */
    fotoDeFichaEn: Date | string | null;
    fragranticaUrl: string | null;
  },
  tamano: 'grande' | 'miniatura',
  para: 'web' | 'app' = 'web',
): string | null {
  if (perfume.tieneFoto) return urlDeFotoPropia(perfume.id, perfume.fotoEn, para);
  return fotoDeFicha(
    { id: perfume.fichaId, fotoEn: perfume.fotoDeFichaEn, fragranticaUrl: perfume.fragranticaUrl },
    tamano,
  );
}
