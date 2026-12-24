/**
 * Las pantallas de analisis de la coleccion: Huecos (10.1) y Reparto, montadas
 * en un solo sitio para la web (`/mas/huecos`, `/mas/reparto`) y para la app
 * nativa (`GET /api/v1/analisis`), para que las dos vean lo mismo.
 *
 * Devuelve datos planos (se serializan a JSON tal cual: sin Map ni Date). Cada
 * combinacion o casilla trae ya el nombre de su contexto y su descripcion
 * legible, para que la app no tenga que cruzar ids.
 */
import 'server-only';
import { DIAS_FRECUENCIA_REAL, momentosDe, momentosPorContexto } from '@/dominio/contextos';
import {
  agruparPorContexto,
  detectarHuecos,
  ponderarHuecos,
  type Combinacion,
} from '@/dominio/huecos';
import { explicarPropuesta, huecosQueCierra, nombreDeValor } from '@/dominio/recategorizacion';
import { describirRotacion, repartoPorContexto, type CasillaReparto } from '@/dominio/reparto';
import type { PerfumeCandidato } from '@/dominio/recomendacion';
import type { Estacion, Momento } from '@/dominio/tipos';
import {
  candidatosParaRecomendar,
  frecuenciaRealDeContextos,
  listarContextos,
  usosPorCombinacion,
} from './consultas';
import { propuestasDeLaColeccion } from './recategorizacion';
import { desplazarDias, hoyIso } from './usos';

const NOMBRE_ESTACION: Record<Estacion, string> = {
  PRIMAVERA: 'Primavera',
  VERANO: 'Verano',
  OTONO: 'Otoño',
  INVIERNO: 'Invierno',
};

const NOMBRE_MOMENTO: Record<Momento, string> = { DIA: 'Día', NOCHE: 'Noche' };

/** Los huecos miran un año: las cuatro estaciones, y lo bastante cerca para ser lo de ahora. */
const DIAS_HUECOS_VIVIDOS = 365;

/** Cuantas propuestas de «Ya lo cubres sin saberlo» se enseñan. */
const MAXIMO_CUBRES_SIN_SABERLO = 5;

type Contexto = Awaited<ReturnType<typeof listarContextos>>[number];

const nombreDe = (contextos: readonly Contexto[]) => (id: string) =>
  contextos.find((c) => c.id === id)?.nombre ?? '—';

/* --------------------------------------------------------------- Huecos */

/** Una combinacion con lo necesario para pintarla y para apuntarla en la wishlist. */
export interface CombinacionDescrita extends Combinacion {
  nombreContexto: string;
  /** «Oficina · Invierno · Día»; en un atemporal, solo el contexto. */
  descripcion: string;
  /** «Invierno · Día», o «Cualquier día y estación» en un atemporal. */
  etiqueta: string;
  /** «Oficina + Invierno + Día»: lo que la web pone en `/mas/wishlist?hueco=`. */
  textoWishlist: string;
}

function describirCombinacion(
  c: Combinacion,
  nombreContexto: (id: string) => string,
): CombinacionDescrita {
  // Un contexto atemporal no tiene momento ni estacion: es una casilla sola.
  const momentoYEstacion =
    c.estacion && c.momento ? [NOMBRE_ESTACION[c.estacion], NOMBRE_MOMENTO[c.momento]] : [];
  const nombre = nombreContexto(c.contextoId);
  return {
    contextoId: c.contextoId,
    momento: c.momento,
    estacion: c.estacion,
    nombreContexto: nombre,
    descripcion: [nombre, ...momentoYEstacion].join(' · '),
    etiqueta: momentoYEstacion.join(' · ') || 'Cualquier día y estación',
    textoWishlist: [nombre, ...momentoYEstacion].join(' + '),
  };
}

function calcularHuecos(
  contextos: Contexto[],
  coleccion: PerfumeCandidato[],
  propuestas: Awaited<ReturnType<typeof propuestasDeLaColeccion>>,
  usosVividos: Awaited<ReturnType<typeof usosPorCombinacion>>,
  desde: string,
) {
  const contextoIds = contextos.map((c) => c.id);
  const atemporales = contextos.filter((c) => c.atemporal).map((c) => c.id);
  // La oficina de noche no es un hueco: es una combinacion que no existe.
  const soloEnUnMomento = momentosPorContexto(contextos);
  const nombreContexto = nombreDe(contextos);
  const describir = (c: Combinacion) => describirCombinacion(c, nombreContexto);

  // «Ya lo cubres sin saberlo»: marcas que tus usos respaldan y que cerrarian
  // huecos. Antes la pantalla pedia comprar lo que ya tenias.
  const cubresSinSaberlo = propuestas
    .filter((p) => p.accion === 'añadir')
    .map((p) => ({
      ...p,
      cierra: huecosQueCierra(coleccion, contextoIds, p, atemporales, soloEnUnMomento),
    }))
    .filter((p) => p.cierra > 0)
    .sort((a, b) => b.cierra - a.cierra)
    .slice(0, MAXIMO_CUBRES_SIN_SABERLO)
    .map((p) => {
      const nombreValor = nombreDeValor(p.eje, p.valor, nombreContexto);
      return { ...p, nombreValor, explicacion: explicarPropuesta(p, nombreValor) };
    });

  const resultado = detectarHuecos(coleccion, contextoIds, atemporales, soloEnUnMomento);
  const ponderados = ponderarHuecos(resultado, usosVividos, atemporales);

  return {
    contextos: contextos.map((c) => ({ id: c.id, nombre: c.nombre })),
    /** Primer dia de la ventana de los usos vividos (un año hasta hoy). */
    desde,
    porcentaje: Math.round((100 * resultado.cubiertas) / (resultado.totalCombinaciones || 1)),
    cubiertas: resultado.cubiertas,
    totalCombinaciones: resultado.totalCombinaciones,
    totalHuecos: resultado.huecos.length,
    /** % de los usos del ultimo año en una situacion cubierta; null sin usos. */
    coberturaReal: ponderados.coberturaReal,
    cubresSinSaberlo,
    /** Huecos en los que te has encontrado, de mas a menos usos. */
    vividos: ponderados.vividos.map((h) => ({ ...describir(h), usos: h.usos })),
    /** Huecos que no has vivido, por contexto (en el orden de los contextos). */
    teoricos: [...agruparPorContexto(ponderados.teoricos).entries()].map(([contextoId, huecos]) => ({
      contextoId,
      nombre: nombreContexto(contextoId),
      huecos: huecos.map(describir),
    })),
    totalTeoricos: ponderados.teoricos.length,
    /** Cubiertas por un solo frasco. */
    frageles: resultado.frageles.map((c) => ({ ...describir(c), cuantos: c.cuantos })),
  };
}

export type DatosHuecos = ReturnType<typeof calcularHuecos>;

/* -------------------------------------------------------------- Reparto */

export interface CasillaDescrita extends CasillaReparto {
  nombreContexto: string;
  /** [contexto, momento, estacion], o solo el contexto si es atemporal. */
  partes: string[];
  /** «Oficina · Día · Invierno». */
  descripcion: string;
  /** «Oficina + Día + Invierno»: lo que la web pone en `/mas/wishlist?hueco=`. */
  textoWishlist: string;
  /** «cada ~3 semanas»; null sin frascos o sin uso. */
  rotacion: string | null;
  /** «al 40 % del resto · cada ~12 semanas»; vacio si no hay nada que decir. */
  detalle: string;
}

function describirCasilla(
  c: CasillaReparto,
  nombreContexto: (id: string) => string,
): CasillaDescrita {
  const nombre = nombreContexto(c.contextoId);
  // Un contexto atemporal no tiene momento ni estacion: es una casilla sola.
  const partes =
    c.momento && c.estacion
      ? [nombre, NOMBRE_MOMENTO[c.momento], NOMBRE_ESTACION[c.estacion]]
      : [nombre];
  const rotacion = c.diasEntreUsos !== null ? describirRotacion(c.diasEntreUsos) : null;
  return {
    ...c,
    nombreContexto: nombre,
    partes,
    descripcion: partes.join(' · '),
    textoWishlist: partes.join(' + '),
    rotacion,
    detalle: [c.cobertura !== null ? `al ${Math.round(100 * c.cobertura)} % del resto` : null, rotacion]
      .filter(Boolean)
      .join(' · '),
  };
}

function calcularReparto(
  contextos: Contexto[],
  coleccion: PerfumeCandidato[],
  real: Awaited<ReturnType<typeof frecuenciaRealDeContextos>>,
) {
  const { casillas: brutas, frascos } = repartoPorContexto(coleccion, contextos);
  const nombreContexto = nombreDe(contextos);
  const casillas = brutas.map((c) => describirCasilla(c, nombreContexto));

  const cobertura = (c: CasillaReparto) => c.cobertura ?? 1;
  const holgadas = casillas
    .filter((c) => c.nivel === 'holgada')
    .sort((a, b) => cobertura(b) - cobertura(a));
  const porReforzar = casillas
    .filter((c) => c.nivel === 'vacia' || c.nivel === 'escasa')
    .sort((a, b) => cobertura(a) - cobertura(b) || (b.usosSemana ?? 0) - (a.usosSemana ?? 0));
  const juzgadas = casillas.filter((c) => c.nivel !== 'sin-uso' && c.nivel !== 'sin-frecuencia');

  return {
    /** Dias que mira la frecuencia real de cada contexto. */
    diasFrecuenciaReal: DIAS_FRECUENCIA_REAL,
    /** Frascos que entran en el calculo. */
    frascos,
    /** Vacias o escasas, de la que mas se queda atras a la que menos. */
    porReforzar,
    /** Bastante por delante del resto, de mas a menos. */
    holgadas,
    /** Hay casillas juzgadas y ninguna va claramente por detras ni por delante. */
    equilibrado: juzgadas.length > 0 && holgadas.length === 0 && porReforzar.length === 0,
    /** Cada contexto con su frecuencia dicha, la real y sus casillas. */
    contextos: contextos.map((c) => {
      const momentos = momentosDe(c);
      const deVerdad = real.get(c.id);
      return {
        id: c.id,
        nombre: c.nombre,
        atemporal: c.atemporal,
        momentos,
        usosSemana: c.usosSemana,
        pctNoche: c.pctNoche,
        /** Existe de dia y de noche: tiene sentido hablar de su % de noche. */
        conNoche: !c.atemporal && momentos.length === 2,
        /** La de los ultimos 90 dias; sin usos, 0 y sin % de noche. */
        real: { usosSemana: deVerdad?.usosSemana ?? 0, pctNoche: deVerdad?.pctNoche ?? null },
        casillas: casillas.filter((casilla) => casilla.contextoId === c.id),
      };
    }),
    /** Contextos sin frecuencia dicha: no se juzga su reparto. */
    sinFrecuencia: contextos
      .filter((c) => c.usosSemana === null)
      .map((c) => ({ id: c.id, nombre: c.nombre })),
  };
}

export type DatosReparto = ReturnType<typeof calcularReparto>;

/* ---------------------------------------------------------- Servicios */

/** Pantalla Huecos. `zona` decide que dia es hoy (y con el, la ventana de un año). */
export async function datosDeHuecos(userId: string, zona: string): Promise<DatosHuecos> {
  const hoy = hoyIso(zona);
  const desde = desplazarDias(hoy, -(DIAS_HUECOS_VIVIDOS - 1));
  const leida = candidatosParaRecomendar(userId);
  const [contextos, coleccion, propuestas, usosVividos] = await Promise.all([
    listarContextos(userId),
    leida,
    propuestasDeLaColeccion(userId, hoy, undefined, leida),
    usosPorCombinacion(userId, desde),
  ]);
  return calcularHuecos(contextos, coleccion, propuestas, usosVividos, desde);
}

/** Pantalla Reparto. `zona` decide que dia es hoy (la ventana de la frecuencia real). */
export async function datosDeReparto(userId: string, zona: string): Promise<DatosReparto> {
  const hoy = hoyIso(zona);
  const [contextos, coleccion, real] = await Promise.all([
    listarContextos(userId),
    candidatosParaRecomendar(userId),
    frecuenciaRealDeContextos(userId, hoy),
  ]);
  return calcularReparto(contextos, coleccion, real);
}

/** Las dos a la vez (la pantalla Analisis de la app), leyendo una sola vez lo comun. */
export async function datosDeAnalisis(userId: string, zona: string) {
  const hoy = hoyIso(zona);
  const desde = desplazarDias(hoy, -(DIAS_HUECOS_VIVIDOS - 1));
  const leida = candidatosParaRecomendar(userId);
  const [contextos, coleccion, propuestas, usosVividos, real] = await Promise.all([
    listarContextos(userId),
    leida,
    propuestasDeLaColeccion(userId, hoy, undefined, leida),
    usosPorCombinacion(userId, desde),
    frecuenciaRealDeContextos(userId, hoy),
  ]);
  return {
    hoy,
    huecos: calcularHuecos(contextos, coleccion, propuestas, usosVividos, desde),
    reparto: calcularReparto(contextos, coleccion, real),
  };
}
