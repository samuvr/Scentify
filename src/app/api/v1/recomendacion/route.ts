/**
 * GET ?momento=DIA|NOCHE&contextoId&estaciones=OTONO,INVIERNO&manana=1
 *   → la pantalla Sugerir. Sin parametros, lo que toca ahora: el momento por
 *   la hora y el contexto habitual. `sinRecomendacion` dice por que no sale
 *   nada, si no sale nada. Ver `servicios/pantallas.ts`.
 */
import { z } from 'zod';
import { ESTACIONES } from '@/dominio/esquemas';
import { consulta, conSesion, json, validar } from '@/servicios/api-v1';
import { fotosDePerfumes } from '@/servicios/consultas';
import { datosDeRecomendacion } from '@/servicios/pantallas';

export const dynamic = 'force-dynamic';

const esquema = z.object({
  momento: z.enum(['DIA', 'NOCHE']).optional(),
  contextoId: z.string().uuid().optional(),
  estaciones: z
    .string()
    .transform((v) => v.split(','))
    .pipe(z.array(z.enum(ESTACIONES)))
    .optional(),
  manana: z.enum(['0', '1']).optional(),
});

export const GET = conSesion(async ({ peticion, userId, zona }) => {
  const p = validar(esquema, consulta(peticion));
  const datos = await datosDeRecomendacion(userId, zona, {
    momento: p.momento,
    contextoId: p.contextoId,
    estaciones: p.estaciones,
    paraManana: p.manana === '1',
  });
  // La app enseña la foto de cada recomendacion (la propia pide el token).
  const fotos = await fotosDePerfumes(userId, datos.recomendaciones.map((r) => r.perfume.id));
  return json({
    ...datos,
    recomendaciones: datos.recomendaciones.map((r) => ({
      ...r,
      perfume: { ...r.perfume, fotoUrl: fotos.get(r.perfume.id) ?? null },
    })),
  });
});
