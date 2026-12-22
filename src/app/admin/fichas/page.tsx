/**
 * Las fichas por despachar: las que han entrado a mano sin revisar y las que
 * no tienen foto. Solo para los ids de `SCENTIFY_ADMINS`; para el
 * resto, 404.
 */
import Link from 'next/link';
import { FotoFrasco } from '@/componentes/FotoFrasco';
import { fotoDeFicha } from '@/dominio/foto';
import {
  buscarFichas,
  exigirAdmin,
  fichasNuevas,
  fichasSinFoto,
  resumenDelPortal,
  type FichaDeLista,
} from '@/servicios/admin';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Fichas', robots: { index: false } };

export const dynamic = 'force-dynamic';

type Lista = 'nuevas' | 'sin-foto';

export default async function PaginaFichasAdmin({
  searchParams,
}: {
  searchParams: Promise<Record<string, string | undefined>>;
}) {
  await exigirAdmin();
  const p = await searchParams;
  const lista: Lista = p.lista === 'sin-foto' ? 'sin-foto' : 'nuevas';
  const q = (p.q ?? '').trim().slice(0, 100);
  const [resumen, fichas] = await Promise.all([
    resumenDelPortal(),
    q ? buscarFichas(q) : lista === 'nuevas' ? fichasNuevas() : fichasSinFoto(),
  ]);

  return (
    <div className="space-y-5">
      <header className="space-y-1">
        <Link href="/admin" className="text-sm underline">
          Administración
        </Link>
        <h1 className="titulo">Fichas</h1>
        <p className="text-sm text-texto-tenue">
          Las fichas son comunes: lo que cambies aquí lo ve todo el que tenga ese perfume.
        </p>
      </header>

      {p.borrada ? (
        <p className="aviso-hecho" role="status">
          Ficha borrada.
        </p>
      ) : null}

      <form action="/admin/fichas" role="search" className="flex gap-2">
        <input type="search" name="q" defaultValue={q} aria-label="Buscar una ficha" placeholder="Buscar una ficha…" />
        <button type="submit" className="boton-secundario shrink-0 px-4">
          Buscar
        </button>
      </form>

      <nav className="flex gap-2" aria-label="Listas">
        <Link
          href="/admin/fichas"
          className="opcion flex-1 text-center"
          data-activo={!q && lista === 'nuevas' ? 'true' : undefined}
          aria-current={!q && lista === 'nuevas' ? 'page' : undefined}
        >
          Nuevas ({resumen.nuevas})
        </Link>
        <Link
          href="/admin/fichas?lista=sin-foto"
          className="opcion flex-1 text-center"
          data-activo={!q && lista === 'sin-foto' ? 'true' : undefined}
          aria-current={lista === 'sin-foto' ? 'page' : undefined}
        >
          Sin foto ({resumen.sinFoto})
        </Link>
      </nav>

      <p className="text-sm text-texto-tenue">
        {q
          ? `Fichas que coinciden con «${q}», revisadas o no.`
          : lista === 'nuevas'
            ? 'Dadas de alta a mano y sin revisar, de la más reciente a la más antigua.'
            : 'Sin foto de catálogo, primero las que más gente tiene. Las que solo tienen la de Fragrantica también cuentan: esa se quita antes de publicar.'}
      </p>

      {fichas.length === 0 ? (
        <p className="tarjeta text-sm text-texto-tenue">
          {q ? 'Ninguna ficha coincide.' : lista === 'nuevas' ? 'No hay fichas por revisar.' : 'Todas las fichas tienen foto.'}
        </p>
      ) : (
        <ul className="space-y-2">
          {fichas.map((ficha) => (
            <li key={ficha.id}>
              <FilaFicha ficha={ficha} lista={lista} />
            </li>
          ))}
        </ul>
      )}
      {fichas.length === 100 && !q ? (
        <p className="text-xs text-texto-tenue">
          Se enseñan las 100 primeras; al despachar estas aparecen las siguientes.
        </p>
      ) : null}
    </div>
  );
}

function FilaFicha({ ficha, lista }: { ficha: FichaDeLista; lista: Lista }) {
  return (
    <Link href={`/admin/fichas/${ficha.id}?lista=${lista}`} className="tarjeta flex items-center gap-3">
      <FotoFrasco src={fotoDeFicha(ficha, 'miniatura')} className="h-14 w-10" />
      <span className="min-w-0 flex-1">
        <span className="block truncate font-semibold">{ficha.nombre}</span>
        <span className="block truncate text-sm text-texto-tenue">
          {ficha.marca}
          {ficha.concentracion ? ` · ${ficha.concentracion}` : ''}
          {ficha.anioLanzamiento ? ` · ${ficha.anioLanzamiento}` : ''}
        </span>
      </span>
      <span className="shrink-0 text-right text-xs text-texto-tenue">
        {ficha.frascos === 1 ? '1 frasco' : `${ficha.frascos} frascos`}
        {!ficha.fotoEn && ficha.fragranticaUrl ? (
          <span className="block">Fragrantica</span>
        ) : null}
      </span>
    </Link>
  );
}
