/**
 * Lecturas y escrituras de la pestaña Colección. Las lecturas van por la cache
 * persistida (se pinta lo ultimo visto al instante, tambien sin red); las
 * escrituras invalidan lo que cambian.
 */
import { keepPreviousData, useQuery } from '@tanstack/react-query';
import { api, consulta, get } from '~/api/cliente';
import { claves, clienteConsultas } from '~/datos/consultas';
import { parametrosDeConsulta, type Filtros } from './filtros';
import type {
  CuerpoPerfume,
  EstadoPerfume,
  FichaParaAlta,
  FichaPerfume,
  RespuestaColeccion,
  ResultadoCatalogo,
  ResultadoDelLote,
  Vocabulario,
} from './tipos';

const HORA = 60 * 60 * 1000;

export function useColeccion(filtros: Filtros) {
  const parametros = parametrosDeConsulta(filtros);
  return useQuery({
    queryKey: claves.perfumes(parametros),
    queryFn: () => get<RespuestaColeccion>(`/perfumes${consulta(parametros)}`),
    // Al cambiar un filtro se sigue viendo la lista anterior hasta que llega la nueva.
    placeholderData: keepPreviousData,
  });
}

export function useFicha(id: string | undefined) {
  return useQuery({
    queryKey: claves.perfume(id ?? ''),
    queryFn: () => get<FichaPerfume>(`/perfumes/${id}`),
    enabled: Boolean(id),
  });
}

/** Contextos, familias, notas y marcas: cambia poco, se refresca cada hora. */
export function useVocabulario() {
  return useQuery({
    queryKey: claves.vocabulario,
    queryFn: () => get<Vocabulario>('/vocabulario'),
    staleTime: HORA,
  });
}

export function useCatalogo(q: string) {
  const limpio = q.trim();
  return useQuery({
    queryKey: claves.catalogo(limpio),
    queryFn: () => get<{ resultados: ResultadoCatalogo[] }>(`/catalogo${consulta({ q: limpio })}`),
    enabled: limpio.length >= 3,
    placeholderData: keepPreviousData,
    staleTime: 5 * 60 * 1000,
  });
}

export const fichaDelCatalogo = (id: string) =>
  get<{ ficha: FichaParaAlta }>(`/catalogo${consulta({ id })}`).then((r) => r.ficha);

/** Tras cambiar un perfume: su ficha, la lista y lo que depende de la coleccion. */
export function invalidarPerfume(id?: string) {
  if (id) void clienteConsultas.invalidateQueries({ queryKey: claves.perfume(id) });
  // El dia del calendario enseña el estado de cada perfume usado.
  for (const k of ['perfumes', 'hoy', 'recomendacion', 'estadisticas', 'analisis', 'vocabulario', 'catalogo', 'calendario', 'dia']) {
    void clienteConsultas.invalidateQueries({ queryKey: [k] });
  }
}

/** Lo que se ve en la ficha ya, antes de que conteste el servidor. */
function retocarFicha(id: string, cambio: (f: FichaPerfume) => FichaPerfume) {
  clienteConsultas.setQueryData<FichaPerfume>(claves.perfume(id), (f) => (f ? cambio(f) : f));
}

export async function cambiarPerfume(
  id: string,
  cambios: { estado?: Extract<EstadoPerfume, 'LO_TENGO' | 'LO_TUVE'>; archivado?: boolean; decantGastado?: boolean },
) {
  const previa = clienteConsultas.getQueryData<FichaPerfume>(claves.perfume(id));
  retocarFicha(id, (f) => ({
    ...f,
    perfume: {
      ...f.perfume,
      ...(cambios.estado ? { estado: cambios.estado } : {}),
      ...(cambios.archivado !== undefined ? { archivado: cambios.archivado } : {}),
      ...(cambios.decantGastado !== undefined
        ? { estado: cambios.decantGastado ? 'DECANT_GASTADO' : 'DECANT' }
        : {}),
    },
  }));
  try {
    await api('PATCH', `/perfumes/${id}`, cambios);
  } catch (error) {
    if (previa) clienteConsultas.setQueryData(claves.perfume(id), previa);
    throw error;
  } finally {
    invalidarPerfume(id);
  }
}

export async function ajustarMarca(
  perfumeId: string,
  propuesta: { eje: string; valor: string; accion: 'añadir' | 'quitar' | 'rechazar' },
) {
  await api('POST', `/perfumes/${perfumeId}/marcas`, propuesta);
  // Quita la propuesta al momento; el refresco trae las marcas nuevas.
  retocarFicha(perfumeId, (f) => ({
    ...f,
    propuestas: f.propuestas.filter((p) => !(p.eje === propuesta.eje && p.valor === propuesta.valor)),
  }));
  invalidarPerfume(perfumeId);
}

export async function crearPerfume(cuerpo: CuerpoPerfume) {
  const r = await api<{ id: string; deseoConvertido: boolean }>('POST', '/perfumes', cuerpo);
  // El servidor puede devolver un perfume que ya existia (y cambiarlo).
  invalidarPerfume(r.id);
  if (cuerpo.deseoId) void clienteConsultas.invalidateQueries({ queryKey: ['wishlist'] });
  return r;
}

export async function actualizarPerfume(id: string, cuerpo: CuerpoPerfume) {
  const r = await api<{ id: string }>('PUT', `/perfumes/${id}`, cuerpo);
  invalidarPerfume(id);
  return r;
}

export async function guardarLote(lote: unknown[]) {
  const r = await api<{ resultados: ResultadoDelLote[] }>('POST', '/perfumes/lote', lote);
  // Alguno puede ser un perfume que ya existia y ha cambiado.
  void clienteConsultas.invalidateQueries({ queryKey: ['perfume'] });
  invalidarPerfume();
  void clienteConsultas.invalidateQueries({ queryKey: ['wishlist'] });
  return r.resultados;
}

export async function loQueYaTengo(lista: { nombre: string; marca: string; concentracion: string | null }[]) {
  const r = await api<{ perfumes: ({ id: string; estado: EstadoPerfume } | null)[] }>(
    'POST',
    '/perfumes/ya-tengo',
    lista,
  );
  return r.perfumes;
}

/**
 * La ficha entera como cuerpo de `PUT`: para los cambios que la API solo
 * acepta con el formulario completo (la foto propia).
 */
export function cuerpoDesdeFicha(f: FichaPerfume): CuerpoPerfume {
  const p = f.perfume;
  return {
    nombre: p.nombre,
    marca: p.marca,
    concentracion: p.concentracion,
    anioLanzamiento: p.anioLanzamiento,
    volumenMl: p.volumenMl,
    fechaCompra: p.fechaCompra,
    estado: p.estado,
    valoracion: p.valoracion,
    notasPersonales: p.notasPersonales,
    fragranticaUrl: p.fragranticaUrl,
    notas: f.notas.map((n, orden) => ({ nombre: n.nombre, nivel: n.nivel, orden })),
    familiaIds: f.familias.map((x) => x.id),
    contextoIds: f.contextos,
    estaciones: f.estaciones,
    momentos: f.momentos,
  };
}
