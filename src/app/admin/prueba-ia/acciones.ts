'use server';

import { revalidatePath } from 'next/cache';
import { esquemaMarcaIa, esquemaUsarIa } from '@/dominio/esquemas';
import { exigirAdmin } from '@/servicios/admin';
import { usarComparacion } from '@/servicios/ia/ficha';
import { marcarLlamada } from '@/servicios/ia/registro';

/** Marca si una foto o una ficha ha acertado. */
export async function accionMarcarIa(entrada: unknown): Promise<boolean> {
  await exigirAdmin();
  const analisis = esquemaMarcaIa.safeParse(entrada);
  if (!analisis.success) return false;
  const { id, ...marcas } = analisis.data;
  const hecho = await marcarLlamada(id, marcas);
  revalidatePath('/admin/prueba-ia');
  return hecho;
}

/** Pasa a la ficha del catalogo lo elegido de una comparacion. Lo ve todo el que la tenga. */
export async function accionUsarIa(
  entrada: unknown,
): Promise<{ ok: true } | { ok: false; error: string }> {
  await exigirAdmin();
  const analisis = esquemaUsarIa.safeParse(entrada);
  if (!analisis.success) return { ok: false, error: 'Elige qué quieres cambiar.' };
  const { fichaId, llamadaId, campos } = analisis.data;
  const resultado = await usarComparacion(fichaId, llamadaId, campos);
  if (resultado.ok) revalidatePath('/', 'layout');
  return resultado;
}
