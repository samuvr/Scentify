/** Candidatos del catalogo para un perfume leido o escrito (ver `parecido-catalogo.ts`). */
import 'server-only';
import { and, eq, inArray, notInArray } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import { buscarParecidos, type PerfumeBuscado } from '@/dominio/parecido-catalogo';

export async function candidatosDelCatalogo(userId: string, buscado: PerfumeBuscado) {
  const db = crearDb();
  const f = schema.ficha;
  const fichas = await db
    .select({
      id: f.id,
      nombre: f.nombre,
      marca: f.marca,
      concentracion: f.concentracion,
      anioLanzamiento: f.anioLanzamiento,
      fotoEn: f.fotoEn,
    })
    .from(f);
  const candidatos = buscarParecidos(buscado, fichas);
  if (candidatos.length === 0) return [];

  const p = schema.perfume;
  const mios = await db
    .select({ id: p.id, fichaId: p.fichaId })
    .from(p)
    .where(
      and(
        eq(p.userId, userId),
        inArray(p.fichaId, candidatos.map((c) => c.id)),
        notInArray(p.estado, ['DECANT', 'DECANT_GASTADO']),
      ),
    );
  return candidatos.map((c) => ({
    ...c,
    miPerfumeId: mios.find((m) => m.fichaId === c.id)?.id ?? null,
  }));
}

export type CandidatoDelCatalogo = Awaited<ReturnType<typeof candidatosDelCatalogo>>[number];

/** Para el registro: «Sauvage · Dior · EDT». */
export const etiquetaDeCandidato = (c: { nombre: string; marca: string; concentracion: string | null }) =>
  [c.nombre, c.marca, c.concentracion].filter(Boolean).join(' · ');
