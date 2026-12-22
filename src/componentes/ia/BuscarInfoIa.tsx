'use client';

/**
 * «Buscar información con IA»: primero mira si el perfume ya esta en el
 * catalogo y, si no, lo busca en internet y rellena el formulario.
 */
import { useEffect, useState, type ReactNode } from 'react';
import type { FichaDePrompt } from '@/dominio/ficha-por-prompt';
import type { CandidatoDelCatalogo } from '@/servicios/ia/catalogo';
import type { FichaGenerada } from '@/servicios/ia/ficha';
import { Candidatos } from './Candidatos';
import { pedirIa } from './pedir';

export function BuscarInfoIa({
  nombre,
  marca,
  concentracion,
  origen,
  sinCatalogo,
  ocupado,
  elegir,
  aplicar,
  respaldo,
}: {
  nombre: string;
  marca: string;
  concentracion: string;
  origen: 'FOTO' | 'FORMULARIO';
  /** Ya se han visto sus candidatos, o se rehace una ficha que ya existe: directo a internet. */
  sinCatalogo: boolean;
  ocupado: boolean;
  elegir: (fichaId: string) => void;
  aplicar: (ficha: FichaDePrompt, llamadaId: string) => void;
  /** Lo de antes (copiar y pegar el prompt), por si la busqueda falla. */
  respaldo: ReactNode;
}) {
  const [estado, setEstado] = useState<'nada' | 'catalogo' | 'internet'>('nada');
  const [error, setError] = useState<string | null>(null);
  const [candidatos, setCandidatos] = useState<CandidatoDelCatalogo[]>([]);
  const listo = nombre.trim() !== '' && marca.trim() !== '';
  const perfume = { nombre, marca, concentracion: concentracion || null };

  // Lo que se ofrecia era para lo que ponia antes.
  useEffect(() => setCandidatos([]), [nombre, marca, concentracion]);

  async function buscar(mirarCatalogo: boolean) {
    setError(null);
    setCandidatos([]);
    try {
      if (mirarCatalogo) {
        setEstado('catalogo');
        const r = await pedirIa<{ candidatos: CandidatoDelCatalogo[] }>('candidatos', perfume);
        if (r.candidatos.length > 0) {
          setCandidatos(r.candidatos);
          return;
        }
      }
      setEstado('internet');
      const { ficha, llamadaId } = await pedirIa<FichaGenerada>('ficha', { ...perfume, origen });
      aplicar(ficha, llamadaId);
    } catch (e) {
      setError((e as Error).message);
    } finally {
      setEstado('nada');
    }
  }

  return (
    <div className="space-y-3">
      {candidatos.length > 0 ? (
        <div className="tarjeta space-y-3">
          <p className="font-medium">Puede que ya esté en Scentify</p>
          <Candidatos candidatos={candidatos} ocupado={ocupado} elegir={elegir} />
          <button type="button" onClick={() => void buscar(false)} className="boton-primario w-full">
            No es ninguno: buscar en internet
          </button>
        </div>
      ) : (
        <button
          type="button"
          disabled={!listo || estado !== 'nada'}
          onClick={() => void buscar(!sinCatalogo)}
          className="boton-primario w-full"
        >
          {estado === 'catalogo'
            ? 'Mirando en Scentify…'
            : estado === 'internet'
              ? 'Buscando en internet…'
              : 'Buscar información con IA'}
        </button>
      )}
      <p className="text-sm text-texto-tenue" role="status">
        {estado === 'internet'
          ? 'Puede tardar uno o dos minutos. No cierres esta pantalla.'
          : listo
            ? 'Busca notas, año y familias. Lo revisas antes de guardar.'
            : 'Escribe antes el nombre y la marca.'}
      </p>
      {error ? (
        <>
          <p className="aviso-error" role="alert">
            {error}
          </p>
          {respaldo ? (
            <details>
              <summary className="cursor-pointer py-2 text-sm underline">
                Hacerlo con el prompt para copiar y pegar
              </summary>
              {respaldo}
            </details>
          ) : null}
        </>
      ) : null}
    </div>
  );
}
