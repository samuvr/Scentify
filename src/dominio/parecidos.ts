/**
 * «Me recuerda a»: perfumes a los que se parece, guardados en la ficha.
 *
 * Ahora los propone el agente de IA en el alta por prompt (ver
 * `ficha-por-prompt.ts`), sin votos. Las fichas antiguas los trajeron de
 * Fragrantica con sus votos a favor y en contra, y se conservan: por eso los
 * votos son opcionales.
 *
 * No es una ayuda para marcar casillas: se enseña en la ficha del perfume y
 * entra en «¿Merece la pena?». Se guarda con fecha.
 *
 * Lo leido lo puede escribir cualquiera (el formulario, la respuesta pegada
 * de una IA), y la ficha es de todas las cuentas: un objeto mal formado romperia la
 * pagina a quien tenga el perfume. Por eso todo pasa por estos esquemas antes
 * de llegar a la base de datos.
 */
import { z } from 'zod';
import { MAXIMO_PARECIDOS, type Parecido } from './parecidos-puro';

export const esquemaParecido = z.object({
  nombre: z.string().min(1).max(200),
  marca: z.string().max(200).nullable(),
  positivos: z.number().int().min(0).optional(),
  negativos: z.number().int().min(0).optional(),
}) satisfies z.ZodType<Parecido>;

const esquemaParecidosLeidos = z.object({
  leidosEn: z.string().datetime(),
  perfumes: z.array(esquemaParecido).min(1).max(MAXIMO_PARECIDOS),
});

/** Lo que se guarda en `ficha.parecidos`. */
export type ParecidosLeidos = z.infer<typeof esquemaParecidosLeidos>;

/** Null ante cualquier cosa que no sea una lectura bien formada. */
export function parecidosValidos(crudo: unknown): ParecidosLeidos | null {
  const analisis = esquemaParecidosLeidos.safeParse(crudo);
  return analisis.success ? analisis.data : null;
}
