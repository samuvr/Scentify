/**
 * Formas de las respuestas que usa la pestaña Tú, copiadas de los servicios
 * del servidor (src/servicios/estadisticas.ts, pantalla-analisis.ts,
 * pantalla-viaje.ts, ajustes.ts y recordatorio.ts) tal y como llegan en JSON.
 */
import type { Comparacion, DesgloseAcierto, Indicadores, Periodo, RangoFechas } from '@/dominio/estadisticas';
import type { EjeMarca } from '@/dominio/recategorizacion';
import type { NivelReparto } from '@/dominio/reparto';
import type { UmbralesEstacion } from '@/dominio/estacion';
import type { DuracionPercibida, Estacion, Momento, OrigenEstacion, PromediosPerfume } from '@/dominio/tipos';

export type { Periodo, RangoFechas, Comparacion, Indicadores, DesgloseAcierto, UmbralesEstacion };

/* --------------------------------------------------------- estadisticas */

export interface Propuesta {
  eje: EjeMarca;
  valor: string;
  accion: 'añadir' | 'quitar';
  motivo: 'usos' | 'sin-uso' | 'descartes';
  usos: number;
  valoracionMedia: number | null;
  valorados: number;
  descartes: number;
  dias: number;
  peso: number;
  perfumeId: string;
  nombre: string;
  marca: string;
}

export interface Estadisticas {
  indicadores: Indicadores;
  comparativa: Record<keyof Indicadores, Comparacion>;
  ranking: { id: string; nombre: string; marca: string; usos: number }[];
  sinUsar: { id: string; nombre: string; marca: string; ultimoUso: string | null }[];
  porFamilia: { nombre: string; usos: number }[];
  porNota: { nombre: string; usos: number }[];
  porContexto: { nombre: string; usos: number }[];
  porMomento: { momento: Momento; usos: number }[];
  /**
   * En el servidor es un Map: hoy llega como `{}` al pasar a JSON. Si algun
   * dia llega como objeto `{ fecha: registros }`, se pinta.
   */
  heatmap: Record<string, number> | null;
  promedios: {
    spraysMedios: number | null;
    duracionMasFrecuente: DuracionPercibida | null;
    valoracionMedia: number | null;
  };
  porEstacion: { estacion: Estacion; usos: number }[];
  totalColeccion: number;
  desgloseAcierto: DesgloseAcierto;
  masFallados: { id: string; nombre: string; marca: string; fallos: number }[];
}

export interface RespuestaEstadisticas {
  rango: RangoFechas;
  estadisticas: Estadisticas;
  propuestas: Propuesta[];
}

export interface FiltroEstadisticas {
  periodo: Periodo;
  desde?: string;
  hasta?: string;
  momento?: Momento;
  contexto?: string;
}

/* -------------------------------------------------------------- analisis */

export interface Combinacion {
  contextoId: string;
  momento: Momento | null;
  estacion: Estacion | null;
  nombreContexto: string;
  descripcion: string;
  etiqueta: string;
  textoWishlist: string;
}

export interface CubreSinSaberlo extends Propuesta {
  cierra: number;
  nombreValor: string;
  explicacion: string;
}

export interface Huecos {
  contextos: { id: string; nombre: string }[];
  desde: string;
  porcentaje: number;
  cubiertas: number;
  totalCombinaciones: number;
  totalHuecos: number;
  coberturaReal: number | null;
  cubresSinSaberlo: CubreSinSaberlo[];
  vividos: (Combinacion & { usos: number })[];
  teoricos: { contextoId: string; nombre: string; huecos: Combinacion[] }[];
  totalTeoricos: number;
  frageles: (Combinacion & { cuantos: number })[];
}

export interface Casilla {
  contextoId: string;
  momento: Momento | null;
  estacion: Estacion | null;
  cuantos: number;
  esperado: number | null;
  cobertura: number | null;
  usosSemana: number | null;
  diasEntreUsos: number | null;
  nivel: NivelReparto;
  nombreContexto: string;
  partes: string[];
  descripcion: string;
  textoWishlist: string;
  rotacion: string | null;
  detalle: string;
}

export interface ContextoReparto {
  id: string;
  nombre: string;
  atemporal: boolean;
  momentos: Momento[];
  usosSemana: number | null;
  pctNoche: number;
  conNoche: boolean;
  real: { usosSemana: number; pctNoche: number | null };
  casillas: Casilla[];
}

export interface Reparto {
  diasFrecuenciaReal: number;
  frascos: number;
  porReforzar: Casilla[];
  holgadas: Casilla[];
  equilibrado: boolean;
  contextos: ContextoReparto[];
  sinFrecuencia: { id: string; nombre: string }[];
}

export interface RespuestaAnalisis {
  hoy: string;
  huecos: Huecos;
  reparto: Reparto;
}

/* ----------------------------------------------------------------- viaje */

export interface ContextoBreve {
  id: string;
  nombre: string;
  atemporal: boolean;
  momentos: Momento[];
}

export interface RequisitoViaje {
  contextoId: string;
  momento: Momento | null;
  estaciones?: Estacion[];
}

export interface EstacionDelDia {
  estaciones: Estacion[];
  dominante: Estacion;
  origen: OrigenEstacion;
  temperaturaUsada: number | null;
  ajusteBochorno: boolean;
  explicacion: string;
}

export interface FrascoViaje {
  perfume: {
    id: string;
    nombre: string;
    marca: string;
    promedios?: PromediosPerfume;
  };
  encaje: number;
  cubre: RequisitoViaje[];
  deRefuerzo?: boolean;
}

export interface RespuestaViaje {
  hoy: string;
  contextos: ContextoBreve[];
  contextosDia: string[];
  contextosNoche: string[];
  desde: string;
  hasta: string;
  dias: number;
  diasCalculados: number;
  minimo: number | null;
  tope: number | null;
  destino: { lat: number; lon: number; etiqueta: string };
  tramos: Record<Momento, Estacion[][]> | null;
  diasDelViaje: { fecha: string; conPrevision: boolean; DIA: EstacionDelDia; NOCHE: EstacionDelDia }[] | null;
  resumenTiempo: string | null;
  resultado: {
    frascos: FrascoViaje[];
    sinCubrir: RequisitoViaje[];
    esOptimo: boolean;
    faltanParaMinimo: number;
  } | null;
}

export interface Lugar {
  lat: number;
  lon: number;
  etiqueta: string;
}

export interface PeticionViaje {
  desde: string;
  hasta: string;
  dia: string[];
  noche: string[];
  minimo: number | null;
  tope: number | null;
  destino: Lugar | null;
}

/* --------------------------------------------------------------- ajustes */

export interface ContextoAjustes {
  id: string;
  slug: string;
  nombre: string;
  orden: number;
  archivado: boolean;
  atemporal: boolean;
  momentos: Momento[];
  usosSemana: number | null;
  pctNoche: number;
}

export interface Recordatorio {
  activo: boolean;
  hora: number;
  cierre: boolean;
}

export interface RespuestaAjustes {
  ubicacion: { lat: number; lon: number; etiqueta: string };
  modoUbicacion: 'auto' | 'fija';
  ubicacionDetectada: boolean;
  umbrales: UmbralesEstacion;
  contextos: ContextoAjustes[];
  recordatorio: Recordatorio & { horaMaxima: number };
}

export interface Yo {
  id: string;
  email: string;
  tieneContrasena: boolean;
  conGoogle: boolean;
}
