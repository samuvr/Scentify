/**
 * «¿Merece la pena?» (feature #18): la web (`/evaluar` y su accion
 * `accionEvaluarCompra`) y la app nativa (`/api/v1/evaluar`) pasan por aqui,
 * para que las dos den el mismo veredicto.
 *
 * Son dos partes, como en la web:
 *
 * - La llegada a la pantalla (`llegadaAEvaluar`): lo que ya se sabe del
 *   perfume (de un deseo de la wishlist o de una URL de Fragrantica), si ya lo
 *   tengo, la ficha del catalogo que encaja y si se puede valorar (algun
 *   contexto con frecuencia).
 * - El veredicto (`evaluarCompraDe`): lo marcado en el formulario (contextos,
 *   estaciones, momentos, piramide y «me recuerda a») cruzado con el reparto
 *   de la coleccion. No guarda nada.
 *
 * Devuelve datos planos (sin Map ni Date): se serializan a JSON tal cual.
 */
import { resumenEvaluacion, TITULO_VEREDICTO } from '@/dominio/resumen-evaluacion';
import 'server-only';
import { and, eq, sql } from 'drizzle-orm';
import type { z } from 'zod';
import { crearDb, schema } from '@/db';
import type { esquemaEvaluacion } from '@/dominio/esquemas';
import {
  evaluarCompra,
  parecidosEnLaColeccion,
  recuentoPorNivel,
  type EvaluacionCompra,
} from '@/dominio/evaluacion-compra';
import { fotoDeFicha } from '@/dominio/foto';
import { parecidosPorNotas } from '@/dominio/parecido-notas';
import type { NivelReparto } from '@/dominio/reparto';
import {
  candidatosParaRecomendar,
  fichaParaAlta,
  fichaPorUrl,
  listarContextos,
  miFrascoDeFicha,
  piramidesDeLaColeccion,
} from './consultas';
import { valorarFicha } from './valorar-ficha';
import { notasFondoDeDeseo } from './wishlist';

export type DatosEvaluacion = z.infer<typeof esquemaEvaluacion>;

export interface ResultadoEvaluacion {
  evaluacion: EvaluacionCompra;
  /** Nombre de cada contexto, para pintar las casillas. */
  nombres: Record<string, string>;
}

/**
 * ¿Merece la pena comprarlo? Cruza lo marcado con el reparto de la coleccion
 * y con lo que ya tengo que se le parece. Los contextos que no son de la
 * cuenta no se juzgan (no hay casillas suyas en el reparto).
 */
export async function evaluarCompraDe(
  userId: string,
  d: DatosEvaluacion,
): Promise<ResultadoEvaluacion> {
  const [contextos, coleccion, piramides] = await Promise.all([
    listarContextos(userId),
    candidatosParaRecomendar(userId),
    piramidesDeLaColeccion(userId),
  ]);
  const evaluacion = evaluarCompra({
    candidato: {
      nombre: d.nombre,
      marca: d.marca,
      contextos: d.contextoIds,
      momentos: d.momentos,
      estaciones: d.estaciones,
    },
    coleccion,
    contextos,
    parecidos: parecidosEnLaColeccion(
      parecidosPorNotas(d.notas, piramides),
      d.recuerdaA,
      coleccion,
    ),
  });
  return {
    evaluacion,
    nombres: Object.fromEntries(contextos.map((c) => [c.id, c.nombre])),
  };
}

/**
 * El veredicto para la app: el de la web, con el titulo y la frase que la web
 * pone arriba, y el recuento por nivel.
 */
export async function pantallaEvaluacion(
  userId: string,
  d: DatosEvaluacion,
): Promise<
  ResultadoEvaluacion & { recuento: Record<NivelReparto, number>; titulo: string; resumen: string }
> {
  const r = await evaluarCompraDe(userId, d);
  return {
    ...r,
    recuento: recuentoPorNivel(r.evaluacion.casillas),
    titulo: TITULO_VEREDICTO[r.evaluacion.veredicto],
    resumen: resumenEvaluacion(r.evaluacion),
  };
}

/* -------------------------------------------------------------- llegada */

export interface EntradaEvaluar {
  /** Un deseo de la wishlist: de el salen el nombre, la marca y la URL. */
  deseoId?: string;
  /** Una ficha del catalogo. */
  fichaId?: string;
  url?: string;
  nombre?: string;
  marca?: string;
}

/**
 * Lo que la pantalla sabe al abrirse. null si el deseo no existe o no es de
 * esta cuenta.
 */
export async function llegadaAEvaluar(userId: string, entrada: EntradaEvaluar) {
  const db = crearDb();
  let deseo: {
    id: string;
    nombre: string;
    marca: string;
    prioridad: string;
    fragranticaUrl: string | null;
    fichaId: string | null;
    contextoIds: string[] | null;
    notasFondo: string[];
  } | null = null;
  if (entrada.deseoId) {
    const [fila] = await db
      .select({
        id: schema.wishlist.id,
        fichaId: schema.wishlist.fichaId,
        contextoIds: schema.wishlist.contextoIds,
        nombre: sql<string>`coalesce(${schema.ficha.nombre}, ${schema.wishlist.nombre})`,
        marca: sql<string>`coalesce(${schema.ficha.marca}, ${schema.wishlist.marca})`,
        prioridad: schema.wishlist.prioridad,
        fragranticaUrl: sql<
          string | null
        >`coalesce(${schema.ficha.fragranticaUrl}, ${schema.wishlist.fragranticaUrl})`,
      })
      .from(schema.wishlist)
      .leftJoin(schema.ficha, eq(schema.ficha.id, schema.wishlist.fichaId))
      .where(and(eq(schema.wishlist.userId, userId), eq(schema.wishlist.id, entrada.deseoId)))
      .limit(1);
    if (!fila) return null;
    deseo = { ...fila, notasFondo: await notasFondoDeDeseo(fila.id) };
  }

  // Lo que dice el deseo manda; lo suelto de la consulta, si no hay deseo.
  const nombre = deseo?.nombre ?? entrada.nombre ?? '';
  const marca = deseo?.marca ?? entrada.marca ?? '';
  const url = deseo ? (deseo.fragranticaUrl ?? '') : (entrada.url ?? '');

  const [contextos, fichaId] = await Promise.all([
    listarContextos(userId),
    deseo?.fichaId ?? entrada.fichaId ?? (url ? fichaPorUrl(url) : null),
  ]);
  const [miFrascoId, ficha, valoracion] = fichaId
    ? await Promise.all([
        miFrascoDeFicha(userId, fichaId),
        fichaParaAlta(fichaId),
        valorarFicha(userId, { fichaId, contextoIds: deseo?.contextoIds }),
      ])
    : [null, null, null];

  return {
    iniciales: {
      nombre: nombre || (ficha?.nombre ?? ''),
      marca: marca || (ficha?.marca ?? ''),
      fragranticaUrl: url,
    },
    deseo,
    /** El frasco que ya tengo de este perfume, si lo hay. */
    miFrascoId,
    /** La ficha del catalogo que encaja, para rellenar el formulario; no si ya lo tengo. */
    ficha:
      ficha && !miFrascoId
        ? {
            ...ficha,
            fotoEn: ficha.fotoEn ? ficha.fotoEn.toISOString() : null,
            fotoUrl: fotoDeFicha(ficha, 'grande'),
          }
        : null,
    /**
     * Los contextos con los que se ha valorado solo (los del deseo o los de
     * mis perfumes parecidos): se proponen marcados, para no empezar de cero.
     */
    contextoIds: valoracion?.supuesto.contextoIds ?? [],
    /** Ningun contexto tiene frecuencia: no se puede valorar nada. */
    sinFrecuencia: contextos.every((c) => c.usosSemana === null),
  };
}
