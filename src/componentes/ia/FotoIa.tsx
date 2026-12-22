'use client';

/**
 * «Hacer una foto»: la IA lee la etiqueta y se buscan en el catalogo los
 * perfumes que encajan. Si es uno de ellos se usa su ficha; si no, lo leido
 * pasa al formulario para corregirlo y buscarlo en internet.
 */
import { useRef, useState } from 'react';
import { reducirFotoParaIa } from '@/componentes/SelectorFoto';
import type { LecturaFoto } from '@/dominio/lectura-foto';
import type { FotoLeida } from '@/servicios/ia/foto';
import { Candidatos } from './Candidatos';
import { pedirIa } from './pedir';

const CONFIANZA = { ALTA: 'alta', MEDIA: 'media', BAJA: 'baja' } as const;

export function FotoIa({
  ocupado,
  alLeer,
  elegir,
  ninguno,
}: {
  ocupado: boolean;
  /** Ya hay lectura: para poder marcar despues si ha acertado. */
  alLeer: (llamadaId: string) => void;
  elegir: (fichaId: string, entreLosPrimeros: boolean) => void;
  /** No esta en el catalogo: lo leido va al formulario. */
  ninguno: (lectura: LecturaFoto) => void;
}) {
  const camara = useRef<HTMLInputElement>(null);
  const galeria = useRef<HTMLInputElement>(null);
  const [estado, setEstado] = useState<'nada' | 'preparando' | 'leyendo'>('nada');
  const [error, setError] = useState<string | null>(null);
  const [leida, setLeida] = useState<FotoLeida | null>(null);
  const [descartados, setDescartados] = useState(false);

  async function elegida(entrada: HTMLInputElement) {
    const archivo = entrada.files?.[0];
    if (!archivo) return;
    setError(null);
    setLeida(null);
    setDescartados(false);
    setEstado('preparando');
    try {
      const foto = await reducirFotoParaIa(archivo).catch(() => {
        throw new Error('No se ha podido leer esa imagen. Prueba con otra.');
      });
      setEstado('leyendo');
      const r = await pedirIa<FotoLeida>('foto', { foto });
      setLeida(r);
      alLeer(r.llamadaId);
      // Sin candidatos no hay nada que elegir: directo a corregirlo.
      if (r.candidatos.length === 0) ninguno(r.lectura);
    } catch (e) {
      setError((e as Error).message);
    } finally {
      setEstado('nada');
      // Para poder repetir con la misma foto.
      entrada.value = '';
    }
  }

  const l = leida?.lectura;
  return (
    <div className="tarjeta space-y-3">
      {estado === 'nada' ? (
        <div className="grid grid-cols-2 gap-2">
          <button type="button" onClick={() => camara.current?.click()} className="boton-secundario">
            {leida ? 'Hacer otra foto' : 'Hacer una foto'}
          </button>
          <button type="button" onClick={() => galeria.current?.click()} className="boton-secundario">
            Elegir de la galería
          </button>
        </div>
      ) : (
        <button type="button" disabled className="boton-secundario w-full">
          {estado === 'preparando' ? 'Preparando la foto…' : 'Leyendo la etiqueta…'}
        </button>
      )}
      {/* Dos entradas: sin `capture`, muchos moviles van directos a la galeria. */}
      <input
        ref={camara}
        type="file"
        accept="image/*"
        capture="environment"
        aria-label="Hacer una foto del frasco"
        className="hidden"
        onChange={(e) => void elegida(e.target)}
      />
      <input
        ref={galeria}
        type="file"
        accept="image/*"
        aria-label="Foto del frasco"
        className="hidden"
        onChange={(e) => void elegida(e.target)}
      />
      {!leida && !error ? (
        <p className="text-sm text-texto-tenue">
          Del frasco o de la caja, con la etiqueta bien visible. La lee una IA (Claude, de
          Anthropic) y Scentify no la guarda.
        </p>
      ) : null}
      {error ? (
        <p className="aviso-error" role="alert">
          {error}
        </p>
      ) : null}
      {l ? (
        <div className="space-y-1 text-sm" role="status">
          <p>
            <span className="text-texto-tenue">He leído: </span>
            {[l.nombre, l.marca, l.concentracion].filter(Boolean).join(' · ') || 'nada claro'}
            <span className="text-texto-tenue"> (confianza {CONFIANZA[l.confianza]})</span>
          </p>
          {l.texto ? <p className="text-xs text-texto-tenue">En la etiqueta: {l.texto}</p> : null}
          {l.color ? <p className="text-xs text-texto-tenue">Color: {l.color}</p> : null}
          {l.versionPorColor ? (
            <p className="text-xs text-texto-tenue">
              Por el color podría ser {l.versionPorColor}: compruébalo.
            </p>
          ) : null}
        </div>
      ) : null}
      {leida && leida.candidatos.length > 0 && !descartados ? (
        <div className="space-y-3">
          <p className="font-medium">¿Es alguno de estos?</p>
          <Candidatos key={leida.llamadaId} candidatos={leida.candidatos} ocupado={ocupado} elegir={elegir} />
          <button
            type="button"
            onClick={() => {
              setDescartados(true);
              ninguno(leida.lectura);
            }}
            className="w-full text-center text-sm underline"
          >
            No es ninguno
          </button>
        </div>
      ) : leida ? (
        <p className="text-sm text-texto-tenue">
          {descartados ? '' : 'No lo encuentro en Scentify. '}
          Corrige abajo lo que haga falta y busca su información.
        </p>
      ) : null}
    </div>
  );
}
