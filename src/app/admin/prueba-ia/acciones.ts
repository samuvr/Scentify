'use server';

import { revalidatePath } from 'next/cache';
import { esquemaMarcaIa } from '@/dominio/esquemas';
import { exigirAdmin } from '@/servicios/admin';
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
