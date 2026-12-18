/**
 * Seccion 4.4 — Listado, buscador y filtros combinables.
 *
 * Dos pestañas que nunca se mezclan: los frascos (lo que tengo y lo que tuve)
 * y los decants (en uso y gastados). Los filtros y el orden son los mismos.
 */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { usuarioActual } from '@/servicios/auth';
import {
  listarColeccion,
  listarContextos,
  listarFamilias,
  marcasDeLaColeccion,
  notasDeLaColeccion,
  type FiltrosColeccion,
} from '@/servicios/consultas';
import { formatearFecha } from '@/componentes/BloquePromedios';
import { tonoDePerfume } from '@/componentes/tono-familia';
import { FotoFrasco } from '@/componentes/FotoFrasco';
import { fotoDePerfume } from '@/dominio/foto';
import { Filtros } from './Filtros';
import { uuidOVacio } from '@/dominio/navegacion';
import { esDecant, ESTADOS_PERFUME } from '@/dominio/tipos';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Colección' };

export const dynamic = 'force-dynamic';

const ORDENES = ['nombre', 'marca', 'ultimo-uso', 'mas-usado'] as const;

export default async function PaginaColeccion({
  searchParams,
}: {
  searchParams: Promise<Record<string, string | undefined>>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  const p = await searchParams;
  const decants = p.tipo === 'decants';
  const filtros: FiltrosColeccion = {
    texto: p.q,
    tipo: decants ? 'decants' : 'frascos',
    estado: ESTADOS_PERFUME.find((e) => e === p.estado && esDecant(e) === decants),
    marca: p.marca,
    familiaId: uuidOVacio(p.familia),
    notaId: uuidOVacio(p.nota),
    contextoId: uuidOVacio(p.contexto),
    // Un valor desconocido en la URL se ignora: antes tumbaba la pantalla.
    estacion: (['PRIMAVERA', 'VERANO', 'OTONO', 'INVIERNO'] as const).find((e) => e === p.estacion),
    momento: (['DIA', 'NOCHE'] as const).find((m) => m === p.momento),
    valoracionMinima: Number(p.valoracion) >= 1 ? Math.min(5, Number(p.valoracion)) : undefined,
    incluirArchivados: p.archivados === '1',
    orden: (ORDENES as readonly string[]).includes(p.orden ?? '')
      ? (p.orden as FiltrosColeccion['orden'])
      : 'nombre',
    sentido: (['asc', 'desc'] as const).find((d) => d === p.dir),
  };

  const [perfumes, marcas, familias, contextos, notas] = await Promise.all([
    listarColeccion(userId, filtros),
    marcasDeLaColeccion(userId),
    listarFamilias(),
    listarContextos(userId),
    notasDeLaColeccion(userId),
  ]);
  // Si no sale nada, ¿lo habria con los archivados? Es la causa mas comun de
  // «no lo encuentro» y la pantalla no lo decia.
  const archivadosQueCoinciden =
    perfumes.length === 0 && !filtros.incluirArchivados
      ? (await listarColeccion(userId, { ...filtros, incluirArchivados: true })).length
      : 0;
  const hayFiltros = Boolean(
    filtros.estado ||
      filtros.marca ||
      filtros.familiaId ||
      filtros.notaId ||
      filtros.contextoId ||
      filtros.estacion ||
      filtros.momento ||
      filtros.valoracionMinima,
  );
  const conArchivados = new URLSearchParams(
    Object.entries({ ...p, archivados: '1' }).filter(
      (par): par is [string, string] => typeof par[1] === 'string',
    ),
  ).toString();
  const notaActiva = filtros.notaId ? notas.find((n) => n.id === filtros.notaId) : undefined;
  const familiaActiva = filtros.familiaId
    ? familias.find((f) => f.id === filtros.familiaId)
    : undefined;
  const altaNueva = decants ? '/coleccion/nuevo?tipo=decant' : '/coleccion/nuevo';
  const pestanaDecants = decants ? '?tipo=decants' : '';
  /** Cambiar de pestaña conserva la busqueda y el orden, no el estado. */
  const enlacePestana = (aDecants: boolean) => {
    const q = new URLSearchParams(
      Object.entries(p).filter(
        (par): par is [string, string] =>
          typeof par[1] === 'string' && !['tipo', 'estado'].includes(par[0]),
      ),
    );
    if (aDecants) q.set('tipo', 'decants');
    return `/coleccion${q.size ? `?${q}` : ''}`;
  };
  const cuantos = perfumes.length;
  const nombreLista = decants
    ? cuantos === 1
      ? 'decant'
      : 'decants'
    : cuantos === 1
      ? 'perfume'
      : 'perfumes';

  return (
    <div className="space-y-5">
      <header className="flex items-center justify-between gap-3">
        <h1 className="titulo">Colección</h1>
        <div className="flex gap-2">
          <Link href="/coleccion/varios" className="boton-secundario px-4 text-sm">
            Varios
          </Link>
          <Link href={altaNueva} className="boton-primario px-4 text-sm">
            + Añadir
          </Link>
        </div>
      </header>

      <nav aria-label="Frascos o decants" className="flex gap-2">
        {[
          { aDecants: false, texto: 'Frascos' },
          { aDecants: true, texto: 'Decants' },
        ].map(({ aDecants, texto }) => (
          <Link
            key={texto}
            href={enlacePestana(aDecants)}
            aria-current={aDecants === decants ? 'page' : undefined}
            data-activo={aDecants === decants}
            className="chip flex-1 justify-center"
          >
            {texto}
          </Link>
        ))}
      </nav>

      <Filtros
        decants={decants}
        marcas={marcas}
        familias={familias.map((f) => ({ id: f.id, nombre: f.nombre }))}
        contextos={contextos.map((c) => ({
          id: c.id,
          nombre: c.nombre,
          atemporal: c.atemporal,
          momentos: c.momentos,
        }))}
        notas={notas}
      />

      <p className="text-sm text-texto-tenue">
        {cuantos} {nombreLista}
        {notaActiva ? ` con ${notaActiva.nombre}` : ''}
        {familiaActiva ? ` de la familia ${familiaActiva.nombre}` : ''}
      </p>
      {decants ? (
        <p className="text-xs text-texto-tenue">
          Decants, muestras y probadores. Entran en las sugerencias hasta que se acaban; si compras
          el frasco de uno, ábrelo y pulsa «Lo he comprado».
        </p>
      ) : null}

      {/*
        Filas y no tarjetas: con cincuenta perfumes, cincuenta cajas iguales son
        un muro. El filete de la izquierda lleva el tono de la familia principal
        y la foto del frasco, cuando la hay, hace reconocible cada fila sin leerla.
      */}
      <ul className="-mx-4 divide-y divide-borde/60 border-y border-borde/60">
        {perfumes.map((perfume) => {
          const tono = tonoDePerfume(perfume.familias);
          return (
            <li key={perfume.id}>
              <Link
                href={`/coleccion/${perfume.id}`}
                className="flex items-stretch gap-3 px-4 py-3 transition active:bg-superficie-alta"
              >
                <span
                  aria-hidden="true"
                  className="w-1 shrink-0"
                  style={{ backgroundColor: tono ?? 'transparent' }}
                />
                <FotoFrasco
                  src={fotoDePerfume(perfume, 'miniatura')}
                  className="h-16 w-12 self-center"
                />
                <div className="min-w-0 flex-1">
                  <p className="nombre-perfume truncate text-lg">{perfume.nombre}</p>
                  <p className="truncate text-sm text-texto-tenue">
                    {perfume.marca}
                    {perfume.concentracion ? ` · ${perfume.concentracion}` : ''}
                  </p>
                  <p className="mt-0.5 text-xs text-texto-tenue">
                    {perfume.vecesUsado ? `${perfume.vecesUsado} usos` : 'Sin estrenar'}
                    {perfume.ultimoUso ? ` · último ${formatearFecha(perfume.ultimoUso)}` : ''}
                  </p>
                </div>
                <div className="flex shrink-0 flex-col items-end justify-center gap-1">
                  {perfume.valoracion ? (
                    <span className="text-sm text-texto-tenue">
                      <span aria-hidden="true">★ </span>
                      {perfume.valoracion}
                      <span className="sr-only"> de 5</span>
                    </span>
                  ) : null}
                  {perfume.estado === 'LO_TUVE' ? <span className="etiqueta">lo tuve</span> : null}
                  {perfume.estado === 'DECANT_GASTADO' ? (
                    <span className="etiqueta">gastado</span>
                  ) : null}
                  {perfume.archivado ? <span className="etiqueta">archivado</span> : null}
                </div>
              </Link>
            </li>
          );
        })}
      </ul>

      {perfumes.length === 0 ? (
        <div className="tarjeta space-y-3 text-sm">
          <p>
            {filtros.texto && !hayFiltros
              ? `No tienes nada que se llame «${filtros.texto}».`
              : hayFiltros
                ? 'Ningún perfume cumple todos estos filtros a la vez.'
                : decants
                  ? 'Todavía no tienes decants.'
                  : 'Todavía no hay perfumes en la colección.'}
            {archivadosQueCoinciden > 0
              ? ` ${archivadosQueCoinciden === 1 ? 'Hay 1 archivado que coincide' : `Hay ${archivadosQueCoinciden} archivados que coinciden`}.`
              : ''}
          </p>
          <div className="flex flex-wrap gap-2">
            {archivadosQueCoinciden > 0 ? (
              <Link href={`/coleccion?${conArchivados}`} className="boton-secundario px-4 text-sm">
                Ver archivados
              </Link>
            ) : null}
            {hayFiltros ? (
              <Link
                href={
                  filtros.texto
                    ? `/coleccion?${decants ? 'tipo=decants&' : ''}q=${encodeURIComponent(filtros.texto)}`
                    : `/coleccion${pestanaDecants}`
                }
                className="boton-secundario px-4 text-sm"
              >
                Quitar filtros
              </Link>
            ) : (
              <Link
                href={
                  filtros.texto
                    ? `/coleccion/nuevo?${decants ? 'tipo=decant&' : ''}nombre=${encodeURIComponent(filtros.texto)}`
                    : altaNueva
                }
                className="boton-secundario px-4 text-sm"
              >
                {filtros.texto ? 'Añadirlo' : decants ? 'Añadir un decant' : 'Añadir un perfume'}
              </Link>
            )}
          </div>
        </div>
      ) : null}
    </div>
  );
}
