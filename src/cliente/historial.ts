/**
 * El historial como una pila de pantallas, que es como lo entiende quien usa
 * una app: «volver» va a la pantalla de la que se venia (sin pasar otra vez por
 * un formulario ya enviado), cada pestaña recuerda donde se quedo y la
 * transicion sabe si se entra o se sale.
 *
 * El navegador no dice en que posicion del historial esta, asi que se apunta
 * en `history.state` al navegar. Next conserva lo que lleve el estado.
 */
import { buscarVuelta, esTarea, pestanaDe, urlParaRecordar, type Entrada, type Pestana } from '@/dominio/pestanas';

export type Direccion = 'entrar' | 'volver' | 'subir' | 'fundir' | 'ninguna';

const CLAVE = 'scentify:historial';
const CAMPO = '__scentify';

interface Memoria {
  pila: (Entrada | undefined)[];
  /** La ultima URL de cada pestaña. */
  pestanas: Partial<Record<Pestana, string>>;
  /** La ultima consulta de cada camino: la lista vuelve con sus filtros. */
  consultas: Record<string, string>;
  scroll: Record<string, number>;
}

let memoria: Memoria = { pila: [], pestanas: {}, consultas: {}, scroll: {} };
let posicion = 0;
let direccion: Direccion = 'ninguna';
/** Lo que ha pedido quien navega, para la siguiente navegacion. */
let pedida: { direccion: Direccion; raiz?: boolean } | null = null;
let instalado = false;

/** Quien quiere saber que se ha pedido una pantalla, y que ya ha llegado. */
type OyenteEspera = (esperando: boolean) => void;
let oyenteEspera: OyenteEspera | null = null;

export function alEsperar(oyente: OyenteEspera) {
  oyenteEspera = oyente;
  return () => {
    oyenteEspera = null;
  };
}

/** Se acaba de pedir una pantalla por codigo; los enlaces ya los ve Movimiento. */
export const pedirPantalla = () => oyenteEspera?.(true);

const urlActual = () => urlParaRecordar(location.pathname, location.search);

function guardar() {
  try {
    sessionStorage.setItem(CLAVE, JSON.stringify(memoria));
  } catch {
    // Sin sessionStorage la memoria dura lo que la pagina.
  }
}

function apuntar(raiz: boolean) {
  const url = urlActual();
  const camino = location.pathname;
  memoria.pila[posicion] = { url, ...(raiz ? { raiz: true } : {}) };
  memoria.consultas[camino] = url;
  const pestana = pestanaDe(camino);
  // Una tarea a medias no se recuerda: volver a la pestaña es volver a su lista.
  if (pestana && !esTarea(camino)) memoria.pestanas[pestana] = url;
  guardar();
}

export function instalarHistorial() {
  if (instalado || typeof window === 'undefined') return;
  instalado = true;
  try {
    const previa = sessionStorage.getItem(CLAVE);
    if (previa) memoria = { ...memoria, ...(JSON.parse(previa) as Partial<Memoria>) };
  } catch {
    // Memoria ilegible: se empieza de cero.
  }

  const leida = (history.state as Record<string, unknown> | null)?.[CAMPO];
  if (typeof leida === 'number') posicion = leida;
  else {
    // Carga nueva: lo que hubiera detras no se conoce.
    posicion = 0;
    memoria.pila = [];
  }

  const empujar = history.pushState.bind(history);
  const reemplazar = history.replaceState.bind(history);

  history.pushState = (estado: unknown, titulo: string, url?: string | URL | null) => {
    const desde = location.pathname;
    posicion += 1;
    memoria.pila.length = posicion;
    empujar({ ...(estado as object), [CAMPO]: posicion }, titulo, url);
    const hacia = location.pathname;
    direccion =
      pedida?.direccion ?? (esTarea(hacia) ? 'subir' : esTarea(desde) ? 'fundir' : 'entrar');
    apuntar(pedida?.raiz ?? false);
    pedida = null;
    oyenteEspera?.(false);
  };

  history.replaceState = (estado: unknown, titulo: string, url?: string | URL | null) => {
    const desde = location.pathname;
    const urlDesde = location.href;
    const antes = memoria.pila[posicion];
    reemplazar({ ...(estado as object), [CAMPO]: posicion }, titulo, url);
    // Next reescribe el estado en cada render: solo cuenta si cambia de pantalla.
    if (location.pathname !== desde) {
      direccion = pedida?.direccion ?? 'fundir';
      pedida = null;
    }
    apuntar(antes?.raiz ?? false);
    if (location.href !== urlDesde) oyenteEspera?.(false);
  };

  window.addEventListener('popstate', (evento) => {
    const nueva = (evento.state as Record<string, unknown> | null)?.[CAMPO];
    if (typeof nueva === 'number') posicion = nueva;
    // El gesto de volver de iOS ya trae su animacion: la nuestra solo si se ha
    // pulsado el boton.
    direccion = pedida?.direccion ?? 'ninguna';
    pedida = null;
    oyenteEspera?.(false);
    apuntar(memoria.pila[posicion]?.raiz ?? false);
  });

  let espera = 0;
  window.addEventListener(
    'scroll',
    () => {
      cancelAnimationFrame(espera);
      espera = requestAnimationFrame(() => {
        memoria.scroll[urlActual()] = Math.max(0, window.scrollY);
      });
    },
    { passive: true },
  );
  window.addEventListener('pagehide', guardar);
}

/** La direccion de la ultima navegacion; se consume al leerla. */
export function tomarDireccion(): Direccion {
  const d = direccion;
  direccion = 'ninguna';
  return d;
}

interface Router {
  push: (url: string, opciones?: { scroll?: boolean }) => void;
  replace: (url: string, opciones?: { scroll?: boolean }) => void;
}

/** «Volver»: a la pantalla anterior o, si no la hay, a la madre. */
export function volver(router: Router, madre: string) {
  const destino = buscarVuelta(memoria.pila, posicion);
  pedida = { direccion: 'volver' };
  if (destino !== null) {
    history.go(destino - posicion);
    return;
  }
  const url = memoria.consultas[madre] ?? madre;
  pedirPantalla();
  router.replace(url, { scroll: false });
  colocar(url);
}

/** Abre una pestaña donde se dejo. */
export function abrirPestana(router: Router, clave: Pestana, raiz: string) {
  const url = memoria.pestanas[clave] ?? raiz;
  pedida = { direccion: 'ninguna', raiz: true };
  pedirPantalla();
  router.push(url, { scroll: false });
  colocar(url);
}

/** Tocar la pestaña en la que ya se esta: a su portada. */
export function irALaPortada(router: Router, raiz: string) {
  pedida = { direccion: 'volver', raiz: true };
  pedirPantalla();
  router.push(raiz);
}

/**
 * Deja el scroll donde estaba en esa pantalla. El contenido puede tardar en
 * llegar: se insiste un momento, y se para en cuanto se toca la pantalla.
 */
function colocar(url: string) {
  const objetivo = memoria.scroll[url] ?? 0;
  const limite = performance.now() + 2000;
  let seguir = true;
  const parar = () => {
    seguir = false;
  };
  window.addEventListener('touchstart', parar, { once: true, passive: true });
  window.addEventListener('wheel', parar, { once: true, passive: true });
  const paso = () => {
    if (!seguir || performance.now() > limite) return;
    if (urlActual() === url) {
      window.scrollTo(0, objetivo);
      if (document.documentElement.scrollHeight - window.innerHeight >= objetivo) return;
    }
    requestAnimationFrame(paso);
  };
  requestAnimationFrame(paso);
}
