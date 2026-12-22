/**
 * Para que usaria un perfume que aun no tengo, sin preguntarlo.
 *
 * «¿Merece la pena?» necesita contextos, estaciones y momentos. Las estaciones
 * y los momentos suelen venir en la ficha del catalogo, pero los contextos son
 * de cada cuenta. Para valorar un deseo solo, se miran los perfumes de la
 * coleccion que mas se le parecen y se le supone lo mismo que a ellos: si mis
 * citricos frescos son de oficina, este tambien lo sera.
 *
 * El calculo:
 *
 * 1. Parecido con cada perfume que tengo: la media entre las familias comunes
 *    (sobre todas las de los dos) y las notas comunes (sobre las del mas corto
 *    de los dos), esten en el nivel que esten. Si a uno le faltan familias o
 *    notas, cuenta solo lo otro.
 * 2. Cuentan los cinco mas parecidos, con un 20 % de parecido como minimo.
 * 3. Cada uno vota lo que tiene marcado, con su parecido como peso. Se supone
 *    lo que llega a la mitad de los votos; si nada llega, lo mas votado.
 *
 * Es una suposicion y la pantalla lo dice, con los nombres de los perfumes de
 * los que sale. Quien quiera afinar lo marca a mano. Funcion pura.
 */
import type { NotaConNivel } from './parecido-notas';
import { normalizar } from './texto';
import type { Estacion, Momento } from './tipos';

export interface PerfilOlfativo {
  familiaIds: readonly string[];
  notas: readonly Pick<NotaConNivel, 'nombre'>[];
}

export interface PerfumeConMarcas extends PerfilOlfativo {
  id: string;
  nombre: string;
  contextos: readonly string[];
  estaciones: readonly Estacion[];
  momentos: readonly Momento[];
}

export interface MarcasDeducidas {
  contextos: string[];
  estaciones: Estacion[];
  momentos: Momento[];
  /** Los perfumes de los que sale, del mas parecido al menos. Vacio: nada se le parece. */
  segun: { id: string; nombre: string }[];
}

export const VECINOS = 5;
export const PARECIDO_MINIMO = 0.2;

const conjuntoDeNotas = (p: PerfilOlfativo) =>
  new Set(p.notas.map((n) => normalizar(n.nombre)).filter(Boolean));

const comunes = <T>(a: Set<T>, b: Set<T>) => [...a].filter((x) => b.has(x)).length;

/** De 0 a 1. */
export function parecidoOlfativo(a: PerfilOlfativo, b: PerfilOlfativo): number {
  const partes: number[] = [];
  const fa = new Set(a.familiaIds);
  const fb = new Set(b.familiaIds);
  if (fa.size > 0 && fb.size > 0) {
    const n = comunes(fa, fb);
    partes.push(n / (fa.size + fb.size - n));
  }
  const na = conjuntoDeNotas(a);
  const nb = conjuntoDeNotas(b);
  if (na.size > 0 && nb.size > 0) partes.push(comunes(na, nb) / Math.min(na.size, nb.size));
  return partes.length === 0 ? 0 : partes.reduce((s, x) => s + x, 0) / partes.length;
}

/** Lo que llega a la mitad de los votos; si nada llega, lo mas votado. */
function votar<T>(votos: { peso: number; valores: readonly T[] }[]): T[] {
  const suma = new Map<T, number>();
  let total = 0;
  for (const { peso, valores } of votos) {
    // Quien no tiene nada marcado en ese eje no vota.
    if (valores.length === 0) continue;
    total += peso;
    for (const v of new Set(valores)) suma.set(v, (suma.get(v) ?? 0) + peso);
  }
  if (suma.size === 0) return [];
  const mitad = [...suma].filter(([, p]) => p >= total / 2 - 1e-9).map(([v]) => v);
  if (mitad.length > 0) return mitad;
  const maximo = Math.max(...suma.values());
  return [...suma].filter(([, p]) => p >= maximo - 1e-9).map(([v]) => v);
}

export function deducirMarcas(
  candidato: PerfilOlfativo,
  coleccion: readonly PerfumeConMarcas[],
): MarcasDeducidas {
  const vecinos = coleccion
    .map((perfume) => ({ perfume, peso: parecidoOlfativo(candidato, perfume) }))
    .filter((v) => v.peso >= PARECIDO_MINIMO)
    .sort((a, b) => b.peso - a.peso || a.perfume.nombre.localeCompare(b.perfume.nombre, 'es'))
    .slice(0, VECINOS);
  const de = <T>(eje: (p: PerfumeConMarcas) => readonly T[]) =>
    votar(vecinos.map(({ perfume, peso }) => ({ peso, valores: eje(perfume) })));
  return {
    contextos: de((p) => p.contextos),
    estaciones: de((p) => p.estaciones),
    momentos: de((p) => p.momentos),
    segun: vecinos.map(({ perfume }) => ({ id: perfume.id, nombre: perfume.nombre })),
  };
}
