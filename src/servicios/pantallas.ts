/**
 * Lo que enseña cada pantalla principal, montado en un solo sitio para la web
 * y para la app nativa (`/api/v1`): las dos ven la misma sugerencia, la misma
 * estacion y los mismos accesos rapidos.
 *
 * Devuelve datos planos (se serializan a JSON tal cual); los textos de
 * interfaz los pone cada cliente.
 */
import 'server-only';
import { admiteMomento, contextoParaMomento } from '@/dominio/contextos';
import { porQueNoHayRecomendacion, recomendar } from '@/dominio/recomendacion';
import { uuidOVacio } from '@/dominio/navegacion';
import { esDecant, ESTADOS_PERFUME, type Estacion, type Momento } from '@/dominio/tipos';
import {
  candidatosParaRecomendar,
  type FiltrosColeccion,
  coleccionParaRegistro,
  contextoHabitual,
  DIAS_HABITUAL,
  descartesDeHoy,
  listarContextos,
  perfumeHabitual,
  usadosRecientemente,
  usoDeAyer,
} from './consultas';
import {
  desplazarDias,
  ESPERA_CLIMA_PANTALLA_MS,
  esFinDeSemana,
  estacionEfectivaDe,
  hoyIso,
  momentoDeAhora,
  usosDelDia,
} from './usos';

/** Cuantas sugerencias trae Hoy: «↻» va pasando a la siguiente sin recargar. */
const SUGERENCIAS_HOY = 5;

/* ---------------------------------------------------------------- Hoy */

/** Pantalla Hoy: el registro del dia, lo ya puesto y la sugerencia. */
export async function datosDeHoy(userId: string, zona: string) {
  const hoy = hoyIso(zona);
  const momento = momentoDeAhora(zona);
  const finde = esFinDeSemana(hoy);
  const [
    contextos,
    coleccion,
    recientes,
    ayer,
    registrados,
    estacion,
    habitualDia,
    habitualNoche,
    candidatos,
    descartados,
    habitual,
  ] = await Promise.all([
    listarContextos(userId),
    coleccionParaRegistro(userId),
    usadosRecientemente(userId),
    usoDeAyer(userId, desplazarDias(hoy, -1)),
    usosDelDia(userId, hoy),
    estacionEfectivaDe(userId, hoy, momento, undefined, {
      esperaMaximaMs: ESPERA_CLIMA_PANTALLA_MS,
    }),
    contextoHabitual(userId, 'DIA', finde),
    contextoHabitual(userId, 'NOCHE', finde),
    candidatosParaRecomendar(userId),
    descartesDeHoy(userId, hoy),
    perfumeHabitual(userId, desplazarDias(hoy, -DIAS_HABITUAL)),
  ]);

  // La sugerencia del dia: el mismo motor que Sugerir, con el momento por la
  // hora y el contexto que el registro de un toque va a guardar. Sin lo que ya
  // se ha puesto hoy ni lo descartado con «Otro». Solo entre los contextos
  // que existen ahora: de noche, nunca la oficina.
  const contextoAhora = contextoParaMomento(
    contextos,
    momento,
    momento === 'DIA' ? habitualDia : habitualNoche,
  );
  const yaHoy = [...new Set(registrados.map((u) => u.perfumeId))];
  const sugerencias = contextoAhora
    ? recomendar({
        coleccion: candidatos,
        momento,
        contextoId: contextoAhora.id,
        estacionesCompatibles: estacion.estaciones,
        contextoAtemporal: contextoAhora.atemporal,
        hoy,
        descartados: [...descartados, ...yaHoy],
        nombreContexto: contextoAhora.nombre,
        limite: SUGERENCIAS_HOY,
      }).recomendaciones.map((r) => ({
        perfume: {
          id: r.perfume.id,
          nombre: r.perfume.nombre,
          marca: r.perfume.marca,
          spraysHabituales: r.perfume.promedios?.spraysHabituales ?? null,
        },
        motivo: r.motivo,
      }))
    : [];

  return {
    hoy,
    momento,
    estacion,
    contextos: contextos.map((c) => ({
      id: c.id,
      nombre: c.nombre,
      atemporal: c.atemporal,
      momentos: c.momentos,
    })),
    coleccion,
    recientes: recientes.map((p) => ({
      id: p.id,
      nombre: p.nombre,
      marca: p.marca,
      spraysHabituales: p.spraysHabituales,
    })),
    ayer,
    registrados,
    /** Ids de lo ya registrado hoy, para no ofrecerlo otra vez. */
    yaHoy,
    contextoPorMomento: { DIA: habitualDia, NOCHE: habitualNoche },
    sugerencias,
    /**
     * «Lo de siempre» (lo mismo que ofrece el aviso): el perfume mas usado en
     * los ultimos 30 dias, con su momento, contexto y sprays mas habituales.
     */
    habitual,
  };
}

/* ------------------------------------------------------- Recomendacion */

export interface PeticionRecomendacion {
  /** Sin el, lo que toca por la hora (o el dia, si es para mañana). */
  momento?: Momento | null;
  /** Sin el, o si no existe en ese momento, el habitual. */
  contextoId?: string | null;
  /** La estacion propuesta se puede sobrescribir a mano (7.1). */
  estaciones?: Estacion[] | null;
  paraManana?: boolean;
}

/** Pantalla Sugerir: la recomendacion para hoy o para mañana. */
export async function datosDeRecomendacion(
  userId: string,
  zona: string,
  peticion: PeticionRecomendacion = {},
) {
  const paraManana = peticion.paraManana === true;
  const fecha = paraManana ? desplazarDias(hoyIso(zona), 1) : hoyIso(zona);
  // Para mañana la hora de ahora no dice nada (se planifica de noche para el
  // dia siguiente), asi que se empieza por el dia.
  const momento: Momento = peticion.momento ?? (paraManana ? 'DIA' : momentoDeAhora(zona));
  const finde = esFinDeSemana(fecha);

  const [contextos, candidatos, descartados, estacionCalculada, habitualSinPedir] = await Promise.all([
    listarContextos(userId),
    candidatosParaRecomendar(userId),
    descartesDeHoy(userId, fecha),
    estacionEfectivaDe(userId, fecha, momento, paraManana ? 'mañana' : 'hoy', {
      esperaMaximaMs: ESPERA_CLIMA_PANTALLA_MS,
    }),
    // Sin contexto pedido, el habitual hace falta seguro: en paralelo.
    peticion.contextoId ? null : contextoHabitual(userId, momento, finde),
  ]);

  // Solo entre los que existen en ese momento: de noche, nunca la oficina. Un
  // contexto pedido que no existe ahora cae al habitual del momento.
  const pedido = contextos.find((c) => c.id === peticion.contextoId && admiteMomento(c, momento));
  const habitual = pedido
    ? null
    : peticion.contextoId
      ? await contextoHabitual(userId, momento, finde)
      : habitualSinPedir;
  const contextoElegido = contextoParaMomento(contextos, momento, pedido?.id ?? habitual);

  const forzadas = peticion.estaciones?.length ? peticion.estaciones : null;
  const estacionesCompatibles = forzadas ?? estacionCalculada.estaciones;

  const recomendaciones = contextoElegido
    ? recomendar({
        coleccion: candidatos,
        momento,
        contextoId: contextoElegido.id,
        estacionesCompatibles,
        contextoAtemporal: contextoElegido.atemporal,
        hoy: fecha,
        paraManana,
        descartados,
        nombreContexto: contextoElegido.nombre,
      }).recomendaciones
    : [];

  const sinRecomendacion =
    recomendaciones.length === 0 && contextoElegido
      ? porQueNoHayRecomendacion({
          coleccion: candidatos,
          momento,
          contextoId: contextoElegido.id,
          estacionesCompatibles,
          contextoAtemporal: contextoElegido.atemporal,
          descartados,
        })
      : null;

  return {
    fecha,
    paraManana,
    momento,
    contextos: contextos.map((c) => ({
      id: c.id,
      nombre: c.nombre,
      atemporal: c.atemporal,
      momentos: c.momentos,
    })),
    contextoElegido: contextoElegido
      ? { id: contextoElegido.id, nombre: contextoElegido.nombre, atemporal: contextoElegido.atemporal }
      : null,
    estacion: estacionCalculada,
    estacionesForzadas: forzadas,
    estacionesCompatibles,
    recomendaciones,
    /** Por que no sale nada, si no sale nada: cada causa tiene su salida. */
    sinRecomendacion,
  };
}

/* ------------------------------------------------------------ Coleccion */

const ORDENES = ['nombre', 'marca', 'ultimo-uso', 'mas-usado'] as const;

/**
 * Los filtros de la coleccion a partir de los parametros de la URL (los de la
 * web y los de la API son los mismos). Un valor desconocido se ignora: antes
 * tumbaba la pantalla.
 */
export function filtrosDeColeccion(p: Record<string, string | undefined>): FiltrosColeccion {
  const decants = p.tipo === 'decants';
  return {
    texto: p.q,
    tipo: decants ? 'decants' : 'frascos',
    estado: ESTADOS_PERFUME.find((e) => e === p.estado && esDecant(e) === decants),
    marca: p.marca,
    familiaId: uuidOVacio(p.familia),
    notaId: uuidOVacio(p.nota),
    contextoId: uuidOVacio(p.contexto),
    estacion: (['PRIMAVERA', 'VERANO', 'OTONO', 'INVIERNO'] as const).find((e) => e === p.estacion),
    momento: (['DIA', 'NOCHE'] as const).find((m) => m === p.momento),
    valoracionMinima: Number(p.valoracion) >= 1 ? Math.min(5, Number(p.valoracion)) : undefined,
    incluirArchivados: p.archivados === '1',
    orden: (ORDENES as readonly string[]).includes(p.orden ?? '')
      ? (p.orden as FiltrosColeccion['orden'])
      : 'nombre',
    sentido: (['asc', 'desc'] as const).find((d) => d === p.dir),
  };
}
