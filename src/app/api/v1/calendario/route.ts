/**
 * GET ?mes=YYYY-MM (por defecto, el mes de hoy en `X-Zona-Horaria`)
 *   → { mes, hoy, mesActual, anterior, siguiente, diaSemanaInicial, dias,
 *       registrados, sinRegistro }  el mismo calculo que `/mas/calendario`.
 * Ver `servicios/pantalla-calendario.ts`.
 */
import { z } from 'zod';
import { esMesIso } from '@/dominio/calendario';
import { consulta, conSesion, json, validar } from '@/servicios/api-v1';
import { datosDelCalendario } from '@/servicios/pantalla-calendario';

export const dynamic = 'force-dynamic';

const esquema = z.object({
  mes: z.string().refine(esMesIso, 'El mes va en AAAA-MM.').optional(),
});

export const GET = conSesion(async ({ peticion, userId, zona }) => {
  const { mes } = validar(esquema, consulta(peticion));
  return json(await datosDelCalendario(userId, zona, mes));
});
