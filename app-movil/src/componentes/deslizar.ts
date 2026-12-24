/** Las cuentas de `Deslizable`, sin nada de React para poder probarlas. */

/** La fila se mueve la mitad que el dedo: cuesta abrirla sin querer. */
const FRICCION = 2;
/** Lo que hay que moverla para que se abra (o se cierre) al soltar. */
const UMBRAL = 40;
/** Lo que sigue la fila por inercia al soltar, en ms de la velocidad del dedo. */
const INERCIA_MS = 50;
/** Lo que se mueve el dedo antes de contar como deslizar y no como toque. */
const ARRANQUE = 10;

/** Solo en horizontal, para no quitarle el scroll a la lista, y hacia donde se pueda. */
export function empiezaADeslizar(dx: number, dy: number, abierta: boolean): boolean {
  return Math.abs(dx) > ARRANQUE && Math.abs(dx) > 2 * Math.abs(dy) && (abierta ? dx > 0 : dx < 0);
}

/** Donde va la fila con el dedo a `dx`: entre 0 (cerrada) y -ancho (abierta). */
export function posicion(dx: number, abierta: boolean, ancho: number): number {
  return Math.min(0, Math.max(-ancho, (abierta ? -ancho : 0) + dx / FRICCION));
}

/** Si al soltar queda abierta. `vx`, en puntos por ms. */
export function quedaAbierta(dx: number, vx: number, abierta: boolean): boolean {
  const recorrido = (dx + INERCIA_MS * vx) / FRICCION;
  return abierta ? recorrido < UMBRAL : recorrido < -UMBRAL;
}
