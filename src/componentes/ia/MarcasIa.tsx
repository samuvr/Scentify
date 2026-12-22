'use client';

/** Marcar si la IA ha acertado: cada toque se guarda al momento. */
import { useState } from 'react';
import { accionMarcarIa } from '@/app/admin/prueba-ia/acciones';
import type { ValoracionFicha } from '@/dominio/estadisticas-ia';

export interface MarcasFoto {
  aciertoMarca: boolean | null;
  aciertoNombre: boolean | null;
  aciertoConcentracion: boolean | null;
  enCandidatos: boolean | null;
}

const PREGUNTAS: { clave: keyof MarcasFoto; texto: string }[] = [
  { clave: 'aciertoMarca', texto: 'Marca' },
  { clave: 'aciertoNombre', texto: 'Nombre' },
  { clave: 'aciertoConcentracion', texto: 'Concentración' },
  { clave: 'enCandidatos', texto: 'Estaba entre los candidatos' },
];

const VALORACIONES: { clave: ValoracionFicha; texto: string }[] = [
  { clave: 'BUENA', texto: 'Buena' },
  { clave: 'CON_FALLOS', texto: 'Con fallos' },
  { clave: 'MALA', texto: 'Mala' },
];

/** Guarda y, si falla, deja lo que habia y lo dice. */
function useMarcas<T extends object>(id: string, iniciales: T) {
  const [marcas, setMarcas] = useState(iniciales);
  const [fallo, setFallo] = useState(false);
  async function marcar(cambio: Partial<T>) {
    const antes = Object.fromEntries(
      Object.keys(cambio).map((k) => [k, marcas[k as keyof T]]),
    ) as Partial<T>;
    setMarcas((m) => ({ ...m, ...cambio }));
    setFallo(false);
    const hecho = await accionMarcarIa({ id, ...cambio }).catch(() => false);
    if (!hecho) {
      setMarcas((m) => ({ ...m, ...antes }));
      setFallo(true);
    }
  }
  return { marcas, fallo, marcar };
}

const Fallo = () => (
  <p className="aviso-error" role="alert">
    No se ha guardado. Inténtalo otra vez.
  </p>
);

export function MarcarFoto({ id, iniciales }: { id: string; iniciales?: Partial<MarcasFoto> }) {
  const { marcas, fallo, marcar } = useMarcas<MarcasFoto>(id, {
    aciertoMarca: null,
    aciertoNombre: null,
    aciertoConcentracion: null,
    enCandidatos: null,
    ...iniciales,
  });
  return (
    <div className="space-y-2 text-sm">
      <p className="font-medium">¿Ha acertado con la foto?</p>
      {PREGUNTAS.map(({ clave, texto }) => (
        <div key={clave} role="group" aria-label={texto} className="flex items-center justify-between gap-3">
          <span>{texto}</span>
          <span className="flex shrink-0 gap-2">
            {[true, false].map((valor) => (
              <button
                key={String(valor)}
                type="button"
                aria-pressed={marcas[clave] === valor}
                onClick={() => void marcar({ [clave]: marcas[clave] === valor ? null : valor })}
                className="chip"
              >
                {valor ? 'Sí' : 'No'}
              </button>
            ))}
          </span>
        </div>
      ))}
      {fallo ? <Fallo /> : null}
    </div>
  );
}

export function MarcarFicha({
  id,
  iniciales,
}: {
  id: string;
  iniciales?: { valoracion: ValoracionFicha | null; nota: string | null };
}) {
  const { marcas, fallo, marcar } = useMarcas(id, iniciales ?? { valoracion: null, nota: null });
  const [nota, setNota] = useState(iniciales?.nota ?? '');
  return (
    <div className="space-y-2 text-sm">
      <p className="font-medium">¿Qué tal la ficha?</p>
      <div className="flex flex-wrap gap-2">
        {VALORACIONES.map(({ clave, texto }) => (
          <button
            key={clave}
            type="button"
            aria-pressed={marcas.valoracion === clave}
            onClick={() => void marcar({ valoracion: marcas.valoracion === clave ? null : clave })}
            className="chip"
          >
            {texto}
          </button>
        ))}
      </div>
      <input
        type="text"
        maxLength={1000}
        value={nota}
        onChange={(e) => setNota(e.target.value)}
        onBlur={() => {
          const valor = nota.trim() || null;
          if (valor !== marcas.nota) void marcar({ nota: valor });
        }}
        aria-label="Nota sobre la ficha"
        placeholder="Nota: qué ha fallado…"
      />
      {fallo ? <Fallo /> : null}
    </div>
  );
}
