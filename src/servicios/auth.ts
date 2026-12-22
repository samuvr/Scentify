/**
 * Autenticacion simple (seccion 2): cookie de sesion firmada.
 *
 * El primer usuario se crea con `db:seed`. Los demas se registran libremente
 * desde /registro, o entran con Google (`servicios/google.ts`). La contraseña
 * olvidada se cambia con un enlace por correo (`servicios/recuperar-clave.ts`).
 * La cookie lleva el id del usuario, cuando caduca y una firma HMAC, asi que
 * no hace falta tabla de sesiones. Si que se mira la cuenta en cada peticion:
 * que siga existiendo y que la cookie no sea de antes de restablecer la
 * contraseña (`usuario.sesiones_desde`), que es lo que cierra las sesiones
 * abiertas en otros navegadores.
 */
import 'server-only';
import { createHmac, randomBytes, scrypt, timingSafeEqual } from 'node:crypto';
import { promisify } from 'node:util';
import { cookies } from 'next/headers';
import { and, eq, isNull, sql } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import { destinoSeguro, INICIO } from '@/dominio/navegacion';
import { apuntarActividad } from './actividad';
import {
  claves,
  conReserva,
  liberarIntento,
  marcarSitioDeConfianza,
  olvidarFallos,
  reservarIntento,
  sitioDeConfianza,
} from './intentos';

const COOKIE = 'scentify_sesion';
const DURACION_DIAS = 90;

/** Lo que hay en `password_hash` cuando no hay contraseña: ninguna casa con el. */
export const SIN_CLAVE = '!';

function secreto(): string {
  const valor = process.env.AUTH_SECRET;
  if (!valor) throw new Error('Falta AUTH_SECRET.');
  return valor;
}

function firmar(carga: string): string {
  return createHmac('sha256', secreto()).update(carga).digest('base64url');
}

/** Comparacion en tiempo constante, para no filtrar la firma byte a byte. */
function firmaValida(carga: string, firma: string): boolean {
  const esperada = Buffer.from(firmar(carga));
  const recibida = Buffer.from(firma);
  return esperada.length === recibida.length && timingSafeEqual(esperada, recibida);
}

/**
 * scrypt asincrono: la version sincrona bloqueaba el proceso entero mientras
 * calculaba, y con ella cualquier otra peticion que estuviera atendiendo.
 */
const derivar = promisify(scrypt) as (clave: string, sal: Buffer, longitud: number) => Promise<Buffer>;

/** Formato del hash almacenado: scrypt$<sal hex>$<derivada hex>. */
export async function hashearPassword(clave: string): Promise<string> {
  const sal = randomBytes(16);
  return `scrypt$${sal.toString('hex')}$${(await derivar(clave, sal, 64)).toString('hex')}`;
}

export async function passwordCorrecta(clave: string, hash: string): Promise<boolean> {
  const [algoritmo, salHex, derivadaHex] = hash.split('$');
  if (algoritmo !== 'scrypt' || !salHex || !derivadaHex) return false;
  const esperada = Buffer.from(derivadaHex, 'hex');
  if (esperada.length === 0) return false;
  const recibida = await derivar(clave, Buffer.from(salHex, 'hex'), esperada.length);
  return esperada.length === recibida.length && timingSafeEqual(esperada, recibida);
}

/**
 * Hash de relleno para cuando el correo no existe. Sin el, esa respuesta
 * llegaba al instante y la de un correo con cuenta tardaba lo que tarda
 * scrypt: midiendo el tiempo se podia saber quien tiene cuenta.
 */
let hashDeRelleno: Promise<string> | undefined;

export type ResultadoEntrada =
  | { ok: true; userId: string }
  | { ok: false; esperar: null }
  /** Demasiados fallos seguidos: ni se ha mirado la contraseña. */
  | { ok: false; esperar: number };

/**
 * Comprueba el correo y la contraseña con el freno de `intentos.ts`: tras
 * muchos fallos del mismo correo o de la misma IP, ni se comprueba.
 */
export async function entrar(
  email: string,
  clave: string,
  ip: string | null,
): Promise<ResultadoEntrada> {
  const deEsteSitio = claves.loginCorreoIp(email, ip);
  // Desde donde el dueño ya entro, el limite por cuenta no cuenta: si no,
  // cualquiera podria dejarle fuera fallando a proposito desde otros sitios.
  const porCuenta = (await sitioDeConfianza(email, ip)) ? [] : [claves.loginCuenta(email)];
  const reserva = await reservarIntento([deEsteSitio, ...claves.loginIp(ip), ...porCuenta]);
  if ('esperar' in reserva) return { ok: false, esperar: reserva.esperar };
  const userId = await conReserva(reserva, () => comprobarCredenciales(email, clave));
  // Si falla, lo apuntado se queda como fallo.
  if (!userId) return { ok: false, esperar: null };
  // Las erratas de antes desde aqui eran del dueño; las de otros sitios, no.
  await olvidarFallos([deEsteSitio]);
  await liberarIntento(reserva);
  await marcarSitioDeConfianza(email, ip);
  return { ok: true, userId };
}

/** `entrar` y, si casa, la cookie de sesion de la web. */
export async function iniciarSesion(
  email: string,
  clave: string,
  ip: string | null,
): Promise<ResultadoEntrada> {
  const resultado = await entrar(email, clave, ip);
  if (resultado.ok) await abrirSesion(resultado.userId);
  return resultado;
}

/**
 * El id del usuario si el correo y la contrasenia casan, o null. Sin tocar
 * cookies: la API de la app abre su sesion con un token (`servicios/tokens.ts`).
 */
export async function comprobarCredenciales(email: string, clave: string): Promise<string | null> {
  const db = crearDb();
  const [usuario] = await db
    .select()
    .from(schema.usuario)
    .where(eq(schema.usuario.email, email.trim().toLowerCase()))
    .limit(1);

  // Sin contraseña (solo Google) se tarda lo mismo, por lo mismo.
  if (!usuario || usuario.passwordHash === SIN_CLAVE) {
    hashDeRelleno ??= hashearPassword(randomBytes(16).toString('hex'));
    await passwordCorrecta(clave, await hashDeRelleno);
    return null;
  }
  return (await passwordCorrecta(clave, usuario.passwordHash)) ? usuario.id : null;
}

export async function abrirSesion(userId: string): Promise<void> {
  const expira = Date.now() + DURACION_DIAS * 86_400_000;
  const carga = `${userId}.${expira}`;
  const almacen = await cookies();
  almacen.set(COOKIE, `${carga}.${firmar(carga)}`, {
    httpOnly: true,
    sameSite: 'lax',
    secure: process.env.NODE_ENV === 'production',
    path: '/',
    maxAge: DURACION_DIAS * 86_400,
  });
}

/* ----------------------------------------------------------------- registro */

export type ResultadoRegistro =
  | { ok: true; userId: string }
  | { ok: false; motivo: 'EXISTE' }
  | { ok: false; motivo: 'ESPERA'; esperar: number };

/**
 * Crea el usuario con sus contextos y umbrales por defecto —lo mismo que hace
 * `db:seed` con el primero— y lo deja con la sesion abierta.
 *
 * El registro es libre, asi que con `ip` cuenta cada intento, salga bien o
 * mal: el limite de `intentos.ts` frena tanto a quien crea cuentas en serie
 * como a quien prueba correos para ver cuales ya tienen cuenta.
 */
export async function registrarUsuario(
  email: string,
  clave: string,
  /** La API no usa cookie: abre su sesion con un token. */
  { conCookie = true, ip = null }: { conCookie?: boolean; ip?: string | null } = {},
): Promise<ResultadoRegistro> {
  // Sin `ip` (los tests, fuera de Vercel) no hay freno.
  const reserva = await reservarIntento(claves.registroIp(ip));
  if ('esperar' in reserva) return { ok: false, motivo: 'ESPERA', esperar: reserva.esperar };
  return conReserva(reserva, async () => {
    const userId = await crearCuenta({
      email: email.trim().toLowerCase(),
      passwordHash: await hashearPassword(clave),
    });
    if (!userId) return { ok: false, motivo: 'EXISTE' };
    if (conCookie) await abrirSesion(userId);
    return { ok: true, userId };
  });
}

/** Inserta la cuenta y la siembra. Null si el correo (o el Google) ya tiene una. */
export async function crearCuenta(
  valores: typeof schema.usuario.$inferInsert,
): Promise<string | null> {
  const db = crearDb();
  const [creado] = await db
    .insert(schema.usuario)
    .values(valores)
    .onConflictDoNothing()
    .returning({ id: schema.usuario.id });
  if (!creado) return null;

  try {
    await db.execute(sql`select sembrar_usuario(${creado.id}::uuid)`);
  } catch (error) {
    // Sin contextos no se puede dar de alta ningun perfume. El driver HTTP de
    // Neon no tiene transacciones, asi que se deshace a mano: si no, el correo
    // quedaria ocupado por una cuenta coja y no se podria volver a intentar.
    await db.delete(schema.usuario).where(eq(schema.usuario.id, creado.id));
    throw error;
  }
  return creado.id;
}

/* --------------------------------------------------------------- tutorial */

/**
 * A donde ir tras entrar o registrarse: la primera vez, al tutorial, que
 * luego sigue a donde se iba.
 */
export async function destinoTrasEntrar(userId: string, siguiente: unknown): Promise<string> {
  const destino = destinoSeguro(siguiente);
  const usuario = await datosDeUsuario(userId);
  if (!usuario || usuario.tutorialVisto) return destino;
  return destino === INICIO ? '/bienvenida' : `/bienvenida?siguiente=${encodeURIComponent(destino)}`;
}

/** Terminado o saltado: no se vuelve a enseñar solo. */
export async function marcarTutorialVisto(userId: string): Promise<void> {
  await crearDb()
    .update(schema.usuario)
    .set({ tutorialVistoEn: new Date() })
    .where(and(eq(schema.usuario.id, userId), isNull(schema.usuario.tutorialVistoEn)));
}

export async function cerrarSesion(): Promise<void> {
  (await cookies()).delete(COOKIE);
}

/** Id del usuario de la sesion, o null si no hay sesion valida. */
export async function usuarioActual(): Promise<string | null> {
  const valor = (await cookies()).get(COOKIE)?.value;
  if (!valor) return null;

  const corte = valor.lastIndexOf('.');
  if (corte < 0) return null;
  const carga = valor.slice(0, corte);
  const firma = valor.slice(corte + 1);
  if (!firmaValida(carga, firma)) return null;

  const [userId, expira] = carga.split('.');
  if (!userId || !expira || Number(expira) < Date.now()) return null;
  if (!/^[0-9a-f-]{36}$/i.test(userId)) return null;

  const [cuenta] = await crearDb()
    .select({
      sesionesDesde: schema.usuario.sesionesDesde,
      ultimaActividadEn: schema.usuario.ultimaActividadEn,
    })
    .from(schema.usuario)
    .where(eq(schema.usuario.id, userId))
    .limit(1);
  if (!cuenta) return null;
  // La cookie se emitio `DURACION_DIAS` antes de caducar.
  const emitida = Number(expira) - DURACION_DIAS * 86_400_000;
  if (cuenta.sesionesDesde && emitida < cuenta.sesionesDesde.getTime()) return null;
  await apuntarActividad(userId, cuenta.ultimaActividadEn);
  return userId;
}

/**
 * La sesion de la cookie solo si la cuenta sigue existiendo. La cookie no
 * tiene tabla detras: tras borrar la cuenta desde otro navegador sigue siendo
 * valida hasta caducar, y /login no debe mandar a Hoy a quien ya no existe.
 * (`usuarioActual` ya lo comprueba; se mantiene por claridad en las paginas.)
 */
export async function usuarioConCuenta(): Promise<string | null> {
  return usuarioActual();
}

export interface DatosDeUsuario {
  id: string;
  email: string;
  /** Sin ella (solo Google), borrar la cuenta se confirma con el correo. */
  tieneContrasena: boolean;
  conGoogle: boolean;
  tutorialVisto: boolean;
}

export async function datosDeUsuario(userId: string): Promise<DatosDeUsuario | null> {
  const [fila] = await crearDb()
    .select({
      id: schema.usuario.id,
      email: schema.usuario.email,
      tieneContrasena: sql<boolean>`${schema.usuario.passwordHash} <> ${SIN_CLAVE}`,
      conGoogle: sql<boolean>`${schema.usuario.googleSub} is not null`,
      tutorialVisto: sql<boolean>`${schema.usuario.tutorialVistoEn} is not null`,
    })
    .from(schema.usuario)
    .where(eq(schema.usuario.id, userId))
    .limit(1);
  return fila ?? null;
}

/** Igual que `usuarioActual` pero lanza. Para paginas y acciones protegidas. */
export async function exigirUsuario(): Promise<string> {
  const userId = await usuarioActual();
  if (!userId) throw new Error('NO_AUTENTICADO');
  return userId;
}
