/**
 * GET ?desde&hasta&dia=id,id&noche=id,id&minimo&tope&lat&lon&lugar
 *   → el plan del modo viaje, el mismo que la web (`servicios/pantalla-viaje.ts`):
 *   las fechas, la estacion de cada dia (de dia y de noche) en el destino y
 *   los frascos que llevarse.
 *
 * Sin `lat`/`lon`, el destino es casa: la ubicacion fija de los ajustes o la
 * de `X-Ubicacion`. Las coordenadas se redondean a dos decimales (~1 km).
 * Un contexto que no es de la cuenta es un 404; uno que existe pero no en ese
 * momento (la oficina de noche) se ignora, como en la web.
 */
import { z } from 'zod';
import { esFechaIso } from '@/dominio/navegacion';
import { consulta, conSesion, json, noEncontrado, validar } from '@/servicios/api-v1';
import { planDeViaje } from '@/servicios/pantalla-viaje';

export const dynamic = 'force-dynamic';

/** Un parametro vacio (`minimo=`) es como no mandarlo, igual que en la web; nunca un 0. */
const opcional = <T extends z.ZodTypeAny>(esquema: T) =>
  z.preprocess((v) => (typeof v === 'string' && v.trim() === '' ? undefined : v), esquema.optional());

const fecha = z.string().refine(esFechaIso, 'La fecha va en AAAA-MM-DD.');

// 30 identificadores de 36 caracteres con sus comas caben en 1200.
const ids = z
  .string()
  .max(1200, 'Demasiados contextos.')
  .transform((v) => v.split(',').filter(Boolean))
  .pipe(z.array(z.string().uuid('Identificador de contexto no válido.')).max(30, 'Demasiados contextos.'));

const frascos = z.coerce
  .number({ invalid_type_error: 'Tiene que ser un número.' })
  .int('Tiene que ser un número entero.')
  .min(1, 'Como poco, un frasco.')
  .max(100, 'Demasiados frascos.');

const esquema = z
  .object({
    desde: opcional(fecha),
    hasta: opcional(fecha),
    dia: opcional(ids),
    noche: opcional(ids),
    minimo: opcional(frascos),
    tope: opcional(frascos),
    lat: opcional(z.coerce.number().min(-90, 'Latitud no válida.').max(90, 'Latitud no válida.')),
    lon: opcional(z.coerce.number().min(-180, 'Longitud no válida.').max(180, 'Longitud no válida.')),
    lugar: z.string().trim().max(120, 'El nombre del destino es demasiado largo.').optional(),
  })
  .refine((p) => (p.lat === undefined) === (p.lon === undefined), {
    message: 'Faltan las coordenadas: van juntas, lat y lon.',
    path: ['lat'],
  });

export const GET = conSesion(async ({ peticion, userId, zona }) => {
  const p = validar(esquema, consulta(peticion));
  const plan = await planDeViaje(
    userId,
    zona,
    {
      desde: p.desde,
      hasta: p.hasta,
      dia: p.dia,
      noche: p.noche,
      minimo: p.minimo,
      tope: p.tope,
      destino:
        p.lat !== undefined && p.lon !== undefined
          ? { lat: p.lat, lon: p.lon, etiqueta: p.lugar || 'Destino' }
          : null,
    },
    { siHayDesconocidos: () => noEncontrado('Ese contexto no existe.') },
  );
  return json(plan);
});
