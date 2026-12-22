'use client';

/**
 * Foto propia del frasco: hacerla con la camara o elegirla de la galeria.
 *
 * Se reduce aqui, en el navegador, a JPEG de `LADO_FOTO` px de lado mayor:
 * una foto del movil pesa varios MB y lo que se guarda son unas decenas de kB,
 * que caben en la base y en el envio del formulario sin mas montaje.
 *
 * `valor`: undefined es «no se ha tocado» (se queda la que hubiera), null es
 * «quitarla» y un data URL es la nueva.
 */
import { useRef, useState } from 'react';
import { LADO_FOTO, LADO_FOTO_IA, MAXIMO_FOTO, MAXIMO_FOTO_IA } from '@/dominio/foto';

/** La foto que se guarda. */
export const reducirFoto = (archivo: File) =>
  reducir(archivo, LADO_FOTO, MAXIMO_FOTO, [0.82, 0.7, 0.55]);

/** La que se manda a la IA para leer la etiqueta: mas grande, y no se guarda. */
export const reducirFotoParaIa = (archivo: File) =>
  reducir(archivo, LADO_FOTO_IA, MAXIMO_FOTO_IA, [0.85, 0.7, 0.55]);

async function reducir(
  archivo: File,
  lado: number,
  maximo: number,
  calidades: number[],
): Promise<string> {
  const url = URL.createObjectURL(archivo);
  try {
    const imagen = new Image();
    imagen.src = url;
    await imagen.decode();
    const escala = Math.min(1, lado / Math.max(imagen.naturalWidth, imagen.naturalHeight));
    const lienzo = document.createElement('canvas');
    lienzo.width = Math.max(1, Math.round(imagen.naturalWidth * escala));
    lienzo.height = Math.max(1, Math.round(imagen.naturalHeight * escala));
    const ctx = lienzo.getContext('2d');
    if (!ctx) throw new Error('Sin canvas');
    // Fondo blanco: un PNG con transparencia saldria negro al pasar a JPEG.
    ctx.fillStyle = '#fff';
    ctx.fillRect(0, 0, lienzo.width, lienzo.height);
    ctx.drawImage(imagen, 0, 0, lienzo.width, lienzo.height);
    for (const calidad of calidades) {
      const dataUrl = lienzo.toDataURL('image/jpeg', calidad);
      if (dataUrl.length <= maximo) return dataUrl;
    }
    throw new Error('Demasiado grande');
  } finally {
    URL.revokeObjectURL(url);
  }
}

export function SelectorFoto({
  valor,
  actual,
  respaldo,
  onCambio,
}: {
  valor: string | null | undefined;
  /** La foto propia ya guardada, al editar. */
  actual: string | null;
  /** La foto a la que se vuelve si no se pone una propia, si la hay. */
  respaldo: 'ficha' | 'fragrantica' | null;
  onCambio: (valor: string | null | undefined) => void;
}) {
  const entrada = useRef<HTMLInputElement>(null);
  const [procesando, setProcesando] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const vista = valor === undefined ? actual : valor;

  async function elegida(archivo: File | undefined) {
    if (!archivo) return;
    setError(null);
    setProcesando(true);
    try {
      onCambio(await reducirFoto(archivo));
    } catch {
      setError('No se ha podido leer esa imagen. Prueba con otra.');
    } finally {
      setProcesando(false);
      if (entrada.current) entrada.current.value = '';
    }
  }

  return (
    <div>
      <span className="block text-sm font-medium text-texto-tenue">Foto del frasco</span>
      <div className="mt-1 flex items-center gap-3">
        <span
          aria-hidden="true"
          className={`block h-24 shrink-0 overflow-hidden ${vista ? 'bg-white' : 'bg-superficie-alta'}`}
          style={{ width: '4.5rem' }}
        >
          {vista ? <img src={vista} alt="" className="h-full w-full object-contain" /> : null}
        </span>
        <div className="flex min-w-0 flex-1 flex-col gap-2">
          <button
            type="button"
            onClick={() => entrada.current?.click()}
            disabled={procesando}
            className="boton-secundario text-sm"
          >
            {procesando ? 'Preparando…' : vista ? 'Cambiar foto' : 'Añadir foto'}
          </button>
          {vista ? (
            <button type="button" onClick={() => onCambio(actual ? null : undefined)} className="text-sm underline">
              Quitar foto
            </button>
          ) : null}
        </div>
      </div>
      <input
        ref={entrada}
        type="file"
        accept="image/*"
        className="hidden"
        onChange={(e) => void elegida(e.target.files?.[0])}
      />
      {error ? (
        <p className="aviso-error mt-2" role="alert">
          {error}
        </p>
      ) : !vista && respaldo ? (
        <p className="mt-1 text-xs text-texto-tenue">
          {respaldo === 'ficha'
            ? 'Sin foto propia se usa la del catálogo.'
            : 'Sin foto propia se usa la de Fragrantica.'}
        </p>
      ) : null}
    </div>
  );
}
