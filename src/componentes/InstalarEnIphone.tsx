'use client';

/**
 * En iPhone no hay app en la tienda: la forma de tenerla a pantalla completa,
 * con su icono y con avisos, es añadir la web a la pantalla de inicio. Safari
 * no deja ofrecerlo con un boton, asi que se explica como hacerlo.
 *
 * Solo sale en iPhone y iPad, y solo si no esta instalada ya.
 */
import { useEffect, useState } from 'react';
import { Hoja } from './Hoja';
import { Icono } from './Icono';

const CLAVE = 'scentify:instalar-visto';

function haceFalta(): boolean {
  const nav = navigator as Navigator & { standalone?: boolean };
  // El iPad se presenta como un Mac: lo delata la pantalla tactil.
  const ios = /iPhone|iPad|iPod/.test(nav.userAgent) || (/Macintosh/.test(nav.userAgent) && nav.maxTouchPoints > 1);
  return ios && !nav.standalone && !window.matchMedia('(display-mode: standalone)').matches;
}

function Pasos({ abierta, alCerrar }: { abierta: boolean; alCerrar: () => void }) {
  return (
    <Hoja abierta={abierta} alCerrar={alCerrar} titulo="Instalar Scentify">
      <div className="space-y-5 pt-1">
        <p className="text-texto-tenue">
          Se abre a pantalla completa desde su icono, como cualquier otra app, y puede avisarte por la noche.
        </p>
        <ol className="grupo">
          {[
            {
              icono: 'compartir' as const,
              texto: 'Pulsa Compartir en la barra del navegador.',
              nota: 'Si no lo ves, está dentro del botón de los tres puntos.',
            },
            { icono: 'mas' as const, texto: 'Baja y elige «Añadir a pantalla de inicio».' },
            { icono: 'movil' as const, texto: 'Pulsa «Añadir» y abre Scentify desde su icono.' },
          ].map((p, i) => (
            <li key={p.icono} className="flex items-center gap-4 px-4 py-3">
              <Icono nombre={p.icono} className="h-7 w-7 text-acento" />
              <span>
                <span className="sr-only">Paso {i + 1}: </span>
                {p.texto}
                {p.nota ? <span className="block text-sm text-texto-tenue">{p.nota}</span> : null}
              </span>
            </li>
          ))}
        </ol>
        <p className="text-sm text-texto-tenue">La primera vez te pedirá entrar otra vez con tu cuenta.</p>
        <button type="button" onClick={alCerrar} className="boton-primario w-full">
          Entendido
        </button>
      </div>
    </Hoja>
  );
}

/** La invitacion de Hoy: se puede quitar y no vuelve. */
export function InstalarEnIphone() {
  const [visible, setVisible] = useState(false);
  const [abierta, setAbierta] = useState(false);

  useEffect(() => {
    try {
      setVisible(haceFalta() && !localStorage.getItem(CLAVE));
    } catch {
      // Sin localStorage no se podria quitar: mejor no enseñarla.
    }
  }, []);

  function quitar() {
    setVisible(false);
    try {
      localStorage.setItem(CLAVE, '1');
    } catch {
      // Nada que guardar.
    }
  }

  if (!visible) return null;
  return (
    <aside className="tarjeta flex items-center gap-3 py-2 pr-2">
      <Icono nombre="movil" className="h-7 w-7 text-acento" />
      <button type="button" onClick={() => setAbierta(true)} className="min-w-0 flex-1 py-1 text-left">
        <span className="block font-semibold">Instala Scentify en tu iPhone</span>
        <span className="block text-sm text-texto-tenue">A pantalla completa y con avisos. Ver cómo</span>
      </button>
      <button type="button" onClick={quitar} aria-label="Quitar esta sugerencia" className="boton-redondo text-texto-tenue">
        <Icono nombre="cerrar" className="h-5 w-5" />
      </button>
      <Pasos abierta={abierta} alCerrar={() => setAbierta(false)} />
    </aside>
  );
}

/** La misma ayuda en Tú, para quien quito la invitacion. */
export function FilaInstalar() {
  const [visible, setVisible] = useState(false);
  const [abierta, setAbierta] = useState(false);
  useEffect(() => setVisible(haceFalta()), []);
  if (!visible) return null;
  return (
    <li>
      <button type="button" onClick={() => setAbierta(true)} className="fila-toque">
        <Icono nombre="movil" className="h-6 w-6 text-acento" />
        <span className="flex-1">Instalar en el iPhone</span>
        <Icono nombre="adelante" grosor={2.2} className="h-4 w-4 text-texto-tenue/70" />
      </button>
      <Pasos abierta={abierta} alCerrar={() => setAbierta(false)} />
    </li>
  );
}
