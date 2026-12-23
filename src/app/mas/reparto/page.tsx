/**
 * Reparto por contexto, momento y estacion: en que casillas vas mas cojo que en
 * el resto de tu coleccion, teniendo en cuenta cuanto usas cada contexto. No
 * dice si tienes muchos perfumes, sino donde tienes menos que en lo demas.
 *
 * Cada contexto enseña la frecuencia que dices al lado de la real de los
 * ultimos 90 dias, para ver si te desvias y ajustarla. Cada casilla enlaza a
 * la coleccion filtrada, para ver cuales son; las escasas, ademas, a la
 * wishlist.
 */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { Cabecera } from '@/componentes/Cabecera';
import { PestanasAnalisis } from '@/componentes/PestanasAnalisis';
import { usuarioActual } from '@/servicios/auth';
import { datosDeReparto, type CasillaDescrita } from '@/servicios/pantalla-analisis';
import { zonaDelUsuario } from '@/servicios/zona';
import { ESTACIONES } from '@/dominio/huecos';
import { formatearFrecuencia } from '@/dominio/contextos';
import type { NivelReparto } from '@/dominio/reparto';
import type { Estacion, Momento } from '@/dominio/tipos';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Reparto' };

export const dynamic = 'force-dynamic';

const NOMBRE_ESTACION: Record<Estacion, string> = {
  PRIMAVERA: 'Primavera',
  VERANO: 'Verano',
  OTONO: 'Otoño',
  INVIERNO: 'Invierno',
};

const NOMBRE_MOMENTO: Record<Momento, string> = { DIA: 'Día', NOCHE: 'Noche' };

/** El filete lateral lleva el tono; el numero, el contraste. */
const BORDE_NIVEL: Record<NivelReparto, string> = {
  vacia: 'border-id-nula',
  escasa: 'border-id-parcial',
  normal: 'border-id-total',
  holgada: 'border-acento',
  'sin-uso': 'border-borde',
  'sin-frecuencia': 'border-borde',
};

const TEXTO_NIVEL: Record<NivelReparto, string> = {
  vacia: 'Vacía',
  escasa: 'Escasa',
  normal: 'Bien',
  holgada: 'Holgada',
  'sin-uso': 'Sin uso',
  'sin-frecuencia': '—',
};

const claveDe = (c: CasillaDescrita) => `${c.contextoId}-${c.momento}-${c.estacion}`;
const decimal = (n: number) => n.toLocaleString('es-ES', { maximumFractionDigits: 1 });

export default async function PaginaReparto() {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  // Lo mismo que `GET /api/v1/analisis` (servicios/pantalla-analisis.ts).
  const { contextos, porReforzar, holgadas, equilibrado, sinFrecuencia } = await datosDeReparto(
    userId,
    await zonaDelUsuario(),
  );

  const enlaceColeccion = (c: CasillaDescrita) =>
    `/coleccion?${new URLSearchParams({
      estado: 'LO_TENGO',
      contexto: c.contextoId,
      ...(c.momento ? { momento: c.momento } : {}),
      ...(c.estacion ? { estacion: c.estacion } : {}),
    }).toString()}`;
  const enlaceWishlist = (c: CasillaDescrita) =>
    `/mas/wishlist/nuevo?hueco=${encodeURIComponent(c.textoWishlist)}`;

  const Casilla = ({ c }: { c: CasillaDescrita }) => {
    const apagada = c.nivel === 'sin-uso' || c.nivel === 'sin-frecuencia';
    return (
      <Link
        href={enlaceColeccion(c)}
        className={`flex min-h-tactil flex-col justify-center rounded border-l-4 bg-superficie-alta px-3 py-1 ${BORDE_NIVEL[c.nivel]} ${apagada ? 'opacity-60' : ''}`}
        aria-label={`${c.partes.join(', ')}: ${c.cuantos} perfumes, ${
          c.nivel === 'sin-frecuencia' ? 'sin frecuencia' : TEXTO_NIVEL[c.nivel].toLowerCase()
        }${c.detalle ? `, ${c.detalle}` : ''}`}
      >
        <span className="flex items-baseline justify-between gap-1">
          <span className="text-lg font-bold">{c.cuantos}</span>
          <span className="text-xs text-texto-tenue">{TEXTO_NIVEL[c.nivel]}</span>
        </span>
        {c.esperado !== null && c.nivel !== 'sin-uso' ? (
          <span className="text-xs text-texto-tenue">de ~{decimal(c.esperado)}</span>
        ) : null}
      </Link>
    );
  };

  return (
    <div className="space-y-5">
      <Cabecera
        titulo="Análisis"
        volver="/mas"
      />
      <PestanasAnalisis actual="reparto" />
      <div className="space-y-2 text-sm text-texto-tenue">
        <p>
          Dónde vas más cojo respecto al resto de tu colección. No mide si tienes muchos o pocos
          perfumes: compara cada contexto, momento y estación con los demás, teniendo en cuenta
          cuánto los usas (donde más lo usas, más frascos pide).
        </p>
        <p>
          «3, de ~6» son 3 perfumes donde, al ritmo del resto de tu colección, tendrías unos 6. Uno
          marcado para varios cuenta en todos. Toca una casilla para ver cuáles son.
        </p>
        <p>
          Las frecuencias se cambian en{' '}
          <Link href="/mas/contextos" className="underline underline-offset-2">
            Contextos
          </Link>
          . Al lado, la real de los últimos 90 días.
        </p>
      </div>

      {porReforzar.length > 0 ? (
        <section className="space-y-2">
          <h2 className="subtitulo">Donde vas más cojo</h2>
          <p className="text-sm text-texto-tenue">
            Vacías, o bastante por detrás del resto de tu colección para lo que las usas. Primero
            las que más se quedan atrás. Toca para apuntar en la wishlist.
          </p>
          <ul className="grupo">
            {porReforzar.map((c) => (
              <li key={claveDe(c)}>
                <Link href={enlaceWishlist(c)} className="fila-toque justify-between">
                  <span className="min-w-0 flex-1">
                    <span
                      className={`block truncate ${c.nivel === 'vacia' ? 'text-id-nula' : 'text-id-parcial'}`}
                    >
                      {c.descripcion}
                    </span>
                    <span className="block truncate text-xs text-texto-tenue">{c.detalle}</span>
                  </span>
                  <span className="etiqueta">{c.cuantos}</span>
                </Link>
              </li>
            ))}
          </ul>
        </section>
      ) : null}

      {equilibrado ? (
        <p className="tarjeta text-sm text-texto">
          Reparto equilibrado: ninguna casilla va claramente por detrás ni por delante del resto.
        </p>
      ) : null}

      {holgadas.length > 0 ? (
        <section className="space-y-2">
          <h2 className="subtitulo">Donde vas más servido</h2>
          <p className="text-sm text-texto-tenue">
            Bastante por delante del resto para lo que las usas: aquí otro frasco suma menos que en
            las de arriba.
          </p>
          <ul className="grupo">
            {holgadas.map((c) => (
              <li key={claveDe(c)}>
                <Link href={enlaceColeccion(c)} className="fila-toque justify-between">
                  <span className="min-w-0 flex-1">
                    <span className="block truncate">{c.descripcion}</span>
                    <span className="block truncate text-xs text-texto-tenue">{c.detalle}</span>
                  </span>
                  <span className="etiqueta">{c.cuantos}</span>
                </Link>
              </li>
            ))}
          </ul>
        </section>
      ) : null}

      {contextos.length === 0 ? (
        <p className="tarjeta text-sm text-texto-tenue">No tienes contextos creados.</p>
      ) : (
        contextos.map((contexto) => {
          const delContexto = contexto.casillas;
          const momentos = contexto.momentos;
          const en = (momento: Momento, estacion: Estacion) =>
            delContexto.find((c) => c.momento === momento && c.estacion === estacion)!;
          const { real: deVerdad, conNoche } = contexto;
          return (
            <section key={contexto.id} className="tarjeta space-y-2">
              <div className="space-y-0.5">
                <h2 className="subtitulo">{contexto.nombre}</h2>
                <p className="text-sm text-texto-tenue">
                  {contexto.usosSemana === null ? (
                    'Sin frecuencia: no se juzga su reparto.'
                  ) : (
                    <>
                      {formatearFrecuencia(contexto.usosSemana)}/semana
                      {conNoche ? ` · ${contexto.pctNoche} % de noche` : ''}
                    </>
                  )}
                  {' · '}
                  <span className="text-texto">
                    real {formatearFrecuencia(deVerdad.usosSemana)}/semana
                    {conNoche && deVerdad.pctNoche != null ? ` · ${deVerdad.pctNoche} %` : ''}
                  </span>
                </p>
              </div>
              {contexto.atemporal ? (
                <>
                  <p className="text-sm text-texto-tenue">Cualquier momento y estación.</p>
                  <Casilla c={delContexto[0]!} />
                </>
              ) : (
                <div
                  className={`grid items-center gap-2 text-sm ${
                    momentos.length === 2
                      ? 'grid-cols-[minmax(0,1fr)_6.5rem_6.5rem]'
                      : 'grid-cols-[minmax(0,1fr)_6.5rem]'
                  }`}
                >
                  <span />
                  {momentos.map((m) => (
                    <span key={m} className="text-center font-medium text-texto-tenue">
                      {NOMBRE_MOMENTO[m]}
                    </span>
                  ))}
                  {ESTACIONES.map((estacion) => [
                    <span key={`${estacion}-n`} className="truncate">
                      {NOMBRE_ESTACION[estacion]}
                    </span>,
                    ...momentos.map((m) => (
                      <Casilla key={`${estacion}-${m}`} c={en(m, estacion)} />
                    )),
                  ])}
                </div>
              )}
            </section>
          );
        })
      )}

      {sinFrecuencia.length > 0 ? (
        <p className="text-sm text-texto-tenue">
          Sin frecuencia, y por eso sin juzgar: {sinFrecuencia.map((c) => c.nombre).join(', ')}.
          Dime cuántas veces a la semana los usas en{' '}
          <Link href="/mas/contextos" className="underline underline-offset-2">
            Contextos
          </Link>
          .
        </p>
      ) : null}
    </div>
  );
}
