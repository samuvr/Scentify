/** Textos y formatos de la pestaña Wishlist, con las mismas palabras que la web. */
import type { NivelNota, NivelReparto, Prioridad } from './tipos';
import type { Estacion, Momento } from '@/dominio/tipos';
import { color } from '~/tema';

export const PRIORIDADES: Prioridad[] = ['LO_NECESITO', 'LO_QUIERO', 'EN_EL_RADAR'];

export const TEXTO_PRIORIDAD: Record<Prioridad, string> = {
  LO_NECESITO: 'Lo necesito',
  LO_QUIERO: 'Lo quiero',
  EN_EL_RADAR: 'En el radar',
};

/** Como en la web: rojo lo urgente, ambar lo querido, neutro el radar. */
export const COLOR_PRIORIDAD: Record<Prioridad, string> = {
  LO_NECESITO: color.idNula,
  LO_QUIERO: color.idParcial,
  EN_EL_RADAR: color.textoTenue,
};

export const ESTACIONES: Estacion[] = ['PRIMAVERA', 'VERANO', 'OTONO', 'INVIERNO'];
export const MOMENTOS: Momento[] = ['DIA', 'NOCHE'];

export const TEXTO_ESTACION: Record<Estacion, string> = {
  PRIMAVERA: 'Primavera',
  VERANO: 'Verano',
  OTONO: 'Otoño',
  INVIERNO: 'Invierno',
};

export const TEXTO_MOMENTO: Record<Momento, string> = { DIA: 'Día', NOCHE: 'Noche' };

export const NIVELES_NOTA: NivelNota[] = ['SALIDA', 'CORAZON', 'FONDO'];

export const TEXTO_NIVEL_NOTA: Record<NivelNota, string> = {
  SALIDA: 'Salida',
  CORAZON: 'Corazón',
  FONDO: 'Fondo',
};

export const CONCENTRACIONES = ['EDC', 'EDT', 'EDP', 'EXTRAIT', 'PARFUM', 'ACEITE', 'OTRO'] as const;

export const TEXTO_CONCENTRACION: Record<(typeof CONCENTRACIONES)[number], string> = {
  EDC: 'EDC',
  EDT: 'EDT',
  EDP: 'EDP',
  EXTRAIT: 'Extrait',
  PARFUM: 'Parfum',
  ACEITE: 'Aceite',
  OTRO: 'Otro',
};

/** El nivel de una casilla del reparto, como en el resultado de la web. */
export const TEXTO_NIVEL: Record<NivelReparto, string> = {
  vacia: 'vacía',
  escasa: 'escasa',
  normal: 'bien',
  holgada: 'holgada',
  'sin-uso': 'sin uso',
  'sin-frecuencia': '—',
};

export const COLOR_NIVEL: Record<NivelReparto, string> = {
  vacia: color.idNula,
  escasa: color.idParcial,
  normal: color.idTotal,
  holgada: color.acento,
  'sin-uso': color.borde,
  'sin-frecuencia': color.borde,
};

export const COLOR_VEREDICTO = {
  merece: color.idTotal,
  aporta: color.idParcial,
  prescindible: color.idNula,
  'sin-datos': color.borde,
} as const;

const MES = 30 * 86_400_000;

/** Cuanto lleva un deseo esperando: la pregunta de «¿por qué no lo he comprado?». */
export function mesesDesde(iso: string, ahora = Date.now()): number {
  return Math.floor((ahora - Date.parse(iso)) / MES);
}

/** «3 dic 2025», con la fecha del movil. */
export function formatearFecha(iso: string): string {
  const fecha = new Date(iso);
  if (Number.isNaN(fecha.getTime())) return '';
  try {
    return fecha.toLocaleDateString('es-ES', { day: 'numeric', month: 'short', year: 'numeric' });
  } catch {
    return iso.slice(0, 10);
  }
}

/** «120 €» o «89,50 €». */
export function formatearPrecio(precio: string | number): string {
  const n = typeof precio === 'number' ? precio : Number(precio);
  if (!Number.isFinite(n)) return `${precio} €`;
  const conDecimales = Math.round(n * 100) % 100 !== 0;
  return `${n.toFixed(conDecimales ? 2 : 0).replace('.', ',')} €`;
}

/** Lo que se escribe en el campo del precio (con coma o punto) a numero; null si esta vacio. */
export function leerPrecio(texto: string): number | null | 'mal' {
  const limpio = texto.trim().replace(/\s|€/g, '').replace(',', '.');
  if (!limpio) return null;
  const n = Number(limpio);
  if (!Number.isFinite(n) || n < 0) return 'mal';
  return Math.round(n * 100) / 100;
}

/** El precio guardado («120.00») como se escribe en el campo («120»). */
export function precioParaCampo(precio: string | null): string {
  if (!precio) return '';
  const n = Number(precio);
  if (!Number.isFinite(n)) return precio;
  return (Number.isInteger(n) ? String(n) : n.toFixed(2)).replace('.', ',');
}

/** El dia de hoy en el movil, AAAA-MM-DD. */
export function hoyIso(): string {
  const d = new Date();
  const dos = (n: number) => String(n).padStart(2, '0');
  return `${d.getFullYear()}-${dos(d.getMonth() + 1)}-${dos(d.getDate())}`;
}

/** «A, B y C» */
export function enumerar(lista: string[]): string {
  if (lista.length <= 1) return lista.join('');
  return `${lista.slice(0, -1).join(', ')} y ${lista.at(-1)}`;
}
