/**
 * Datos de la pestaña Wishlist: la lista (con cache persistida, abre al
 * instante), el vocabulario de los formularios, la llegada a «¿Merece la
 * pena?» y las escrituras. Tras escribir se invalida lo que cambia.
 */
import { useQuery } from '@tanstack/react-query';
import { api, consulta, get } from '~/api/cliente';
import { claves, clienteConsultas, invalidarTrasUso } from '~/datos/consultas';
import type {
  DatosDeseo,
  Deseo,
  FichaLlegada,
  FichaNueva,
  LlegadaEvaluar,
  Marcas,
  OrdenWishlist,
  RespuestaAlta,
  RespuestaEvaluar,
  RespuestaGuardarDeseo,
  RespuestaWishlist,
  ValoracionDeFicha,
  Vocabulario,
} from './tipos';

export function useWishlist(orden: OrdenWishlist) {
  return useQuery({
    queryKey: claves.wishlist(orden),
    queryFn: () => get<RespuestaWishlist>(`/wishlist${consulta({ orden })}`),
  });
}

/** Cambia poco: se refresca cada diez minutos. */
export function useVocabulario() {
  return useQuery({
    queryKey: claves.vocabulario,
    queryFn: () => get<Vocabulario>('/vocabulario'),
    staleTime: 10 * 60_000,
  });
}

export interface EntradaLlegada {
  deseoId?: string;
  url?: string;
  nombre?: string;
  marca?: string;
}

export const claveLlegada = (e: EntradaLlegada) =>
  ['evaluar', { deseoId: e.deseoId ?? '', url: e.url ?? '', nombre: e.nombre ?? '', marca: e.marca ?? '' }] as const;

export function useLlegada(entrada: EntradaLlegada, activa = true) {
  return useQuery({
    queryKey: claveLlegada(entrada),
    queryFn: () =>
      get<LlegadaEvaluar>(
        `/evaluar${consulta(
          entrada.deseoId
            ? { deseoId: entrada.deseoId }
            : { url: entrada.url, nombre: entrada.nombre, marca: entrada.marca },
        )}`,
      ),
    enabled: activa,
  });
}

/**
 * Si el perfume elegido se parece a algo mío y si aporta, sin marcar nada. Al
 * cambiar de contexto se sigue viendo lo anterior mientras llega lo nuevo.
 */
export function useValoracionDeFicha(fichaId: string | null, contextoIds: string[]) {
  const contextos = [...contextoIds].sort().join(',');
  return useQuery({
    queryKey: ['evaluar', 'ficha', fichaId ?? '', contextos],
    queryFn: () =>
      get<ValoracionDeFicha>(`/evaluar/ficha${consulta({ id: fichaId!, contextos: contextos || undefined })}`),
    enabled: Boolean(fichaId),
    placeholderData: (previa, consultaPrevia) =>
      consultaPrevia?.queryKey[2] === fichaId ? previa : undefined,
  });
}

/** Crea la ficha en el catálogo, sin añadir el perfume a la colección. */
export async function crearFicha(ficha: FichaNueva): Promise<FichaLlegada> {
  const r = await api<{ ficha: FichaLlegada }>('POST', '/catalogo', ficha);
  void clienteConsultas.invalidateQueries({ queryKey: ['catalogo'] });
  void clienteConsultas.invalidateQueries({ queryKey: claves.vocabulario });
  return r.ficha;
}

/**
 * De la pantalla que crea la ficha a la hoja del deseo, que espera debajo: se
 * deja aquí al volver y la hoja la recoge.
 */
export interface FichaElegida {
  ficha: Pick<FichaLlegada, 'id' | 'nombre' | 'marca' | 'concentracion' | 'anioLanzamiento' | 'fotoUrl'>;
  contextoIds: string[];
}
let fichaCreada: FichaElegida | null = null;
export function dejarFicha(f: FichaElegida) {
  fichaCreada = f;
}
export function recogerFicha(): FichaElegida | null {
  const f = fichaCreada;
  fichaCreada = null;
  return f;
}

/** El deseo tal cual esta en la cache de la lista (para editar sin esperar). */
export function deseoEnCache(id: string): Deseo | null {
  for (const [, datos] of clienteConsultas.getQueriesData<RespuestaWishlist>({ queryKey: ['wishlist'] })) {
    const deseo = datos?.deseos.find((d) => d.id === id);
    if (deseo) return deseo;
  }
  return null;
}

const refrescarWishlist = () => clienteConsultas.invalidateQueries({ queryKey: ['wishlist'] });

export async function guardarDeseo(id: string | null, datos: DatosDeseo): Promise<RespuestaGuardarDeseo> {
  const respuesta = id
    ? await api<RespuestaGuardarDeseo>('PUT', `/wishlist/${id}`, datos)
    : await api<RespuestaGuardarDeseo>('POST', '/wishlist', datos);
  void refrescarWishlist();
  void clienteConsultas.invalidateQueries({ queryKey: ['evaluar'] });
  // Las notas de fondo nuevas pasan a ser «notas conocidas».
  void clienteConsultas.invalidateQueries({ queryKey: claves.vocabulario });
  return respuesta;
}

/** Quita el deseo al momento de la lista (y lo devuelve si falla). */
export async function borrarDeseo(id: string): Promise<void> {
  const previos = clienteConsultas.getQueriesData<RespuestaWishlist>({ queryKey: ['wishlist'] });
  for (const [clave, datos] of previos) {
    if (datos) clienteConsultas.setQueryData(clave, { ...datos, deseos: datos.deseos.filter((d) => d.id !== id) });
  }
  try {
    await api<void>('DELETE', `/wishlist/${id}`);
  } catch (e) {
    for (const [clave, datos] of previos) clienteConsultas.setQueryData(clave, datos);
    throw e;
  } finally {
    void refrescarWishlist();
  }
}

export function evaluar(m: Marcas): Promise<RespuestaEvaluar> {
  return api<RespuestaEvaluar>('POST', '/evaluar', {
    nombre: m.nombre.trim(),
    marca: m.marca.trim(),
    contextoIds: m.contextoIds,
    estaciones: m.estaciones,
    momentos: m.momentos,
    notas: m.notas.slice(0, 90),
    recuerdaA: m.parecidos,
  });
}

/** Lo marcado, como ficha para el catálogo (la usa «Guardar en la wishlist»). */
export function fichaDeMarcas(m: Marcas): FichaNueva {
  return {
    nombre: m.nombre.trim(),
    marca: m.marca.trim(),
    concentracion: m.concentracion,
    anioLanzamiento: m.anioLanzamiento,
    fragranticaUrl: m.fragranticaUrl.trim() || null,
    parecidos: m.parecidos.length > 0 ? m.parecidos : undefined,
    llamadaIaId: m.llamadaIaId,
    notas: m.notas.map((n, orden) => ({ ...n, nombre: n.nombre.slice(0, 80), orden })),
    familiaIds: m.familiaIds,
    estaciones: m.estaciones,
    momentos: m.momentos,
  };
}

export interface DatosAlta {
  estado: 'LO_TENGO' | 'DECANT';
  volumenMl: number | null;
  fechaCompra: string | null;
  valoracion: number | null;
  notasPersonales: string | null;
}

/** «Lo he comprado»: el alta en la colección, como la de la web, con el deseo. */
export async function darDeAlta(
  m: Marcas,
  extra: DatosAlta,
  deseoId: string | null,
  confirmarDuplicado = false,
): Promise<RespuestaAlta> {
  const respuesta = await api<RespuestaAlta>('POST', '/perfumes', {
    fichaId: m.fichaId,
    nombre: m.nombre.trim(),
    marca: m.marca.trim(),
    concentracion: m.concentracion,
    anioLanzamiento: m.anioLanzamiento,
    volumenMl: extra.volumenMl,
    fechaCompra: extra.fechaCompra,
    estado: extra.estado,
    valoracion: extra.valoracion,
    notasPersonales: extra.notasPersonales,
    fragranticaUrl: m.fragranticaUrl.trim() || null,
    parecidos: m.parecidos.length > 0 ? m.parecidos : undefined,
    llamadaIaId: m.llamadaIaId,
    notas: m.notas.map((n, orden) => ({ ...n, orden })),
    familiaIds: m.familiaIds,
    contextoIds: m.contextoIds,
    estaciones: m.estaciones,
    momentos: m.momentos,
    confirmarDuplicado,
    deseoId,
  });
  void refrescarWishlist();
  void clienteConsultas.invalidateQueries({ queryKey: ['evaluar'] });
  void clienteConsultas.invalidateQueries({ queryKey: claves.vocabulario });
  // Un frasco nuevo cambia la colección, las sugerencias y el análisis.
  invalidarTrasUso();
  return respuesta;
}

/* ------------------------------------------------- de evaluar al alta */

/**
 * Lo marcado al evaluar pasa a «Lo he comprado» por memoria, no por la URL
 * (la piramide entera no cabe bien). Si se pierde (la app se cerro), el alta
 * vuelve a pedir la llegada y empieza con lo que sepa el servidor.
 */
const borradores = new Map<string, Marcas>();
let siguiente = 0;

export function guardarBorrador(m: Marcas): string {
  siguiente += 1;
  const clave = String(siguiente);
  borradores.set(clave, m);
  return clave;
}

export function leerBorrador(clave: string | undefined): Marcas | null {
  return clave ? (borradores.get(clave) ?? null) : null;
}

/** Lo marcado al llegar: lo de la ficha del catálogo si encaja; si no, lo del deseo. */
export function marcasDeLlegada(l: LlegadaEvaluar): Marcas {
  const f = l.ficha;
  return {
    nombre: l.iniciales.nombre || f?.nombre || '',
    marca: l.iniciales.marca || f?.marca || '',
    fichaId: f?.id ?? null,
    fragranticaUrl: l.iniciales.fragranticaUrl || f?.fragranticaUrl || '',
    concentracion: f?.concentracion ?? null,
    anioLanzamiento: f?.anioLanzamiento ?? null,
    notas:
      f && f.notas.length > 0
        ? f.notas
        : (l.deseo?.notasFondo ?? []).map((nombre) => ({ nombre, nivel: 'FONDO' as const })),
    familiaIds: f?.familiaIds ?? [],
    estaciones: f?.estaciones ?? [],
    momentos: f?.momentos ?? [],
    contextoIds: l.contextoIds ?? [],
    parecidos: [],
  };
}
