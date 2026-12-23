'use client';

/**
 * Hoja inferior como las de iOS: sube desde abajo, tiene asa y se cierra con
 * la X, tocando fuera o arrastrandola hacia abajo. Es un <dialog>, asi que el
 * foco, Escape y el lector de pantalla los lleva el navegador.
 */
import { useCallback, useEffect, useId, useRef, type ReactNode, type TouchEvent } from 'react';
import { Icono } from './Icono';

const CURVA = 'cubic-bezier(0.32, 0.72, 0, 1)';
const sinMovimiento = () => window.matchMedia('(prefers-reduced-motion: reduce)').matches;

export function Hoja({
  abierta,
  alCerrar,
  titulo,
  children,
  accion,
  compacta = false,
}: {
  abierta: boolean;
  alCerrar: () => void;
  titulo?: string;
  children: ReactNode;
  /** A la derecha del titulo («Limpiar»). */
  accion?: ReactNode;
  /** Menu de acciones: sin marco ni cabecera, los bloques flotan. */
  compacta?: boolean;
}) {
  const dialogo = useRef<HTMLDialogElement>(null);
  const cuerpo = useRef<HTMLDivElement>(null);
  const cerrando = useRef(false);
  const idTitulo = useId();

  useEffect(() => {
    const d = dialogo.current;
    if (!d) return;
    if (abierta && !d.open) {
      cerrando.current = false;
      if (cuerpo.current) cuerpo.current.style.transform = '';
      d.showModal();
      if (!sinMovimiento()) {
        cuerpo.current?.animate([{ transform: 'translateY(100%)' }, { transform: 'none' }], {
          duration: 380,
          easing: CURVA,
        });
      }
    } else if (!abierta && d.open) d.close();
  }, [abierta]);

  // El teclado de iOS tapa lo que esta pegado abajo sin avisar a la pagina.
  useEffect(() => {
    const vista = window.visualViewport;
    if (!abierta || !vista) return;
    const ajustar = () => {
      const tapado = Math.max(0, window.innerHeight - vista.height - vista.offsetTop);
      dialogo.current?.style.setProperty('--teclado', `${tapado > 80 ? tapado : 0}px`);
    };
    ajustar();
    vista.addEventListener('resize', ajustar);
    return () => vista.removeEventListener('resize', ajustar);
  }, [abierta]);

  const cerrar = useCallback(() => {
    if (cerrando.current) return;
    cerrando.current = true;
    const c = cuerpo.current;
    if (!c || sinMovimiento()) {
      alCerrar();
      return;
    }
    dialogo.current?.setAttribute('data-cerrando', '');
    const desde = c.style.transform || 'none';
    const fin = () => {
      dialogo.current?.removeAttribute('data-cerrando');
      alCerrar();
    };
    c.animate([{ transform: desde }, { transform: 'translateY(100%)' }], {
      duration: 240,
      easing: CURVA,
      fill: 'forwards',
    }).finished.then((a) => {
      fin();
      a.cancel();
    }, fin);
  }, [alCerrar]);

  const inicio = useRef<number | null>(null);
  const arrastrar = {
    onTouchStart: (e: TouchEvent) => {
      inicio.current = e.touches[0]?.clientY ?? null;
    },
    onTouchMove: (e: TouchEvent) => {
      if (inicio.current === null || !cuerpo.current) return;
      const dy = Math.max(0, (e.touches[0]?.clientY ?? 0) - inicio.current);
      cuerpo.current.style.transform = `translateY(${dy}px)`;
    },
    onTouchEnd: (e: TouchEvent) => {
      const c = cuerpo.current;
      if (inicio.current === null || !c) return;
      const dy = (e.changedTouches[0]?.clientY ?? 0) - inicio.current;
      inicio.current = null;
      if (dy > 90) {
        cerrar();
        return;
      }
      const desde = c.style.transform;
      c.style.transform = '';
      if (desde && dy > 0) c.animate([{ transform: desde }, { transform: 'none' }], { duration: 250, easing: CURVA });
    },
  };

  return (
    <dialog
      ref={dialogo}
      className="hoja"
      aria-labelledby={titulo ? idTitulo : undefined}
      onCancel={(e) => {
        // Escape (o «atras» en Android): con la misma animacion.
        if (e.target !== dialogo.current) return;
        e.preventDefault();
        cerrar();
      }}
      onClick={(e) => {
        if (e.target === dialogo.current) cerrar();
      }}
    >
      <div ref={cuerpo} className={compacta ? 'hoja-menu' : 'hoja-cuerpo'}>
        {compacta ? null : (
          <div className="hoja-cabecera" {...arrastrar}>
            <span className="hoja-asa" aria-hidden="true" />
            <div className="flex items-center justify-between gap-3">
              <button type="button" onClick={cerrar} aria-label="Cerrar" className="boton-redondo bg-superficie-alta">
                <Icono nombre="cerrar" grosor={2.2} className="h-5 w-5" />
              </button>
              <h2 id={idTitulo} className="min-w-0 flex-1 truncate text-center text-[1.0625rem] font-semibold">
                {titulo}
              </h2>
              <div className="flex min-w-[2.75rem] justify-end">{accion}</div>
            </div>
          </div>
        )}
        {/* Sin contenido mientras esta cerrada: sus campos no existen para nadie. */}
        {abierta ? compacta ? children : <div className="hoja-contenido">{children}</div> : null}
      </div>
    </dialog>
  );
}
