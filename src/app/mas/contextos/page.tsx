/**
 * Los contextos: cuales son atemporales, en que momentos existen y cuanto se
 * usan, con la frecuencia real de los ultimos 90 dias al lado.
 */
import { redirect } from 'next/navigation';
import { usuarioActual } from '@/servicios/auth';
import { accionGuardarContextos } from '@/app/acciones';
import { Cabecera } from '@/componentes/Cabecera';
import { frecuenciaRealDeContextos, listarContextos } from '@/servicios/consultas';
import { hoyIso } from '@/servicios/usos';
import { zonaDelUsuario } from '@/servicios/zona';
import { formatearFrecuencia, MAXIMO_USOS_SEMANA } from '@/dominio/contextos';
import { COMO_SE_CALCULAN_CONTEXTOS, PARA_QUE_CONTEXTOS } from '@/dominio/explicar-contextos';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Contextos' };

export const dynamic = 'force-dynamic';

export default async function PaginaContextos({
  searchParams,
}: {
  searchParams: Promise<{ guardado?: string; errorContextos?: string }>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');
  const { guardado, errorContextos } = await searchParams;
  const hoy = hoyIso(await zonaDelUsuario());
  const [contextos, real] = await Promise.all([
    listarContextos(userId),
    frecuenciaRealDeContextos(userId, hoy),
  ]);

  return (
    <div className="space-y-5">
      <Cabecera titulo="Contextos" volver="/mas" />
      {errorContextos ? (
        <p className="aviso-error" role="alert">
          No se han guardado los contextos. {errorContextos}
        </p>
      ) : guardado ? (
        <p className="aviso-hecho" role="status">
          Contextos guardados.
        </p>
      ) : null}
      <form action={accionGuardarContextos} className="space-y-4">
        <div className="tarjeta space-y-1">
          {PARA_QUE_CONTEXTOS.map((b) => (
            <div key={b.titulo} className="pt-2">
              <h3 className="text-sm font-medium">{b.titulo}</h3>
              <p className="text-sm text-texto-tenue">{b.texto}</p>
            </div>
          ))}
          <details className="pt-2 text-sm">
            <summary className="cursor-pointer font-medium">Qué es cada cosa y cómo se calcula</summary>
            <dl className="mt-2 space-y-2">
              {COMO_SE_CALCULAN_CONTEXTOS.map((b) => (
                <div key={b.titulo}>
                  <dt className="font-medium">{b.titulo}</dt>
                  <dd className="text-texto-tenue">{b.texto}</dd>
                </div>
              ))}
            </dl>
          </details>
        </div>
        {contextos.map((c) => {
          const deVerdad = real.get(c.id);
          return (
            <fieldset key={c.id} className="tarjeta space-y-3">
              <legend className="sr-only">{c.nombre}</legend>
              <input type="hidden" name="contexto" value={c.id} />
              <input type="hidden" name={`nombre-${c.id}`} value={c.nombre} />
              <p className="nombre-perfume text-lg" aria-hidden="true">
                {c.nombre}
              </p>
              {(
                [
                  { nombre: `momentos-${c.id}`, valor: 'DIA', texto: 'De día', puesto: c.momentos.includes('DIA') },
                  { nombre: `momentos-${c.id}`, valor: 'NOCHE', texto: 'De noche', puesto: c.momentos.includes('NOCHE') },
                  { nombre: 'atemporal', valor: c.id, texto: 'Atemporal', puesto: c.atemporal },
                ] as const
              ).map((casilla) => (
                <label key={casilla.texto} className="fila-interruptor">
                  {casilla.texto}
                  <input type="checkbox" name={casilla.nombre} value={casilla.valor} defaultChecked={casilla.puesto} />
                </label>
              ))}
              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label htmlFor={`usos-${c.id}`}>Veces por semana</label>
                  <input
                    id={`usos-${c.id}`}
                    name={`usos-${c.id}`}
                    type="number"
                    inputMode="decimal"
                    min={0}
                    max={MAXIMO_USOS_SEMANA}
                    step="0.1"
                    placeholder="Sin decir"
                    defaultValue={c.usosSemana ?? ''}
                    className="mt-1"
                  />
                  <p className="mt-1 text-xs text-texto-tenue">
                    Real: {formatearFrecuencia(deVerdad?.usosSemana ?? 0)}
                  </p>
                </div>
                <div>
                  <label htmlFor={`noche-${c.id}`}>% de noche</label>
                  <input
                    id={`noche-${c.id}`}
                    name={`noche-${c.id}`}
                    type="number"
                    inputMode="numeric"
                    min={0}
                    max={100}
                    step="5"
                    required
                    defaultValue={c.pctNoche}
                    className="mt-1"
                  />
                  <p className="mt-1 text-xs text-texto-tenue">
                    {c.atemporal || c.momentos.length < 2
                      ? 'No cuenta: no tiene día y noche.'
                      : `Real: ${deVerdad?.pctNoche != null ? `${deVerdad.pctNoche} %` : '—'}`}
                  </p>
                </div>
              </div>
            </fieldset>
          );
        })}
        <div className="barra-accion">
          <button type="submit" className="boton-primario w-full">
            Guardar contextos
          </button>
        </div>
      </form>
    </div>
  );
}
