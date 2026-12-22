/** Candidatos del catalogo para un perfume leido o escrito (ver `parecido-catalogo.ts`). */
import 'server-only';
import { and, eq, inArray, notInArray } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import {
  buscarParecidos,
  completarNombre,
  conVersionPorColor,
  MAXIMO_VERSIONES,
  type PerfumeBuscado,
} from '@/dominio/parecido-catalogo';

/**
 * Hasta nueve, los tres primeros los mas probables. De una foto llegan ademas
 * las pistas: el texto de la etiqueta y la version que sugiere el color.
 */
export async function candidatosDelCatalogo(
  userId: string,
  buscado: PerfumeBuscado,
  pistas: { texto?: string | null; versionPorColor?: string | null } = {},
) {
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
      fragranticaUrl: f.fragranticaUrl,
    })
    .from(f);
  const nombre = completarNombre(buscado, pistas.texto ?? null, fichas);
  const [porColor] = pistas.versionPorColor
    ? buscarParecidos({ ...buscado, nombre: pistas.versionPorColor }, fichas, 1)
    : [];
  const candidatos = conVersionPorColor(
    buscarParecidos({ ...buscado, nombre }, fichas, MAXIMO_VERSIONES),
    // Solo si esa version esta de verdad en el catalogo, no una parecida.
    porColor?.igual ? porColor : undefined,
  );
  if (candidatos.length === 0) return { nombre, candidatos: [] };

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
  return {
    /** Con la version que decia la etiqueta, si faltaba. */
    nombre,
    candidatos: candidatos.map((c) => ({
      ...c,
      miPerfumeId: mios.find((m) => m.fichaId === c.id)?.id ?? null,
    })),
  };
}

export type CandidatoDelCatalogo = Awaited<
  ReturnType<typeof candidatosDelCatalogo>
>['candidatos'][number];

/** Para el registro: «Sauvage · Dior · EDT». */
export const etiquetaDeCandidato = (c: { nombre: string; marca: string; concentracion: string | null }) =>
  [c.nombre, c.marca, c.concentracion].filter(Boolean).join(' · ');
