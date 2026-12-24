/**
 * Salir sin red borraba el token del movil, pero la sesion seguia abierta en el
 * servidor hasta caducar (y con ella los avisos a este movil). El token se
 * aparta y se cierra en cuanto hay red.
 */
import { cerrarSesionDe } from '~/api/cliente';
import { guardarPorCerrar, leerPorCerrar } from './token';

let cerrando: Promise<void> | null = null;

/** Tras salir. No espera mas que `esperaMs`: sin red tambien se sale. */
export async function cerrarOApartar(token: string, esperaMs: number): Promise<void> {
  if (await cerrarSesionDe(token, esperaMs)) return;
  await guardarPorCerrar([...(await leerPorCerrar()), token]);
}

/** Al arrancar y al volver a la app. */
export function cerrarPendientes(): Promise<void> {
  cerrando ??= (async () => {
    for (const token of await leerPorCerrar()) {
      if (!(await cerrarSesionDe(token))) return;
      // Se relee: mientras tanto puede haberse apartado otro.
      await guardarPorCerrar((await leerPorCerrar()).filter((t) => t !== token));
    }
  })()
    .catch(() => undefined)
    .finally(() => {
      cerrando = null;
    });
  return cerrando;
}
