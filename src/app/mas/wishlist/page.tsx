/** Seccion 4.5 — Wishlist. */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { usuarioActual } from '@/servicios/auth';
import { Cabecera } from '@/componentes/Cabecera';
import { Fila, Grupo } from '@/componentes/Lista';
import { MenuCabecera } from '@/componentes/Menu';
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
      <Cabecera
        titulo="Wishlist"
        acciones={
          <MenuCabecera
            icono="mas"
            etiqueta="Añadir"
            opciones={[
              { texto: 'Añadir deseo', href: '/mas/wishlist/nuevo' },
              { texto: '¿Merece la pena? Uno que no está en la lista', href: '/evaluar' },
            ]}
          />
        }
      />

      {/* Lo que se busca con prisa, en la tienda: a la vista y no solo en el «+». */}
      <Grupo>
        <Fila
          href="/evaluar"
          icono="bolsa"
          titulo="¿Merece la pena?"
          subtitulo="Compara uno con tu colección antes de comprarlo"
        />
      </Grupo>

      {deseos.length > 1 ? (
        <nav aria-label="Orden" className="segmentado">
          {[
            { href: '/mas/wishlist', texto: 'Prioridad', activo: orden !== 'antiguedad' },
            { href: '/mas/wishlist?orden=antiguedad', texto: 'Antigüedad', activo: orden === 'antiguedad' },
          ].map((o) => (
            <Link
              key={o.texto}
              href={o.href}
              replace
              scroll={false}
              aria-current={o.activo ? 'page' : undefined}
              className="segmento"
            >
              {o.texto}
            </Link>
          ))}
        </nav>
      ) : null}

      <ul className="space-y-2">
        {deseos.map((d) => {
          const meses = mesesDesde(d.creadoEn.toISOString());
          const delDeseo = `nombre=${encodeURIComponent(d.nombre)}&marca=${encodeURIComponent(d.marca)}&deseo=${d.id}${d.fragranticaUrl ? `&url=${encodeURIComponent(d.fragranticaUrl)}` : ''}${d.fichaId ? `&ficha=${d.fichaId}` : ''}${d.contextoIds ? `&contextos=${d.contextoIds.join(',')}` : ''}`;
          const hrefConvertir = `/coleccion/nuevo?${delDeseo}`;
          const hrefEvaluar = `/evaluar?${delDeseo}`;
          return (
            <TarjetaDeseo
              key={d.id}
              deseo={{ id: d.id, nombre: d.nombre, marca: d.marca }}
              hrefConvertir={hrefConvertir}
              hrefEvaluar={hrefEvaluar}
            >
              <div className="flex items-center gap-3 pr-8">
                <FotoFrasco src={d.fotoUrl} className="h-16 w-12" />
                <div className="min-w-0">
                  <p className="nombre-perfume text-lg">{d.nombre}</p>
                  <p className="text-sm text-texto-tenue">{d.marca}</p>
                  <span className={`etiqueta mt-1 ${PRIORIDAD[d.prioridad]?.clase ?? ''}`}>
                    {PRIORIDAD[d.prioridad]?.texto ?? d.prioridad}
                  </span>
                </div>
              </div>
              <p className="text-sm text-texto-tenue">
                {d.precioObjetivo ? `Hasta ${formatearPrecio(d.precioObjetivo)} · ` : ''}
                desde {formatearFecha(d.creadoEn.toISOString().slice(0, 10))}
                {meses >= 3 ? ` · lleva ${meses} meses ahí` : ''}
              </p>
              {d.notas ? <p className="text-sm">{d.notas}</p> : null}
              {d.valoracion ? (
                <div className={`rounded-lg px-3 py-2 text-sm ${CLASE_VEREDICTO[d.valoracion.veredicto]}`}>
                  <p className="font-semibold">{d.valoracion.titulo}</p>
                  <p className="text-texto-tenue">
                    {d.valoracion.parecidos.length > 0
                      ? `Se parece a ${enumerar(d.valoracion.parecidos.map((p) => p.nombre))}, que ya tienes.`
                      : d.valoracion.resumen}
                  </p>
                </div>
              ) : d.fichaId ? null : (
                <p className="text-sm text-texto-tenue">
                  Pulsa «Editar» y elígelo del catálogo para saber si se parece a algo que ya tienes y si merece la pena.
                </p>
              )}
            </TarjetaDeseo>
          );
        })}
      </ul>

      {deseos.length === 0 ? (
        <div className="tarjeta space-y-4">
          <p className="text-texto-tenue">
            La lista está vacía. Busca un perfume que te guste y te digo si se parece a algo que ya
            tienes y si aporta algo a tu colección.
          </p>
          <Link href="/mas/wishlist/nuevo" className="boton-primario w-full">
            Añadir deseo
          </Link>
        </div>
      ) : null}

      {conseguidos.length > 0 ? (
        <details className="grupo">
          <summary className="px-4 font-medium [&::after]:!right-5">
            Conseguidos <span className="text-texto-tenue">({conseguidos.length})</span>
          </summary>
          <ul className="divide-y divide-borde/60 border-t border-borde/60">
            {conseguidos.map((d) => (
              <li key={d.id}>
                <Link href={`/coleccion/${d.convertidoAPerfumeId}`} className="fila-toque">
                  <span className="min-w-0 truncate">
                    {d.nombre} <span className="text-texto-tenue">· {d.marca}</span>
                  </span>
                </Link>
              </li>
            ))}
          </ul>
        </details>
      ) : null}
    </div>
  );
}
