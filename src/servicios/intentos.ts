/**
 * Freno para quien prueba contraseñas o codigos de invitacion a ciegas.
 *
 * Cada intento deja una fila en `intento_fallido` con una clave que dice de
 * que y de quien (`login:correo-ip:ana@…:1.2.3.4`, `login:ip:1.2.3.4`…).
 *
 * La fila se apunta ANTES de comprobar nada (`reservarIntento`) y luego se
 * cuenta la ventana con ella dentro. Asi, cien peticiones a la vez no pasan
 * todas: cada una ve las de las demas. Si se pasa del maximo se quita la
 * reserva (un intento rechazado no alarga el castigo) y se contesta «espera»
 * sin mirar la contraseña, que ademas es lo caro (scrypt). Si sale bien, la
 * reserva se libera; si sale mal, se queda como fallo.
 *
 * Al entrar, el limite estricto es por correo E IP: uno solo por correo
 * dejaria a cualquiera que sepa tu correo dejarte fuera de tu cuenta fallando
 * a proposito desde otro sitio. El de IP (mas alto, detras de una IP puede
 * haber una casa entera) frena al que prueba muchas cuentas. Las IPv6 cuentan
 * por su /64, que es lo que suele tener cada cliente.
 */
import 'server-only';
import { and, asc, count, eq, gt, inArray, lt, ne, sql } from 'drizzle-orm';
import { crearDb, schema } from '@/db';

export interface Limite {
  maximo: number;
  ventanaMs: number;
}

const MINUTO = 60_000;

export const LIMITES = {
  loginCorreoIp: { maximo: 10, ventanaMs: 15 * MINUTO },
  loginIp: { maximo: 30, ventanaMs: 15 * MINUTO },
  registroIp: { maximo: 10, ventanaMs: 60 * MINUTO },
  /** Por si el codigo se prueba desde muchas IP: lo nota todo el registro. */
  registroGlobal: { maximo: 100, ventanaMs: 60 * MINUTO },
  cuenta: { maximo: 5, ventanaMs: 15 * MINUTO },
} satisfies Record<string, Limite>;

/** Las filas se guardan como mucho esto; el cron borra lo anterior. */
export const CONSERVAR_MS = 24 * 60 * MINUTO;

export const MENSAJE_ESPERA = 'Demasiados intentos. Espera unos minutos.';

export type ClaveLimitada = [clave: string, limite: Limite];

/**
 * Lo que identifica a quien llama: la IPv4 tal cual; de una IPv6, su /64.
 * Una IPv4 escrita como IPv6 (`::ffff:1.2.3.4`) cuenta como la IPv4.
 */
export function claveDeIp(ip: string): string {
  if (!ip.includes(':')) return ip;
  const limpia = ip.split('%')[0]!.toLowerCase();
  const v4 = limpia.match(/^::ffff:(\d+\.\d+\.\d+\.\d+)$/);
  if (v4) return v4[1]!;
  const [izquierda = '', derecha] = limpia.split('::');
  const antes = izquierda ? izquierda.split(':') : [];
  const despues = derecha ? derecha.split(':') : [];
  const relleno = derecha !== undefined ? Array(Math.max(0, 8 - antes.length - despues.length)).fill('0') : [];
  const grupos = [...antes, ...relleno, ...despues];
  const prefijo = grupos.slice(0, 4).map((g) => (parseInt(g || '0', 16) || 0).toString(16));
  return `${prefijo.join(':')}::/64`;
}

const correoNormal = (email: string) => email.trim().toLowerCase();

/** El principio de las claves de login de un correo, desde cualquier IP. */
export const prefijoLoginDe = (email: string) => `login:correo-ip:${correoNormal(email)}:`;

export const claves = {
  /** Sin IP conocida (fuera de Vercel), todas cuentan como la misma. */
  loginCorreoIp: (email: string, ip: string | null): ClaveLimitada => [
    `${prefijoLoginDe(email)}${ip ? claveDeIp(ip) : 'sin-ip'}`,
    LIMITES.loginCorreoIp,
  ],
  /** Sin IP conocida no hay clave: un cubo comun dejaria bloquear a todos. */
  loginIp: (ip: string | null): ClaveLimitada[] =>
    ip ? [[`login:ip:${claveDeIp(ip)}`, LIMITES.loginIp]] : [],
  registro: (ip: string | null): ClaveLimitada[] => [
    ...(ip ? [[`registro:ip:${claveDeIp(ip)}`, LIMITES.registroIp] as ClaveLimitada] : []),
    ['registro:todos', LIMITES.registroGlobal],
  ],
  cuenta: (userId: string): ClaveLimitada => [`cuenta:${userId}`, LIMITES.cuenta],
};

/**
 * La IP de quien llama. En Vercel `x-real-ip` y el primero de
 * `x-forwarded-for` los pone el propio Vercel (machaca lo que mande el
 * cliente). Sin ninguna (fuera de Vercel), null.
 */
export function ipDe(leer: (nombre: string) => string | null): string | null {
  const real = leer('x-real-ip')?.trim();
  if (real) return real;
  return leer('x-forwarded-for')?.split(',')[0]?.trim() || null;
}

export type Reserva = { esperar: number } | { ids: string[] };

/**
 * Apunta el intento en cada clave y mira si alguna se pasa. Si se pasa,
 * quita lo apuntado y dice cuantos segundos esperar: hasta que salgan de la
 * ventana los bastantes como para que quepa uno mas.
 */
export async function reservarIntento(
  limitadas: ClaveLimitada[],
  ahora = new Date(),
): Promise<Reserva> {
  if (limitadas.length === 0) return { ids: [] };
  const db = crearDb();
  const apuntadas = await db
    .insert(schema.intentoFallido)
    .values(limitadas.map(([clave]) => ({ clave, creadoEn: ahora })))
    .returning({ id: schema.intentoFallido.id, clave: schema.intentoFallido.clave });
  const ids = apuntadas.map((a) => a.id);

  let espera = 0;
  for (const [clave, { maximo, ventanaMs }] of limitadas) {
    const desde = new Date(ahora.getTime() - ventanaMs);
    const enVentana = and(
      eq(schema.intentoFallido.clave, clave),
      gt(schema.intentoFallido.creadoEn, desde),
    );
    const [fila] = await db.select({ total: count() }).from(schema.intentoFallido).where(enVentana);
    const total = fila?.total ?? 0;
    if (total <= maximo) continue;
    // Sin el propio hay `total - 1`; para que quepa uno tienen que salir los
    // `total - maximo` mas viejos, y manda el ultimo de ellos.
    const [limite] = await db
      .select({ creadoEn: schema.intentoFallido.creadoEn })
      .from(schema.intentoFallido)
      .where(and(enVentana, ne(schema.intentoFallido.id, apuntadas.find((a) => a.clave === clave)!.id)))
      .orderBy(asc(schema.intentoFallido.creadoEn))
      .offset(total - maximo - 1)
      .limit(1);
    const libre = (limite ? new Date(limite.creadoEn).getTime() : ahora.getTime()) + ventanaMs;
    espera = Math.max(espera, Math.ceil((libre - ahora.getTime()) / 1000), 1);
  }
  if (espera > 0) {
    await liberarIntento({ ids });
    return { esperar: espera };
  }
  return { ids };
}

/** Salio bien: lo apuntado no era un fallo. */
export async function liberarIntento(reserva: { ids: string[] }): Promise<void> {
  if (reserva.ids.length === 0) return;
  await crearDb().delete(schema.intentoFallido).where(inArray(schema.intentoFallido.id, reserva.ids));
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

/** Todas las claves que empiezan asi (sin LIKE: el correo puede traer `_` o `%`). */
export async function olvidarFallosQueEmpiezan(prefijo: string): Promise<void> {
  await crearDb()
    .delete(schema.intentoFallido)
    .where(sql`left(${schema.intentoFallido.clave}, ${prefijo.length}) = ${prefijo}`);
}

/** Para el cron: lo que ya no cuenta para ninguna ventana. */
export async function limpiarIntentosViejos(ahora = new Date()): Promise<number> {
  const borrados = await crearDb()
    .delete(schema.intentoFallido)
    .where(lt(schema.intentoFallido.creadoEn, new Date(ahora.getTime() - CONSERVAR_MS)))
    .returning({ id: schema.intentoFallido.id });
  return borrados.length;
}
