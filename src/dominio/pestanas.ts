/**
 * El mapa de navegacion de la web: las mismas cinco pestañas que la app movil
 * (Hoy · Sugerir · Colección · Wishlist · Tú), que pantalla es de cada una,
 * cuales son tareas (se terminan o se cancelan, y tapan la barra) y a donde
 * lleva «volver». Funciones puras: lo que toca el navegador esta en
 * `src/cliente/historial.ts`.
 *
 * Las rutas no se han renombrado (`/mas/wishlist` es la raiz de Wishlist):
 * hay enlaces guardados, avisos y paginas en la cache del service worker.
 */

export type Pestana = 'hoy' | 'sugerir' | 'coleccion' | 'wishlist' | 'tu';

export const PESTANAS: readonly { clave: Pestana; raiz: string; etiqueta: string }[] = [
  { clave: 'hoy', raiz: '/', etiqueta: 'Hoy' },
  { clave: 'sugerir', raiz: '/recomendacion', etiqueta: 'Sugerir' },
  { clave: 'coleccion', raiz: '/coleccion', etiqueta: 'Colección' },
  { clave: 'wishlist', raiz: '/mas/wishlist', etiqueta: 'Wishlist' },
  { clave: 'tu', raiz: '/mas', etiqueta: 'Tú' },
];

/** De mas concreto a menos: gana el primer prefijo que encaja. */
const PREFIJOS: readonly [string, Pestana][] = [
  ['/mas/wishlist', 'wishlist'],
  ['/mas/calendario', 'hoy'],
  ['/evaluar', 'wishlist'],
  ['/nueva', 'hoy'],
  ['/recomendacion', 'sugerir'],
  ['/coleccion', 'coleccion'],
  ['/estadisticas', 'tu'],
  ['/admin', 'tu'],
  ['/mas', 'tu'],
];

/** Sin sesion, o el tutorial: no hay barra y «volver» nunca lleva a ellas. */
const FUERA = [
  '/login',
  '/registro',
  '/recuperar',
  '/restablecer',
  '/bienvenida',
  '/privacidad',
  '/borrar-cuenta',
];

/** Altas y ediciones: suben desde abajo y se cierran, como un modal de iOS. */
const TAREAS = [
  /^\/coleccion\/nuevo$/,
  /^\/coleccion\/varios$/,
  /^\/coleccion\/[^/]+\/editar$/,
  /^\/nueva$/,
  /^\/mas\/wishlist\/(nuevo|ficha)$/,
];

/** Avisos de un solo uso que no deben volver a salir al regresar a la pestaña. */
const DE_UN_USO = ['guardado', 'registrado', 'toque', 'elegir', 'cierre', 'google', 'errorContextos'];

const empieza = (ruta: string, prefijo: string) => ruta === prefijo || ruta.startsWith(`${prefijo}/`);

/** El camino de una URL interna, sin consulta ni ancla. */
export const caminoDe = (url: string) => url.split(/[?#]/)[0] || '/';

export function pestanaDe(ruta: string): Pestana | null {
  if (ruta === '/') return 'hoy';
  return PREFIJOS.find(([prefijo]) => empieza(ruta, prefijo))?.[1] ?? null;
}

export const esTarea = (ruta: string) => TAREAS.some((t) => t.test(ruta));
export const estaFuera = (ruta: string) => FUERA.some((p) => empieza(ruta, p));
export const conBarra = (ruta: string) => !estaFuera(ruta) && !esTarea(ruta);

/**
 * Dos URL son la misma pantalla si solo cambian los filtros, el mes o el dia:
 * «volver» desde el calendario sale de el, no deshace los meses uno a uno.
 */
export const pantallaDe = (url: string) =>
  caminoDe(url)
    .replace(/[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}/gi, ':id')
    .replace(/\d{4}-\d{2}-\d{2}/g, ':fecha');

/** La URL con la que se vuelve a una pantalla: con sus filtros, sin lo de un solo uso. */
export function urlParaRecordar(camino: string, consulta: string): string {
  const parametros = new URLSearchParams(consulta);
  for (const clave of DE_UN_USO) parametros.delete(clave);
  return parametros.size > 0 ? `${camino}?${parametros}` : camino;
}

/** Una entrada del historial. `raiz`: se llego tocando la barra de pestañas. */
export interface Entrada {
  url: string;
  raiz?: boolean;
}

/**
 * La posicion del historial a la que lleva «volver», o null si no hay ninguna
 * buena y toca ir a la pantalla madre. Se salta los formularios ya enviados y
 * las variantes de la propia pantalla, y no pasa de donde se entro a la
 * pestaña: detras esta lo que se estaba viendo en otra.
 */
export function buscarVuelta(pila: readonly (Entrada | undefined)[], posicion: number): number | null {
  const actual = pila[posicion];
  if (!actual) return null;
  const enTarea = esTarea(caminoDe(actual.url));
  for (let i = posicion; i > 0; i--) {
    if (pila[i]?.raiz) return null;
    const anterior = pila[i - 1];
    if (!anterior) return null;
    const camino = caminoDe(anterior.url);
    if (pantallaDe(anterior.url) === pantallaDe(actual.url)) continue;
    if (estaFuera(camino) || (esTarea(camino) && !enTarea)) continue;
    return i - 1;
  }
  return null;
}
