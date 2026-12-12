/**
 * Seccion 10.3 — Modo viaje.
 *
 * Dados los contextos previstos de dia y de noche, las fechas y el destino,
 * propone los frascos que mejor encajan con ESE viaje y lo cubren entero.
 *
 * Encaje antes que cantidad. Con "el menor numero de frascos" a secas, un
 * perfume marcado para las cuatro estaciones y casi todos los contextos ganaba
 * siempre: cubre cualquier viaje de un golpe, y la maleta salia igual para
 * China en verano que para Alemania en invierno. Ahora cada frasco tiene un
 * encaje con el viaje —que parte de sus estaciones, contextos y momentos
 * marcados se usan en el— y su coste crece cuanto menos encaja: uno de verano
 * para un viaje de verano cuesta 1; uno de las cuatro estaciones, 2,5 o mas.
 * Asi un todoterreno solo entra cuando de verdad ahorra frascos (sustituye a
 * tres especificos) o cuando no hay nada mas concreto.
 *
 * Es un problema de cobertura de conjuntos con pesos: NP-duro en general,
 * pero aqui el tamaño lo hace tratable de forma EXACTA, y un resultado exacto
 * importa —"llevate tres" cuando bastaban dos es justo lo que no quieres en una
 * maleta—.
 *
 * Los numeros reales: seis contextos por dos momentos son doce requisitos, o
 * sea 4096 subconjuntos. Se resuelve por programacion dinamica sobre mascaras
 * de bits, ramificando solo por el primer requisito sin cubrir, que es la poda
 * clasica de este problema. Por encima de veinte requisitos se cae a voraz
 * (requisitos nuevos por unidad de coste), que no garantiza el minimo pero no
 * se cuelga.
 *
 * "Cubrir" es idoneidad 100 (6.2): mismo criterio que la recomendacion y que la
 * deteccion de huecos, para que las tres pantallas no se contradigan. Un
 * contexto atemporal (el gimnasio) es un solo requisito, sin momento ni
 * estacion, por muchos momentos o tramos de tiempo en que aparezca.
 */
import type { PerfumeCandidato } from './recomendacion';
import type { Estacion, Momento } from './tipos';

export interface RequisitoViaje {
  contextoId: string;
  /** null en un contexto atemporal: vale cualquier momento. */
  momento: Momento | null;
  /**
   * Solo cuando el tiempo cambia a lo largo del viaje: el conjunto de
   * estaciones de ese tramo. Sin el, vale `estacionesCompatibles`.
   */
  estaciones?: Estacion[];
}

export interface PeticionViaje {
  coleccion: PerfumeCandidato[];
  /**
   * Contextos previstos para cada momento: los del dia no tienen por que ser
   * los de la noche (oficina de dia, cena de noche). Si se da, manda sobre
   * `contextoIds` y `momentos`.
   */
  contextosPorMomento?: Partial<Record<Momento, string[]>>;
  /** Contextos previstos en el viaje, los mismos para todos los momentos. */
  contextoIds?: string[];
  /** Momentos a cubrir con `contextoIds`. Por defecto, dia y noche. */
  momentos?: Momento[];
  /** Estaciones compatibles EN EL DESTINO, no en casa (7.1). */
  estacionesCompatibles: Estacion[];
  /** Ids de los contextos atemporales (el gimnasio). */
  contextosAtemporales?: string[];
  /**
   * Si el viaje dura varios dias, los conjuntos de estaciones DISTINTOS que van
   * saliendo para cada momento. Cada uno es un requisito aparte: un frasco de
   * verano no cubre los dias frios del final de un viaje de septiembre.
   */
  estacionesPorMomento?: Partial<Record<Momento, Estacion[][]>>;
  /** Frascos que quieres llevar como poco, aunque menos ya lo cubran todo. */
  minimoFrascos?: number;
  /** Tope de frascos que caben en la maleta. Sin tope, el minimo que salga. */
  maximoFrascos?: number;
}

export interface FrascoElegido {
  perfume: PerfumeCandidato;
  /**
   * De 0 a 1: que parte del perfil del perfume (estaciones, contextos y
   * momentos marcados) usa este viaje. 1 es "hecho para este viaje"; bajo, un
   * todoterreno que entra porque sirve para todo.
   */
  encaje: number;
  /**
   * Requisitos que cubre este frasco y ningun otro de los elegidos antes. En
   * los de refuerzo, todos los que cubre: ahi no hay nada nuevo que repartir.
   */
  cubre: RequisitoViaje[];
  /** Va para llegar al minimo pedido, no porque haga falta para cubrir algo. */
  deRefuerzo?: boolean;
}

export interface ResultadoViaje {
  frascos: FrascoElegido[];
  /** Requisitos que no cubre nada de la coleccion, o que no caben en el tope. */
  sinCubrir: RequisitoViaje[];
  /** true si el resultado es el de menor coste demostrado, false si es una aproximacion. */
  esOptimo: boolean;
  /** Frascos que faltan para el minimo pedido porque no hay mas que encajen. */
  faltanParaMinimo: number;
}

/** Por encima de esto, el exacto deja de ser barato y se usa voraz. */
const MAXIMO_REQUISITOS_EXACTO = 20;

const MOMENTOS_POR_DEFECTO: Momento[] = ['DIA', 'NOCHE'];

/**
 * Coste de un frasco que encaja del todo con el viaje. Entero para que las
 * comparaciones no dependan de redondeos de coma flotante.
 */
const COSTE_BASE = 100;
/**
 * Lo que se añade a un frasco que no encaja nada (encaje 0). Con 300, un
 * perfume de las cuatro estaciones en un viaje de una sola cuesta 2,5 frascos,
 * y uno que ademas vale para el doble de contextos de los del viaje, ~3,3: el
 * primero solo gana a los especificos cuando sustituye a tres; el segundo,
 * a cuatro.
 */
const PENALIZACION_SIN_ENCAJE = 300;

/**
 * Cuanto pesa cada eje en el encaje. La estacion es lo que mas distingue un
 * viaje de otro (verano en China, invierno en Alemania); el momento, lo que
 * menos, porque casi todos los viajes tienen dia y noche.
 */
const PESO_ESTACION = 0.5;
const PESO_CONTEXTO = 0.35;
const PESO_MOMENTO = 0.15;

/** Que parte de lo marcado esta dentro de lo que pide el viaje. Sin nada que pedir, no cuenta. */
function proporcion<T>(marcados: T[], delViaje: Set<T>): number {
  if (delViaje.size === 0 || marcados.length === 0) return 1;
  return marcados.filter((m) => delViaje.has(m)).length / marcados.length;
}

interface PerfilViaje {
  estaciones: Set<Estacion>;
  contextos: Set<string>;
  momentos: Set<Momento>;
}

/**
 * Encaje de un perfume con el viaje, de 0 a 1: media geometrica ponderada de
 * que parte de sus estaciones, contextos y momentos usa el viaje. Geometrica
 * para que un eje muy abierto (las cuatro estaciones) no lo compense otro.
 */
export function encajeConViaje(
  perfume: Pick<PerfumeCandidato, 'estaciones' | 'contextos' | 'momentos'>,
  viaje: PerfilViaje,
): number {
  const e = proporcion(perfume.estaciones, viaje.estaciones);
  const c = proporcion(perfume.contextos, viaje.contextos);
  const m = proporcion(perfume.momentos, viaje.momentos);
  if (e === 0 || c === 0 || m === 0) return 0;
  return e ** PESO_ESTACION * c ** PESO_CONTEXTO * m ** PESO_MOMENTO;
}

const costeDe = (encaje: number) =>
  COSTE_BASE + Math.round(PENALIZACION_SIN_ENCAJE * (1 - encaje));

function perfilDelViaje(requisitos: RequisitoViaje[], estacionesCompatibles: Estacion[]): PerfilViaje {
  const perfil: PerfilViaje = { estaciones: new Set(), contextos: new Set(), momentos: new Set() };
  for (const r of requisitos) {
    perfil.contextos.add(r.contextoId);
    // Un atemporal (el gimnasio) no pide momento ni estacion: no los añade.
    if (r.momento === null) continue;
    perfil.momentos.add(r.momento);
    for (const e of r.estaciones ?? estacionesCompatibles) perfil.estaciones.add(e);
  }
  return perfil;
}

/**
 * Orden de preferencia entre frascos que cubren lo mismo: primero el que mejor
 * valoras, luego el que mas usas, y el nombre como desempate para que dos
 * consultas iguales den la misma maleta.
 */
function compararPreferencia(a: PerfumeCandidato, b: PerfumeCandidato): number {
  return (
    (b.promedios?.valoracionMedia ?? 0) - (a.promedios?.valoracionMedia ?? 0) ||
    b.vecesUsado - a.vecesUsado ||
    a.nombre.localeCompare(b.nombre, 'es')
  );
}

const contarBits = (n: number): number => {
  let total = 0;
  for (let m = n; m !== 0; m &= m - 1) total += 1;
  return total;
};

/** Mismo conjunto de estaciones, venga en el orden que venga. */
const claveEstaciones = (estaciones: Estacion[]) => [...estaciones].sort().join(',');

/**
 * Los conjuntos de estaciones distintos, sin repetir. Es lo que hay que pasar
 * en `estacionesPorMomento` a partir de la estacion efectiva de cada dia.
 */
export function estacionesDistintas(porDia: Estacion[][]): Estacion[][] {
  const vistas = new Map<string, Estacion[]>();
  for (const estaciones of porDia) {
    if (estaciones.length === 0) continue;
    const clave = claveEstaciones(estaciones);
    if (!vistas.has(clave)) vistas.set(clave, estaciones);
  }
  return [...vistas.values()];
}

/** Dias de un viaje contando el de ida y el de vuelta. 0 si las fechas no casan. */
export function diasDeViaje(desde: string, hasta: string): number {
  const inicio = Date.parse(`${desde}T00:00:00Z`);
  const fin = Date.parse(`${hasta}T00:00:00Z`);
  if (!Number.isFinite(inicio) || !Number.isFinite(fin) || fin < inicio) return 0;
  return Math.round((fin - inicio) / 86_400_000) + 1;
}

function construirRequisitos(peticion: PeticionViaje): RequisitoViaje[] {
  const porMomento: Partial<Record<Momento, string[]>> =
    peticion.contextosPorMomento ??
    Object.fromEntries(
      (peticion.momentos?.length ? peticion.momentos : MOMENTOS_POR_DEFECTO).map((m) => [
        m,
        peticion.contextoIds ?? [],
      ]),
    );

  const atemporales = new Set(peticion.contextosAtemporales ?? []);
  const requisitos: RequisitoViaje[] = [];
  for (const momento of MOMENTOS_POR_DEFECTO) {
    const contextoIds = [...new Set(porMomento[momento] ?? [])];
    const tramos = peticion.estacionesPorMomento?.[momento]?.filter((e) => e.length > 0);
    for (const contextoId of contextoIds) {
      if (atemporales.has(contextoId)) {
        if (!requisitos.some((r) => r.contextoId === contextoId)) {
          requisitos.push({ contextoId, momento: null });
        }
      } else if (tramos && tramos.length > 0) {
        for (const estaciones of tramos) requisitos.push({ contextoId, momento, estaciones });
      } else {
        requisitos.push({ contextoId, momento });
      }
    }
  }
  return requisitos;
}

export function resolverViaje(peticion: PeticionViaje): ResultadoViaje {
  const requisitos = construirRequisitos(peticion);
  if (requisitos.length === 0) {
    return { frascos: [], sinCubrir: [], esOptimo: true, faltanParaMinimo: 0 };
  }

  // Mismos filtros duros que la recomendacion, y ordenados por preferencia para
  // que los desempates del algoritmo sean los que quiero.
  const candidatos = peticion.coleccion
    .filter((p) => p.estado === 'LO_TENGO' && !p.archivado)
    .sort(compararPreferencia);

  const cubreRequisito = (p: PerfumeCandidato, r: RequisitoViaje) =>
    p.contextos.includes(r.contextoId) &&
    (r.momento === null ||
      (p.momentos.includes(r.momento) &&
        p.estaciones.some((e) => (r.estaciones ?? peticion.estacionesCompatibles).includes(e))));

  const mascaras = candidatos.map((p) =>
    requisitos.reduce((m, r, i) => (cubreRequisito(p, r) ? m | (1 << i) : m), 0),
  );
  const perfil = perfilDelViaje(requisitos, peticion.estacionesCompatibles);

  // Requisitos que no cubre nadie: se apartan antes de resolver, o el problema
  // no tendria solucion y no sabriamos por que.
  const alcanzable = mascaras.reduce((m, sub) => m | sub, 0);
  const imposibles = requisitos.filter((_, i) => (alcanzable & (1 << i)) === 0);
  const objetivo = alcanzable;

  const utiles: Candidato[] = candidatos
    .map((perfume, i) => {
      const encaje = encajeConViaje(perfume, perfil);
      return { perfume, mascara: mascaras[i] as number, encaje, coste: costeDe(encaje) };
    })
    .filter((c) => c.mascara !== 0);

  const elegidos =
    requisitos.length <= MAXIMO_REQUISITOS_EXACTO
      ? cubrirExacto(utiles, objetivo)
      : cubrirVoraz(utiles, objetivo);

  const esOptimo = requisitos.length <= MAXIMO_REQUISITOS_EXACTO;

  // Tope de maleta: si lo elegido no cabe, se queda con los que mas cubren.
  const tope = peticion.maximoFrascos;
  const finales =
    tope !== undefined && elegidos.length > tope
      ? recortarAlTope(utiles, objetivo, tope)
      : elegidos;

  // Se reparte cada requisito al primer frasco que lo cubre, para que la lista
  // diga por que va cada uno y no se repita la misma razon tres veces.
  let yaCubierto = 0;
  const frascos: FrascoElegido[] = [];
  for (const { perfume, mascara, encaje } of finales) {
    const nuevos = mascara & ~yaCubierto;
    yaCubierto |= mascara;
    frascos.push({
      perfume,
      encaje,
      cubre: requisitos.filter((_, i) => (nuevos & (1 << i)) !== 0),
    });
  }

  const sinCubrir = [
    ...imposibles,
    ...requisitos.filter((r, i) => (yaCubierto & (1 << i)) === 0 && !imposibles.includes(r)),
  ];

  // Minimo pedido: si con menos ya se cubre todo, se completa con los que mas
  // aportan al viaje —cuanto cubren por lo bien que encajan, para que el
  // refuerzo tampoco sea siempre el mismo todoterreno— y, a igualdad, con el
  // que prefieres. Nunca con uno que no encaja en el viaje.
  // El tope de maleta manda sobre el minimo.
  const minimo = Math.min(peticion.minimoFrascos ?? 0, tope ?? Number.POSITIVE_INFINITY);
  let faltanParaMinimo = 0;
  if (frascos.length < minimo) {
    const refuerzos = utiles
      .filter((c) => !finales.includes(c))
      .sort(
        (a, b) =>
          contarBits(b.mascara) * b.encaje - contarBits(a.mascara) * a.encaje ||
          contarBits(b.mascara) - contarBits(a.mascara),
      )
      .slice(0, minimo - frascos.length);
    for (const { perfume, mascara, encaje } of refuerzos) {
      frascos.push({
        perfume,
        encaje,
        cubre: requisitos.filter((_, i) => (mascara & (1 << i)) !== 0),
        deRefuerzo: true,
      });
    }
    faltanParaMinimo = minimo - frascos.length;
  }

  return {
    frascos,
    sinCubrir,
    esOptimo: esOptimo && (tope === undefined || elegidos.length <= tope),
    faltanParaMinimo,
  };
}

type Candidato = { perfume: PerfumeCandidato; mascara: number; encaje: number; coste: number };

type Solucion = { elegidos: Candidato[]; coste: number };

/**
 * Cobertura de menor coste exacta.
 *
 * Solo se ramifica por los frascos que cubren el PRIMER requisito pendiente:
 * cualquier solucion tiene que incluir uno de ellos, asi que no se pierde el
 * optimo y el arbol se queda pequeño. A igual coste, menos frascos.
 */
function cubrirExacto(utiles: Candidato[], objetivo: number): Candidato[] {
  if (objetivo === 0) return [];

  const memoria = new Map<number, Solucion>();

  const resolver = (pendiente: number): Solucion => {
    if (pendiente === 0) return { elegidos: [], coste: 0 };
    const guardado = memoria.get(pendiente);
    if (guardado) return guardado;

    // El primer requisito pendiente, de menor indice.
    const primero = pendiente & -pendiente;

    let mejor: Solucion | null = null;
    for (const candidato of utiles) {
      if ((candidato.mascara & primero) === 0) continue;
      const resto = resolver(pendiente & ~candidato.mascara);
      const propuesta = {
        elegidos: [candidato, ...resto.elegidos],
        coste: candidato.coste + resto.coste,
      };
      if (
        mejor === null ||
        propuesta.coste < mejor.coste ||
        (propuesta.coste === mejor.coste && propuesta.elegidos.length < mejor.elegidos.length)
      ) {
        mejor = propuesta;
      }
    }

    // `utiles` esta ordenado por preferencia y se recorre en ese orden, asi que
    // entre dos soluciones iguales gana la que encontro antes.
    const resultado = mejor ?? { elegidos: [], coste: 0 };
    memoria.set(pendiente, resultado);
    return resultado;
  };

  return resolver(objetivo).elegidos;
}

/** Voraz: en cada paso, el frasco que cubre mas requisitos pendientes por unidad de coste. */
function cubrirVoraz(utiles: Candidato[], objetivo: number): Candidato[] {
  const elegidos: Candidato[] = [];
  let pendiente = objetivo;

  while (pendiente !== 0) {
    let mejor: Candidato | null = null;
    let mejorRatio = 0;
    for (const candidato of utiles) {
      const ratio = contarBits(candidato.mascara & pendiente) / candidato.coste;
      if (ratio > mejorRatio) {
        mejor = candidato;
        mejorRatio = ratio;
      }
    }
    if (!mejor) break;
    elegidos.push(mejor);
    pendiente &= ~mejor.mascara;
  }

  return elegidos;
}

/** Con tope de maleta: los N frascos que mas requisitos cubren entre todos. */
function recortarAlTope(utiles: Candidato[], objetivo: number, tope: number): Candidato[] {
  const elegidos: Candidato[] = [];
  let pendiente = objetivo;

  while (elegidos.length < tope && pendiente !== 0) {
    let mejor: Candidato | null = null;
    let mejorCuantos = 0;
    for (const candidato of utiles) {
      if (elegidos.includes(candidato)) continue;
      const cuantos = contarBits(candidato.mascara & pendiente);
      // Con la maleta llena manda cubrir; a igualdad, el que mejor encaja.
      if (cuantos > mejorCuantos || (cuantos === mejorCuantos && mejor && candidato.encaje > mejor.encaje)) {
        mejor = candidato;
        mejorCuantos = cuantos;
      }
    }
    if (!mejor) break;
    elegidos.push(mejor);
    pendiente &= ~mejor.mascara;
  }

  return elegidos;
}
