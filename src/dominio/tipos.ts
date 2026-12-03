/**
 * Tipos compartidos por la logica de dominio.
 *
 * Todo lo que hay en `src/dominio/` son funciones puras: sin red, sin base de
 * datos y sin reloj implicito (la fecha siempre entra por parametro). Es lo que
 * permite que el mismo calculo corra en el servidor al guardar un uso y en el
 * cliente al encolarlo sin conexion, y que se pueda testear sin levantar nada.
 */

export type Estacion = 'PRIMAVERA' | 'VERANO' | 'OTONO' | 'INVIERNO';

export type Momento = 'DIA' | 'NOCHE';

/**
 * LO_TENGO y LO_TUVE son frascos. DECANT es lo que se tiene en pequeño (un
 * decant, una muestra, el probador de una tienda): se recomienda como un
 * frasco, pero vive en su propia pestaña de la coleccion. Al acabarse pasa a
 * DECANT_GASTADO, que sale de las sugerencias y conserva su historial.
 */
export type EstadoPerfume = 'LO_TENGO' | 'LO_TUVE' | 'DECANT' | 'DECANT_GASTADO';

export const ESTADOS_PERFUME: readonly EstadoPerfume[] = [
  'LO_TENGO',
  'LO_TUVE',
  'DECANT',
  'DECANT_GASTADO',
];

export const esEstadoPerfume = (valor: string): valor is EstadoPerfume =>
  (ESTADOS_PERFUME as readonly string[]).includes(valor);

/** Un decant, gastado o no: va en la pestaña Decants y no en la de frascos. */
export const esDecant = (estado: EstadoPerfume): boolean =>
  estado === 'DECANT' || estado === 'DECANT_GASTADO';

/**
 * Lo que se tiene y se puede poner hoy: el frasco que tengo y el decant que
 * no se ha acabado. Es el filtro duro de las sugerencias.
 */
export const loTengoParaPonerme = (estado: EstadoPerfume): boolean =>
  estado === 'LO_TENGO' || estado === 'DECANT';

export const ESTADO_LEGIBLE: Record<EstadoPerfume, string> = {
  LO_TENGO: 'Lo tengo',
  LO_TUVE: 'Lo tuve',
  DECANT: 'Decant',
  DECANT_GASTADO: 'Decant gastado',
};

export type DuracionPercibida = 'MENOS_2H' | 'DE_2_4H' | 'DE_4_6H' | 'DE_6_8H' | 'MAS_8H';

export type OrigenEstacion = 'TEMPERATURA' | 'CALENDARIO' | 'MANUAL';

/** Los cuatro valores posibles de idoneidad: round(100 * aciertos / 3). */
export type PorcentajeIdoneidad = 0 | 33 | 67 | 100;

export type EtiquetaIdoneidad = 'Nula' | 'Parcial' | 'Alta' | 'Total';

export type ColorIdoneidad = 'rojo' | 'ambar' | 'verde-claro' | 'verde';

/** Desglose por eje. Es lo que se guarda en `uso.idoneidad_detalle`. */
export interface EjesIdoneidad {
  momento: boolean;
  contexto: boolean;
  estacion: boolean;
  /**
   * El contexto era atemporal (el gimnasio): el momento y la estacion no
   * contaron y van a true. Se guarda para que el historico lo diga.
   */
  atemporal?: true;
}

/** Los tres ejes que puntuan, sin la marca de contexto atemporal. */
export type EjeIdoneidad = Exclude<keyof EjesIdoneidad, 'atemporal'>;

/** Promedios historicos de un perfume (seccion 4.3). */
export interface PromediosPerfume {
  /** Media de sprays redondeada. */
  spraysHabituales: number | null;
  /** Moda de `duracion_percibida`. */
  duracionEsperada: DuracionPercibida | null;
  /** Media de `valoracion_dia`. */
  valoracionMedia: number | null;
}

/** Lo que la logica necesita saber de un perfume para calcular idoneidad. */
export interface PerfumeIdoneidad {
  /** Momentos marcados por el usuario. Minimo uno. */
  momentos: Momento[];
  /** Ids de contexto marcados por el usuario. Minimo uno. */
  contextos: string[];
  /** Estaciones marcadas por el usuario. Minimo una. */
  estaciones: Estacion[];
}

/** Las condiciones concretas contra las que se evalua un perfume. */
export interface CondicionesUso {
  momento: Momento;
  contextoId: string;
  /** Conjunto compatible que devuelve la seccion 7.1, no una sola estacion. */
  estacionesCompatibles: Estacion[];
  /**
   * El contexto no depende de la hora ni de la estacion (el gimnasio): solo
   * cuenta si el perfume esta marcado para el.
   */
  contextoAtemporal?: boolean;
}
