'use client';

/**
 * Un deseo de la wishlist. Como en la app, se toca la tarjeta entera y sale el
 * menu con lo que se puede hacer; «Quitar» pregunta antes.
 */
import { useRouter } from 'next/navigation';
import { useTransition } from 'react';
import { accionBorrarDeseo } from '@/app/acciones';
import { pedirPantalla } from '@/cliente/historial';
import { Icono } from '@/componentes/Icono';
import { abrirMenu, confirmar } from '@/componentes/Menu';

export function TarjetaDeseo({
  deseo,
  hrefConvertir,
  hrefEvaluar,
  children,
}: {
  deseo: { id: string; nombre: string; marca: string };
  hrefConvertir: string;
  /** «¿Merece la pena?» con lo que ya se sabe del deseo. */
  hrefEvaluar: string;
  /** La parte de solo lectura, pintada en el servidor. */
  children: React.ReactNode;
}) {
  const router = useRouter();
  const [quitando, iniciar] = useTransition();

  async function quitar() {
    const si = await confirmar({
      titulo: `¿Quitar ${deseo.nombre} de la wishlist?`,
      mensaje: 'No se puede deshacer.',
      boton: 'Quitar',
    });
    if (!si) return;
    const datos = new FormData();
    datos.set('id', deseo.id);
    iniciar(() => accionBorrarDeseo(datos));
  }

  function ir(url: string) {
    pedirPantalla();
    router.push(url);
  }

  const menu = () =>
    abrirMenu({
      titulo: deseo.nombre,
      mensaje: deseo.marca,
      opciones: [
        { texto: '¿Merece la pena?', accion: () => ir(hrefEvaluar) },
        { texto: 'Lo he comprado', accion: () => ir(hrefConvertir) },
        { texto: 'Editar', accion: () => ir(`/mas/wishlist/nuevo?deseo=${deseo.id}`) },
        { texto: 'Quitar de la wishlist', destructiva: true, accion: () => void quitar() },
      ],
    });

  return (
    <li
      className={`tarjeta relative space-y-3 transition has-[button:active]:bg-superficie-alta ${quitando ? 'opacity-50' : ''}`}
    >
      {children}
      {/* El boton cubre la tarjeta; los puntos dicen que hay un menu. */}
      <button
        type="button"
        onClick={menu}
        disabled={quitando}
        aria-haspopup="dialog"
        aria-label={`Opciones de ${deseo.nombre}`}
        className="absolute inset-0 !mt-0 flex items-start justify-end rounded-xl p-3 text-texto-tenue"
      >
        <Icono nombre="puntos" grosor={2.6} />
      </button>
    </li>
  );
}
