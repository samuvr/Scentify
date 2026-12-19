/**
 * GET → la pantalla Analisis de la app: `{ hoy, huecos, reparto }`, lo mismo que
 * enseñan `/mas/huecos` y `/mas/reparto` en la web. Ver
 * `servicios/pantalla-analisis.ts`.
 *
 * No lleva parametros. `X-Zona-Horaria` decide que dia es hoy: la ventana de un
 * año de los huecos vividos y la de 90 dias de la frecuencia real.
 */
import { conSesion, json } from '@/servicios/api-v1';
import { datosDeAnalisis } from '@/servicios/pantalla-analisis';

export const dynamic = 'force-dynamic';

export const GET = conSesion(async ({ userId, zona }) => json(await datosDeAnalisis(userId, zona)));
