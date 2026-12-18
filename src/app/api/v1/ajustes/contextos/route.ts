/**
 * PUT [ { id, atemporal, momentos, usosSemana, pctNoche } ] → 204
 *   Lo que cada contexto dice de si mismo. Si uno no vale no se guarda
 *   ninguno. Un id que no es de la cuenta se ignora.
 */
import { z } from 'zod';
import { MAXIMO_USOS_SEMANA, type AjusteContexto } from '@/dominio/contextos';
import { conSesion, cuerpo, sinContenido } from '@/servicios/api-v1';
import { guardarContextos } from '@/servicios/ajustes';

export const dynamic = 'force-dynamic';

const esquema = z
  .array(
    z.object({
      id: z.string().uuid(),
      atemporal: z.boolean(),
      momentos: z.array(z.enum(['DIA', 'NOCHE'])).min(1, 'Cada contexto necesita al menos un momento.'),
      usosSemana: z
        .number()
        .min(0)
        .max(MAXIMO_USOS_SEMANA, `Las veces por semana van de 0 a ${MAXIMO_USOS_SEMANA}.`)
        .nullable(),
      pctNoche: z.number().min(0).max(100, 'El % de noche va de 0 a 100.'),
    }),
  )
  .max(50);

export const PUT = conSesion(async ({ peticion, userId }) => {
  const lista = await cuerpo(peticion, esquema);
  const ajustes = new Map<string, AjusteContexto & { atemporal: boolean }>(
    lista.map((c) => [
      c.id,
      {
        atemporal: c.atemporal,
        momentos: [...new Set(c.momentos)],
        usosSemana: c.usosSemana === null ? null : Math.round(10 * c.usosSemana) / 10,
        pctNoche: Math.round(c.pctNoche),
      },
    ]),
  );
  await guardarContextos(userId, ajustes);
  return sinContenido();
});
