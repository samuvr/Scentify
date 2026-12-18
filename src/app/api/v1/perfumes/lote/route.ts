/**
 * «Varios a la vez» (ver `servicios/lote.ts`).
 *
 * POST [ { destino: 'COLECCION', perfume } | { destino: 'WISHLIST', deseo } ]
 *   → 200 { resultados: [{ ok, destino, id } | { ok: false, error, duplicado? }] }
 *   Un resultado por elemento, en el mismo orden.
 */
import { z } from 'zod';
import { MAXIMO_LOTE } from '@/dominio/ficha-por-prompt';
import { conSesion, cuerpo, json } from '@/servicios/api-v1';
import { guardarLote } from '@/servicios/lote';

export const dynamic = 'force-dynamic';

const esquema = z
  .array(z.unknown())
  .min(1, 'El lote está vacío.')
  .max(MAXIMO_LOTE, `Como mucho ${MAXIMO_LOTE} perfumes por tanda.`);

export const POST = conSesion(async ({ peticion, userId }) => {
  return json({ resultados: await guardarLote(userId, await cuerpo(peticion, esquema)) });
});
