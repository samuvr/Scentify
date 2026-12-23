/** Analisis son dos miradas a lo mismo, como en la app: los huecos y el reparto. */
import Link from 'next/link';

const VISTAS = [
  { clave: 'huecos', href: '/mas/huecos', texto: 'Huecos' },
  { clave: 'reparto', href: '/mas/reparto', texto: 'Reparto' },
] as const;

export function PestanasAnalisis({ actual }: { actual: (typeof VISTAS)[number]['clave'] }) {
  return (
    <nav aria-label="Vistas del análisis" className="segmentado">
      {VISTAS.map((v) => (
        <Link
          key={v.clave}
          href={v.href}
          replace
          aria-current={v.clave === actual ? 'page' : undefined}
          className="segmento"
        >
          {v.texto}
        </Link>
      ))}
    </nav>
  );
}
