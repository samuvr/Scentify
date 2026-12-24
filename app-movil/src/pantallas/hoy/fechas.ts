/**
 * «Hoy» y el momento segun el reloj del movil. La pantalla abre con lo que
 * hay en la cache, que puede ser de ayer si la app se quedo abierta: lo que se
 * guarda siempre va con la fecha y el momento de ahora, no con los de la cache.
 */
import { fechaLarga, NOMBRES_MES } from '@/dominio/calendario';
import { fechaEnZona } from '@/dominio/zona';
import { zonaDelMovil } from '~/api/cliente';
import type { DuracionPercibida, Estacion, Momento } from './tipos';

export function hoyDelMovil(): string {
  try {
    return fechaEnZona(zonaDelMovil());
  } catch {
    // Un motor sin datos de zonas: la fecha local basta.
    const d = new Date();
    return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
  }
}

/** La misma regla que el servidor: a partir de las 18:00, y de madrugada, es de noche. */
export function momentoDelMovil(): Momento {
  let hora: number;
  try {
    hora = Number(
      new Intl.DateTimeFormat('en-GB', { timeZone: zonaDelMovil(), hour: '2-digit', hourCycle: 'h23' }).format(
        new Date(),
      ),
    );
  } catch {
    hora = new Date().getHours();
  }
  return hora >= 18 || hora < 5 ? 'NOCHE' : 'DIA';
}

export function desplazarDias(iso: string, dias: number): string {
  const t = Date.parse(`${iso}T00:00:00Z`) + dias * 86_400_000;
  return new Date(t).toISOString().slice(0, 10);
}

export const textoMomento = (m: Momento) => (m === 'DIA' ? 'Día' : 'Noche');

/** «Jueves, 9 de octubre de 2026». */
export function fechaLargaMayuscula(fecha: string): string {
  const texto = fechaLarga(fecha);
  return texto.charAt(0).toUpperCase() + texto.slice(1);
}

/** «Mañana», «Hoy», «Ayer» o «9 oct». */
export function fechaRelativa(fecha: string, hoy: string): string {
  if (fecha === hoy) return 'Hoy';
  if (fecha === desplazarDias(hoy, -1)) return 'Ayer';
  if (fecha === desplazarDias(hoy, 1)) return 'Mañana';
  const [a, m, d] = fecha.split('-').map(Number) as [number, number, number];
  const mes = NOMBRES_MES[m - 1]!.slice(0, 3).toLowerCase();
  return a === Number(hoy.slice(0, 4)) ? `${d} ${mes}` : `${d} ${mes} ${a}`;
}

export const DURACIONES: { valor: DuracionPercibida; corto: string; largo: string }[] = [
  { valor: 'MENOS_2H', corto: '<2 h', largo: 'Menos de 2 h' },
  { valor: 'DE_2_4H', corto: '2-4 h', largo: '2-4 h' },
  { valor: 'DE_4_6H', corto: '4-6 h', largo: '4-6 h' },
  { valor: 'DE_6_8H', corto: '6-8 h', largo: '6-8 h' },
  { valor: 'MAS_8H', corto: '>8 h', largo: 'Más de 8 h' },
];

export const DURACION_LEGIBLE: Record<DuracionPercibida, string> = {
  MENOS_2H: 'menos de 2 h',
  DE_2_4H: '2-4 h',
  DE_4_6H: '4-6 h',
  DE_6_8H: '6-8 h',
  MAS_8H: 'más de 8 h',
};

export const ESTACIONES: { valor: Estacion; texto: string }[] = [
  { valor: 'PRIMAVERA', texto: 'Primavera' },
  { valor: 'VERANO', texto: 'Verano' },
  { valor: 'OTONO', texto: 'Otoño' },
  { valor: 'INVIERNO', texto: 'Invierno' },
];
