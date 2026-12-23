/**
 * Seccion 10.1 — Deteccion de huecos.
 *
 * Cada hueco enlaza a crear una entrada de wishlist, que es para lo que sirve
 * saber que te falta.
 */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { Cabecera } from '@/componentes/Cabecera';
import { PestanasAnalisis } from '@/componentes/PestanasAnalisis';
import { usuarioActual } from '@/servicios/auth';
import { PropuestasMarcas } from '@/componentes/PropuestasMarcas';
import { datosDeHuecos, type CombinacionDescrita } from '@/servicios/pantalla-analisis';
import { zonaDelUsuario } from '@/servicios/zona';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Huecos' };

export const dynamic = 'force-dynamic';

export default async function PaginaHuecos() {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  // Lo mismo que `GET /api/v1/analisis` (servicios/pantalla-analisis.ts).
  const datos = await datosDeHuecos(userId, await zonaDelUsuario());
  const { contextos, cubresSinSaberlo, porcentaje } = datos;
  const enlaceWishlist = (hueco: CombinacionDescrita) =>
    `/mas/wishlist/nuevo?hueco=${encodeURIComponent(hueco.textoWishlist)}`;

  return (
    <div className="space-y-5">
      <Cabecera
        titulo="Análisis"
        volver="/mas"
      />
      <PestanasAnalisis actual="huecos" />
      <p className="text-sm text-texto-tenue">
        Contextos × momentos × estaciones que no cubre ningún perfume que tengas.
      </p>

      <section className="tarjeta space-y-2">
        <div className="flex items-baseline justify-between">
          <span className="text-2xl font-bold">{porcentaje}%</span>
          <span className="text-sm text-texto-tenue">
            {datos.cubiertas} de {datos.totalCombinaciones} cubiertas
          </span>
        </div>
        <div className="h-2 overflow-hidden rounded-full bg-superficie-alta">
          <div className="h-full bg-acento" style={{ width: `${porcentaje}%` }} />
        </div>
        {datos.coberturaReal !== null ? (
          <p className="text-sm text-texto-tenue">
            Contando lo que haces de verdad: el {datos.coberturaReal} % de tus usos del último
            año fue en una situación que tienes cubierta.
          </p>
        ) : null}
      </section>

      {cubresSinSaberlo.length > 0 ? (
        <section className="space-y-2">
          <h2 className="subtitulo">Ya lo cubres sin saberlo</h2>
          <p className="text-sm text-texto-tenue">
            Te los pones así y no los tienes marcados. Marcarlos cierra huecos sin comprar nada.
          </p>
          <PropuestasMarcas
            propuestas={cubresSinSaberlo.map((p) => ({
              ...p,
              nombre: `${p.nombre} (cierra ${p.cierra} ${p.cierra === 1 ? 'hueco' : 'huecos'})`,
            }))}
            contextos={contextos}
            conPerfume
          />
        </section>
      ) : null}

      {datos.totalHuecos === 0 ? (
        <p className="tarjeta text-sm text-texto">
          No te falta ninguna combinación. Enhorabuena, y lo siento por tu cartera.
        </p>
      ) : (
        <>
          <section className="space-y-2">
            <h2 className="subtitulo">Los que te encuentras</h2>
            {datos.vividos.length > 0 ? (
              <>
                <p className="text-sm text-texto-tenue">
                  Situaciones en las que has estado este último año sin nada marcado para ellas, de
                  más a menos veces.
                </p>
                <ul className="grupo">
                  {datos.vividos.map((hueco) => (
                    <li key={`${hueco.contextoId}-${hueco.momento}-${hueco.estacion}`}>
                      <Link href={enlaceWishlist(hueco)} className="fila-toque justify-between">
                        <span className="min-w-0 flex-1 truncate text-id-nula">
                          {hueco.descripcion}
                        </span>
                        <span className="etiqueta text-xs">
                          {hueco.usos} {hueco.usos === 1 ? 'vez' : 'veces'}
                        </span>
                      </Link>
                    </li>
                  ))}
                </ul>
              </>
            ) : (
              <p className="tarjeta text-sm text-texto-tenue">
                Ninguno: en el último año, todo lo que has vivido lo tenías cubierto.
              </p>
            )}
          </section>

          {datos.totalTeoricos > 0 ? (
            <details className="space-y-4">
              <summary className="subtitulo">
                Combinaciones que no has vivido ({datos.totalTeoricos})
              </summary>
              <p className="mt-2 text-sm text-texto-tenue">
                Nadie las cubre, pero en el último año no te has visto en ellas: no apremian.
              </p>
              {datos.teoricos.map(({ contextoId, nombre, huecos }) => (
                <div key={contextoId} className="mt-3 space-y-2">
                  <h3 className="text-sm font-medium">
                    {nombre}{' '}
                    <span className="text-texto-tenue">({huecos.length})</span>
                  </h3>
                  <ul className="flex flex-wrap gap-2">
                    {huecos.map((hueco) => (
                      <li key={`${hueco.momento}-${hueco.estacion}`}>
                        <Link href={enlaceWishlist(hueco)} className="chip">
                          {hueco.etiqueta}
                        </Link>
                      </li>
                    ))}
                  </ul>
                </div>
              ))}
            </details>
          ) : null}
        </>
      )}

      {datos.frageles.length > 0 ? (
        <section className="space-y-2">
          <h2 className="subtitulo">Pendientes de un hilo</h2>
          <p className="text-sm text-texto-tenue">
            Estas las cubre un solo frasco: si lo vendes o se acaba, se abre un hueco.
          </p>
          <ul className="flex flex-wrap gap-2">
            {datos.frageles.map((c) => (
              <li
                key={`${c.contextoId}-${c.momento}-${c.estacion}`}
                className="etiqueta text-sm text-id-parcial"
              >
                {c.descripcion}
              </li>
            ))}
          </ul>
        </section>
      ) : null}
    </div>
  );
}
