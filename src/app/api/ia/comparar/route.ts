/** Genera, sin guardarla, la ficha de un perfume del catalogo para compararlas. */
import { z } from 'zod';
import { compararConCatalogo } from '@/servicios/ia/ficha';
import { atender } from '../atender';

export const maxDuration = 300;

export function POST(peticion: Request) {
  return atender(peticion, z.object({ fichaId: z.string().uuid() }), (userId, { fichaId }) =>
    compararConCatalogo(userId, fichaId),
  );
}
