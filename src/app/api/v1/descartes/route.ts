/**
 * «Otro»: aparta una sugerencia el resto del dia, o para mañana.
 *
 * POST { perfumeId, para: 'hoy' | 'manana', contextoId?, momento? } → 204
 */
import { z } from 'zod';
import { conSesion, cuerpo, noEncontrado, sinContenido } from '@/servicios/api-v1';
import { nombreDePerfume } from '@/servicios/consultas';
import { descartarRecomendacion, desplazarDias, hoyIso } from '@/servicios/usos';

export const dynamic = 'force-dynamic';

const esquema = z.object({
  perfumeId: z.string().uuid(),
  para: z.enum(['hoy', 'manana']).default('hoy'),
  contextoId: z.string().uuid().nullish(),
  momento: z.enum(['DIA', 'NOCHE']).nullish(),
});

export const POST = conSesion(async ({ peticion, userId, zona }) => {
  const { perfumeId, para, contextoId, momento } = await cuerpo(peticion, esquema);
  if (!(await nombreDePerfume(userId, perfumeId))) noEncontrado('Ese perfume no está en tu colección.');
  const hoy = hoyIso(zona);
  await descartarRecomendacion(userId, perfumeId, para === 'manana' ? desplazarDias(hoy, 1) : hoy, {
    contextoId,
    momento,
  });
  return sinContenido();
});
