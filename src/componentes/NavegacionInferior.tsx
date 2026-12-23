'use client';

/**
 * La barra de pestañas, como la de iOS: una capsula de vidrio flotante con las
 * mismas cinco pestañas que la app movil. Cada pestaña recuerda donde se dejo;
 * tocar la activa vuelve a su portada y, ya en ella, sube arriba del todo.
 *
 * No sale en el acceso ni en las tareas (altas y ediciones), que ocupan la
 * pantalla entera y se cierran.
 */
import Link from 'next/link';
import { usePathname, useRouter } from 'next/navigation';
import { useState, useTransition, type MouseEvent } from 'react';
import { abrirPestana, irALaPortada } from '@/cliente/historial';
import { conBarra, PESTANAS, pestanaDe, type Pestana } from '@/dominio/pestanas';
import { Icono, type NombreIcono } from './Icono';

const ICONOS: Record<Pestana, NombreIcono> = {
  hoy: 'sol',
  sugerir: 'destellos',
  coleccion: 'rejilla',
  wishlist: 'corazon',
  tu: 'persona',
};

/** El dibujo de una pestaña. Tambien lo pinta el tutorial, bajo cada captura. */
export function DibujoPestana({ clave, etiqueta, activa }: { clave: Pestana; etiqueta: string; activa: boolean }) {
  return (
    <>
      <Icono nombre={ICONOS[clave]} relleno={activa} className="h-[1.6rem] w-[1.6rem]" />
      <span className="text-[0.6875rem] font-medium leading-none">{etiqueta}</span>
    </>
  );
}

export function NavegacionInferior() {
  const ruta = usePathname();
  const router = useRouter();
  // La pestaña tocada se marca ya, sin esperar a que llegue su pantalla.
  const [tocada, setTocada] = useState<Pestana | null>(null);
  const [cambiando, iniciar] = useTransition();
  if (!conBarra(ruta)) return null;
  const actual = pestanaDe(ruta);

  function alTocar(evento: MouseEvent, clave: Pestana, raiz: string) {
    // Abrir en otra pestaña del navegador sigue siendo cosa del navegador.
    if (evento.metaKey || evento.ctrlKey || evento.shiftKey || evento.button !== 0) return;
    evento.preventDefault();
    if (clave !== actual) {
      setTocada(clave);
      iniciar(() => abrirPestana(router, clave, raiz));
    }
    else if (ruta !== raiz) irALaPortada(router, raiz);
    else window.scrollTo({ top: 0, behavior: 'smooth' });
  }

  return (
    <nav className="barra-pestanas" aria-label="Navegación principal">
      <ul className="vidrio mx-auto flex max-w-md rounded-full p-1">
        {PESTANAS.map(({ clave, raiz, etiqueta }) => {
          const activa = clave === (cambiando && tocada ? tocada : actual);
          return (
            <li key={clave} className="flex-1">
              <Link
                href={raiz}
                onClick={(e) => alTocar(e, clave, raiz)}
                aria-current={activa ? 'page' : undefined}
                className={`pestana ${activa ? 'bg-texto/10 text-acento' : 'text-texto/80'}`}
              >
                <DibujoPestana clave={clave} etiqueta={etiqueta} activa={activa} />
              </Link>
            </li>
          );
        })}
      </ul>
    </nav>
  );
}
