/** Semanas de lunes a domingo, para los graficos del panel de administracion. */

const DIA_MS = 86_400_000;
const iso = (d: Date) => d.toISOString().slice(0, 10);

/** El lunes de la semana de `fecha` ('YYYY-MM-DD'). */
export function lunesDe(fecha: string): string {
  const d = new Date(`${fecha}T00:00:00Z`);
  return iso(new Date(d.getTime() - ((d.getUTCDay() + 6) % 7) * DIA_MS));
}

export interface Semana {
  /** El lunes. */
  desde: string;
  total: number;
}

/**
 * Las ultimas `cuantas` semanas hasta la de `hoy`, de la mas vieja a la
 * actual, con las que no tienen datos a cero.
 */
export function rellenarSemanas(datos: Semana[], hoy: string, cuantas: number): Semana[] {
  const totales = new Map(datos.map((d) => [d.desde, d.total]));
  const actual = new Date(`${lunesDe(hoy)}T00:00:00Z`).getTime();
  return Array.from({ length: cuantas }, (_, i) => {
    const desde = iso(new Date(actual - (cuantas - 1 - i) * 7 * DIA_MS));
    return { desde, total: totales.get(desde) ?? 0 };
  });
}
