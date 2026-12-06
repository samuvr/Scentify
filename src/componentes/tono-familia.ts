/**
 * Un tono por familia olfativa, para dar a cada perfume de la lista una seña
 * visual propia (el filete de color de su familia principal). Es decoración que
 * ayuda a reconocer de un vistazo, no información: el nombre de la familia está
 * en la ficha, y un perfume sin familia simplemente no lleva filete.
 *
 * Tonos apagados a propósito, para convivir con el fondo cálido sin competir
 * con el acento ni con la escala de idoneidad.
 */
import { normalizar } from '@/dominio/texto';

const TONO: Record<string, string> = {
  amaderado: '#8b6a47',
  ambar: '#c9954f',
  cuero: '#7a4a33',
  oriental: '#9c4f36',
  resinoso: '#8e5a2e',
  tabaco: '#7d5a3a',
  especiado: '#b3602f',
  'calido-especiado': '#a8522e',
  canela: '#9a4a2c',
  'fresco-especiado': '#8fa06a',
  gourmand: '#b07a4e',
  avainillado: '#d2b48a',
  dulce: '#c98f7c',
  afrutado: '#c96f58',
  floral: '#b9738f',
  lavanda: '#8f85b5',
  atalcado: '#b7a0b3',
  almizclado: '#a89890',
  animalico: '#6e5246',
  citrico: '#cbb655',
  verde: '#6f9a5a',
  herbal: '#829a5f',
  aromatico: '#7c9f86',
  fougere: '#6b8a6a',
  chipre: '#6e7d4f',
  fresco: '#79aab4',
  marino: '#4f8fa8',
  mineral: '#8b95a0',
};

export interface FamiliaConTono {
  slug: string;
  nombre: string;
}

/** «Cálido especiado» → «calido-especiado»; «Marino / Acuático» → «marino». */
function clave(texto: string): string {
  return normalizar(texto.split('/')[0] ?? '').replace(/\s+/g, '-');
}

/**
 * Tono de una familia: por su slug y, si no, por su nombre. Las familias no
 * solo nacen en las migraciones (una copia restaurada trae las suyas, con el
 * slug que traiga), así que el nombre es la segunda oportunidad.
 */
export function tonoDeFamilia(familia: FamiliaConTono | null | undefined): string | null {
  if (!familia) return null;
  return TONO[clave(familia.slug)] ?? TONO[clave(familia.nombre)] ?? null;
}

/**
 * Tono del perfume: el de su familia más relevante que tenga uno. Si la
 * primera es una familia nueva sin tono, se usa la siguiente en vez de dejar
 * la fila sin filete.
 */
export function tonoDePerfume(familias: readonly FamiliaConTono[] | null | undefined): string | null {
  for (const familia of familias ?? []) {
    const tono = tonoDeFamilia(familia);
    if (tono) return tono;
  }
  return null;
}
