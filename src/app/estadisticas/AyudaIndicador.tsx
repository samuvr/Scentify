'use client';

/** El «?» de un indicador: abre que es y como se calcula. */
import { useState } from 'react';
import { Hoja } from '@/componentes/Hoja';

export function AyudaIndicador({ titulo, parrafos }: { titulo: string; parrafos: string[] }) {
  const [abierta, setAbierta] = useState(false);
  return (
    <>
      <button
        type="button"
        aria-label={`Qué es: ${titulo}`}
        onClick={() => setAbierta(true)}
        // El circulo es pequeño, pero se toca en 44 px.
        className="-m-3 flex h-11 w-11 shrink-0 items-center justify-center"
      >
        <span
          aria-hidden="true"
          className="flex h-5 w-5 items-center justify-center rounded-full border border-borde-control text-xs text-texto-tenue"
        >
          ?
        </span>
      </button>
      <Hoja abierta={abierta} alCerrar={() => setAbierta(false)} titulo={titulo}>
        <div className="space-y-3 pb-2">
          {parrafos.map((p) => (
            <p key={p} className="text-texto-tenue">
              {p}
            </p>
          ))}
        </div>
      </Hoja>
    </>
  );
}
