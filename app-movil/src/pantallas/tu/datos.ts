/**
 * Consultas y escrituras de la pestaña Tú. Todas las lecturas usan claves
 * estables (`claves` de src/datos/consultas.ts) para que la cache persistida
 * pinte al instante lo ultimo que se vio, aunque no haya red.
 */
import { keepPreviousData, useQuery } from '@tanstack/react-query';
import { useCallback, useState } from 'react';
import { api, consulta, get } from '~/api/cliente';
import { claves, clienteConsultas } from '~/datos/consultas';
import type {
  FiltroEstadisticas,
  Lugar,
  PeticionViaje,
  Recordatorio,
  RespuestaAjustes,
  RespuestaAnalisis,
  RespuestaEstadisticas,
  RespuestaViaje,
  UmbralesEstacion,
  Yo,
} from './tipos';
import type { EjeMarca } from '@/dominio/recategorizacion';

/* -------------------------------------------------------------- lecturas */

export function useEstadisticas(filtro: FiltroEstadisticas) {
  return useQuery({
    queryKey: claves.estadisticas(filtro),
    queryFn: () =>
      get<RespuestaEstadisticas>(
        `/estadisticas${consulta({
          periodo: filtro.periodo,
          desde: filtro.periodo === 'personalizado' ? filtro.desde : undefined,
          hasta: filtro.periodo === 'personalizado' ? filtro.hasta : undefined,
          momento: filtro.momento,
          contexto: filtro.contexto,
        })}`,
      ),
    // Al cambiar de periodo se queda lo anterior mientras llega lo nuevo.
    placeholderData: keepPreviousData,
  });
}

export function useAnalisis() {
  return useQuery({ queryKey: claves.analisis, queryFn: () => get<RespuestaAnalisis>('/analisis') });
}

export function useAjustes() {
  return useQuery({ queryKey: claves.ajustes, queryFn: () => get<RespuestaAjustes>('/ajustes') });
}

export function useYo() {
  return useQuery({ queryKey: claves.yo, queryFn: () => get<Yo>('/yo'), staleTime: 5 * 60_000 });
}

export const claveViaje = (p: PeticionViaje) => ['viaje', p] as const;

export function useViaje(p: PeticionViaje) {
  return useQuery({
    queryKey: claveViaje(p),
    queryFn: () =>
      get<RespuestaViaje>(
        `/viaje${consulta({
          desde: p.desde,
          hasta: p.hasta,
          dia: p.dia.join(','),
          noche: p.noche.join(','),
          minimo: p.minimo ?? undefined,
          tope: p.tope ?? undefined,
          lat: p.destino ? p.destino.lat.toFixed(2) : undefined,
          lon: p.destino ? p.destino.lon.toFixed(2) : undefined,
          lugar: p.destino?.etiqueta,
        })}`,
      ),
    placeholderData: keepPreviousData,
  });
}

/** `null` si no se ha podido buscar (el geocodificador no responde). */
export async function buscarLugares(q: string): Promise<Lugar[] | null> {
  const r = await get<{ lugares: Lugar[] | null }>(`/viaje/lugares${consulta({ q })}`);
  return r.lugares;
}

/* ------------------------------------------------------------ escrituras */

const invalidar = (...prefijos: string[]) => {
  for (const k of prefijos) void clienteConsultas.invalidateQueries({ queryKey: [k] });
};

/** Lo que depende de las marcas de un perfume (contexto, momento, estacion). */
export async function ajustarMarca(perfumeId: string, eje: EjeMarca, valor: string, accion: 'añadir' | 'quitar' | 'rechazar') {
  await api('POST', `/perfumes/${perfumeId}/marcas`, { eje, valor, accion });
  invalidar('estadisticas', 'analisis', 'perfume', 'perfumes', 'recomendacion', 'hoy', 'viaje');
}

export async function guardarUmbrales(umbrales: UmbralesEstacion) {
  await api('PUT', '/ajustes/umbrales', umbrales);
  clienteConsultas.setQueryData<RespuestaAjustes>(claves.ajustes, (a) => (a ? { ...a, umbrales } : a));
  // La estacion efectiva cambia: lo que la usa se pide de nuevo.
  invalidar('ajustes', 'hoy', 'recomendacion', 'viaje');
}

export interface AjusteContextoEnvio {
  id: string;
  atemporal: boolean;
  momentos: ('DIA' | 'NOCHE')[];
  usosSemana: number | null;
  pctNoche: number;
}

export async function guardarContextos(lista: AjusteContextoEnvio[]) {
  await api('PUT', '/ajustes/contextos', lista);
  clienteConsultas.setQueryData<RespuestaAjustes>(claves.ajustes, (a) =>
    a
      ? {
          ...a,
          contextos: a.contextos.map((c) => {
            const nuevo = lista.find((n) => n.id === c.id);
            return nuevo ? { ...c, ...nuevo } : c;
          }),
        }
      : a,
  );
  // Los momentos de un contexto cambian el registro, la recomendacion, los
  // huecos, el reparto, el viaje y los filtros.
  invalidar('ajustes', 'analisis', 'hoy', 'recomendacion', 'viaje', 'vocabulario', 'estadisticas');
}

export async function guardarRecordatorio(cambios: Partial<Recordatorio>): Promise<Recordatorio> {
  const nuevo = await api<Recordatorio>('PATCH', '/ajustes/recordatorio', cambios);
  clienteConsultas.setQueryData<RespuestaAjustes>(claves.ajustes, (a) =>
    a ? { ...a, recordatorio: { ...a.recordatorio, activo: nuevo.activo, hora: nuevo.hora, cierre: nuevo.cierre } } : a,
  );
  return nuevo;
}

/**
 * El estado del «tirar para refrescar»: solo gira mientras se refresca a
 * peticion del usuario, no con cada refresco de fondo.
 */
export function useRefresco(...refrescos: (() => Promise<unknown>)[]) {
  const [refrescando, setRefrescando] = useState(false);
  const alRefrescar = useCallback(() => {
    setRefrescando(true);
    void Promise.allSettled(refrescos.map((r) => r())).finally(() => setRefrescando(false));
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, refrescos);
  return { refrescando, alRefrescar };
}
