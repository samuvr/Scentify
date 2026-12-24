/**
 * Los modulos de la app se cargan por su ruta en una variable: asi el
 * `tsc` de la raiz no intenta compilarlos (los comprueba el de `app-movil/`).
 */
export const cargar = (ruta: string) => import(/* @vite-ignore */ ruta);
