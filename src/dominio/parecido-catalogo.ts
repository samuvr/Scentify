/**
 * Que fichas del catalogo se parecen a un perfume leido de una foto o escrito
 * a mano.
 *
 * El buscador del alta exige que aparezcan todas las palabras, asi que
 * «Sauvage Eau de Toilette Dior» no encuentra «Sauvage Dior». Aqui se puntua:
 * nombre, marca y concentracion por separado, con margen para las erratas de
 * leer una etiqueta. Lo importante es no confundir un original con sus
 * versiones: cada palabra que sobra o falta («Elixir», «Flame», «pour Femme»)
 * resta, y las cifras («212», «N°5») tienen que ser las mismas.
 *
 * Nunca decide: devuelve candidatos ordenados y quien da de alta elige.
 */
import type { Concentracion } from './ficha-por-prompt';
import { normalizar } from './texto';

export interface PerfumeBuscado {
  nombre: string;
  marca: string | null;
  concentracion: Concentracion | null;
}

export interface FichaBuscable {
  id: string;
  nombre: string;
  marca: string;
  concentracion: string | null;
}

export type Candidato<F extends FichaBuscable = FichaBuscable> = F & {
  /** De 0 a 1. */
  puntos: number;
  /** El mismo perfume, y no solo uno que se le parece (otra version, otra concentracion). */
  igual: boolean;
};

export const MAXIMO_CANDIDATOS = 3;
/** Los que se pueden ver pidiendo mas: una linea entera con sus versiones. */
export const MAXIMO_VERSIONES = 9;
const MINIMO_PUNTOS = 0.6;
/** Por debajo, dos palabras son distintas y no una errata. */
const MINIMO_ERRATA = 0.78;

/** Como se escribe la concentracion en una etiqueta: no es parte del nombre. */
const FRASES_CONCENTRACION =
  /\b(?:eau de (?:toilette|parfum|cologne|perfume)|agua de (?:perfume|colonia|tocador)|extrait de parfum|extracto de perfume|edt|edp|edc)\b/g;

/** Palabras que van y vienen segun quien escriba el nombre. */
const VACIAS = new Set(['de', 'del', 'the', 'by', 'la', 'le', 'les', 'el', 'l', 'd', 'n', 'no', 'and', 'y', 'et']);

function palabras(texto: string): string[] {
  return normalizar(texto)
    .replace(/[^\p{L}\p{N}]+/gu, ' ')
    .trim()
    .split(' ')
    .filter(Boolean);
}

/** Quita lo que haya; si no queda nada, lo deja como estaba («Eau de Cologne», «Le»). */
function sin(lista: string[], sobra: (p: string) => boolean): string[] {
  const resto = lista.filter((p) => !sobra(p));
  return resto.length > 0 ? resto : lista;
}

function palabrasDeNombre(nombre: string): string[] {
  const limpio = palabras(nombre).join(' ');
  const sinConcentracion = palabras(limpio.replace(FRASES_CONCENTRACION, ' '));
  let lista = sinConcentracion.length > 0 ? sinConcentracion : palabras(limpio);
  // «Sauvage Parfum» es Sauvage en Parfum; «La Belle Le Parfum» es otra version.
  if (
    lista.length > 1 &&
    /^(?:parfum|extrait)$/.test(lista[lista.length - 1]!) &&
    lista[lista.length - 2] !== 'le'
  ) {
    lista = lista.slice(0, -1);
  }
  return sin(lista, (p) => VACIAS.has(p));
}

/** Las palabras de una ficha se sacan una vez, no en cada comparacion. */
const troceadas = new WeakMap<object, { nombre: string[]; marca: string[] }>();
function trocear(p: { nombre: string; marca: string | null }) {
  let t = troceadas.get(p);
  if (!t) {
    t = { nombre: palabrasDeNombre(p.nombre), marca: palabras(p.marca ?? '') };
    troceadas.set(p, t);
  }
  return t;
}

/** Distancia de edicion entre dos palabras cortas. */
function distancia(a: string, b: string): number {
  let previa = Array.from({ length: b.length + 1 }, (_, i) => i);
  for (let i = 1; i <= a.length; i += 1) {
    const fila = [i];
    for (let j = 1; j <= b.length; j += 1) {
      fila[j] = Math.min(
        previa[j]! + 1,
        fila[j - 1]! + 1,
        previa[j - 1]! + (a[i - 1] === b[j - 1] ? 0 : 1),
      );
    }
    previa = fila;
  }
  return previa[b.length]!;
}

/** Parecido de dos palabras: 1 si son la misma, 0 si no es ni una errata. */
function parecidoDePalabra(a: string, b: string): number {
  if (a === b) return 1;
  // «212» y «213» se llevan una cifra y son perfumes distintos.
  if (/\d/.test(a) || /\d/.test(b)) return 0;
  const largo = Math.max(a.length, b.length);
  // La distancia es al menos la diferencia de largo: casi todas se descartan aqui.
  if (1 - Math.abs(a.length - b.length) / largo < MINIMO_ERRATA) return 0;
  const r = 1 - distancia(a, b) / largo;
  return r >= MINIMO_ERRATA ? r : 0;
}

/** Cuanto se solapan dos listas de palabras: lo que sobra en cualquiera de las dos resta. */
function solape(a: string[], b: string[]): number {
  if (a.length === 0 || b.length === 0) return 0;
  // «9 PM» y «9PM», «Bad Boy» y «Badboy».
  if (a.join('') === b.join('')) return 1;
  const libres = [...b];
  let comun = 0;
  for (const p of a) {
    let mejor = -1;
    let valor = 0;
    libres.forEach((q, i) => {
      const v = parecidoDePalabra(p, q);
      if (v > valor) [mejor, valor] = [i, v];
    });
    if (mejor === -1) continue;
    comun += valor;
    libres.splice(mejor, 1);
  }
  return (2 * comun) / (a.length + b.length);
}

/** «Armani» es «Giorgio Armani», «YSL» es «Yves Saint Laurent». */
function parecidoDeMarca(a: string[], b: string[]): number {
  const [x, y] = [sin(a, (p) => VACIAS.has(p)), sin(b, (p) => VACIAS.has(p))];
  if (x.length === 0 || y.length === 0) return 0;
  const [corta, larga] = x.length <= y.length ? [x, y] : [y, x];
  if (corta.every((p) => larga.some((q) => parecidoDePalabra(p, q) > 0))) return 1;
  const iniciales = (l: string[]) => l.map((p) => p[0]).join('');
  if (larga.length > 1 && corta.join('') === iniciales(larga)) return 1;
  return solape(x, y);
}

/** Puntua una ficha contra lo buscado. */
export function puntuar(buscado: PerfumeBuscado, ficha: FichaBuscable): { puntos: number; igual: boolean } {
  // La marca a veces va dentro del nombre («Bleu de Chanel», «Sauvage Dior»):
  // se quita de los dos lados, y lo que se compara es lo que los distingue.
  const [a, b] = [trocear(buscado), trocear(ficha)];
  const deMarca = new Set([...a.marca, ...b.marca]);
  const esDeMarca = (p: string) => deMarca.has(p);
  const nombre = solape(
    sin(a.nombre, esDeMarca),
    sin(b.nombre, esDeMarca),
  );
  const marca = buscado.marca ? parecidoDeMarca(a.marca, b.marca) : null;

  let puntos = marca === null ? nombre * 0.9 : nombre * 0.75 + marca * 0.25;
  // Otra casa con un perfume que se llama parecido no es este perfume.
  if (marca !== null && marca < 0.5) puntos *= 0.6;

  const comparables = Boolean(buscado.concentracion && ficha.concentracion);
  const mismaConcentracion = buscado.concentracion === ficha.concentracion;
  if (comparables) puntos += mismaConcentracion ? 0.05 : -0.05;

  return {
    puntos: Math.max(0, Math.min(1, puntos)),
    igual: nombre >= 0.95 && (marca ?? 0) >= 0.8 && (!comparables || mismaConcentracion),
  };
}

/** Lo que lleva cualquier etiqueta: que aparezca no dice que version es. */
const DE_ETIQUETA = new Set([
  'eau', 'perfume', 'parfum', 'cologne', 'natural', 'spray', 'vaporisateur', 'ml', 'oz', 'fl',
  'paris', 'london', 'milano', 'dubai', 'new', 'york',
]);

/**
 * El nombre con la version que falta, si la etiqueta la dice: leido «Yara» en
 * un frasco donde tambien pone «Moi», y habiendo un «Yara Moi» de esa marca en
 * el catalogo, es «Yara Moi». Si no hay una sola version que encaje mejor, lo
 * deja como estaba.
 */
export function completarNombre(
  buscado: PerfumeBuscado,
  etiqueta: string | null,
  fichas: FichaBuscable[],
): string {
  if (!etiqueta || !buscado.marca) return buscado.nombre;
  const enEtiqueta = new Set(palabras(etiqueta));
  const leido = trocear(buscado);
  let mejor = { nombre: buscado.nombre, extras: 0 };
  let empate = false;
  for (const f of fichas) {
    const suyo = trocear(f);
    if (parecidoDeMarca(leido.marca, suyo.marca) < 0.8) continue;
    const deMarca = new Set([...leido.marca, ...suyo.marca]);
    const base = sin(leido.nombre, (p) => deMarca.has(p));
    const nombre = sin(suyo.nombre, (p) => deMarca.has(p));
    const extras = nombre.filter((p) => !base.includes(p));
    const cabe =
      base.every((p) => nombre.includes(p)) &&
      extras.every((p) => enEtiqueta.has(p)) &&
      extras.some((p) => !DE_ETIQUETA.has(p));
    if (!cabe || extras.length < mejor.extras) continue;
    // El mismo perfume en otra concentracion no es un empate.
    empate = extras.length === mejor.extras && normalizar(f.nombre) !== normalizar(mejor.nombre);
    if (extras.length > mejor.extras) mejor = { nombre: f.nombre, extras: extras.length };
  }
  return empate ? buscado.nombre : mejor.nombre;
}

/**
 * Mete entre los que se enseñan primero la version que sugiere el color. Va
 * detras de lo que dice la etiqueta, que manda mas.
 */
export function conVersionPorColor<F extends FichaBuscable>(
  candidatos: Candidato<F>[],
  porColor: Candidato<F> | undefined,
): (Candidato<F> & { porColor: boolean })[] {
  const marcados = candidatos.map((c) => ({ ...c, porColor: c.id === porColor?.id }));
  if (!porColor || marcados.slice(0, MAXIMO_CANDIDATOS).some((c) => c.porColor)) return marcados;
  const resto = marcados.filter((c) => !c.porColor);
  return [
    ...resto.slice(0, MAXIMO_CANDIDATOS - 1),
    { ...porColor, porColor: true },
    ...resto.slice(MAXIMO_CANDIDATOS - 1),
  ].slice(0, MAXIMO_VERSIONES);
}

/** Los mejores candidatos, del mas parecido al menos. */
export function buscarParecidos<F extends FichaBuscable>(
  buscado: PerfumeBuscado,
  fichas: F[],
  maximo = MAXIMO_CANDIDATOS,
): Candidato<F>[] {
  if (palabras(buscado.nombre).length === 0) return [];
  return (
    fichas
      .map((f) => ({ ...f, ...puntuar(buscado, f) }))
      .filter((c) => c.puntos >= MINIMO_PUNTOS)
      // A igualdad, el nombre mas corto: el original antes que sus versiones.
      .sort(
        (a, b) =>
          b.puntos - a.puntos ||
          a.nombre.length - b.nombre.length ||
          a.nombre.localeCompare(b.nombre, 'es'),
      )
      .slice(0, maximo)
  );
}
