'use client';

/** Un deseo de la wishlist y lo que se puede hacer con el. «Quitar» pregunta antes. */
import Link from 'next/link';
import { accionBorrarDeseo } from '@/app/acciones';

export function TarjetaDeseo({
  deseo,
  hrefConvertir,
  hrefEvaluar,
  children,
}: {
  deseo: { id: string; nombre: string };
  hrefConvertir: string;
  /** «¿Merece la pena?» con lo que ya se sabe del deseo. */
  hrefEvaluar: string;
  /** La parte de solo lectura, pintada en el servidor. */
  children: React.ReactNode;
}) {
  return (
    <li className="tarjeta space-y-3">
      {children}
      <Link href={hrefEvaluar} className="boton-secundario w-full text-sm">
        ¿Merece la pena?
      </Link>
      <div className="flex gap-2">
        <Link href={hrefConvertir} className="boton-primario flex-1 text-sm">
          Convertir en colección
        </Link>
        <Link href={`/mas/wishlist/nuevo?deseo=${deseo.id}`} className="boton-secundario px-4 text-sm">
          Editar
        </Link>
        <form
          action={accionBorrarDeseo}
          onSubmit={(e) => {
            if (!window.confirm(`¿Quitar ${deseo.nombre} de la wishlist?`)) e.preventDefault();
          }}
        >
          <input type="hidden" name="id" value={deseo.id} />
          <button type="submit" className="boton-fantasma px-3 text-sm">
            Quitar
          </button>
        </form>
      </div>
    </li>
  );
}
