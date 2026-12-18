'use client';

/**
 * «Ficha con IA»: la forma de rellenar la ficha de un perfume.
 *
 * Dos tiempos en la misma tarjeta: primero el prompt para copiarlo a
 * cualquier agente de IA con busqueda en internet; despues, un cuadro donde
 * pegar lo que conteste. Con eso se rellena el formulario entero y se pasa a
 * la revision, donde todo se puede corregir antes de guardar.
 */
import { useState } from 'react';
import type { FichaDePrompt, LecturaRespuesta } from '@/dominio/ficha-por-prompt';

export function AltaPorPrompt({
  abiertoAlInicio = false,
  listo,
  generar,
  leer,
  aplicar,
}: {
  /** En su propio paso del alta se abre ya con el prompt, sin un toque de mas. */
  abiertoAlInicio?: boolean;
  /** Sin nombre y marca no hay perfume que buscar. */
  listo: boolean;
  generar: () => string;
  leer: (texto: string) => LecturaRespuesta;
  aplicar: (ficha: FichaDePrompt) => void;
}) {
  const [abierto, setAbierto] = useState(abiertoAlInicio && listo);
  const [prompt, setPrompt] = useState(() => (abiertoAlInicio && listo ? generar() : ''));
  const [copiado, setCopiado] = useState<'no' | 'si' | 'error'>('no');
  const [respuesta, setRespuesta] = useState('');
  const [error, setError] = useState<string | null>(null);

  async function copiar() {
    try {
      await navigator.clipboard.writeText(prompt);
      setCopiado('si');
    } catch {
      setCopiado('error');
    }
  }

  function rellenar() {
    const lectura = leer(respuesta);
    if (!lectura.ok) {
      setError(lectura.mensaje);
      return;
    }
    setError(null);
    aplicar(lectura.ficha);
  }

  if (!abierto) {
    return (
      <div className="tarjeta space-y-3">
        <div>
          <p className="font-medium">Rellenar con IA</p>
          <p className="mt-1 text-sm text-texto-tenue">
            Te damos un prompt para tu agente de IA (ChatGPT, Claude, Gemini…). Busca el perfume en
            internet y te devuelve la ficha; la pegas aquí y se rellena todo.
          </p>
        </div>
        <button
          type="button"
          disabled={!listo}
          onClick={() => {
            setPrompt(generar());
            setCopiado('no');
            setAbierto(true);
          }}
          className="boton-secundario w-full"
        >
          Preparar el prompt
        </button>
        {!listo ? (
          <p className="text-xs text-texto-tenue">Escribe antes el nombre y la marca.</p>
        ) : null}
      </div>
    );
  }

  return (
    <div className="tarjeta space-y-4 text-sm">
      <div className="space-y-2">
        <p className="font-medium">1. Copia el prompt</p>
        <p className="text-texto-tenue">
          Pégalo en una conversación nueva de tu agente de IA, con la búsqueda en internet activada.
          En el móvil, cuando conteste, puedes compartir su respuesta hacia Scentify en vez de
          copiarla.
        </p>
        <textarea
          readOnly
          rows={6}
          value={prompt}
          onFocus={(e) => e.currentTarget.select()}
          aria-label="Prompt para el agente de IA"
          className="font-mono text-xs"
        />
        <button type="button" onClick={copiar} className="boton-primario w-full text-sm">
          {copiado === 'si' ? 'Copiado' : 'Copiar prompt'}
        </button>
        {copiado === 'error' ? (
          <p className="aviso-atencion">No se ha podido copiar: selecciona el texto y cópialo a mano.</p>
        ) : null}
      </div>
      <div className="space-y-2">
        <label htmlFor="respuesta-ia" className="font-medium">
          2. Pega aquí su respuesta
        </label>
        <textarea
          id="respuesta-ia"
          rows={6}
          value={respuesta}
          onChange={(e) => {
            setRespuesta(e.target.value);
            setError(null);
          }}
          placeholder='```json { "nombre": … } ```'
          className="font-mono text-xs"
        />
        {error ? (
          <p className="aviso-error" role="alert">
            {error}
          </p>
        ) : null}
        <button
          type="button"
          disabled={!respuesta.trim()}
          onClick={rellenar}
          className="boton-primario w-full text-sm"
        >
          Rellenar el perfume
        </button>
      </div>
      <button
        type="button"
        onClick={() => setAbierto(false)}
        className="w-full text-center text-sm underline"
      >
        Cerrar
      </button>
    </div>
  );
}
