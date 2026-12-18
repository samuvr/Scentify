/**
 * GET → la pantalla Hoy: el dia y el momento, la estacion con su explicacion,
 * lo registrado hoy, los accesos rapidos (recientes, ayer, contexto habitual)
 * y las sugerencias. Ver `servicios/pantallas.ts`.
 *
 * Cabeceras: `X-Zona-Horaria` decide que dia es hoy; `X-Ubicacion` (lat,lon
 * aproximadas), el tiempo con el que se calcula la estacion.
 */
import { conSesion, json } from '@/servicios/api-v1';
import { datosDeHoy } from '@/servicios/pantallas';

export const dynamic = 'force-dynamic';

export const GET = conSesion(async ({ userId, zona }) => json(await datosDeHoy(userId, zona)));
