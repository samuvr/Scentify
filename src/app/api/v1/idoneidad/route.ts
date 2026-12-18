/**
 * GET ?perfumeId&fecha&momento&contextoId[&estacionesForzadas=OTONO,INVIERNO]
 *   → la idoneidad y la estacion efectiva antes de registrar, mientras se
 *   rellena el uso. Si falla (sin conexion), el uso se puede guardar igual.
 */
import { z } from 'zod';
import { ESTACIONES } from '@/dominio/esquemas';
import { consulta, conSesion, ErrorApi, json, validar } from '@/servicios/api-v1';
import { ErrorValidacion } from '@/servicios/perfumes';
import { previsualizarIdoneidad } from '@/servicios/usos';

export const dynamic = 'force-dynamic';

const esquema = z.object({
  perfumeId: z.string().uuid(),
  fecha: z.string().regex(/^\d{4}-\d{2}-\d{2}$/, 'La fecha va en AAAA-MM-DD.'),
  momento: z.enum(['DIA', 'NOCHE']),
  contextoId: z.string().uuid(),
  estacionesForzadas: z
    .string()
    .transform((v) => v.split(','))
    .pipe(z.array(z.enum(ESTACIONES)))
    .optional(),
});

export const GET = conSesion(async ({ peticion, userId }) => {
  try {
    return json(await previsualizarIdoneidad(userId, validar(esquema, consulta(peticion))));
  } catch (error) {
    // El perfume o el contexto no son de la cuenta.
    if (error instanceof ErrorValidacion) throw new ErrorApi(404, 'NO_ENCONTRADO', error.message);
    throw error;
  }
});
