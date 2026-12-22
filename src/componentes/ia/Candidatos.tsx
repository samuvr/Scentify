'use client';

/** Fichas del catalogo que podrian ser el perfume. Ninguna viene elegida. */
import { useState } from 'react';
import { FotoFrasco } from '@/componentes/FotoFrasco';
import { fotoDeFicha } from '@/dominio/foto';
import { MAXIMO_CANDIDATOS } from '@/dominio/parecido-catalogo';
import type { CandidatoDelCatalogo } from '@/servicios/ia/catalogo';

export function Candidatos({
  candidatos,
  ocupado,
  elegir,
}: {
  candidatos: CandidatoDelCatalogo[];
  ocupado: boolean;
  /** `entreLosPrimeros`: si estaba a la vista sin pedir mas versiones. */
  elegir: (id: string, entreLosPrimeros: boolean) => void;
}) {
  const [todos, setTodos] = useState(false);
  const visibles = todos ? candidatos : candidatos.slice(0, MAXIMO_CANDIDATOS);
  // Si ninguno tiene foto, la columna de huecos solo estorba.
  const conFotos = visibles.some((c) => fotoDeFicha(c, 'miniatura'));
  return (
    <>
      <ul className="space-y-3">
        {visibles.map((c, i) => (
          <li key={c.id} className="flex items-center justify-between gap-3">
            {conFotos ? (
              <FotoFrasco src={fotoDeFicha(c, 'miniatura')} className="h-16 w-12 shrink-0" />
            ) : null}
            <span className="min-w-0 flex-1">
              <span className="block truncate">{c.nombre}</span>
              <span className="block truncate text-sm text-texto-tenue">
                {[c.marca, c.concentracion, c.anioLanzamiento].filter(Boolean).join(' · ')}
              </span>
              {c.porColor ? (
                <span className="block text-xs text-texto-tenue">Por el color del frasco.</span>
              ) : !c.igual ? (
                <span className="block text-xs text-texto-tenue">Parecido: puede ser otra versión.</span>
              ) : null}
            </span>
            {c.miPerfumeId ? (
              <a href={`/coleccion/${c.miPerfumeId}`} className="shrink-0 text-sm underline">
                Ya lo tienes
              </a>
            ) : (
              <button
                type="button"
                disabled={ocupado}
                onClick={() => elegir(c.id, i < MAXIMO_CANDIDATOS)}
                className="boton-secundario shrink-0 px-3 text-sm"
              >
                Es este
              </button>
            )}
          </li>
        ))}
      </ul>
      {!todos && candidatos.length > MAXIMO_CANDIDATOS ? (
        <button type="button" onClick={() => setTodos(true)} className="boton-fantasma w-full text-sm">
          Ver más versiones ({candidatos.length - MAXIMO_CANDIDATOS})
        </button>
      ) : null}
    </>
  );
}
