/**
 * «Varios a la vez»: guardar una tanda de perfumes revisada, y saber cuales
 * ya estan en la coleccion. Lo usan la accion de la web y la API de la app.
 */
import 'server-only';
import { z } from 'zod';
import { esquemaDelLote, esquemaPerfume } from '@/dominio/esquemas';
import { MAXIMO_LOTE } from '@/dominio/ficha-por-prompt';
import type { EstadoPerfume } from '@/dominio/tipos';
import { loQueTengoDeFicha } from './consultas';
import {
  crearPerfume,
  ErrorDuplicado,
  ErrorValidacion,
  fichaPorClave,
  type DatosPerfume,
} from './perfumes';
import { crearDeseo, ErrorDeseoRepetido } from './wishlist';

export const esquemaConsultaLote = z
  .array(
    z.object({
      nombre: z.string().min(1).max(200),
      marca: z.string().min(1).max(200),
      concentracion: esquemaPerfume.shape.concentracion,
    }),
  )
  .max(MAXIMO_LOTE);

/** Lo que ya tengo de cada perfume: el frasco o el decant, o null. */
export async function loQueYaTengo(
  userId: string,
  perfumes: z.infer<typeof esquemaConsultaLote>,
): Promise<({ id: string; estado: EstadoPerfume } | null)[]> {
  return Promise.all(
    perfumes.map(async (p) => {
      const fichaId = await fichaPorClave(p);
      return fichaId ? loQueTengoDeFicha(userId, fichaId) : null;
    }),
  );
}

export type ResultadoDelLote =
  | { ok: true; destino: 'COLECCION' | 'WISHLIST'; id: string }
  | { ok: false; error: string; duplicado?: string };

/**
 * Cada perfume va por su cuenta, con la misma validacion que el alta de uno:
 * si uno falla (o ya estaba en la coleccion) los demas se guardan igual, y se
 * dice cual. Una lista de mas de `MAXIMO_LOTE` no se toca.
 */
export async function guardarLote(userId: string, entrada: unknown): Promise<ResultadoDelLote[]> {
  const lista = z.array(z.unknown()).max(MAXIMO_LOTE).safeParse(entrada);
  if (!lista.success) return [{ ok: false, error: 'Demasiados perfumes de una vez.' }];

  const resultados: ResultadoDelLote[] = [];
  for (const cruda of lista.data) {
    const item = esquemaDelLote.safeParse(cruda);
    if (!item.success) {
      resultados.push({ ok: false, error: 'Datos no válidos.' });
      continue;
    }
    if (item.data.destino === 'WISHLIST') {
      try {
        const id = await crearDeseo(userId, { ...item.data.deseo, prioridad: 'EN_EL_RADAR' });
        resultados.push({ ok: true, destino: 'WISHLIST', id });
      } catch (error) {
        if (!(error instanceof ErrorDeseoRepetido || error instanceof ErrorValidacion)) throw error;
        resultados.push({ ok: false, error: error.message });
      }
      continue;
    }
    const perfume = esquemaPerfume.omit({ deseoId: true, foto: true }).safeParse(item.data.perfume);
    if (!perfume.success) {
      resultados.push({ ok: false, error: perfume.error.issues[0]?.message ?? 'Datos no válidos.' });
      continue;
    }
    try {
      const id = await crearPerfume(userId, perfume.data as DatosPerfume);
      resultados.push({ ok: true, destino: 'COLECCION', id });
    } catch (error) {
      if (error instanceof ErrorDuplicado) {
        resultados.push({ ok: false, error: error.message, duplicado: error.perfumeId });
      } else if (error instanceof ErrorValidacion) {
        resultados.push({ ok: false, error: error.message });
      } else {
        throw error;
      }
    }
  }
  return resultados;
}
