/**
 * Freno para quien prueba contraseñas a ciegas o crea cuentas en serie.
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
 * Al entrar hay tres limites:
 * - por correo E IP, el estricto: frena a quien prueba desde un sitio;
 * - por IP (mas alto: detras de una IP puede haber una casa entera), a quien
 *   prueba muchas cuentas;
 * - por cuenta, mas alto aun, a quien prueba una cuenta desde muchos sitios.
 *   Este no se aplica desde un sitio donde el dueño ya entro bien en el
 *   ultimo dia (`login:confiable:…`): si no, cualquiera que sepa tu correo
 *   podria dejarte fuera de tu cuenta fallando a proposito.
 * Las IPv6 cuentan por su /64, que es lo que suele tener cada cliente.
 *
 * Las marcas de «sitio de confianza» viven en la misma tabla (no cuentan para
 * ningun limite: tienen su propia clave) y el cron las borra igual, al dia.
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
  loginCuenta: { maximo: 50, ventanaMs: 15 * MINUTO },
  /**
   * Sin tope global: un atacante con unas pocas IP lo llenaria y cerraria el
   * registro a todos. Cuentan tambien los registros que salen bien.
   */
  registroIp: { maximo: 10, ventanaMs: 60 * MINUTO },
  cuenta: { maximo: 5, ventanaMs: 15 * MINUTO },
  /**
   * «He olvidado la contraseña» manda un correo: pocos por correo (que no
   * sirva para llenarle el buzon a nadie) y algo mas por IP.
   */
  recuperarCorreo: { maximo: 3, ventanaMs: 60 * MINUTO },
  /** Y al dia: con solo el de una hora cabian 72 correos a la misma persona. */
  recuperarCorreoDia: { maximo: 10, ventanaMs: 24 * 60 * MINUTO },
  recuperarIp: { maximo: 10, ventanaMs: 60 * MINUTO },
  /** Los enlaces son de 32 bytes: esto es solo para no dejar probar sin fin. */
  restablecerIp: { maximo: 20, ventanaMs: 15 * MINUTO },
  /**
   * El catalogo y sus notas son de todos: lo que una cuenta añade al dia tiene
   * tope, holgado para quien da de alta una coleccion entera de golpe.
   */
  notasNuevas: { maximo: 300, ventanaMs: 24 * 60 * MINUTO },
  fichasNuevas: { maximo: 200, ventanaMs: 24 * 60 * MINUTO },
  /**
   * La IA tiene su tope por cuenta y otro de gasto entre todos: sin este, unas
   * cuantas cuentas creadas desde el mismo sitio se comian el gasto del dia y
   * la apagaban para los demas. Da para varias personas en la misma wifi.
   */
  iaIpFoto: { maximo: 120, ventanaMs: 24 * 60 * MINUTO },
  iaIpFicha: { maximo: 40, ventanaMs: 24 * 60 * MINUTO },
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
const prefijoConfiableDe = (email: string) => `login:confiable:${correoNormal(email)}:`;
const sitio = (ip: string | null) => (ip ? claveDeIp(ip) : 'sin-ip');

export const claves = {
  /** Sin IP conocida (fuera de Vercel), todas cuentan como la misma. */
  loginCorreoIp: (email: string, ip: string | null): ClaveLimitada => [
    `${prefijoLoginDe(email)}${sitio(ip)}`,
    LIMITES.loginCorreoIp,
  ],
  loginCuenta: (email: string): ClaveLimitada => [
    `login:cuenta:${correoNormal(email)}`,
    LIMITES.loginCuenta,
  ],
  /** Sin IP conocida no hay clave: un cubo comun dejaria bloquear a todos. */
  loginIp: (ip: string | null): ClaveLimitada[] =>
    ip ? [[`login:ip:${claveDeIp(ip)}`, LIMITES.loginIp]] : [],
  registroIp: (ip: string | null): ClaveLimitada[] =>
    ip ? [[`registro:ip:${claveDeIp(ip)}`, LIMITES.registroIp]] : [],
  cuenta: (userId: string): ClaveLimitada => [`cuenta:${userId}`, LIMITES.cuenta],
  recuperarCorreo: (email: string): ClaveLimitada => [
    `recuperar:correo:${correoNormal(email)}`,
    LIMITES.recuperarCorreo,
  ],
  recuperarCorreoDia: (email: string): ClaveLimitada => [
    `recuperar:correo-dia:${correoNormal(email)}`,
    LIMITES.recuperarCorreoDia,
  ],
  recuperarIp: (ip: string | null): ClaveLimitada[] =>
    ip ? [[`recuperar:ip:${claveDeIp(ip)}`, LIMITES.recuperarIp]] : [],
  restablecerIp: (ip: string | null): ClaveLimitada[] =>
    ip ? [[`restablecer:ip:${claveDeIp(ip)}`, LIMITES.restablecerIp]] : [],
  iaIp: (ip: string, tipo: 'FOTO' | 'FICHA'): ClaveLimitada => [
    `ia:${tipo}:${claveDeIp(ip)}`,
    tipo === 'FOTO' ? LIMITES.iaIpFoto : LIMITES.iaIpFicha,
  ],
  notasNuevas: (userId: string): ClaveLimitada => [`notas:${userId}`, LIMITES.notasNuevas],
  fichasNuevas: (userId: string): ClaveLimitada => [`fichas:${userId}`, LIMITES.fichasNuevas],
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

/**
 * Gasta `cuantos` de un cupo, o nada si no caben (y devuelve false). Como en
 * `reservarIntento`, primero se apunta y luego se cuenta: varias peticiones a
 * la vez no se cuelan.
 */
export async function gastarCupo([clave, limite]: ClaveLimitada, cuantos = 1): Promise<boolean> {
  const db = crearDb();
  const ahora = new Date();
  const apuntadas = await db
    .insert(schema.intentoFallido)
    .values(Array.from({ length: cuantos }, () => ({ clave, creadoEn: ahora })))
    .returning({ id: schema.intentoFallido.id });
  const [fila] = await db
    .select({ total: count() })
    .from(schema.intentoFallido)
    .where(
      and(
        eq(schema.intentoFallido.clave, clave),
        gt(schema.intentoFallido.creadoEn, new Date(ahora.getTime() - limite.ventanaMs)),
      ),
    );
  if ((fila?.total ?? 0) <= limite.maximo) return true;
  await liberarIntento({ ids: apuntadas.map((a) => a.id) });
  return false;
}

/** ¿Entro bien el dueño de este correo desde este sitio en el ultimo dia? */
export async function sitioDeConfianza(
  email: string,
  ip: string | null,
  ahora = new Date(),
): Promise<boolean> {
  const [fila] = await crearDb()
    .select({ total: count() })
    .from(schema.intentoFallido)
    .where(
      and(
        eq(schema.intentoFallido.clave, `${prefijoConfiableDe(email)}${sitio(ip)}`),
        gt(schema.intentoFallido.creadoEn, new Date(ahora.getTime() - CONSERVAR_MS)),
      ),
    );
  return (fila?.total ?? 0) > 0;
}

/** Tras entrar bien: este sitio es del dueño durante un dia. */
export async function marcarSitioDeConfianza(email: string, ip: string | null): Promise<void> {
  const clave = `${prefijoConfiableDe(email)}${sitio(ip)}`;
  const db = crearDb();
  await db.delete(schema.intentoFallido).where(eq(schema.intentoFallido.clave, clave));
  await db.insert(schema.intentoFallido).values({ clave });
}

/** Todo lo que se guarda de un correo: fallos desde cualquier sitio y marcas. */
export async function olvidarCorreo(email: string): Promise<void> {
  await olvidarFallosQueEmpiezan(prefijoLoginDe(email));
  await olvidarFallosQueEmpiezan(prefijoConfiableDe(email));
  await olvidarFallos([claves.loginCuenta(email)]);
}

/**
 * Si algo revienta tras la reserva (la base, no la contraseña), lo apuntado no
 * era un fallo: se suelta y se relanza el error.
 */
export async function conReserva<T>(reserva: { ids: string[] }, trabajo: () => Promise<T>): Promise<T> {
  try {
    return await trabajo();
  } catch (error) {
    await liberarIntento(reserva).catch(() => undefined);
    throw error;
  }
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
