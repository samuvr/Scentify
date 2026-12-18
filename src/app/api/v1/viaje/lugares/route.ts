/**
 * GET ?q=Sevilla → { lugares: [{ lat, lon, etiqueta }] }  los destinos que se
 * llaman asi, para elegir uno en el modo viaje (lo mismo que la web).
 *
 * `lugares` es una lista vacia si no existe ninguno y null si no se ha podido
 * buscar (sin red, fallo del geocodificador): la app dice cosas distintas.
 * Las coordenadas salen ya redondeadas a dos decimales (~1 km).
 */
import { z } from 'zod';
import { redondearCoordenada } from '@/dominio/ubicacion';
import { consulta, conSesion, json, validar } from '@/servicios/api-v1';
import { buscarLugares } from '@/servicios/clima';

export const dynamic = 'force-dynamic';

const esquema = z.object({
  q: z
    .string({ required_error: 'Escribe el destino.' })
    .trim()
    .min(2, 'Escribe al menos dos letras.')
    .max(100, 'El nombre es demasiado largo.'),
});

export const GET = conSesion(async ({ peticion }) => {
  const { q } = validar(esquema, consulta(peticion));
  const lugares = await buscarLugares(q);
  return json({
    lugares:
      lugares?.map((l) => ({
        lat: redondearCoordenada(l.lat),
        lon: redondearCoordenada(l.lon),
        etiqueta: l.etiqueta,
      })) ?? null,
  });
});
