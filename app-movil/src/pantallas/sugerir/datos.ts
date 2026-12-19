/**
 * Datos de Sugerir: la recomendacion (con la cache persistida, para que la
 * pestaña abra al instante con lo ultimo que se vio). Cada perfume ya trae su
 * foto, asi que no hace falta pedir la coleccion aparte.
 */
import { keepPreviousData, useQuery } from '@tanstack/react-query';
import { consulta, get, zonaDelMovil } from '~/api/cliente';
import { claves } from '~/datos/consultas';
import { elegirZona, fechaEnZona } from '@/dominio/zona';
import type { PeticionSugerir, RespuestaRecomendacion } from './tipos';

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
