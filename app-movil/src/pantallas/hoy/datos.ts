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
import { api, consulta, ErrorApi, esSinConexion, get } from '~/api/cliente';
import { escucharCola, enviarOEncolar, vaciarCola, type Pendiente } from '~/datos/cola';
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

type CuerpoUso = { id?: string; fecha?: string; perfumeId?: string };

const idDeRuta = (ruta: string) => (ruta.startsWith('/usos/') ? ruta.slice('/usos/'.length) : null);

/**
 * Los registros que siguen en la cola para una fecha: los que se guardaron
 * sin red. Se recorre la cola en orden, como la vera el servidor: un alta
 * añade, un «Ajustar» (`PUT /usos/X`) cambia X por el nuevo y un borrado lo
 * quita.
 */
export function usosPendientes(pendientes: Pendiente[], fecha: string): UsoPendiente[] {
  const vivos = new Map<string, UsoPendiente>();
  for (const p of pendientes) {
    const cuerpo = (p.cuerpo ?? {}) as CuerpoUso;
    if (p.metodo === 'POST' && p.ruta === '/usos') {
      if (cuerpo.id && cuerpo.fecha) {
        vivos.set(cuerpo.id, { id: cuerpo.id, perfumeId: cuerpo.perfumeId ?? '', fecha: cuerpo.fecha, descripcion: p.descripcion });
      }
      continue;
    }
    const viejo = idDeRuta(p.ruta);
    if (!viejo) continue;
    if (p.metodo === 'DELETE') vivos.delete(viejo);
    else if (p.metodo === 'PUT') {
      vivos.delete(viejo);
      if (cuerpo.id && cuerpo.fecha) {
        vivos.set(cuerpo.id, { id: cuerpo.id, perfumeId: cuerpo.perfumeId ?? '', fecha: cuerpo.fecha, descripcion: p.descripcion });
      }
    }
  }
  return [...vivos.values()].filter((u) => u.fecha === fecha);
}

/**
 * Lo registrado tal como quedara al vaciar la cola: sin lo que tiene un
 * borrado o un «Ajustar» pendiente (el ajustado sale en `usosPendientes`) y
 * con lo completado sin red ya puesto. Asi un refresco que llega antes de
 * enviar la cola no resucita un borrado ni vacia una valoracion.
 */
export function aplicarPendientes(usos: UsoRegistrado[], pendientes: Pendiente[]): UsoRegistrado[] {
  if (pendientes.length === 0) return usos;
  const quitados = new Set<string>();
  const campos = new Map<string, CamposUso>();
  for (const p of pendientes) {
    const id = idDeRuta(p.ruta);
    if (!id) continue;
    if (p.metodo === 'DELETE' || p.metodo === 'PUT') quitados.add(id);
    else if (p.metodo === 'PATCH') campos.set(id, { ...campos.get(id), ...(p.cuerpo as CamposUso) });
  }
  if (quitados.size === 0 && campos.size === 0) return usos;
  return usos.filter((u) => !quitados.has(u.id)).map((u) => (campos.has(u.id) ? { ...u, ...campos.get(u.id) } : u));
}

/** La cola tal como esta ahora, de una vez. */
function leerCola(): Promise<Pendiente[]> {
  return new Promise((resolver) => {
    let hecho = false;
    const dejar = escucharCola((p) => {
      if (hecho) return;
      hecho = true;
      resolver(p);
      dejar();
    });
  });
}

/** Si el alta de ese uso (o el «Ajustar» que lo crea) sigue en la cola. */
function altaPendiente(pendientes: Pendiente[], usoId: string): boolean {
  return pendientes.some((p) => {
    const cuerpo = (p.cuerpo ?? {}) as CuerpoUso;
    return (p.metodo === 'POST' && p.ruta === '/usos' && cuerpo.id === usoId) || (p.metodo === 'PUT' && cuerpo.id === usoId);
  });
}

/**
 * Una operacion sobre un uso que quiza aun no ha llegado al servidor: si su
 * alta sigue en la cola, se envia la cola primero para no adelantarla (un
 * `PUT` o un `DELETE` sobre un id que el servidor no tiene se perderia, y el
 * alta llegaria despues). Si la cola no se puede vaciar es que no hay red, y
 * la operacion se encola detras.
 */
async function enviarTrasAlta<T>(usoId: string, p: Omit<Pendiente, 'creadoEn'>) {
  if (altaPendiente(await leerCola(), usoId)) {
    await vaciarCola().catch(() => undefined);
  }
  return enviarOEncolar<T>(p);
}

/* ------------------------------------------- recien registrados (sin refetch) */

/**
 * Lo que se acaba de registrar con red, hasta que llega en `hoy`/`dia`. Entre
 * el fin del POST y el refresco, un segundo toque en el mismo perfume tiene
 * que preguntar «Ya tienes… registrado» igual.
 */
const recientes = new Map<string, { perfumeId: string; fecha: string }>();
const oyentesRecientes = new Set<() => void>();
let versionRecientes = 0;

function cambiarRecientes(cambio: () => void) {
  cambio();
  versionRecientes++;
  for (const o of oyentesRecientes) o();
}

/** Los perfumes registrados en esa fecha que aun no salen en `conocidos`. */
export function useRecienRegistrados(fecha: string, conocidos: readonly { id: string }[]): string[] {
  const [, setVersion] = useState(versionRecientes);
  useEffect(() => {
    const o = () => setVersion(versionRecientes);
    oyentesRecientes.add(o);
    return () => {
      oyentesRecientes.delete(o);
    };
  }, []);
  const ids = new Set(conocidos.map((u) => u.id));
  // Lo que ya ha llegado del servidor no hace falta recordarlo.
  for (const id of ids) recientes.delete(id);
  return [...recientes.values()].filter((r) => r.fecha === fecha).map((r) => r.perfumeId);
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
    if (!encolado) cambiarRecientes(() => recientes.set(id, { perfumeId: u.perfume.id, fecha: u.fecha }));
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
    const { encolado } = await enviarTrasAlta<ResultadoRegistro>(viejoId, {
      id: `reemplazar-${viejoId}`,
      metodo: 'PUT',
      ruta: `/usos/${viejoId}`,
      cuerpo: cuerpoDe(u, id),
      descripcion: descripcionDe(u),
    });
    haptico.exito();
    cambiarRecientes(() => {
      recientes.delete(viejoId);
      if (!encolado) recientes.set(id, { perfumeId: u.perfume.id, fecha: u.fecha });
    });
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
  cambiarRecientes(() => recientes.delete(usoId));
  cambiarUsosEnCache(fecha, (usos) => usos.filter((u) => u.id !== usoId));
  const borrado = {
    id: `borrar-${usoId}`,
    metodo: 'DELETE' as const,
    ruta: `/usos/${usoId}`,
    descripcion: 'Borrar un registro',
  };
  try {
    let resultado: { encolado: boolean };
    try {
      resultado = await enviarTrasAlta(usoId, borrado);
    } catch (error) {
      // El servidor aun no lo tiene porque su alta sigue en la cola (la red
      // volvio justo entre medias): se envia el alta y se borra detras, o el
      // alta lo resucitaria.
      if (error instanceof ErrorApi && error.codigo === 'NO_ENCONTRADO' && altaPendiente(await leerCola(), usoId)) {
        await vaciarCola().catch(() => undefined);
        resultado = await enviarOEncolar(borrado);
      } else throw error;
    }
    return { ok: true, encolado: resultado.encolado };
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

/** Los cambios de cada uso que aun no ha confirmado el servidor, y su turno. */
const enVuelo = new Map<string, { campos: CamposUso; cuantos: number; turno: Promise<unknown> }>();

async function noPisarOptimista(fecha: string) {
  await Promise.all([
    clienteConsultas.cancelQueries({ queryKey: claves.hoy }),
    clienteConsultas.cancelQueries({ queryKey: claves.dia(fecha) }),
  ]);
}

/**
 * Duracion, valoracion, sprays o comentario de un uso ya guardado. Cada
 * campo tiene su propia entrada en la cola: tocar la valoracion y luego la
 * duracion sin red no pisa la primera. Los toques seguidos sobre un mismo uso
 * se envian en orden, de uno en uno, y mientras queda alguno por enviar el
 * refresco que dispara cada respuesta no pisa lo que ya se ve.
 */
export async function completarUso(usoId: string, fecha: string, campos: CamposUso): Promise<ResultadoEscritura> {
  const previo = enVuelo.get(usoId);
  const estado = previo ?? { campos: {}, cuantos: 0, turno: Promise.resolve() };
  estado.campos = { ...estado.campos, ...campos };
  estado.cuantos++;
  enVuelo.set(usoId, estado);

  await noPisarOptimista(fecha);
  const aplicar = () =>
    cambiarUsosEnCache(fecha, (usos) => usos.map((u) => (u.id === usoId ? { ...u, ...estado.campos } : u)));
  aplicar();

  const envio = estado.turno.then(() =>
    enviarTrasAlta(usoId, {
      id: `completar-${usoId}-${Object.keys(campos).sort().join('-')}`,
      metodo: 'PATCH',
      ruta: `/usos/${usoId}`,
      cuerpo: campos,
      descripcion: 'Completar un registro',
    }),
  );
  estado.turno = envio.catch(() => undefined);
  try {
    const { encolado } = await envio;
    return { ok: true, encolado };
  } catch (error) {
    invalidarTrasUso();
    return { ok: false, mensaje: mensajeDeError(error) };
  } finally {
    estado.cuantos--;
    if (estado.cuantos === 0) enVuelo.delete(usoId);
    else {
      // Queda otro toque por enviar: el refresco de este traeria el valor
      // anterior. Se cancela y se vuelve a pintar lo ultimo tocado; el ultimo
      // envio refresca de verdad.
      await noPisarOptimista(fecha);
      aplicar();
    }
  }
}

/* ------------------------------------------------------------------ otros */

/** «Otro»: aparta la sugerencia por hoy. Sin red no se guarda, y no merece un aviso. */
export function descartarSugerencia(perfumeId: string, contextoId: string | null, momento: Momento) {
  api('POST', '/descartes', { perfumeId, para: 'hoy', contextoId, momento }).catch(() => undefined);
}

/** «¿Se ha acabado el decant?». */
export async function marcarDecant(
  perfumeId: string,
  gastado: boolean,
): Promise<{ ok: true } | { ok: false; mensaje: string }> {
  const invalidar = () => {
    for (const k of ['hoy', 'dia', 'perfumes', 'perfume', 'recomendacion']) {
      void clienteConsultas.invalidateQueries({ queryKey: [k] });
    }
  };
  try {
    await api('PATCH', `/perfumes/${perfumeId}`, { decantGastado: gastado });
  } catch (error) {
    if (esSinConexion(error)) return { ok: false, mensaje: 'No hay conexión. Vuelve a tocarlo en un rato.' };
    // Ya no esta (borrado desde la web, por ejemplo): que la pregunta se vaya.
    if (error instanceof ErrorApi && error.codigo === 'NO_ENCONTRADO') invalidar();
    return { ok: false, mensaje: mensajeDeError(error) };
  }
  invalidar();
  return { ok: true };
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
      // Primero lo que espera en la cola: si no, el refresco trae lo de antes
      // de los cambios hechos sin red (un borrado reaparece).
      void vaciarCola()
        .catch(() => undefined)
        .then(() => refrescar())
        .finally(() => setRefrescando(false));
    },
  ];
}
