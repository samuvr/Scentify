/**
 * «¿Merece la pena?» (feature #18). Ver `servicios/pantalla-evaluar.ts`.
 *
 * GET ?deseoId | ?fichaId | ?url&nombre&marca
 *   → { iniciales, deseo, miFrascoId, ficha, contextoIds, sinFrecuencia }
 *   Lo que la pantalla sabe al abrirse, como `/evaluar` en la web. Con
 *   `deseoId`, el nombre, la marca y la URL salen del deseo (404 si no es de
 *   esta cuenta).
 *
 * POST { nombre, marca, contextoIds, estaciones, momentos, notas, recuerdaA }
 *   → { evaluacion, nombres, recuento }
 *   El veredicto de lo marcado en el formulario. No guarda nada: es una
 *   lectura, pero la piramide no cabe bien en la URL.
 */
import { z } from 'zod';
import { esquemaEvaluacion } from '@/dominio/esquemas';
import { consulta, conSesion, cuerpo, json, noEncontrado, validar } from '@/servicios/api-v1';
import { llegadaAEvaluar, pantallaEvaluacion } from '@/servicios/pantalla-evaluar';

export const dynamic = 'force-dynamic';

// Un parametro vacio (`?url=`) es como no mandarlo, igual que en la web.
const opcional = <T extends z.ZodTypeAny>(e: T) =>
  z.preprocess((v) => (v === '' ? undefined : v), e.optional());

const esquema = z.object({
  deseoId: opcional(z.string().uuid('Identificador no válido.')),
  fichaId: opcional(z.string().uuid('Identificador no válido.')),
  url: opcional(z.string().url('La URL no es válida.').max(500)),
  nombre: opcional(z.string().max(200)),
  marca: opcional(z.string().max(200)),
});

export const GET = conSesion(async ({ peticion, userId }) => {
  const entrada = validar(esquema, consulta(peticion));
  const llegada = await llegadaAEvaluar(userId, entrada);
  if (!llegada) noEncontrado('Ese deseo no existe.');
  return json(llegada);
});

export const POST = conSesion(async ({ peticion, userId }) => {
  const datos = await cuerpo(peticion, esquemaEvaluacion);
  return json(await pantallaEvaluacion(userId, datos));
});
