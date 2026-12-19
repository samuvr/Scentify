/**
 * La respuesta de `GET /api/v1/recomendacion` (ver `datosDeRecomendacion` en
 * src/servicios/pantallas.ts). Las recomendaciones y el motivo cuando no sale
 * ninguna son los tipos del dominio tal cual: viajan en JSON sin fechas.
 * Cada perfume recomendado trae ademas su `fotoUrl`.
 */
import type { ResultadoEstacionEfectiva } from '@/dominio/estacion';
import type { Recomendacion as RecomendacionDominio, SinRecomendacion } from '@/dominio/recomendacion';
import type { Estacion, Momento } from '@/dominio/tipos';

export type { Estacion, Momento, SinRecomendacion };

/** La del dominio, con la foto del perfume (la propia pide el token). */
export type Recomendacion = Omit<RecomendacionDominio, 'perfume'> & {
  perfume: RecomendacionDominio['perfume'] & { fotoUrl: string | null };
};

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
