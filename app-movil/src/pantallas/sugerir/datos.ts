/**
 * Datos de Sugerir: la recomendacion (con la cache persistida, para que la
 * pestaña abra al instante con lo ultimo que se vio) y las fotos de la
 * coleccion, que la respuesta de la recomendacion no trae.
 */
import { keepPreviousData, useQuery } from '@tanstack/react-query';
import { useMemo } from 'react';
import { consulta, get, zonaDelMovil } from '~/api/cliente';
import { claves } from '~/datos/consultas';
import { elegirZona, fechaEnZona } from '@/dominio/zona';
import type { PeticionSugerir, RespuestaFotos, RespuestaRecomendacion } from './tipos';

/** La clave estable de una peticion: siempre las mismas claves, en el mismo orden. */
export function claveSugerir(p: PeticionSugerir) {
  return claves.recomendacion({
    manana: p.manana,
    momento: p.momento,
    contextoId: p.contextoId,
    estaciones: p.estaciones ? [...p.estaciones].sort().join(',') : null,
  });
}

function rutaSugerir(p: PeticionSugerir): string {
  return `/recomendacion${consulta({
    momento: p.momento,
    contextoId: p.contextoId,
    estaciones: p.estaciones?.join(','),
    manana: p.manana ? 1 : null,
  })}`;
}

export function useRecomendacion(p: PeticionSugerir) {
  return useQuery({
    queryKey: claveSugerir(p),
    queryFn: () => get<RespuestaRecomendacion>(rutaSugerir(p)),
    // Al cambiar de momento o contexto se queda lo anterior hasta que llega lo
    // nuevo: nada de pantallazo en blanco entre opcion y opcion.
    placeholderData: keepPreviousData,
  });
}

const CINCO_MINUTOS = 5 * 60 * 1000;

/**
 * id del perfume → `fotoUrl`, de frascos y decants. Solo se pide si hay algo
 * que pintar; las fotos cambian poco, asi que no se repide en cada visita.
 */
export function useFotos(activo: boolean): Map<string, string | null> {
  const frascos = useQuery({
    queryKey: claves.perfumes({ uso: 'fotos-sugerir', tipo: 'frascos' }),
    queryFn: () => get<RespuestaFotos>('/perfumes'),
    enabled: activo,
    staleTime: CINCO_MINUTOS,
  });
  const decants = useQuery({
    queryKey: claves.perfumes({ uso: 'fotos-sugerir', tipo: 'decants' }),
    queryFn: () => get<RespuestaFotos>('/perfumes?tipo=decants'),
    enabled: activo,
    staleTime: CINCO_MINUTOS,
  });
  return useMemo(() => {
    const mapa = new Map<string, string | null>();
    for (const p of [...(frascos.data?.perfumes ?? []), ...(decants.data?.perfumes ?? [])]) {
      mapa.set(p.id, p.fotoUrl);
    }
    return mapa;
  }, [frascos.data, decants.data]);
}

/** «Hoy» segun el reloj del movil, al pulsar (no el de la pantalla, que puede ser de anoche). */
export function hoyDelMovil(): string {
  return fechaEnZona(elegirZona(zonaDelMovil()));
}

/** 'AAAA-MM-DD' mas `dias`, sin pasar por la zona (es aritmetica de calendario). */
export function desplazarFecha(iso: string, dias: number): string {
  const [a, m, d] = iso.split('-').map(Number);
  const fecha = new Date(Date.UTC(a!, m! - 1, d! + dias));
  return fecha.toISOString().slice(0, 10);
}
