/**
 * Cuando uso cada cuenta la app por ultima vez, para saber quien sigue activo
 * en el panel de administracion. Solo la fecha: ni que hizo ni desde donde.
 */
import 'server-only';
import { eq } from 'drizzle-orm';
import { crearDb, schema } from '@/db';

/** Una escritura por hora como mucho, no una por peticion. */
export const CADA_MS = 60 * 60_000;

export async function apuntarActividad(
  userId: string,
  ultima: Date | null,
  ahora = new Date(),
): Promise<void> {
  if (ultima && ahora.getTime() - ultima.getTime() < CADA_MS) return;
  try {
    await crearDb()
      .update(schema.usuario)
      .set({ ultimaActividadEn: ahora })
      .where(eq(schema.usuario.id, userId));
  } catch (error) {
    // Es solo estadistica: que falle no puede dejar a nadie sin entrar.
    console.error('[actividad]', error);
  }
}
