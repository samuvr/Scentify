/**
 * Datos y escrituras de la pestaña Hoy. Las lecturas van por TanStack Query
 * con las claves compartidas (la cache persistida abre la pantalla al
 * instante); las escrituras de usos, por la cola (`enviarOEncolar`), asi que
 * registrar, completar y borrar funcionan sin cobertura. Lo que se toca se
 * pinta ya en la cache y la respuesta del servidor lo confirma detras.
 */
import { keepPreviousData, useQuery } from '@tanstack/react-query';
import * as Crypto from 'expo-crypto';
import { useEffect, useState } from 'react';
import { api, consulta, ErrorApi, get } from '~/api/cliente';
import { escucharCola, enviarOEncolar, type Pendiente } from '~/datos/cola';
import { claves, clienteConsultas, invalidarTrasUso } from '~/datos/consultas';
import { haptico } from '~/componentes/hapticos';
import { textoMomento } from './fechas';
import { actualizarReciente, mostrarReciente, ocultarReciente } from './reciente';
import type {
  DatosCalendario,
  DatosDia,
  DatosHoy,
  DuracionPercibida,
  Momento,
  PerfumeBreve,
  ResultadoRegistro,
  UsoRegistrado,
} from './tipos';

/* -------------------------------------------------------------- lecturas */

export function useHoy() {
  return useQuery({ queryKey: claves.hoy, queryFn: () => get<DatosHoy>('/hoy') });
}

export function useDia(fecha: string) {
  return useQuery({
    queryKey: claves.dia(fecha),
    queryFn: () => get<DatosDia>(`/calendario/${fecha}`),
  });
}

export function useCalendario(mes: string) {
  return useQuery({
    queryKey: claves.calendario(mes),
    queryFn: () => get<DatosCalendario>(`/calendario${consulta({ mes })}`),
    // Al cambiar de mes se queda el anterior pintado hasta que llega el nuevo.
    placeholderData: keepPreviousData,
  });
}

/** Lo que espera en la cola para enviarse. */
export function usePendientes(): Pendiente[] {
  const [pendientes, setPendientes] = useState<Pendiente[]>([]);
  useEffect(() => escucharCola(setPendientes), []);
  return pendientes;
}

/** Un registro en la cola, sin enviar, con lo que se sabe de el. */
export interface UsoPendiente {
  id: string;
  perfumeId: string;
  fecha: string;
  descripcion: string;
}

/**
 * Los registros que siguen en la cola para una fecha: los que se guardaron
 * sin red. Un «Deshacer» sin red encola el borrado detras: se descuentan.
 */
export function usosPendientes(pendientes: Pendiente[], fecha: string): UsoPendiente[] {
  const borrados = new Set(
    pendientes.filter((p) => p.metodo === 'DELETE').map((p) => p.ruta.replace('/usos/', '')),
  );
  return pendientes
    .filter((p) => p.metodo === 'POST' && p.ruta === '/usos')
    .map((p) => ({ p, cuerpo: p.cuerpo as { id?: string; fecha?: string; perfumeId?: string } }))
    .filter(({ cuerpo }) => cuerpo.fecha === fecha && cuerpo.id && !borrados.has(cuerpo.id))
    .map(({ p, cuerpo }) => ({ id: cuerpo.id!, perfumeId: cuerpo.perfumeId ?? '', fecha, descripcion: p.descripcion }));
}

/* ------------------------------------------------------ cache optimista */

type Cambio = (usos: UsoRegistrado[]) => UsoRegistrado[];

/** Aplica un cambio a lo registrado en Hoy y en los dias del calendario abiertos. */
function cambiarUsosEnCache(fecha: string, cambio: Cambio) {
  clienteConsultas.setQueryData<DatosHoy>(claves.hoy, (d) =>
    d && d.hoy === fecha ? { ...d, registrados: cambio(d.registrados) } : d,
  );
  clienteConsultas.setQueryData<DatosDia>(claves.dia(fecha), (d) => (d ? { ...d, usos: cambio(d.usos) } : d));
}

/* -------------------------------------------------------------- registrar */

export interface NuevoUso {
  perfume: PerfumeBreve;
  fecha: string;
  momento: Momento;
  contextoId: string;
  contexto: string;
  sprays: number | null;
  duracionPercibida?: DuracionPercibida | null;
  valoracionDia?: number | null;
  comentario?: string | null;
}

export type ResultadoEscritura = { ok: true; encolado: boolean } | { ok: false; mensaje: string };

function mensajeDeError(error: unknown): string {
  if (error instanceof ErrorApi) {
    if (error.message === 'Perfume no encontrado.') return 'Ese perfume ya no está en tu colección.';
    if (error.message === 'Contexto no encontrado.') return 'Ese contexto ya no existe. Elige otro.';
    return error.message;
  }
  return 'No se ha podido guardar. Inténtalo otra vez.';
}

function cuerpoDe(u: NuevoUso, id: string) {
  return {
    id,
    perfumeId: u.perfume.id,
    fecha: u.fecha,
    momento: u.momento,
    contextoId: u.contextoId,
    sprays: u.sprays,
    duracionPercibida: u.duracionPercibida ?? null,
    valoracionDia: u.valoracionDia ?? null,
    comentario: u.comentario?.trim() || null,
  };
}

const descripcionDe = (u: NuevoUso) => `${u.perfume.nombre} · ${textoMomento(u.momento)} · ${u.contexto}`;

/**
 * Registra un uso con un id hecho aqui: si no hay red se queda en la cola y
 * el mismo id evita duplicados al reenviarlo. Saca el aviso con «Deshacer»
 * desde el primer momento, diciendo que se esta guardando.
 */
export async function registrarUso(u: NuevoUso): Promise<ResultadoEscritura> {
  const id = Crypto.randomUUID();
  const comun = {
    usoId: id,
    perfumeId: u.perfume.id,
    nombre: u.perfume.nombre,
    marca: u.perfume.marca,
    decant: u.perfume.decant,
    spraysHabituales: u.perfume.spraysHabituales,
    fecha: u.fecha,
    momento: u.momento,
    contextoId: u.contextoId,
    contexto: u.contexto,
    sprays: u.sprays,
    duracionPercibida: u.duracionPercibida ?? null,
    valoracionDia: u.valoracionDia ?? null,
    comentario: u.comentario?.trim() || null,
  };
  mostrarReciente({ ...comun, estado: 'guardando' });
  try {
    const { encolado } = await enviarOEncolar<ResultadoRegistro>({
      id,
      metodo: 'POST',
      ruta: '/usos',
      cuerpo: cuerpoDe(u, id),
      descripcion: descripcionDe(u),
    });
    haptico.exito();
    actualizarReciente(id, { estado: encolado ? 'encolado' : 'guardado' });
    return { ok: true, encolado };
  } catch (error) {
    haptico.error();
    ocultarReciente(id);
    return { ok: false, mensaje: mensajeDeError(error) };
  }
}

/**
 * «Ajustar» guardado: sustituye el registro en el servidor de una vez
 * (`PUT /usos/:id`). Es idempotente, asi que tambien puede ir a la cola.
 */
export async function reemplazarUso(viejoId: string, u: NuevoUso): Promise<ResultadoEscritura> {
  const id = Crypto.randomUUID();
  try {
    const { encolado } = await enviarOEncolar<ResultadoRegistro>({
      id: `reemplazar-${viejoId}`,
      metodo: 'PUT',
      ruta: `/usos/${viejoId}`,
      cuerpo: cuerpoDe(u, id),
      descripcion: descripcionDe(u),
    });
    haptico.exito();
    mostrarReciente({
      usoId: id,
      perfumeId: u.perfume.id,
      nombre: u.perfume.nombre,
      marca: u.perfume.marca,
      decant: u.perfume.decant,
      spraysHabituales: u.perfume.spraysHabituales,
      fecha: u.fecha,
      momento: u.momento,
      contextoId: u.contextoId,
      contexto: u.contexto,
      sprays: u.sprays,
      duracionPercibida: u.duracionPercibida ?? null,
      valoracionDia: u.valoracionDia ?? null,
      comentario: u.comentario?.trim() || null,
      estado: encolado ? 'encolado' : 'guardado',
    });
    return { ok: true, encolado };
  } catch (error) {
    haptico.error();
    return { ok: false, mensaje: mensajeDeError(error) };
  }
}

/** Borra un uso (tambien el «Deshacer»). Sin red se encola detras del alta. */
export async function borrarUso(usoId: string, fecha: string): Promise<ResultadoEscritura> {
  ocultarReciente(usoId);
  cambiarUsosEnCache(fecha, (usos) => usos.filter((u) => u.id !== usoId));
  try {
    const { encolado } = await enviarOEncolar({
      id: `borrar-${usoId}`,
      metodo: 'DELETE',
      ruta: `/usos/${usoId}`,
      descripcion: 'Borrar un registro',
    });
    return { ok: true, encolado };
  } catch (error) {
    // Ya no estaba: es lo que se queria.
    if (error instanceof ErrorApi && error.codigo === 'NO_ENCONTRADO') {
      invalidarTrasUso();
      return { ok: true, encolado: false };
    }
    invalidarTrasUso();
    return { ok: false, mensaje: mensajeDeError(error) };
  }
}

export interface CamposUso {
  sprays?: number | null;
  duracionPercibida?: DuracionPercibida | null;
  valoracionDia?: number | null;
  comentario?: string | null;
}

/**
 * Duracion, valoracion, sprays o comentario de un uso ya guardado. Cada
 * campo tiene su propia entrada en la cola: tocar la valoracion y luego la
 * duracion sin red no pisa la primera.
 */
export async function completarUso(usoId: string, fecha: string, campos: CamposUso): Promise<ResultadoEscritura> {
  cambiarUsosEnCache(fecha, (usos) => usos.map((u) => (u.id === usoId ? { ...u, ...campos } : u)));
  try {
    const { encolado } = await enviarOEncolar({
      id: `completar-${usoId}-${Object.keys(campos).sort().join('-')}`,
      metodo: 'PATCH',
      ruta: `/usos/${usoId}`,
      cuerpo: campos,
      descripcion: 'Completar un registro',
    });
    return { ok: true, encolado };
  } catch (error) {
    invalidarTrasUso();
    return { ok: false, mensaje: mensajeDeError(error) };
  }
}

/* ------------------------------------------------------------------ otros */

/** «Otro»: aparta la sugerencia por hoy. Sin red no se guarda, y no merece un aviso. */
export function descartarSugerencia(perfumeId: string, contextoId: string | null, momento: Momento) {
  api('POST', '/descartes', { perfumeId, para: 'hoy', contextoId, momento }).catch(() => undefined);
}

/** «¿Se ha acabado el decant?». */
export async function marcarDecant(perfumeId: string, gastado: boolean): Promise<boolean> {
  try {
    await api('PATCH', `/perfumes/${perfumeId}`, { decantGastado: gastado });
  } catch {
    return false;
  }
  for (const k of ['hoy', 'dia', 'perfumes', 'perfume', 'recomendacion']) {
    void clienteConsultas.invalidateQueries({ queryKey: [k] });
  }
  return true;
}

/**
 * «Tirar para refrescar»: el indicador solo gira cuando lo pide el dedo, no
 * en cada refresco de fondo (que ya pinta lo de la cache).
 */
export function useRefresco(refrescar: () => Promise<unknown>): [boolean, () => void] {
  const [refrescando, setRefrescando] = useState(false);
  return [
    refrescando,
    () => {
      setRefrescando(true);
      void refrescar().finally(() => setRefrescando(false));
    },
  ];
}
