/**
 * Seccion 10.3 — Modo viaje.
 *
 * La estacion se calcula con el tiempo del DESTINO, no con el de casa, que es
 * justo el punto de la funcion, y para cada dia del viaje y cada momento: la
 * noche refresca, y en un viaje largo el tiempo cambia.
 */
import { redirect } from 'next/navigation';
import { Cabecera } from '@/componentes/Cabecera';
import { usuarioActual } from '@/servicios/auth';
import { nombrarEstaciones, planDeViaje } from '@/servicios/pantalla-viaje';
import { zonaDelUsuario } from '@/servicios/zona';
import type { Estacion, Momento } from '@/dominio/tipos';
import { FormularioViaje } from './FormularioViaje';
import { BloquePromedios } from '@/componentes/BloquePromedios';
import { fechaOVacia } from '@/dominio/navegacion';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Modo viaje' };

export const dynamic = 'force-dynamic';

const NOMBRE_MOMENTO: Record<Momento, string> = { DIA: 'Día', NOCHE: 'Noche' };

/** A partir de aqui, un frasco se siente hecho para el viaje; por debajo del otro, todoterreno. */
const ENCAJE_ALTO = 0.85;
const ENCAJE_BAJO = 0.6;

const etiquetaEncaje = (encaje: number) =>
  encaje >= ENCAJE_ALTO
    ? 'Hecho para este viaje'
    : encaje < ENCAJE_BAJO
      ? 'Todoterreno: entra porque sirve para casi todo'
      : null;

const entero = (valor: string | undefined) =>
  Number(valor) >= 1 ? Math.floor(Number(valor)) : undefined;

const listaDeIds = (valor: string | undefined) => (valor ?? '').split(',').filter(Boolean);

export default async function PaginaViaje({
  searchParams,
}: {
  searchParams: Promise<Record<string, string | undefined>>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  const p = await searchParams;
  const tope = entero(p.tope);
  const minimo = entero(p.minimo);
  const {
    contextos,
    contextosDia,
    contextosNoche,
    desde,
    hasta,
    dias,
    destino,
    tramos,
    resumenTiempo,
    resultado,
  } = await planDeViaje(userId, await zonaDelUsuario(), {
    desde: fechaOVacia(p.desde),
    hasta: fechaOVacia(p.hasta),
    dia: listaDeIds(p.dia),
    noche: listaDeIds(p.noche),
    minimo,
    tope,
    // Ubicacion del destino, si se ha indicado; si no, la de casa.
    destino:
      p.lat && p.lon && Number.isFinite(Number(p.lat)) && Number.isFinite(Number(p.lon))
        ? { lat: Number(p.lat), lon: Number(p.lon), etiqueta: p.lugar || 'Destino' }
        : null,
  });

  const nombreContexto = (id: string) => contextos.find((c) => c.id === id)?.nombre ?? '—';

  // Con mas de un tramo de tiempo en un momento, cada requisito dice el suyo.
  // Un contexto atemporal no tiene momento: se nombra solo.
  const describirRequisito = (r: { contextoId: string; momento: Momento | null; estaciones?: Estacion[] }) =>
    r.momento === null
      ? nombreContexto(r.contextoId)
      : `${nombreContexto(r.contextoId)} ${NOMBRE_MOMENTO[r.momento]}` +
        (r.estaciones && (tramos?.[r.momento].length ?? 0) > 1 ? ` (${nombrarEstaciones(r.estaciones)})` : '');


  return (
    <div className="space-y-5">
      <Cabecera
        titulo="Modo viaje"
        volver="/mas"
        descripcion={
          <>Los frascos de tu colección que mejor encajan con este viaje, sin llevar de más.</>
        }
      />

      <FormularioViaje
        contextos={contextos}
        contextosDia={contextosDia}
        contextosNoche={contextosNoche}
        desde={desde}
        hasta={hasta}
        dias={dias}
        minimo={minimo}
        tope={tope}
        destino={destino}
      />

      {resultado ? (
        <>
          {resumenTiempo ? <p className="text-sm text-texto-tenue">{resumenTiempo}</p> : null}

          {resultado.frascos.length > 0 ? (
            <section className="space-y-3">
              <h2 className="subtitulo">
                Llévate {resultado.frascos.length}{' '}
                {resultado.frascos.length === 1 ? 'frasco' : 'frascos'}
                {resultado.esOptimo ? '' : ' (aproximado)'}
              </h2>
              {resultado.faltanParaMinimo > 0 ? (
                <p className="text-sm text-texto-tenue">
                  Querías llevar al menos {minimo}, pero no hay más perfumes de tu colección que
                  encajen con este viaje.
                </p>
              ) : null}
              <ul className="space-y-2">
                {resultado.frascos.map(({ perfume, cubre, deRefuerzo, encaje }) => (
                  <li key={perfume.id} className="tarjeta space-y-2">
                    <div>
                      <p className="nombre-perfume text-lg">{perfume.nombre}</p>
                      <p className="text-sm text-texto-tenue">{perfume.marca}</p>
                    </div>
                    {etiquetaEncaje(encaje) ? (
                      <p className="text-xs text-texto-tenue">
                        {etiquetaEncaje(encaje)} · encaje {Math.round(encaje * 100)} %
                      </p>
                    ) : null}
                    <p className="text-sm">
                      {deRefuerzo ? 'De refuerzo · también sirve para: ' : 'Cubre: '}
                      {cubre.map(describirRequisito).join(' · ')}
                    </p>
                    {perfume.promedios ? <BloquePromedios promedios={perfume.promedios} /> : null}
                  </li>
                ))}
              </ul>
            </section>
          ) : (
            <p className="tarjeta text-sm text-texto-tenue">
              Ningún perfume de la colección encaja con esa combinación en el destino.
            </p>
          )}

          {resultado.sinCubrir.length > 0 ? (
            <section className="space-y-2">
              <h2 className="subtitulo">Sin cubrir</h2>
              <ul className="flex flex-wrap gap-2">
                {resultado.sinCubrir.map((r) => (
                  <li
                    key={`${r.contextoId}-${r.momento}-${r.estaciones?.join(',') ?? ''}`}
                    className="etiqueta text-sm text-id-nula"
                  >
                    {describirRequisito(r)}
                  </li>
                ))}
              </ul>
            </section>
          ) : null}
        </>
      ) : (
        <p className="tarjeta text-sm text-texto-tenue">
          Elige los contextos que esperas de día y de noche y te digo qué llevarte.
        </p>
      )}
    </div>
  );
}
