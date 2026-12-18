/**
 * Freno para quien prueba contraseñas o codigos de invitacion a ciegas.
 *
 * Cada fallo deja una fila en `intento_fallido` con una clave que dice de que
 * y de quien (`login:correo:ana@…`, `login:ip:1.2.3.4`…). Antes de comprobar
 * nada se cuentan los de la ventana: si alguna clave pasa de su maximo, se
 * contesta «espera» sin llegar a mirar la contraseña (que ademas es lo caro,
 * scrypt). Al entrar bien se olvidan los fallos del correo, para que una
 * errata de ayer no cuente hoy.
 *
 * Por correo frena el ataque a una cuenta; por IP, el que prueba muchas
 * cuentas a la vez. El de IP es mas alto porque detras de una IP puede haber
 * una casa entera, o una red movil.
 */
import 'server-only';
import { and, count, eq, gt, inArray, lt, min } from 'drizzle-orm';
import { crearDb, schema } from '@/db';

export interface Limite {
  maximo: number;
  ventanaMs: number;
}

const MINUTO = 60_000;

export const LIMITES = {
  loginCorreo: { maximo: 10, ventanaMs: 15 * MINUTO },
  loginIp: { maximo: 30, ventanaMs: 15 * MINUTO },
  registroIp: { maximo: 10, ventanaMs: 60 * MINUTO },
  cuenta: { maximo: 5, ventanaMs: 15 * MINUTO },
} satisfies Record<string, Limite>;

/** Los fallos se guardan como mucho esto; el cron borra lo anterior. */
export const CONSERVAR_MS = 24 * 60 * MINUTO;

export const MENSAJE_ESPERA = 'Demasiados intentos. Espera unos minutos.';

export type ClaveLimitada = [clave: string, limite: Limite];

export const claves = {
  loginCorreo: (email: string): ClaveLimitada => [
    `login:correo:${email.trim().toLowerCase()}`,
    LIMITES.loginCorreo,
  ],
  /** Sin IP conocida no hay clave: ver `ipDe`. */
  loginIp: (ip: string | null): ClaveLimitada[] =>
    ip ? [[`login:ip:${ip}`, LIMITES.loginIp]] : [],
  registroIp: (ip: string | null): ClaveLimitada[] =>
    ip ? [[`registro:ip:${ip}`, LIMITES.registroIp]] : [],
  cuenta: (userId: string): ClaveLimitada => [`cuenta:${userId}`, LIMITES.cuenta],
};

/**
 * La IP de quien llama. En Vercel `x-real-ip` y el primero de
 * `x-forwarded-for` los pone el propio Vercel (machaca lo que mande el
 * cliente). Sin ninguna (fuera de Vercel), null y solo frena el limite por
 * correo: un cubo comun para todos dejaria a cualquiera bloquear el acceso
 * de los demas fallando a proposito.
 */
export function ipDe(leer: (nombre: string) => string | null): string | null {
  const real = leer('x-real-ip')?.trim();
  if (real) return real;
  return leer('x-forwarded-for')?.split(',')[0]?.trim() || null;
}

/**
 * Segundos que hay que esperar, o null si se puede intentar. Si varias
 * claves estan pasadas, manda la que mas tarda en liberarse.
 */
export async function esperaPendiente(
  limitadas: ClaveLimitada[],
  ahora = new Date(),
): Promise<number | null> {
  const db = crearDb();
  let espera = 0;
  for (const [clave, { maximo, ventanaMs }] of limitadas) {
    const desde = new Date(ahora.getTime() - ventanaMs);
    const [fila] = await db
      .select({ total: count(), primero: min(schema.intentoFallido.creadoEn) })
      .from(schema.intentoFallido)
      .where(and(eq(schema.intentoFallido.clave, clave), gt(schema.intentoFallido.creadoEn, desde)));
    if (!fila || fila.total < maximo || !fila.primero) continue;
    // Se libera cuando el mas viejo de la ventana sale de ella: es una cota
    // baja (puede hacer falta que salgan varios), pero basta para la cabecera.
    const libre = new Date(fila.primero).getTime() + ventanaMs;
    espera = Math.max(espera, Math.ceil((libre - ahora.getTime()) / 1000));
  }
  return espera > 0 ? espera : null;
}

export async function anotarFallo(limitadas: ClaveLimitada[], ahora = new Date()): Promise<void> {
  if (limitadas.length === 0) return;
  await crearDb()
    .insert(schema.intentoFallido)
    .values(limitadas.map(([clave]) => ({ clave, creadoEn: ahora })));
}

export async function olvidarFallos(limitadas: ClaveLimitada[]): Promise<void> {
  if (limitadas.length === 0) return;
  await crearDb()
    .delete(schema.intentoFallido)
    .where(
      inArray(
        schema.intentoFallido.clave,
        limitadas.map(([clave]) => clave),
      ),
    );
}

/** Para el cron: lo que ya no cuenta para ninguna ventana. */
export async function limpiarIntentosViejos(ahora = new Date()): Promise<number> {
  const borrados = await crearDb()
    .delete(schema.intentoFallido)
    .where(lt(schema.intentoFallido.creadoEn, new Date(ahora.getTime() - CONSERVAR_MS)))
    .returning({ id: schema.intentoFallido.id });
  return borrados.length;
}
