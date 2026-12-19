/** Etiquetas en español, las mismas que la web. */
import type { Periodo } from '@/dominio/estadisticas';
import type { NivelReparto } from '@/dominio/reparto';
import type { DuracionPercibida, Estacion, Momento } from '@/dominio/tipos';

export const NOMBRE_ESTACION: Record<Estacion, string> = {
  PRIMAVERA: 'Primavera',
  VERANO: 'Verano',
  OTONO: 'Otoño',
  INVIERNO: 'Invierno',
};

export const NOMBRE_MOMENTO: Record<Momento, string> = { DIA: 'Día', NOCHE: 'Noche' };

export const DURACION_LEGIBLE: Record<DuracionPercibida, string> = {
  MENOS_2H: 'menos de 2h',
  DE_2_4H: '2-4h',
  DE_4_6H: '4-6h',
  DE_6_8H: '6-8h',
  MAS_8H: 'más de 8h',
};

export const ETIQUETA_PERIODO: Record<Periodo, string> = {
  '30d': '30 días',
  '90d': '90 días',
  'anio-en-curso': 'Año en curso',
  '365d': '365 días',
  personalizado: 'Personalizado',
};

export const TEXTO_NIVEL: Record<NivelReparto, string> = {
  vacia: 'Vacía',
  escasa: 'Escasa',
  normal: 'Bien',
  holgada: 'Holgada',
  'sin-uso': 'Sin uso',
  'sin-frecuencia': '—',
};

export const horaLegible = (h: number) => `${String(h).padStart(2, '0')}:00`;

export const decimal = (n: number) => n.toLocaleString('es-ES', { maximumFractionDigits: 1 });

export const nombrarEstaciones = (estaciones: Estacion[]) =>
  estaciones.map((e) => NOMBRE_ESTACION[e].toLowerCase()).join(' / ');

export const plural = (n: number, uno: string, varios: string) => `${n} ${n === 1 ? uno : varios}`;

export function resumenMomentos(c: { atemporal: boolean; momentos: readonly Momento[] }): string {
  if (c.atemporal) return 'Atemporal';
  if (c.momentos.length === 1) return c.momentos[0] === 'DIA' ? 'Solo de día' : 'Solo de noche';
  return 'Día y noche';
}
