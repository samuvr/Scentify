'use client';

/** Fichas del catalogo que podrian ser el perfume. Ninguna viene elegida. */
import type { CandidatoDelCatalogo } from '@/servicios/ia/catalogo';

export function Candidatos({
  candidatos,
  ocupado,
  elegir,
}: {
  candidatos: CandidatoDelCatalogo[];
  ocupado: boolean;
  elegir: (id: string) => void;
}) {
  return (
    <ul className="space-y-3">
      {candidatos.map((c) => (
        <li key={c.id} className="flex items-center justify-between gap-3">
          <span className="min-w-0">
            <span className="block truncate">{c.nombre}</span>
            <span className="block truncate text-sm text-texto-tenue">
              {[c.marca, c.concentracion, c.anioLanzamiento].filter(Boolean).join(' · ')}
            </span>
            {!c.igual ? (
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
              onClick={() => elegir(c.id)}
              className="boton-secundario shrink-0 px-3 text-sm"
            >
              Es este
            </button>
          )}
        </li>
      ))}
    </ul>
  );
}
