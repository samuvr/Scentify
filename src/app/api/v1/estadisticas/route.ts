/**
 * GET ?periodo=30d|90d|anio-en-curso|365d|personalizado&desde&hasta&momento&contexto
 *   → { rango, estadisticas, propuestas }  los mismos calculos que la web.
 */
import { z } from 'zod';
import { rangoDePeriodo } from '@/dominio/estadisticas';
import { consulta, conSesion, json, validar } from '@/servicios/api-v1';
import { calcularEstadisticas } from '@/servicios/estadisticas';
import { propuestasDeLaColeccion } from '@/servicios/recategorizacion';
import { hoyIso } from '@/servicios/usos';

export const dynamic = 'force-dynamic';

const fecha = z.string().regex(/^\d{4}-\d{2}-\d{2}$/, 'La fecha va en AAAA-MM-DD.');

const esquema = z.object({
  periodo: z.enum(['30d', '90d', 'anio-en-curso', '365d', 'personalizado']).default('30d'),
  desde: fecha.optional(),
  hasta: fecha.optional(),
  momento: z.enum(['DIA', 'NOCHE']).optional(),
  contexto: z.string().uuid().optional(),
});

export const GET = conSesion(async ({ peticion, userId, zona }) => {
  const p = validar(esquema, consulta(peticion));
  const hoy = hoyIso(zona);
  const rango = rangoDePeriodo(p.periodo, hoy, { desde: p.desde, hasta: p.hasta });
  const [estadisticas, propuestas] = await Promise.all([
    calcularEstadisticas(userId, rango, { momento: p.momento, contextoId: p.contexto }),
    propuestasDeLaColeccion(userId, hoy),
  ]);
  // El heatmap es un Map (la web lo usa asi): en JSON va como objeto
  // { 'AAAA-MM-DD': registros }.
  return json({
    rango,
    estadisticas: { ...estadisticas, heatmap: Object.fromEntries(estadisticas.heatmap) },
    propuestas,
  });
});
