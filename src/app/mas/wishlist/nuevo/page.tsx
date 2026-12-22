/**
 * Seccion 4.5 — Añadir o editar un deseo.
 *
 * Primero se elige el perfume del catalogo (`BuscadorDeDeseo`) y, si no esta,
 * se crea su ficha en `/mas/wishlist/ficha`. Elegido, se ve si merece la pena
 * y solo queda decir la prioridad, el precio objetivo y las notas personales.
 *
 *   ?ficha=uuid&contextos=uuid,uuid  el perfume elegido (y para que se querria)
 *   ?deseo=uuid                      edita ese deseo
 *   ?hueco=texto                     desde Huecos o Reparto: va a las notas
 */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { fotoDeFicha } from '@/dominio/foto';
import { esUuid } from '@/dominio/navegacion';
import { usuarioActual } from '@/servicios/auth';
import { fichaParaAlta, listarContextos, miFrascoDeFicha } from '@/servicios/consultas';
import { valorarFicha } from '@/servicios/valorar-ficha';
import { listarWishlist } from '@/servicios/wishlist';
import { FotoFrasco } from '@/componentes/FotoFrasco';
import { BuscadorDeDeseo } from './BuscadorDeDeseo';
import { FormularioDeseo } from './FormularioDeseo';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Añadir a la wishlist' };

export const dynamic = 'force-dynamic';

export default async function PaginaDeseo({
  searchParams,
}: {
  searchParams: Promise<{
    ficha?: string;
    contextos?: string;
    deseo?: string;
    hueco?: string;
    cambiar?: string;
  }>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  const p = await searchParams;
  const deseo = esUuid(p.deseo)
    ? (await listarWishlist(userId)).find((d) => d.id === p.deseo)
    : undefined;
  if (p.deseo && !deseo) redirect('/mas/wishlist');

  // Lo que hay que conservar al ir a elegir el perfume y volver.
  const contexto = new URLSearchParams();
  if (deseo) contexto.set('deseo', deseo.id);
  const hueco = p.hueco?.slice(0, 300);
  if (hueco) contexto.set('hueco', hueco);
  const cola = contexto.size > 0 ? `?${contexto}` : '';

  const elegida = esUuid(p.ficha) ? p.ficha : p.cambiar ? null : (deseo?.fichaId ?? null);
  const ficha = elegida ? await fichaParaAlta(elegida) : null;
  // Los contextos dichos al crear la ficha; o los del deseo, si sigue siendo esa.
  const contextoIds = p.contextos
    ? p.contextos.split(',').filter(esUuid)
    : ficha && ficha.id === deseo?.fichaId
      ? (deseo.contextoIds ?? [])
      : [];
  const [valoracion, miFrascoId, contextos] = ficha
    ? await Promise.all([
        valorarFicha(userId, { fichaId: ficha.id, contextoIds }),
        miFrascoDeFicha(userId, ficha.id),
        listarContextos(userId),
      ])
    : [null, null, []];

  return (
    <div className="space-y-5">
      <h1 className="titulo">{deseo ? 'Editar deseo' : 'Añadir a la wishlist'}</h1>

      {ficha ? (
        <>
          <section className="tarjeta flex items-center gap-4">
            <FotoFrasco src={fotoDeFicha(ficha, 'grande')} className="h-24 w-18" />
            <div className="min-w-0 flex-1">
              <p className="nombre-perfume text-lg">{ficha.nombre}</p>
              <p className="text-sm text-texto-tenue">
                {[ficha.marca, ficha.concentracion, ficha.anioLanzamiento].filter(Boolean).join(' · ')}
              </p>
              <Link
                href={`/mas/wishlist/nuevo?${new URLSearchParams([...contexto, ['cambiar', '1']])}`}
                className="mt-1 inline-block text-sm underline"
              >
                Elegir otro
              </Link>
            </div>
          </section>
          {miFrascoId ? (
            <p className="aviso-atencion">
              Este perfume ya está en tu colección.{' '}
              <Link href={`/coleccion/${miFrascoId}`} className="underline">
                Ver el que tienes
              </Link>
            </p>
          ) : null}
          {valoracion ? (
            <FormularioDeseo
              key={ficha.id}
              deseoId={deseo?.id ?? null}
              fichaId={ficha.id}
              // Lo deducido no se guarda: cambiara solo cuando cambie la coleccion.
              contextoIds={contextoIds}
              contextos={contextos.map((c) => ({ id: c.id, nombre: c.nombre }))}
              valoracion={valoracion}
              prioridad={deseo?.prioridad ?? 'LO_QUIERO'}
              precioObjetivo={deseo?.precioObjetivo ?? null}
              notas={deseo?.notas ?? (hueco ? `Para el hueco ${hueco}.` : null)}
            />
          ) : null}
        </>
      ) : (
        <>
          {deseo ? (
            <p className="aviso-atencion">
              Busca «{deseo.nombre}» en el catálogo para que pueda valorarlo por ti.
            </p>
          ) : null}
          <BuscadorDeDeseo
            inicial={deseo?.nombre ?? ''}
            volverA={`/mas/wishlist/nuevo${cola}`}
            marca={deseo && !deseo.fichaId ? deseo.marca : undefined}
          />
        </>
      )}
      <Link href="/mas/wishlist" className="block text-center text-sm underline">
        Volver a la wishlist
      </Link>
    </div>
  );
}
