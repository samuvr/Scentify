'use client';

/**
 * Poner, cambiar o quitar la foto de una ficha. Se reduce en el navegador como
 * la propia de un frasco (`reducirFoto`) y se guarda al momento: aqui no hay
 * formulario que enviar despues.
 */
import { useRef, useState, useTransition } from 'react';
import { useRouter } from 'next/navigation';
import { reducirFoto } from '@/componentes/SelectorFoto';
import { accionFotoDeFicha } from '../../acciones';

export function FotoDeFicha({
  fichaId,
  actual,
  deFragrantica,
}: {
  fichaId: string;
  /** La foto de catalogo ya guardada, si la hay. */
  actual: string | null;
  /** La de Fragrantica, para compararla: es la que se ve mientras no haya otra. */
  deFragrantica: string | null;
}) {
  const entrada = useRef<HTMLInputElement>(null);
  const router = useRouter();
  const [guardando, empezar] = useTransition();
  const [preparando, setPreparando] = useState(false);
  const [error, setError] = useState<string | null>(null);

  function guardar(foto: string | null) {
    empezar(async () => {
      const resultado = await accionFotoDeFicha(fichaId, foto);
      if (resultado.ok) {
        setError(null);
        router.refresh();
      } else {
        setError(resultado.error);
      }
    });
  }

  async function elegida(archivo: File | undefined) {
    if (!archivo) return;
    setError(null);
    setPreparando(true);
    try {
      const foto = await reducirFoto(archivo);
      guardar(foto);
    } catch {
      setError('No se ha podido leer esa imagen. Prueba con otra.');
    } finally {
      setPreparando(false);
      if (entrada.current) entrada.current.value = '';
    }
  }

  const ocupado = preparando || guardando;
  const vista = actual ?? deFragrantica;

  return (
    <div className="space-y-2">
      <div className="flex items-center gap-3">
        <span
          aria-hidden="true"
          className={`block h-32 w-24 shrink-0 overflow-hidden ${vista ? 'bg-white' : 'bg-superficie-alta'}`}
        >
          {vista ? (
            <img
              src={vista}
              alt=""
              referrerPolicy="no-referrer"
              className="h-full w-full object-contain"
            />
          ) : null}
        </span>
        <div className="flex min-w-0 flex-1 flex-col gap-2">
          <button
            type="button"
            onClick={() => entrada.current?.click()}
            disabled={ocupado}
            className="boton-primario text-sm"
          >
            {preparando ? 'Preparando…' : guardando ? 'Guardando…' : actual ? 'Cambiar foto' : 'Subir foto'}
          </button>
          {actual ? (
            <button
              type="button"
              onClick={() => guardar(null)}
              disabled={ocupado}
              className="text-sm underline"
            >
              Quitar foto
            </button>
          ) : null}
        </div>
      </div>
      <p className="text-xs text-texto-tenue">
        {actual
          ? 'Foto del catálogo puesta.'
          : deFragrantica
            ? 'Ahora se ve la de Fragrantica, que se quitará antes de publicar.'
            : 'Sin foto: se ve el hueco.'}{' '}
        Mejor sobre fondo blanco y con el frasco de frente.
      </p>
      <input
        ref={entrada}
        type="file"
        accept="image/*"
        className="hidden"
        onChange={(e) => void elegida(e.target.files?.[0])}
      />
      {error ? (
        <p className="aviso-error" role="alert">
          {error}
        </p>
      ) : null}
    </div>
  );
}
