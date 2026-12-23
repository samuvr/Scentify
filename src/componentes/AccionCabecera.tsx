/** Un icono de la capsula de la derecha de la cabecera que lleva a otra pantalla. */
import Link from 'next/link';
import { Icono, type NombreIcono } from './Icono';

export function AccionCabecera({ href, icono, etiqueta }: { href: string; icono: NombreIcono; etiqueta: string }) {
  return (
    <Link href={href} aria-label={etiqueta} className="accion-cabecera">
      <Icono nombre={icono} grosor={2} />
    </Link>
  );
}
