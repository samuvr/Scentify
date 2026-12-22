'use client';

/** El «?» de un indicador: abre que es y como se calcula. */
import { useRef } from 'react';

export function AyudaIndicador({ titulo, parrafos }: { titulo: string; parrafos: string[] }) {
  const dialogo = useRef<HTMLDialogElement>(null);
  return (
    <>
      <button
        type="button"
        aria-label={`Qué es: ${titulo}`}
        onClick={() => dialogo.current?.showModal()}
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
      <dialog
        ref={dialogo}
        aria-label={titulo}
        // Tocar fuera cierra: el fondo es el propio dialogo, no su contenido.
        onClick={(e) => {
          if (e.target === e.currentTarget) e.currentTarget.close();
        }}
        className="m-auto w-[calc(100%-2rem)] max-w-md border border-borde bg-superficie p-0 text-texto backdrop:bg-black/60"
      >
        <div className="space-y-3 p-5">
          <h2 className="font-display text-xl font-semibold">{titulo}</h2>
          {parrafos.map((p) => (
            <p key={p} className="text-sm text-texto-tenue">
              {p}
            </p>
          ))}
          <button
            type="button"
            onClick={() => dialogo.current?.close()}
            className="boton-secundario w-full text-sm"
          >
            Entendido
          </button>
        </div>
      </dialog>
    </>
  );
}
