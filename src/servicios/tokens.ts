/**
 * Sesiones de la app nativa: un token por dispositivo.
 *
 * El token es aleatorio (32 bytes) y viaja en `Authorization: Bearer`; en la
 * base solo queda su SHA-256, asi que una copia de la base no abre ninguna
 * sesion. Caduca a los 180 dias sin usarse: cada dia que se usa, se renueva.
 */
import 'server-only';
import { createHash, randomBytes } from 'node:crypto';
import { and, eq, gt, lt } from 'drizzle-orm';
import { crearDb, enUnaTransaccion, schema } from '@/db';
import { apuntarActividad } from './actividad';

const PREFIJO = 'sct_';
const DURACION_MS = 180 * 86_400_000;
const RENOVAR_MS = 86_400_000;

const resumen = (token: string) => createHash('sha256').update(token).digest('hex');

/** Abre una sesion para la app. El token solo se ve esta vez. */
export async function crearToken(
  userId: string,
  dispositivo?: string | null,
): Promise<{ token: string; caducaEn: Date }> {
  const token = PREFIJO + randomBytes(32).toString('base64url');
  const caducaEn = new Date(Date.now() + DURACION_MS);
  await crearDb()
    .insert(schema.tokenApi)
    .values({
      userId,
      hash: resumen(token),
      dispositivo: dispositivo?.trim().slice(0, 120) || null,
      caducaEn,
    });
  return { token, caducaEn };
}

export interface SesionApi {
  userId: string;
  tokenId: string;
}

/** De quien es el token, o null si no existe o ha caducado. */
export async function sesionDeToken(token: string): Promise<SesionApi | null> {
  if (!token.startsWith(PREFIJO) || token.length > 100) return null;
  const db = crearDb();
  const ahora = new Date();
  const [fila] = await db
    .select({
      id: schema.tokenApi.id,
      userId: schema.tokenApi.userId,
      usadoEn: schema.tokenApi.usadoEn,
      ultimaActividadEn: schema.usuario.ultimaActividadEn,
    })
    .from(schema.tokenApi)
    .innerJoin(schema.usuario, eq(schema.usuario.id, schema.tokenApi.userId))
    .where(and(eq(schema.tokenApi.hash, resumen(token)), gt(schema.tokenApi.caducaEn, ahora)))
    .limit(1);
  if (!fila) return null;

  // Una escritura al dia como mucho, no una por peticion.
  if (ahora.getTime() - fila.usadoEn.getTime() > RENOVAR_MS) {
    await db
      .update(schema.tokenApi)
      .set({ usadoEn: ahora, caducaEn: new Date(ahora.getTime() + DURACION_MS) })
      .where(eq(schema.tokenApi.id, fila.id));
  }
  await apuntarActividad(fila.userId, fila.ultimaActividadEn, ahora);
  return { userId: fila.userId, tokenId: fila.id };
}

/** Cierra la sesion de un dispositivo. */
export async function revocarToken(tokenId: string): Promise<void> {
  await crearDb().delete(schema.tokenApi).where(eq(schema.tokenApi.id, tokenId));
}

/**
 * Cierra la sesion de una cuenta en todas partes: la app, los navegadores (su
 * cookie no tiene tabla: se corta por la hora) y sus avisos.
 */
export async function cerrarTodasLasSesiones(userId: string): Promise<void> {
  await enUnaTransaccion((tx) => [
    tx.update(schema.usuario).set({ sesionesDesde: new Date() }).where(eq(schema.usuario.id, userId)),
    // Los avisos de la app cuelgan de estos y caen en cascada.
    tx.delete(schema.tokenApi).where(eq(schema.tokenApi.userId, userId)),
    tx.delete(schema.pushSuscripcion).where(eq(schema.pushSuscripcion.userId, userId)),
  ]);
}

/** Limpieza para el cron: los caducados no sirven para nada. */
export async function borrarTokensCaducados(): Promise<void> {
  await crearDb().delete(schema.tokenApi).where(lt(schema.tokenApi.caducaEn, new Date()));
}
