/** Fechas 'AAAA-MM-DD' en texto corto y con la aritmetica en UTC, como el servidor. */
import { NOMBRES_MES } from '@/dominio/calendario';
import { fechaEnZona } from '@/dominio/zona';
import { zonaDelMovil } from '~/api/cliente';

const DIAS = ['dom', 'lun', 'mar', 'mié', 'jue', 'vie', 'sáb'];

export function hoyMovil(): string {
  try {
    return fechaEnZona(zonaDelMovil());
  } catch {
    const d = new Date();
    return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
  }
}

export function sumarDias(iso: string, dias: number): string {
  return new Date(Date.parse(`${iso}T00:00:00Z`) + dias * 86_400_000).toISOString().slice(0, 10);
}

export function diasEntre(desde: string, hasta: string): number {
  return Math.round((Date.parse(`${hasta}T00:00:00Z`) - Date.parse(`${desde}T00:00:00Z`)) / 86_400_000);
}

const partes = (iso: string) => iso.split('-').map(Number) as [number, number, number];

/** «18 dic» (con el año si no es el de `hoy`). */
export function fechaCorta(iso: string, hoy = hoyMovil()): string {
  const [a, m, d] = partes(iso);
  const mes = NOMBRES_MES[m - 1]!.slice(0, 3).toLowerCase();
  return a === Number(hoy.slice(0, 4)) ? `${d} ${mes}` : `${d} ${mes} ${a}`;
}

/** «jue, 18 dic». */
export function fechaConDia(iso: string, hoy = hoyMovil()): string {
  const [a, m, d] = partes(iso);
  return `${DIAS[new Date(Date.UTC(a, m - 1, d)).getUTCDay()]}, ${fechaCorta(iso, hoy)}`;
}

/** «hoy», «ayer», «hace 12 días» o la fecha. */
export function haceCuanto(iso: string, hoy = hoyMovil()): string {
  const n = diasEntre(iso, hoy);
  if (n <= 0) return 'hoy';
  if (n === 1) return 'ayer';
  if (n < 60) return `hace ${n} días`;
  return fechaCorta(iso, hoy);
}
