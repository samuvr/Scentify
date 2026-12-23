'use client';

/**
 * Lo que hace que la web se mueva como una app: la transicion entre pantallas,
 * el aviso de que la siguiente esta en camino, «tirar para actualizar» con la app instalada en iPhone (ahi no hay boton de
 * recargar) y el estado pulsado, que Safari solo pinta si alguien escucha los
 * toques.
 */
import { usePathname, useRouter } from 'next/navigation';
import { useEffect, useLayoutEffect, useRef, useState, useTransition, type ReactNode } from 'react';
import { alEsperar, instalarHistorial, pedirPantalla, tomarDireccion, type Direccion } from '@/cliente/historial';
import { esTarea, estaFuera } from '@/dominio/pestanas';

// Antes de que Next haga su primera navegacion.
instalarHistorial();

const ENTRADA: Record<Exclude<Direccion, 'ninguna'>, Keyframe[]> = {
  entrar: [{ transform: 'translateX(35%)', opacity: 0 }, { transform: 'none', opacity: 1 }],
  volver: [{ transform: 'translateX(-20%)', opacity: 0 }, { transform: 'none', opacity: 1 }],
  subir: [{ transform: 'translateY(40%)', opacity: 0 }, { transform: 'none', opacity: 1 }],
  fundir: [{ opacity: 0 }, { opacity: 1 }],
};

/** Cuanto hay que tirar hacia abajo (px de rebote) para actualizar. */
const TIRON = 70;
/** Por debajo de esto, el aviso de carga seria un parpadeo. */
const ESPERA_AVISO_MS = 180;

const instalada = () =>
  window.matchMedia('(display-mode: standalone)').matches ||
  (navigator as Navigator & { standalone?: boolean }).standalone === true;

export function Movimiento({ children }: { children: ReactNode }) {
  const ruta = usePathname();
  const router = useRouter();
  const lienzo = useRef<HTMLDivElement>(null);
  const primera = useRef(true);
  const [actualizando, iniciar] = useTransition();
  const [listo, setListo] = useState(false);
  const [esperando, setEsperando] = useState(false);

  useLayoutEffect(() => {
    const direccion = tomarDireccion();
    if (primera.current) {
      primera.current = false;
      return;
    }
    if (direccion === 'ninguna' || window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
    lienzo.current?.animate(ENTRADA[direccion], {
      duration: direccion === 'fundir' ? 180 : 340,
      easing: 'cubic-bezier(0.32, 0.72, 0, 1)',
    });
  }, [ruta]);

  /*
   * Con poca cobertura, un toque tiene que notarse aunque la pantalla tarde.
   * No se usa `loading.tsx`: con el en la raiz, Next 15.5 recibia los datos y a
   * menudo no llegaba a cambiar de pantalla (uno de cada dos toques en algunas
   * listas), o la dejaba en blanco tras guardar.
   */
  useEffect(() => {
    let reloj: ReturnType<typeof setTimeout> | undefined;
    const quitar = alEsperar((empieza) => {
      clearTimeout(reloj);
      if (empieza) {
        // Si llega enseguida, ni se ve; y si se pierde, no se queda para siempre.
        reloj = setTimeout(() => {
          setEsperando(true);
          reloj = setTimeout(() => setEsperando(false), 15000);
        }, ESPERA_AVISO_MS);
      } else setEsperando(false);
    });
    const alPulsar = (e: MouseEvent) => {
      const enlace = e.target instanceof Element ? e.target.closest('a') : null;
      if (!enlace || enlace.target || enlace.hasAttribute('download') || e.button !== 0) return;
      if (e.metaKey || e.ctrlKey || e.shiftKey || enlace.origin !== location.origin) return;
      const mismaUrl = enlace.pathname === location.pathname && enlace.search === location.search;
      // Las descargas no cambian de pantalla.
      if (mismaUrl || enlace.pathname.startsWith('/api/')) return;
      // La barra avisa por su cuenta: su enlace no es la URL a la que va.
      if (!enlace.closest('.barra-pestanas')) pedirPantalla();
    };
    document.addEventListener('click', alPulsar);
    return () => {
      clearTimeout(reloj);
      quitar();
      document.removeEventListener('click', alPulsar);
    };
  }, []);

  useEffect(() => {
    const nada = () => undefined;
    document.addEventListener('touchstart', nada, { passive: true });
    return () => document.removeEventListener('touchstart', nada);
  }, []);

  // En iOS el rebote deja scrollY en negativo: con eso basta para saber cuanto
  // se ha tirado, sin tocar el scroll. En el navegador ya lo hace Safari.
  useEffect(() => {
    if (!instalada() || estaFuera(ruta) || esTarea(ruta)) return;
    const mirar = () => setListo(window.scrollY < -TIRON);
    const soltar = () => {
      if (window.scrollY < -TIRON) iniciar(() => router.refresh());
    };
    window.addEventListener('scroll', mirar, { passive: true });
    window.addEventListener('touchend', soltar, { passive: true });
    return () => {
      window.removeEventListener('scroll', mirar);
      window.removeEventListener('touchend', soltar);
    };
  }, [ruta, router]);

  return (
    <>
      {listo || actualizando || esperando ? (
        <div className="indicador-actualizar" role="status">
          <span className="sr-only">{esperando ? 'Cargando…' : 'Actualizando…'}</span>
        </div>
      ) : null}
      <div ref={lienzo}>{children}</div>
    </>
  );
}
