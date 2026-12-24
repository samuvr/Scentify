/**
 * Las respuestas de la API que usa la pestaña Colección, copiadas de los
 * servicios: `consultas.ts` → `listarColeccion`, `fichaDePerfume`,
 * `buscarEnCatalogo`, `fichaParaAlta`; `recategorizacion.ts` →
 * `propuestasDeLaColeccion`; `lote.ts` → `guardarLote` y `loQueYaTengo`; y
 * las rutas de `src/app/api/v1/perfumes`, `catalogo` y `vocabulario`. Si
 * cambia un servicio, cambia aqui.
 */
import type { Parecido } from '@/dominio/parecidos-puro';
import type { PropuestaMarca } from '@/dominio/recategorizacion';
import type {
  DuracionPercibida,
  EjesIdoneidad,
  Estacion,
  EstadoPerfume,
  Momento,
} from '@/dominio/tipos';

export type { DuracionPercibida, EjesIdoneidad, Estacion, EstadoPerfume, Momento, Parecido };

export type Nivel = 'SALIDA' | 'CORAZON' | 'FONDO';

export type Concentracion = 'EDC' | 'EDT' | 'EDP' | 'EXTRAIT' | 'PARFUM' | 'ACEITE' | 'OTRO';

/* ------------------------------------------------------------ la lista */

/** Una fila de `GET /perfumes`. */
export interface PerfumeDeLista {
  id: string;
  nombre: string;
  marca: string;
  estado: EstadoPerfume;
  archivado: boolean;
  valoracion: number | null;
  concentracion: Concentracion | null;
  fichaId: string;
  /** Null si nunca se ha usado (sale de un left join). */
  vecesUsado: number | null;
  ultimoUso: string | null;
  /** Por relevancia: la primera con tono pinta el filete. */
  familias: { slug: string; nombre: string }[];
  fotoUrl: string | null;
}

export interface RespuestaColeccion {
  perfumes: PerfumeDeLista[];
  /** Cuantos saldrian con los archivados, cuando no sale ninguno. */
  archivadosQueCoinciden: number;
}

/* ------------------------------------------------------------- la ficha */

export interface UsoDelHistorial {
  id: string;
  fecha: string;
  momento: Momento;
  contextoId: string;
  contexto: string;
  sprays: number | null;
  duracionPercibida: DuracionPercibida | null;
  valoracionDia: number | null;
  idoneidadPct: number;
  idoneidadDetalle: EjesIdoneidad;
  estacionEfectiva: Estacion;
  comentario: string | null;
}

export interface PropuestaDePerfume extends PropuestaMarca {
  perfumeId: string;
  nombre: string;
  marca: string;
}

/** `GET /perfumes/:id`. */
export interface FichaPerfume {
  perfume: {
    id: string;
    fichaId: string;
    estado: EstadoPerfume;
    archivado: boolean;
    volumenMl: number | null;
    fechaCompra: string | null;
    valoracion: number | null;
    notasPersonales: string | null;
    actualizadoEn: string;
    tieneFoto: boolean;
    nombre: string;
    marca: string;
    concentracion: Concentracion | null;
    anioLanzamiento: number | null;
    fragranticaUrl: string | null;
    fotoDeFichaEn: string | null;
  };
  /** Cuantas personas mas tienen este perfume y veran lo que se cambie en la ficha. */
  compartidaCon: number;
  /** Lo comun solo lo cambia quien administra. Falta en lo guardado por versiones anteriores. */
  fichaEditable?: boolean;
  notas: { id: string; nombre: string; nivel: Nivel; orden: number }[];
  familias: { id: string; nombre: string; orden: number }[];
  parecidos: { leidosEn: string; perfumes: Parecido[] } | null;
  /** Ids de contexto. */
  contextos: string[];
  estaciones: Estacion[];
  momentos: Momento[];
  promedios: {
    vecesUsado: number;
    ultimoUso: string | null;
    spraysHabituales: number | null;
    valoracionMedia: number | null;
    duracionEsperada: DuracionPercibida | null;
  };
  historial: UsoDelHistorial[];
  contextoMasFrecuente: string | null;
  estacionMasFrecuente: Estacion | null;
  fotoUrl: string | null;
  propuestas: PropuestaDePerfume[];
}

/* ---------------------------------------------------------- vocabulario */

export interface ContextoDeVocabulario {
  id: string;
  nombre: string;
  atemporal: boolean;
  momentos: Momento[];
  orden: number;
}

export interface Familia {
  id: string;
  slug: string;
  nombre: string;
}

/** `GET /vocabulario`. */
export interface Vocabulario {
  contextos: ContextoDeVocabulario[];
  familias: Familia[];
  notas: { id: string; nombre: string }[];
  marcas: string[];
}

/* ------------------------------------------------------------- catalogo */

/** Una ficha de `GET /catalogo?q=`. */
export interface ResultadoCatalogo {
  id: string;
  nombre: string;
  marca: string;
  concentracion: Concentracion | null;
  anioLanzamiento: number | null;
  /** El frasco que ya tengo con esta ficha (los decants no cuentan). */
  miPerfumeId: string | null;
  /** Cuanta gente la tiene. */
  personas: number;
  fotoUrl: string | null;
}

/** `GET /catalogo?id=`: lo que rellena el alta. */
export interface FichaParaAlta {
  id: string;
  nombre: string;
  marca: string;
  concentracion: Concentracion | null;
  anioLanzamiento: number | null;
  fragranticaUrl: string | null;
  fotoEn: string | null;
  notas: { nombre: string; nivel: Nivel }[];
  familiaIds: string[];
  estaciones: Estacion[];
  momentos: Momento[];
  fotoUrl: string | null;
}

/* ------------------------------------------------------------ escrituras */

/** El cuerpo de `POST /perfumes` y `PUT /perfumes/:id` (`esquemaPerfume`). */
export interface CuerpoPerfume {
  fichaId?: string | null;
  nombre: string;
  marca: string;
  concentracion: Concentracion | null;
  anioLanzamiento: number | null;
  volumenMl: number | null;
  fechaCompra: string | null;
  estado: EstadoPerfume;
  valoracion: number | null;
  notasPersonales: string | null;
  /** Sin el campo se queda la que hubiera; null la quita. */
  foto?: string | null;
  fragranticaUrl: string | null;
  parecidos?: Parecido[];
  /** La búsqueda con IA de la que sale: el servidor saca de ella el resumen y las fuentes. */
  llamadaIaId?: string;
  notas: { nombre: string; nivel: Nivel; orden: number }[];
  familiaIds: string[];
  contextoIds: string[];
  estaciones: Estacion[];
  momentos: Momento[];
  confirmarDuplicado?: boolean;
  deseoId?: string | null;
}

export type ResultadoDelLote =
  | { ok: true; destino: 'COLECCION' | 'WISHLIST'; id: string }
  | { ok: false; error: string; duplicado?: string };
