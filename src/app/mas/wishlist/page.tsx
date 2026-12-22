/** Seccion 4.5 — Wishlist. */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { usuarioActual } from '@/servicios/auth';
import { formatearFecha } from '@/componentes/BloquePromedios';
import { CLASE_VEREDICTO } from '@/componentes/ResultadoEvaluacion';
import { FotoFrasco } from '@/componentes/FotoFrasco';
import { enumerar } from '@/dominio/resumen-evaluacion';
import { pantallaWishlist } from '@/servicios/wishlist';
import { TarjetaDeseo } from './TarjetaDeseo';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Wishlist' };

export const dynamic = 'force-dynamic';

const PRIORIDAD: Record<string, { texto: string; clase: string }> = {
  LO_NECESITO: { texto: 'Lo necesito', clase: 'bg-id-nula/15 text-id-nula' },
  LO_QUIERO: { texto: 'Lo quiero', clase: 'bg-id-parcial/15 text-id-parcial' },
  EN_EL_RADAR: { texto: 'En el radar', clase: '' },
};

/** «150 €» o «89,90 €»: la base lo guarda como «150.00». */
function formatearPrecio(precio: string): string {
  return `${precio.replace(/\.00$/, '').replace('.', ',')} €`;
}

/** Cuanto lleva un deseo esperando: la pregunta de "¿por qué no lo he comprado?". */
function mesesDesde(iso: string): number {
  return Math.floor((Date.now() - Date.parse(iso)) / (30 * 86_400_000));
}

export default async function PaginaWishlist({
  searchParams,
}: {
  searchParams: Promise<{ orden?: string }>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  const { orden } = await searchParams;
  // Lo ya comprado sale de la lista y queda abajo, en «Conseguidos».
  const { deseos, conseguidos } = await pantallaWishlist(
    userId,
    orden === 'antiguedad' ? 'antiguedad' : 'prioridad',
  );

  return (
    <div className="space-y-5">
      <header className="flex items-center justify-between">
        <h1 className="titulo">Wishlist</h1>
        <div className="flex gap-2 text-sm">
          <Link
            href="/mas/wishlist"
            data-activo={orden !== 'antiguedad'}
            className="chip"
          >
            Prioridad
          </Link>
          <Link
            href="/mas/wishlist?orden=antiguedad"
            data-activo={orden === 'antiguedad'}
            className="chip"
          >
            Antigüedad
          </Link>
        </div>
      </header>

      <Link href="/mas/wishlist/nuevo" className="boton-primario w-full">
        + Añadir deseo
      </Link>

      <ul className="space-y-2">
        {deseos.map((d) => {
          const meses = mesesDesde(d.creadoEn.toISOString());
          const delDeseo = `nombre=${encodeURIComponent(d.nombre)}&marca=${encodeURIComponent(d.marca)}&deseo=${d.id}${d.fragranticaUrl ? `&url=${encodeURIComponent(d.fragranticaUrl)}` : ''}${d.fichaId ? `&ficha=${d.fichaId}` : ''}${d.contextoIds ? `&contextos=${d.contextoIds.join(',')}` : ''}`;
          const hrefConvertir = `/coleccion/nuevo?${delDeseo}`;
          const hrefEvaluar = `/evaluar?${delDeseo}`;
          return (
            <TarjetaDeseo
              key={d.id}
              deseo={{ id: d.id, nombre: d.nombre }}
              hrefConvertir={hrefConvertir}
              hrefEvaluar={hrefEvaluar}
            >
              <div className="flex items-start justify-between gap-3">
                <div className="flex min-w-0 items-center gap-3">
                  <FotoFrasco src={d.fotoUrl} className="h-16 w-12" />
                  <div className="min-w-0">
                    <p className="nombre-perfume text-lg">{d.nombre}</p>
                    <p className="text-sm text-texto-tenue">{d.marca}</p>
                  </div>
                </div>
                <span className={`etiqueta text-xs ${PRIORIDAD[d.prioridad]?.clase ?? ''}`}>
                  {PRIORIDAD[d.prioridad]?.texto ?? d.prioridad}
                </span>
              </div>
              <p className="text-sm text-texto-tenue">
                {d.precioObjetivo ? `Hasta ${formatearPrecio(d.precioObjetivo)} · ` : ''}
                desde {formatearFecha(d.creadoEn.toISOString().slice(0, 10))}
                {meses >= 3 ? ` · lleva ${meses} meses ahí` : ''}
              </p>
              {d.notas ? <p className="text-sm">{d.notas}</p> : null}
              {d.valoracion ? (
                <div className={`border-l-4 px-3 py-2 text-sm ${CLASE_VEREDICTO[d.valoracion.veredicto]}`}>
                  <p className="font-semibold">{d.valoracion.titulo}</p>
                  <p className="text-texto-tenue">
                    {d.valoracion.parecidos.length > 0
                      ? `Se parece a ${enumerar(d.valoracion.parecidos.map((p) => p.nombre))}, que ya tienes.`
                      : d.valoracion.resumen}
                  </p>
                </div>
              ) : d.fichaId ? null : (
                <p className="text-sm text-texto-tenue">
                  <Link href={`/mas/wishlist/nuevo?deseo=${d.id}`} className="underline">
                    Elígelo del catálogo
                  </Link>{' '}
                  para saber si se parece a algo que ya tienes y si merece la pena.
                </p>
              )}
            </TarjetaDeseo>
          );
        })}
      </ul>

      {deseos.length === 0 ? (
        <p className="tarjeta text-sm text-texto-tenue">La lista está vacía. Busca un perfume que te guste y te digo si se parece a algo que ya
          tienes y si aporta algo a tu colección.</p>
      ) : null}

      {conseguidos.length > 0 ? (
        <details className="tarjeta">
          <summary className="cursor-pointer font-medium">
            Conseguidos <span className="text-texto-tenue">({conseguidos.length})</span>
          </summary>
          <ul className="mt-3 space-y-1 text-sm">
            {conseguidos.map((d) => (
              <li key={d.id}>
                <Link href={`/coleccion/${d.convertidoAPerfumeId}`} className="underline-offset-2 hover:underline">
                  {d.nombre}
                </Link>
                <span className="text-texto-tenue"> · {d.marca}</span>
              </li>
            ))}
          </ul>
        </details>
      ) : null}
    </div>
  );
}
