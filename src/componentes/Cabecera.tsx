'use client';

/**
 * La cabecera de cada pantalla, con las reglas de iOS:
 *
 *  - En la portada de una pestaña, titulo grande y las acciones a la derecha.
 *  - En una pantalla apilada, ademas, «volver» arriba a la izquierda.
 *  - En una tarea (alta, edicion), una X para cerrarla y el titulo centrado.
 *
 * Al bajar, el titulo grande se va con el contenido y aparece pequeño en la
 * barra, que se queda fija y difumina lo que pasa por debajo.
 */
import { useRouter } from 'next/navigation';
import { useEffect, useRef, useState, type ReactNode } from 'react';
import { volver as volverA } from '@/cliente/historial';
import { Icono } from './Icono';
import { confirmar } from './Menu';

export function Cabecera({
  titulo,
  descripcion,
  volver,
  tarea = false,
  acciones,
}: {
  titulo: string;
  /** Texto bajo el titulo grande. */
  descripcion?: ReactNode;
  /** La pantalla madre, por si se ha entrado directamente a esta. */
  volver?: string;
  /** Alta o edicion: se cierra con una X y pregunta si hay algo escrito. */
  tarea?: boolean;
  acciones?: ReactNode;
}) {
  const portada = !volver && !tarea;
  const router = useRouter();
  const grande = useRef<HTMLHeadingElement>(null);
  const barra = useRef<HTMLDivElement>(null);
  const [recogida, setRecogida] = useState(false);
  const [bajada, setBajada] = useState(false);

  useEffect(() => {
    const mirar = () => {
      // En la portada el titulo grande nace al lado de las acciones: solo se ha
      // ido cuando sale por arriba.
      const borde = (barra.current?.getBoundingClientRect().bottom ?? 0) - (portada ? 44 : 8);
      setBajada(window.scrollY > 4);
      setRecogida(grande.current ? grande.current.getBoundingClientRect().bottom < borde : false);
    };
    mirar();
    window.addEventListener('scroll', mirar, { passive: true });
    return () => window.removeEventListener('scroll', mirar);
  }, [portada]);

  // Una tarea a medias no se tira con un toque en la X.
  const tocada = useRef(false);
  useEffect(() => {
    if (!tarea) return;
    const anotar = (e: Event) => {
      if (e.target instanceof Element && e.target.closest('main')) tocada.current = true;
    };
    document.addEventListener('input', anotar);
    return () => document.removeEventListener('input', anotar);
  }, [tarea]);

  async function salir() {
    if (tarea && tocada.current) {
      const si = await confirmar({
        titulo: '¿Descartar lo que has escrito?',
        boton: 'Descartar',
        cancelar: 'Seguir editando',
      });
      if (!si) return;
    }
    volverA(router, volver ?? '/');
  }

  return (
    <>
      <div
        ref={barra}
        className="barra-nav"
        data-tarea={tarea || undefined}
        data-bajada={bajada}
        data-recogida={recogida || tarea}
      >
        <div className="barra-nav-fila">
          <div className="flex min-w-[2.75rem] justify-start">
            {portada ? null : (
              <button
                type="button"
                onClick={() => void salir()}
                aria-label={tarea ? 'Cerrar' : 'Volver'}
                className="vidrio boton-redondo"
              >
                <Icono nombre={tarea ? 'cerrar' : 'atras'} grosor={2.2} className="h-[1.375rem] w-[1.375rem]" />
              </button>
            )}
          </div>
          {tarea ? (
            <h1 className="barra-nav-titulo">{titulo}</h1>
          ) : (
            <p className="barra-nav-titulo" aria-hidden="true">
              {titulo}
            </p>
          )}
          <div className="flex min-w-[2.75rem] justify-end">
            {acciones ? <div className="vidrio flex rounded-full">{acciones}</div> : null}
          </div>
        </div>
      </div>
      {tarea ? (
        descripcion ? (
          <div className="text-sm text-texto-tenue">{descripcion}</div>
        ) : null
      ) : (
        <header className={`space-y-1 ${portada ? 'cabecera-portada' : ''}`}>
          <h1 ref={grande} className="titulo">
            {titulo}
          </h1>
          {descripcion ? <div className="text-sm text-texto-tenue">{descripcion}</div> : null}
        </header>
      )}
    </>
  );
}
