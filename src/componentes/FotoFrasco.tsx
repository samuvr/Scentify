'use client';

/**
 * La foto del frasco: la propia o la de Fragrantica (ver `fotoDePerfume`).
 *
 * Siempre ocupa su hueco, haya foto o no: asi la lista no baila de una fila a
 * otra. Si no hay URL de ficha, o la imagen no carga (sin conexion, o
 * Fragrantica no tiene foto de ese perfume), queda el hueco liso.
 *
 * Las fotos vienen sobre fondo blanco; se respeta ese fondo en vez de
 * recortarlas, que sobre el oscuro de la app quedaria un borde sucio.
 * `no-referrer` para no mandarle a Fragrantica desde que pagina se mira.
 */
import { useState } from 'react';

export function FotoFrasco({
  src,
  className,
}: {
  src: string | null;
  className: string;
}) {
  const [fallida, setFallida] = useState(false);
  const hayFoto = src && !fallida;
  return (
    <span
      aria-hidden="true"
      className={`block shrink-0 overflow-hidden rounded-md ${hayFoto ? 'bg-white' : 'bg-superficie-alta'} ${className}`}
    >
      {hayFoto ? (
        <img
          src={src}
          alt=""
          loading="lazy"
          decoding="async"
          referrerPolicy="no-referrer"
          onError={() => setFallida(true)}
          className="h-full w-full object-contain"
        />
      ) : null}
    </span>
  );
}
