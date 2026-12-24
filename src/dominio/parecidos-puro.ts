/**
 * Lo de «Me recuerda a» que tambien usan las pantallas, en la web y en la app.
 * Aparte de `parecidos.ts` para que no carguen zod, que alli valida lo que se
 * guarda.
 */

/** Cuantos se guardan, del mas parecido al menos. */
export const MAXIMO_PARECIDOS = 3;

export interface Parecido {
  nombre: string;
  /** Null si no se separa del nombre. */
  marca: string | null;
  /** Votos de Fragrantica: solo en las fichas antiguas. */
  positivos?: number;
  negativos?: number;
}

/** Porcentaje de votos a favor sobre el total de ese perfume. Null sin votos. */
export function porcentajePositivo(parecido: Pick<Parecido, 'positivos' | 'negativos'>): number | null {
  const total = (parecido.positivos ?? 0) + (parecido.negativos ?? 0);
  return total > 0 ? Math.round((100 * (parecido.positivos ?? 0)) / total) : null;
}
