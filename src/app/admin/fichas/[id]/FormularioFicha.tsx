'use client';

/** Corregir lo comun de una ficha: nombre, marca, concentracion, año, notas y familias. */
import { useState, type FormEvent } from 'react';
import { useRouter } from 'next/navigation';
import { accionEditarFicha } from '../../acciones';

const NIVELES = [
  { clave: 'SALIDA', titulo: 'Salida' },
  { clave: 'CORAZON', titulo: 'Corazón' },
  { clave: 'FONDO', titulo: 'Fondo' },
] as const;

const CONCENTRACIONES = ['EDC', 'EDT', 'EDP', 'EXTRAIT', 'PARFUM', 'ACEITE', 'OTRO'];

interface Ficha {
  id: string;
  nombre: string;
  marca: string;
  concentracion: string | null;
  anioLanzamiento: number | null;
  notas: { nombre: string; nivel: (typeof NIVELES)[number]['clave'] }[];
  familiaIds: string[];
}

export function FormularioFicha({
  ficha,
  familias,
}: {
  ficha: Ficha;
  familias: { id: string; nombre: string }[];
}) {
  const router = useRouter();
  const [familiaIds, setFamiliaIds] = useState(ficha.familiaIds);
  const [estado, setEstado] = useState<'nada' | 'guardando' | 'guardada'>('nada');
  const [error, setError] = useState<string | null>(null);

  async function guardar(e: FormEvent<HTMLFormElement>) {
    e.preventDefault();
    const datos = new FormData(e.currentTarget);
    const texto = (campo: string) => String(datos.get(campo) ?? '').trim();
    setEstado('guardando');
    setError(null);
    try {
      const r = await accionEditarFicha(ficha.id, {
        nombre: texto('nombre'),
        marca: texto('marca'),
        concentracion: texto('concentracion') || null,
        anioLanzamiento: texto('anio') || null,
        notas: NIVELES.flatMap(({ clave }) =>
          texto(clave)
            .split(/[,;\n]/)
            .map((n) => n.trim())
            .filter(Boolean)
            .map((nombre) => ({ nombre, nivel: clave })),
        ).map((n, orden) => ({ ...n, orden })),
        familiaIds,
      });
      if (r.ok) router.refresh();
      else setError(r.error);
      setEstado(r.ok ? 'guardada' : 'nada');
    } catch {
      setEstado('nada');
      setError('No se ha podido guardar. Tus cambios siguen aquí: inténtalo otra vez.');
    }
  }

  return (
    <form onSubmit={guardar} onChange={() => setEstado('nada')} className="space-y-4 pt-2">
      <div>
        <label htmlFor="ficha-nombre">Nombre</label>
        <input id="ficha-nombre" name="nombre" defaultValue={ficha.nombre} required maxLength={200} className="mt-1" />
      </div>
      <div>
        <label htmlFor="ficha-marca">Marca</label>
        <input id="ficha-marca" name="marca" defaultValue={ficha.marca} required maxLength={200} className="mt-1" />
      </div>
      <div className="grid grid-cols-2 gap-3">
        <div>
          <label htmlFor="ficha-concentracion">Concentración</label>
          <select
            id="ficha-concentracion"
            name="concentracion"
            defaultValue={ficha.concentracion ?? ''}
            className="mt-1"
          >
            <option value="">Sin indicar</option>
            {CONCENTRACIONES.map((c) => (
              <option key={c} value={c}>
                {c}
              </option>
            ))}
          </select>
        </div>
        <div>
          <label htmlFor="ficha-anio">Año</label>
          <input
            id="ficha-anio"
            name="anio"
            type="number"
            inputMode="numeric"
            defaultValue={ficha.anioLanzamiento ?? ''}
            className="mt-1"
          />
        </div>
      </div>
      {NIVELES.map(({ clave, titulo }) => (
        <div key={clave}>
          <label htmlFor={`ficha-${clave}`}>Notas de {titulo.toLowerCase()}, separadas por comas</label>
          <textarea
            id={`ficha-${clave}`}
            name={clave}
            rows={2}
            defaultValue={ficha.notas
              .filter((n) => n.nivel === clave)
              .map((n) => n.nombre)
              .join(', ')}
            className="mt-1"
          />
        </div>
      ))}
      <div className="space-y-2">
        <p className="font-medium text-texto-tenue">Familias</p>
        <div className="flex flex-wrap gap-2">
          {familias.map((f) => (
            <button
              key={f.id}
              type="button"
              aria-pressed={familiaIds.includes(f.id)}
              onClick={() => {
                setEstado('nada');
                setFamiliaIds((previas) =>
                  previas.includes(f.id) ? previas.filter((x) => x !== f.id) : [...previas, f.id],
                );
              }}
              className="chip"
            >
              {f.nombre}
            </button>
          ))}
        </div>
      </div>
      <p className="text-xs text-texto-tenue">
        Lo verá todo el que tenga el perfume. Si cambias el nombre o la marca, se quita la foto del
        catálogo: sería la de otro.
      </p>
      {error ? (
        <p className="aviso-error" role="alert">
          {error}
        </p>
      ) : null}
      {estado === 'guardada' ? (
        <p className="aviso-hecho" role="status">
          Ficha guardada.
        </p>
      ) : null}
      <button type="submit" disabled={estado === 'guardando'} className="boton-secundario w-full">
        {estado === 'guardando' ? 'Guardando…' : 'Guardar la ficha'}
      </button>
    </form>
  );
}
