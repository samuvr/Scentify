'use client';

/**
 * Lo unico que se pregunta: para cuando (hoy o mañana), momento y contexto.
 * Mas el desplegable para sobrescribir la estacion, que la 7.1 exige que sea
 * siempre posible. Con un contexto atemporal (el gimnasio) el momento y la
 * estacion no cuentan, y no se enseñan.
 */
import { useRouter, useSearchParams } from 'next/navigation';
import { useState } from 'react';
import { admiteMomento, contextosDelMomento } from '@/dominio/contextos';
import type { Estacion, Momento } from '@/dominio/tipos';

const NOMBRE_ESTACION: Record<Estacion, string> = {
  PRIMAVERA: 'Primavera',
  VERANO: 'Verano',
  OTONO: 'Otoño',
  INVIERNO: 'Invierno',
};

export function SelectorPeticion({
  contextos,
  paraManana,
  momento,
  contextoId,
  estacionesCompatibles,
  estacionesPropuestas,
  sobrescrita,
}: {
  /** Con sus momentos: de noche no se ofrece la oficina. */
  contextos: { id: string; nombre: string; atemporal: boolean; momentos: Momento[] }[];
  paraManana: boolean;
  momento: Momento;
  contextoId: string;
  estacionesCompatibles: Estacion[];
  estacionesPropuestas: Estacion[];
  sobrescrita: boolean;
}) {
  const router = useRouter();
  const parametros = useSearchParams();
  const [abierto, setAbierto] = useState(false);
  const atemporal = contextos.find((c) => c.id === contextoId)?.atemporal ?? false;

  function navegar(cambios: Record<string, string | null>) {
    const nuevos = new URLSearchParams(parametros.toString());
    for (const [clave, valor] of Object.entries(cambios)) {
      if (valor === null) nuevos.delete(clave);
      else nuevos.set(clave, valor);
    }
    // Se cambia lo que se pregunta, no de pantalla: «atrás» no lo deshace.
    router.replace(`/recomendacion?${nuevos}`, { scroll: false });
  }

  function alternarEstacion(estacion: Estacion) {
    const actuales = new Set(estacionesCompatibles);
    if (actuales.has(estacion)) actuales.delete(estacion);
    else actuales.add(estacion);
    navegar({ estaciones: actuales.size > 0 ? [...actuales].join(',') : null });
  }

  return (
    <section className="space-y-3">
      <div>
        <div className="segmentado" role="group" aria-label="Para cuándo">
          {([false, true] as const).map((manana) => (
            <button
              key={String(manana)}
              type="button"
              aria-pressed={paraManana === manana}
              // La estacion a mano se conserva: «el resto igual» incluye lo
              // que se haya sobrescrito.
              onClick={() => navegar({ dia: manana ? 'manana' : null })}
              className="segmento"
            >
              {manana ? 'Mañana' : 'Hoy'}
            </button>
          ))}
        </div>
      </div>

      {atemporal ? null : (
        <div>
          <div className="segmentado" role="group" aria-label="Momento">
            {(['DIA', 'NOCHE'] as const).map((m) => (
              <button
                key={m}
                type="button"
                aria-pressed={momento === m}
                // Si el contexto elegido no existe en ese momento (Oficina y
                // pasar a Noche), se suelta y manda el habitual de la noche.
                onClick={() => {
                  const elegido = contextos.find((c) => c.id === contextoId);
                  navegar({
                    momento: m,
                    ...(elegido && !admiteMomento(elegido, m) ? { contexto: null } : {}),
                  });
                }}
                className="segmento"
              >
                {m === 'DIA' ? 'Día' : 'Noche'}
              </button>
            ))}
          </div>
        </div>
      )}

      <div>
        <div className="-mx-4 flex gap-2 overflow-x-auto px-4 py-0.5 [scrollbar-width:none]" role="group" aria-label="Contexto">
          {contextosDelMomento(contextos, momento).map((c) => (
            <button
              key={c.id}
              type="button"
              aria-pressed={contextoId === c.id}
              onClick={() => navegar({ contexto: c.id })}
              className="chip shrink-0"
            >
              {c.nombre}
            </button>
          ))}
        </div>
      </div>

      {atemporal ? null : (
        <div>
          <button
            type="button"
            onClick={() => setAbierto((v) => !v)}
            aria-expanded={abierto}
            className="boton-fantasma w-full justify-between px-1 text-sm"
          >
            Estación: {estacionesCompatibles.map((e) => NOMBRE_ESTACION[e]).join(' + ') || '—'}
            {sobrescrita ? ' (a mano)' : ''}
            <span aria-hidden="true">{abierto ? '−' : '+'}</span>
          </button>

          {abierto ? (
            <div className="mt-2 space-y-2">
              <div className="flex flex-wrap gap-2">
                {(Object.keys(NOMBRE_ESTACION) as Estacion[]).map((e) => (
                  <button
                    key={e}
                    type="button"
                    aria-pressed={estacionesCompatibles.includes(e)}
                    onClick={() => alternarEstacion(e)}
                    className="chip"
                  >
                    {NOMBRE_ESTACION[e]}
                  </button>
                ))}
              </div>
              {sobrescrita ? (
                <button
                  type="button"
                  onClick={() => navegar({ estaciones: null })}
                  className="boton-fantasma px-1 text-sm"
                >
                  Volver a la propuesta ({estacionesPropuestas.map((e) => NOMBRE_ESTACION[e]).join(' + ')})
                </button>
              ) : null}
            </div>
          ) : null}
        </div>
      )}
    </section>
  );
}
