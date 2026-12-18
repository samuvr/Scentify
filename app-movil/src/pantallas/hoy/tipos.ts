/**
 * Las respuestas de la API que usa la pestaña Hoy, copiadas de los servicios
 * (`src/servicios/pantallas.ts` → `datosDeHoy`, `pantalla-calendario.ts`,
 * `usos.ts` → `usosDelDia` y `previsualizarIdoneidad`, `consultas.ts` →
 * `buscarEnCatalogo` y `fichaParaAlta`). Si cambia un servicio, cambia aqui.
 */
import type { ResultadoEstacionEfectiva } from '@/dominio/estacion';
import type { Idoneidad } from '@/dominio/idoneidad';
import type { DiaCalendario } from '@/dominio/calendario';
import type {
  DuracionPercibida,
  EjesIdoneidad,
  Estacion,
  EstadoPerfume,
  Momento,
  PromediosPerfume,
} from '@/dominio/tipos';

export type { DuracionPercibida, EjesIdoneidad, Estacion, EstadoPerfume, Momento };

export interface ContextoHoy {
  id: string;
  nombre: string;
  atemporal: boolean;
  momentos: Momento[];
}

/** Un frasco de la coleccion activa, para buscar en el propio movil. */
export interface PerfumeRegistrable {
  id: string;
  nombre: string;
  marca: string;
  /** `ficha.busquedaNormalizada`: nombre y marca sin acentos. */
  clave: string;
  decant: boolean;
  spraysHabituales: number | null;
}

/** Lo minimo para registrar con un toque. */
export interface PerfumeBreve {
  id: string;
  nombre: string;
  marca: string;
  spraysHabituales?: number | null;
  decant?: boolean;
}

export interface UsoDeAyer {
  perfumeId: string;
  nombre: string;
  marca: string;
  momento: Momento;
  contextoId: string;
  contexto: string;
  sprays: number | null;
}

/**
 * «Lo de siempre» (`perfumeHabitual`): el perfume mas usado en los ultimos 30
 * dias, con su momento, contexto y sprays mas habituales. Lo mismo que ofrece
 * el boton «Lo de siempre» del aviso de la mañana.
 */
export interface UsoHabitual {
  perfumeId: string;
  nombre: string;
  momento: Momento;
  contextoId: string;
  contexto: string;
  sprays: number | null;
}

/** Un uso ya guardado, con la forma de la tarjeta de la web. */
export interface UsoRegistrado {
  id: string;
  perfumeId: string;
  nombre: string;
  marca: string;
  momento: Momento;
  contexto: string;
  sprays: number | null;
  duracionPercibida: DuracionPercibida | null;
  valoracionDia: number | null;
  comentario: string | null;
  idoneidadPct: number;
  idoneidadDetalle: EjesIdoneidad;
  estacionEfectiva: Estacion | null;
  estadoPerfume: EstadoPerfume;
}

export interface SugerenciaHoy {
  perfume: { id: string; nombre: string; marca: string; spraysHabituales: number | null };
  motivo: string;
}

/** `GET /hoy`. */
export interface DatosHoy {
  hoy: string;
  momento: Momento;
  estacion: ResultadoEstacionEfectiva;
  contextos: ContextoHoy[];
  coleccion: PerfumeRegistrable[];
  recientes: { id: string; nombre: string; marca: string; spraysHabituales: number | null }[];
  ayer: UsoDeAyer | null;
  registrados: UsoRegistrado[];
  yaHoy: string[];
  contextoPorMomento: Record<Momento, string | null>;
  sugerencias: SugerenciaHoy[];
  /** Sin historial, null. Falta en la cache de versiones anteriores. */
  habitual?: UsoHabitual | null;
}

/** `GET /calendario?mes=`. */
export interface DatosCalendario {
  mes: string;
  hoy: string;
  mesActual: string;
  anterior: string;
  siguiente: string;
  diaSemanaInicial: number;
  dias: DiaCalendario[];
  registrados: number;
  sinRegistro: number;
}

/** `GET /calendario/:fecha`. */
export interface DatosDia {
  fecha: string;
  hoy: string;
  esHoy: boolean;
  pasado: boolean;
  anterior: string;
  siguiente: string;
  usos: UsoRegistrado[];
}

/** `GET /idoneidad`. */
export interface Previsualizacion {
  idoneidad: Idoneidad;
  estacion: ResultadoEstacionEfectiva;
}

/** Lo que usa Hoy de `GET /perfumes/:id` (la ficha entera trae mucho mas). */
export interface ResumenPerfume {
  perfume: { id: string; estado: EstadoPerfume };
  promedios: PromediosPerfume;
  historial: { id: string; fecha: string }[];
}

/** `GET /catalogo?q=` → `resultados`. */
export interface FichaEncontrada {
  id: string;
  nombre: string;
  marca: string;
  concentracion: string | null;
  anioLanzamiento: number | null;
  fragranticaUrl: string | null;
  fotoUrl: string | null;
  /** El frasco propio de esa ficha, si ya lo tengo (un decant no cuenta). */
  miPerfumeId: string | null;
  personas: number;
}

/** `GET /catalogo?id=` → `ficha`. */
export interface FichaParaAlta {
  id: string;
  nombre: string;
  marca: string;
  concentracion: string | null;
  anioLanzamiento: number | null;
  fragranticaUrl: string | null;
  fotoUrl: string | null;
  notas: { nombre: string; nivel: 'SALIDA' | 'CORAZON' | 'FONDO' }[];
  familiaIds: string[];
  estaciones: Estacion[];
  momentos: Momento[];
}

/** `POST /usos` y `PUT /usos/:id`. */
export interface ResultadoRegistro {
  id: string;
  idoneidad: Idoneidad;
  estacion: ResultadoEstacionEfectiva;
  yaExistia: boolean;
}
