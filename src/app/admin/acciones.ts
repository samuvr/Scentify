'use server';

/**
 * Acciones del portal de administracion. Cada una comprueba el permiso por su
 * cuenta: una accion de servidor se puede llamar sin pasar por la pagina.
 */
import { revalidatePath } from 'next/cache';
import { redirect } from 'next/navigation';
import { z } from 'zod';
import { esUuid } from '@/dominio/navegacion';
import { esquemaFoto, esquemaPerfume } from '@/dominio/esquemas';
import {
  borrarFicha,
  exigirAdmin,
  marcarRevisada,
  ponerFotoDeFicha,
} from '@/servicios/admin';
import { guardarUmbrales } from '@/servicios/ajustes';
import { validarUmbrales } from '@/dominio/estacion';
import { editarFicha } from '@/servicios/perfumes';

type Resultado = { ok: true } | { ok: false; error: string };

/** Pone (data URL) o quita (null) la foto de una ficha. */
export async function accionFotoDeFicha(
  fichaId: string,
  foto: string | null,
): Promise<Resultado> {
  await exigirAdmin();
  if (!esUuid(fichaId)) return { ok: false, error: 'Esa ficha no existe.' };
  const analisis = esquemaFoto.nullable().safeParse(foto);
  if (!analisis.success) {
    return { ok: false, error: analisis.error.issues[0]?.message ?? 'La foto no es válida.' };
  }
  try {
    if (!(await ponerFotoDeFicha(fichaId, analisis.data))) {
      return { ok: false, error: 'Esa ficha no existe.' };
    }
  } catch {
    return { ok: false, error: 'La foto no es válida.' };
  }
  revalidatePath('/admin');
  revalidatePath('/admin/fichas');
  revalidatePath(`/admin/fichas/${fichaId}`);
  // La foto se ve en las colecciones de quien tenga el perfume.
  revalidatePath('/coleccion', 'layout');
  return { ok: true };
}

const esquemaFicha = esquemaPerfume.pick({
  nombre: true,
  marca: true,
  concentracion: true,
  anioLanzamiento: true,
  notas: true,
  familiaIds: true,
});

/** Corrige lo comun de una ficha. Lo ve todo el que tenga el perfume. */
export async function accionEditarFicha(fichaId: string, entrada: unknown): Promise<Resultado> {
  await exigirAdmin();
  if (!esUuid(fichaId)) return { ok: false, error: 'Esa ficha no existe.' };
  const analisis = esquemaFicha.safeParse(entrada);
  if (!analisis.success) {
    const campo = analisis.error.issues[0]?.path[0];
    return {
      ok: false,
      error:
        campo === 'anioLanzamiento'
          ? 'El año va entre 1700 y 2200.'
          : campo === 'notas'
            ? 'Hay alguna nota demasiado larga, o demasiadas.'
            : 'Escribe el nombre y la marca.',
    };
  }
  const resultado = await editarFicha(fichaId, analisis.data);
  if (resultado === 'no-existe') return { ok: false, error: 'Esa ficha no existe.' };
  if (resultado === 'ya-existe') {
    return { ok: false, error: 'Ya hay otra ficha con ese nombre, marca y concentración.' };
  }
  revalidatePath('/', 'layout');
  return { ok: true };
}

const esquemaRevisada = z.object({
  fichaId: z.string().uuid(),
  revisada: z.enum(['1', '0']),
  /** A donde volver: la siguiente de la lista o la propia ficha. */
  siguiente: z.string().uuid().optional().or(z.literal('')),
  lista: z.enum(['nuevas', 'sin-foto']).optional(),
});

export async function accionMarcarRevisada(formData: FormData): Promise<void> {
  await exigirAdmin();
  const analisis = esquemaRevisada.safeParse(Object.fromEntries(formData));
  if (!analisis.success) redirect('/admin/fichas');
  const { fichaId, revisada, siguiente, lista = 'nuevas' } = analisis.data;
  await marcarRevisada(fichaId, revisada === '1');
  revalidatePath('/admin');
  revalidatePath('/admin/fichas');
  revalidatePath(`/admin/fichas/${fichaId}`);
  redirect(`/admin/fichas/${siguiente || fichaId}?lista=${lista}`);
}

export async function accionBorrarFicha(formData: FormData): Promise<void> {
  await exigirAdmin();
  const fichaId = String(formData.get('fichaId') ?? '');
  if (!esUuid(fichaId)) redirect('/admin/fichas');
  // Con frascos hay que marcar la casilla; el numero es el que se enseño al lado.
  const frascos = Number(formData.get('frascos') ?? 0);
  if (frascos > 0 && formData.get('confirmo') !== 'si') {
    redirect(`/admin/fichas/${fichaId}?error=sin-confirmar`);
  }
  const resultado = await borrarFicha(fichaId, frascos);
  if (resultado === 'sin-confirmar') redirect(`/admin/fichas/${fichaId}?error=sin-confirmar`);
  // Desaparece tambien de las colecciones de quien lo tuviera.
  revalidatePath('/', 'layout');
  redirect('/admin/fichas?borrada=1');
}

/** Guarda los umbrales de temperatura, que valen para todas las cuentas. */
export async function accionGuardarUmbrales(datos: FormData): Promise<void> {
  await exigirAdmin();
  const umbrales = validarUmbrales(Object.fromEntries(datos.entries()));
  if (!umbrales.ok) redirect(`/admin/umbrales?error=${umbrales.error}`);
  await guardarUmbrales(umbrales.umbrales);
  revalidatePath('/', 'layout');
  redirect('/admin/umbrales?guardado=1');
}
