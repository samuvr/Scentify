/** Listas agrupadas como las de Ajustes de iOS: filas con icono, valor y flecha. */
import Link from 'next/link';
import type { ReactNode } from 'react';
import { Icono, type NombreIcono } from './Icono';

export function Grupo({ titulo, pie, children }: { titulo?: string; pie?: ReactNode; children: ReactNode }) {
  return (
    <section className="space-y-2">
      {titulo ? <h2 className="subtitulo px-4">{titulo}</h2> : null}
      <ul className="grupo">{children}</ul>
      {pie ? <p className="px-4 text-xs text-texto-tenue">{pie}</p> : null}
    </section>
  );
}

export function Fila({
  href,
  icono,
  titulo,
  subtitulo,
  valor,
  descarga = false,
}: {
  href: string;
  icono?: NombreIcono;
  titulo: string;
  subtitulo?: string;
  valor?: string | null;
  /** Baja un fichero: enlace normal, sin pasar por el router. */
  descarga?: boolean;
}) {
  const dentro = (
    <>
      {icono ? <Icono nombre={icono} className="h-6 w-6 text-acento" /> : null}
      <span className="min-w-0 flex-1">
        <span className="block truncate">{titulo}</span>
        {subtitulo ? <span className="block text-sm leading-snug text-texto-tenue">{subtitulo}</span> : null}
      </span>
      {valor ? <span className="max-w-[45%] shrink-0 truncate text-texto-tenue">{valor}</span> : null}
      <Icono
        nombre={descarga ? 'descarga' : 'adelante'}
        grosor={2.2}
        className={`text-texto-tenue/70 ${descarga ? 'h-5 w-5' : 'h-4 w-4'}`}
      />
    </>
  );
  return (
    <li>
      {descarga ? (
        <a href={href} download className="fila-toque">
          {dentro}
        </a>
      ) : (
        <Link href={href} className="fila-toque">
          {dentro}
        </Link>
      )}
    </li>
  );
}
