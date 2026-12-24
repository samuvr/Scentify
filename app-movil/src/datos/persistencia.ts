/** Que consultas se guardan en el movil para verlas sin red. */

export const SEMANA = 7 * 24 * 60 * 60 * 1000;

/**
 * Lo que depende de algo escrito o elegido en el momento: cada busqueda es una
 * entrada nueva y sin red no sirve de nada.
 */
const EFIMERAS = new Set<unknown>(['catalogo', 'idoneidad', 'evaluar', 'viaje']);

interface Consulta {
  queryKey: readonly unknown[];
  state: { dataUpdatedAt: number };
}

/**
 * El `maxAge` del persistidor solo mira cuando se guardo la cache entera, y
 * abrir la app la renueva: sin mirar la edad de cada consulta, para quien
 * entra a menudo no caducaba ninguna y la cache crecia sin fin.
 */
export function seGuardaEnElMovil({ queryKey, state }: Consulta, ahora = Date.now()): boolean {
  const [tipo, parametros] = queryKey;
  if (EFIMERAS.has(tipo)) return false;
  if (tipo === 'perfumes' && (parametros as { q?: unknown } | undefined)?.q) return false;
  return ahora - state.dataUpdatedAt < SEMANA;
}
