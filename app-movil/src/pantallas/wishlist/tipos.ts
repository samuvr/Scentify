/**
 * Las respuestas de la API que usa la pestaña Wishlist, comprobadas contra
 * `src/app/api/v1/wishlist`, `src/app/api/v1/evaluar`,
 * `src/servicios/pantalla-evaluar.ts` y `src/app/api/v1/vocabulario`.
 * Solo tipos: lo que se calcula viene del servidor.
 */
import type { EvaluacionCompra } from '@/dominio/evaluacion-compra';
import type { NivelReparto } from '@/dominio/reparto';
import type { Estacion, Momento } from '@/dominio/tipos';

export type { Estacion, Momento };

export type Prioridad = 'EN_EL_RADAR' | 'LO_QUIERO' | 'LO_NECESITO';

export type OrdenWishlist = 'prioridad' | 'antiguedad';

export type NivelNota = 'SALIDA' | 'CORAZON' | 'FONDO';

export interface NotaConNivel {
  nombre: string;
  nivel: NivelNota;
}

/** Una fila de la tabla `wishlist`, tal cual la serializa la API. */
interface FilaWishlist {
  id: string;
  nombre: string;
  marca: string;
  prioridad: Prioridad;
  /** Decimal de PostgreSQL: llega como texto («120.00»). */
  precioObjetivo: string | null;
  notas: string | null;
  fragranticaUrl: string | null;
  convertidoAPerfumeId: string | null;
  /** ISO. */
  creadoEn: string;
}

export interface Deseo extends FilaWishlist {
  notasFondo: string[];
}

export interface Conseguido extends FilaWishlist {
  convertidoAPerfumeId: string;
}

export interface RespuestaWishlist {
  deseos: Deseo[];
  conseguidos: Conseguido[];
}

/** POST y PUT de /wishlist. */
export interface RespuestaGuardarDeseo {
  id: string;
  aviso?: string | null;
}

export interface DatosDeseo {
  nombre: string;
  marca: string;
  prioridad: Prioridad;
  precioObjetivo?: number | null;
  notas?: string | null;
  fragranticaUrl?: string | null;
  notasFondo?: string[];
}

/* ----------------------------------------------------------- vocabulario */

export interface ContextoVocabulario {
  id: string;
  nombre: string;
  archivado: boolean;
  atemporal: boolean;
  momentos: Momento[];
  usosSemana: number | null;
}

export interface Vocabulario {
  contextos: ContextoVocabulario[];
  familias: { id: string; slug: string; nombre: string }[];
  notas: { id: string; nombre: string }[];
  marcas: string[];
}

/* ---------------------------------------------------------------- evaluar */

/** La ficha del catalogo que encaja (`fichaParaAlta` + `fotoUrl`). */
export interface FichaLlegada {
  id: string;
  nombre: string;
  marca: string;
  concentracion: string | null;
  anioLanzamiento: number | null;
  fragranticaUrl: string | null;
  fotoUrl: string | null;
  notas: NotaConNivel[];
  familiaIds: string[];
  estaciones: Estacion[];
  momentos: Momento[];
}

/** GET /evaluar */
export interface LlegadaEvaluar {
  iniciales: { nombre: string; marca: string; fragranticaUrl: string };
  deseo: {
    id: string;
    nombre: string;
    marca: string;
    prioridad: Prioridad;
    fragranticaUrl: string | null;
    notasFondo: string[];
  } | null;
  miFrascoId: string | null;
  ficha: FichaLlegada | null;
  sinFrecuencia: boolean;
}

/** POST /evaluar */
export interface RespuestaEvaluar {
  evaluacion: EvaluacionCompra;
  nombres: Record<string, string>;
  recuento: Record<NivelReparto, number>;
  titulo: string;
  resumen: string;
}

export type { EvaluacionCompra, NivelReparto };

/** «Me recuerda a», segun la respuesta de la IA. */
export interface ParecidoIa {
  nombre: string;
  marca: string | null;
}

/**
 * Lo marcado en «¿Merece la pena?» o en «Lo he comprado»: lo comun a las dos
 * pantallas, para pasar de una a la otra sin volver a marcar nada.
 */
export interface Marcas {
  nombre: string;
  marca: string;
  fichaId: string | null;
  fragranticaUrl: string;
  concentracion: string | null;
  anioLanzamiento: number | null;
  notas: NotaConNivel[];
  familiaIds: string[];
  estaciones: Estacion[];
  momentos: Momento[];
  contextoIds: string[];
  parecidos: ParecidoIa[];
}

/** POST /perfumes */
export interface RespuestaAlta {
  id: string;
  deseoConvertido: boolean;
}
