/**
 * Los filtros de la lista, compartidos entre la lista, la hoja de filtros y la
 * ficha (tocar una nota o una familia filtra la coleccion por ella). Viven en
 * memoria: al volver a la pestaña siguen como se dejaron, igual que la URL de
 * la web.
 */
import { useSyncExternalStore } from 'react';
import { admiteMomento } from '@/dominio/contextos';
import { sentidoPorDefecto, type OrdenColeccion, type SentidoOrden } from '@/dominio/orden-coleccion';
import type { ContextoDeVocabulario, Estacion, EstadoPerfume, Momento } from './tipos';

export type Tipo = 'frascos' | 'decants';

export interface Filtros {
  tipo: Tipo;
  /** Lo escrito en la busqueda (filtra desde la tercera letra). */
  q: string;
  estado?: EstadoPerfume;
  marca?: string;
  familia?: string;
  /** La nota llega desde la ficha; se guarda su nombre para enseñarlo. */
  nota?: { id: string; nombre: string };
  contexto?: string;
  estacion?: Estacion;
  momento?: Momento;
  valoracion?: number;
  archivados: boolean;
  orden: OrdenColeccion;
  /** Sin sentido, el natural de cada orden. */
  dir?: SentidoOrden;
}

export const FILTROS_INICIALES: Filtros = { tipo: 'frascos', q: '', archivados: false, orden: 'nombre' };

let actuales: Filtros = FILTROS_INICIALES;
const oyentes = new Set<() => void>();

export function leerFiltros(): Filtros {
  return actuales;
}

export function useFiltros(): Filtros {
  return useSyncExternalStore(
    (o) => {
      oyentes.add(o);
      return () => oyentes.delete(o);
    },
    () => actuales,
    () => actuales,
  );
}

export function cambiarFiltros(cambios: Partial<Filtros>) {
  actuales = { ...actuales, ...cambios };
  // El estado de una pestaña no vale en la otra.
  if (cambios.tipo) {
    const decants = cambios.tipo === 'decants';
    const delTipo = actuales.estado && (actuales.estado === 'DECANT' || actuales.estado === 'DECANT_GASTADO') === decants;
    if (!delTipo) actuales = { ...actuales, estado: undefined };
  }
  for (const o of oyentes) o();
}

/**
 * Contexto y momento solo se combinan si el contexto existe en ese momento:
 * elegir Oficina quita «Noche», y al reves.
 */
export function cuadrarContextoYMomento(
  f: Filtros,
  contextos: ContextoDeVocabulario[],
  cambiado: 'contexto' | 'momento',
): Filtros {
  const contexto = contextos.find((c) => c.id === f.contexto);
  if (contexto && f.momento && !admiteMomento(contexto, f.momento)) {
    return cambiado === 'contexto' ? { ...f, momento: undefined } : { ...f, contexto: undefined };
  }
  return f;
}

/** Al cerrar la sesion: los ids de la cuenta anterior no valen en otra. */
export function reiniciarFiltros() {
  actuales = FILTROS_INICIALES;
  for (const o of oyentes) o();
}

/** Quita todo menos la pestaña, la busqueda y el orden. */
export function limpiarFiltros() {
  const { tipo, q, orden, dir } = actuales;
  actuales = { ...FILTROS_INICIALES, tipo, q, orden, dir };
  for (const o of oyentes) o();
}

/** Cuantos filtros hay puestos, sin contar la busqueda ni el orden. */
export function cuantosFiltros(f: Filtros): number {
  return [f.estado, f.marca, f.familia, f.nota, f.contexto, f.estacion, f.momento, f.valoracion, f.archivados || undefined].filter(
    (x) => x !== undefined,
  ).length;
}

/** La busqueda no arranca hasta el tercer caracter, como en la web. */
export const MINIMO_BUSQUEDA = 3;

/** Los parametros de `GET /perfumes` (y la clave de la cache). */
export function parametrosDeConsulta(f: Filtros) {
  const q = f.q.trim();
  return {
    tipo: f.tipo,
    q: q.length >= MINIMO_BUSQUEDA ? q : undefined,
    estado: f.estado,
    marca: f.marca,
    familia: f.familia,
    nota: f.nota?.id,
    contexto: f.contexto,
    estacion: f.estacion,
    momento: f.momento,
    valoracion: f.valoracion,
    archivados: f.archivados ? 1 : undefined,
    orden: f.orden === 'nombre' ? undefined : f.orden,
    dir: f.dir && f.dir !== sentidoPorDefecto(f.orden) ? f.dir : undefined,
  };
}

export const TEXTO_ORDEN: Record<OrdenColeccion, string> = {
  nombre: 'Nombre',
  marca: 'Marca',
  'ultimo-uso': 'Último uso',
  'mas-usado': 'Más usado',
};

export const TEXTO_SENTIDO: Record<OrdenColeccion, Record<SentidoOrden, string>> = {
  nombre: { asc: 'De la A a la Z', desc: 'De la Z a la A' },
  marca: { asc: 'De la A a la Z', desc: 'De la Z a la A' },
  'ultimo-uso': { asc: 'Lo más antiguo primero', desc: 'Lo más reciente primero' },
  'mas-usado': { asc: 'Menos usados primero', desc: 'Más usados primero' },
};
