/**
 * Seccion 10.3 — Modo viaje, montado en un solo sitio para la web
 * (`/mas/viaje`) y para la app nativa (`GET /api/v1/viaje`): las dos calculan
 * la misma maleta con el mismo tiempo.
 *
 * La estacion se calcula con el tiempo del DESTINO, no con el de casa, y para
 * cada dia del viaje y cada momento: la noche refresca, y en un viaje largo el
 * tiempo cambia.
 *
 * Devuelve datos planos (se serializan a JSON tal cual). Las coordenadas del
 * destino se redondean siempre a dos decimales (~1 km), como promete la
 * politica de privacidad.
 */
import 'server-only';
import { admiteMomento } from '@/dominio/contextos';
import { calcularEstacionEfectiva, type ResultadoEstacionEfectiva } from '@/dominio/estacion';
import { fechaOVacia } from '@/dominio/navegacion';
import type { Estacion, Momento } from '@/dominio/tipos';
import { redondearCoordenada } from '@/dominio/ubicacion';
import { diasDeViaje, estacionesDistintas, resolverViaje } from '@/dominio/viaje';
import { leerConfiguracion } from './ajustes';
import { obtenerClima } from './clima';
import { candidatosParaRecomendar, listarContextos } from './consultas';
import { hoyIso } from './usos';

const NOMBRE_MOMENTO: Record<Momento, string> = { DIA: 'Día', NOCHE: 'Noche' };

const NOMBRE_ESTACION: Record<Estacion, string> = {
  PRIMAVERA: 'primavera',
  VERANO: 'verano',
  OTONO: 'otoño',
  INVIERNO: 'invierno',
};

/** Un viaje mas largo no cambia la maleta y solo multiplica las consultas. */
export const DIAS_MAXIMOS = 60;
/** Open-Meteo solo da prevision para los proximos 16 dias; despues, calendario. */
const DIAS_CON_PREVISION = 16;

const MS_DIA = 86_400_000;
const sumarDias = (iso: string, dias: number) =>
  new Date(Date.parse(`${iso}T00:00:00Z`) + dias * MS_DIA).toISOString().slice(0, 10);

export const nombrarEstaciones = (estaciones: Estacion[]) =>
  estaciones.map((e) => NOMBRE_ESTACION[e]).join(' / ');

/** Lo que pide el viaje: lo mismo que los parametros de la pagina, ya interpretados. */
export interface PeticionPlanViaje {
  desde?: string;
  hasta?: string;
  /** Contextos previstos de dia y de noche. Los que no existen en ese momento se ignoran. */
  dia?: string[];
  noche?: string[];
  minimo?: number;
  tope?: number;
  /** Sin destino, la ubicacion de casa (la fija de los ajustes o la de la conexion). */
  destino?: { lat: number; lon: number; etiqueta?: string } | null;
}

export interface OpcionesPlanViaje {
  /**
   * Se llama, antes de pedir el tiempo, con los contextos pedidos que no son de
   * la cuenta (o estan archivados). La web los ignora; la API responde 404.
   */
  siHayDesconocidos?: (ids: string[]) => void;
}

/** El plan de un viaje: el formulario ya resuelto, el tiempo de cada dia y la maleta. */
export async function planDeViaje(
  userId: string,
  zona: string,
  p: PeticionPlanViaje,
  opciones: OpcionesPlanViaje = {},
) {
  const [todos, coleccion, configuracion] = await Promise.all([
    listarContextos(userId),
    candidatosParaRecomendar(userId),
    leerConfiguracion(userId),
  ]);
  const contextos = todos.map((c) => ({
    id: c.id,
    nombre: c.nombre,
    atemporal: c.atemporal,
    momentos: c.momentos,
  }));

  const desconocidos = [...(p.dia ?? []), ...(p.noche ?? [])].filter(
    (id) => !contextos.some((c) => c.id === id),
  );
  if (desconocidos.length > 0) opciones.siHayDesconocidos?.([...new Set(desconocidos)]);

  // Solo los que existen en cada momento: un enlace viejo con la oficina de
  // noche no pide perfumes para algo que no va a pasar.
  const existeEn = (momento: Momento) => (id: string) =>
    contextos.some((c) => c.id === id && admiteMomento(c, momento));
  const contextosDia = (p.dia ?? []).filter(existeEn('DIA'));
  const contextosNoche = (p.noche ?? []).filter(existeEn('NOCHE'));
  const hayContextos = contextosDia.length > 0 || contextosNoche.length > 0;
  const { tope, minimo } = p;

  const hoy = hoyIso(zona);
  const desde = fechaOVacia(p.desde) ?? hoy;
  // Una vuelta anterior a la ida no tiene sentido: se toma como viaje de un dia.
  const hastaPedido = fechaOVacia(p.hasta);
  const hasta = hastaPedido && hastaPedido >= desde ? hastaPedido : desde;
  const dias = diasDeViaje(desde, hasta);
  const diasCalculados = Math.min(dias, DIAS_MAXIMOS);

  // Ubicacion del destino, si se ha indicado; si no, la de casa.
  const destino = p.destino
    ? {
        lat: redondearCoordenada(p.destino.lat),
        lon: redondearCoordenada(p.destino.lon),
        etiqueta: p.destino.etiqueta || 'Destino',
      }
    : configuracion.ubicacion;

  // Estacion de cada dia del viaje, de dia y de noche. El tiempo se pide solo
  // para los dias con prevision; los demas caen al calendario.
  const fechas = Array.from({ length: diasCalculados }, (_, i) => sumarDias(desde, i));
  const limitePrevision = sumarDias(hoy, DIAS_CON_PREVISION - 1);
  const climas = hayContextos
    ? await Promise.all(
        fechas.map((f) => (f <= limitePrevision ? obtenerClima(destino, f) : Promise.resolve(null))),
      )
    : [];
  const estacionesDe = (momento: Momento): ResultadoEstacionEfectiva[] =>
    fechas.map((f, i) =>
      calcularEstacionEfectiva({
        fecha: f,
        momento,
        clima: climas[i] ?? null,
        umbrales: configuracion.umbrales,
        etiquetaUbicacion: destino.etiqueta,
      }),
    );
  const porDia = hayContextos ? { DIA: estacionesDe('DIA'), NOCHE: estacionesDe('NOCHE') } : null;
  const tramos = porDia
    ? {
        DIA: estacionesDistintas(porDia.DIA.map((e) => e.estaciones)),
        NOCHE: estacionesDistintas(porDia.NOCHE.map((e) => e.estaciones)),
      }
    : null;

  const resultado =
    porDia && tramos
      ? resolverViaje({
          coleccion,
          contextosPorMomento: { DIA: contextosDia, NOCHE: contextosNoche },
          estacionesCompatibles: porDia.DIA[0]?.estaciones ?? [],
          contextosAtemporales: contextos.filter((c) => c.atemporal).map((c) => c.id),
          estacionesPorMomento: tramos,
          minimoFrascos: minimo,
          maximoFrascos: tope,
        })
      : null;

  // Resumen del tiempo: con un solo dia, la explicacion de siempre; con varios,
  // que estaciones salen de dia y de noche y si hay prevision o calendario.
  const resumenTiempo = (() => {
    if (!porDia || !tramos) return null;
    if (fechas.length === 1) return porDia.DIA[0]?.explicacion ?? null;
    const conPrevision = climas.filter(Boolean).length;
    const origen =
      conPrevision === 0
        ? 'Sin previsión para esas fechas: estación por calendario.'
        : conPrevision < fechas.length
          ? `Previsión para ${conPrevision} de ${fechas.length} días; el resto, por calendario.`
          : 'Con la previsión de todos los días.';
    const linea = (m: Momento) =>
      `${NOMBRE_MOMENTO[m]}: ${tramos[m].map(nombrarEstaciones).join(', luego ')}`;
    return `En ${destino.etiqueta}. ${linea('DIA')}. ${linea('NOCHE')}. ${origen}`;
  })();

  // El detalle por dia, para quien quiera pintarlo: la estacion de dia y de
  // noche con su explicacion, y si salio de la prevision o del calendario.
  const diasDelViaje = porDia
    ? fechas.map((fecha, i) => ({
        fecha,
        conPrevision: Boolean(climas[i]),
        DIA: porDia.DIA[i]!,
        NOCHE: porDia.NOCHE[i]!,
      }))
    : null;

  return {
    hoy,
    contextos,
    contextosDia,
    contextosNoche,
    desde,
    hasta,
    dias,
    diasCalculados,
    minimo: minimo ?? null,
    tope: tope ?? null,
    destino: { lat: destino.lat, lon: destino.lon, etiqueta: destino.etiqueta },
    /** Por momento, los conjuntos de estaciones distintos que salen a lo largo del viaje. */
    tramos,
    diasDelViaje,
    resumenTiempo,
    resultado,
  };
}

export type PlanDeViaje = Awaited<ReturnType<typeof planDeViaje>>;
