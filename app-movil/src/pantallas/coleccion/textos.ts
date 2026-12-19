/** Textos y tonos de la pestaña Colección, los mismos que la web. */
import { normalizar } from '@/dominio/texto';
import type { DuracionPercibida, Estacion, EstadoPerfume, Momento, Nivel } from './tipos';

export const NOMBRE_ESTACION: Record<Estacion, string> = {
  PRIMAVERA: 'Primavera',
  VERANO: 'Verano',
  OTONO: 'Otoño',
  INVIERNO: 'Invierno',
};

export const ESTACIONES: Estacion[] = ['PRIMAVERA', 'VERANO', 'OTONO', 'INVIERNO'];

export const NOMBRE_MOMENTO: Record<Momento, string> = { DIA: 'Día', NOCHE: 'Noche' };

export const NIVELES: { clave: Nivel; titulo: string }[] = [
  { clave: 'SALIDA', titulo: 'Salida' },
  { clave: 'CORAZON', titulo: 'Corazón' },
  { clave: 'FONDO', titulo: 'Fondo' },
];

export const DURACION_LEGIBLE: Record<DuracionPercibida, string> = {
  MENOS_2H: 'menos de 2h',
  DE_2_4H: '2-4h',
  DE_4_6H: '4-6h',
  DE_6_8H: '6-8h',
  MAS_8H: 'más de 8h',
};

export const ESTADO_LEGIBLE: Record<EstadoPerfume, string> = {
  LO_TENGO: 'Lo tengo',
  LO_TUVE: 'Lo tuve',
  DECANT: 'Decant',
  DECANT_GASTADO: 'Decant gastado',
};

/** En el formulario: el decant «en uso» o «se ha acabado». */
export const TEXTO_ESTADO: Record<EstadoPerfume, string> = {
  LO_TENGO: 'Lo tengo',
  LO_TUVE: 'Lo tuve',
  DECANT: 'En uso',
  DECANT_GASTADO: 'Se ha acabado',
};

export const CONCENTRACIONES = ['EDC', 'EDT', 'EDP', 'EXTRAIT', 'PARFUM', 'ACEITE', 'OTRO'] as const;

export const esDecant = (estado: EstadoPerfume) => estado === 'DECANT' || estado === 'DECANT_GASTADO';

/** «2026-03-04» → «04/03/2026». */
export function formatearFecha(iso: string): string {
  const [a, m, d] = iso.slice(0, 10).split('-');
  return `${d}/${m}/${a}`;
}

/** «hace 3 días», «hoy»… para la lista, donde la fecha exacta pesa mas. */
export function haceCuanto(iso: string, hoy: string): string {
  const dias = Math.round((Date.parse(hoy.slice(0, 10)) - Date.parse(iso.slice(0, 10))) / 86_400_000);
  if (dias <= 0) return 'hoy';
  if (dias === 1) return 'ayer';
  if (dias < 30) return `hace ${dias} días`;
  return formatearFecha(iso);
}

/** Hoy en el movil, AAAA-MM-DD. */
export function hoyIso(): string {
  const d = new Date();
  const dos = (n: number) => String(n).padStart(2, '0');
  return `${d.getFullYear()}-${dos(d.getMonth() + 1)}-${dos(d.getDate())}`;
}

/* -------------------------------------------------- tono de la familia */

/**
 * Un tono por familia olfativa, para el filete de color de cada fila (el de
 * la web, `componentes/tono-familia.ts`). Es decoracion que ayuda a reconocer
 * de un vistazo: el nombre de la familia esta en la ficha.
 */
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

const claveTono = (t: string) => normalizar(t.split('/')[0] ?? '').replace(/\s+/g, '-');

export function tonoDePerfume(familias: readonly { slug: string; nombre: string }[] | null | undefined): string | null {
  for (const f of familias ?? []) {
    const tono = TONO[claveTono(f.slug)] ?? TONO[claveTono(f.nombre)];
    if (tono) return tono;
  }
  return null;
}
