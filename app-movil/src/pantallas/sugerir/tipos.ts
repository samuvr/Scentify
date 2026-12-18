/**
 * La respuesta de `GET /api/v1/recomendacion` (ver `datosDeRecomendacion` en
 * src/servicios/pantallas.ts). Las recomendaciones y el motivo cuando no sale
 * ninguna son los tipos del dominio tal cual: viajan en JSON sin fechas.
 */
import type { ResultadoEstacionEfectiva } from '@/dominio/estacion';
import type { Recomendacion, SinRecomendacion } from '@/dominio/recomendacion';
import type { Estacion, Momento } from '@/dominio/tipos';

export type { Estacion, Momento, Recomendacion, SinRecomendacion };

export interface ContextoSugerir {
  id: string;
  nombre: string;
  atemporal: boolean;
  momentos: Momento[];
}

export interface RespuestaRecomendacion {
  /** 'AAAA-MM-DD': hoy, o mañana si se planifica. */
  fecha: string;
  paraManana: boolean;
  momento: Momento;
  contextos: ContextoSugerir[];
  contextoElegido: { id: string; nombre: string; atemporal: boolean } | null;
  estacion: ResultadoEstacionEfectiva;
  estacionesForzadas: Estacion[] | null;
  estacionesCompatibles: Estacion[];
  recomendaciones: Recomendacion[];
  sinRecomendacion: SinRecomendacion | null;
}

/** Lo que se pide: lo que no se elige lo decide el servidor (la hora, el habitual). */
export interface PeticionSugerir {
  manana: boolean;
  momento: Momento | null;
  contextoId: string | null;
  estaciones: Estacion[] | null;
}

/** Solo lo que hace falta de `GET /perfumes` para poner la foto. */
export interface RespuestaFotos {
  perfumes: { id: string; fotoUrl: string | null }[];
}

export const ESTACIONES: Estacion[] = ['PRIMAVERA', 'VERANO', 'OTONO', 'INVIERNO'];

export const NOMBRE_ESTACION: Record<Estacion, string> = {
  PRIMAVERA: 'Primavera',
  VERANO: 'Verano',
  OTONO: 'Otoño',
  INVIERNO: 'Invierno',
};

export const ESTACION_LEGIBLE: Record<Estacion, string> = {
  PRIMAVERA: 'primavera',
  VERANO: 'verano',
  OTONO: 'otoño',
  INVIERNO: 'invierno',
};
