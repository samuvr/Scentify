/**
 * «He olvidado la contraseña»: un enlace por correo que sirve una vez y
 * caduca a la hora.
 *
 * - Pedirlo contesta lo mismo exista o no la cuenta, y tarda parecido (hay un
 *   tiempo minimo de respuesta que tapa la consulta y el envio): si no, el
 *   formulario serviria para averiguar quien tiene cuenta.
 * - Esta limitado por correo y por IP (`intentos.ts`): cada peticion cuenta,
 *   salga como salga, porque cada una puede mandar un correo.
 * - El token son 32 bytes aleatorios; en la base solo queda su SHA-256, como
 *   los tokens de la app. Pedir uno nuevo borra los anteriores.
 * - Al cambiar la contraseña se cierran todas las sesiones: las cookies de la
 *   web (`usuario.sesiones_desde`) y los tokens de la app (y con ellos sus
 *   avisos). Quien pide el cambio puede estar echando a alguien de su cuenta.
 */
import 'server-only';
import { createHash, randomBytes } from 'node:crypto';
import { and, eq, isNull, gt, lt, ne, sql } from 'drizzle-orm';
import { crearDb, enUnaTransaccion, schema } from '@/db';
import { esquemaPassword, MENSAJES_RESTABLECER } from '@/dominio/esquemas';
import { hashearPassword } from './auth';
import { enviarCorreo } from './correo';
import {
  claves,
  conReserva,
  liberarIntento,
  olvidarCorreo,
  reservarIntento,
} from './intentos';

export const DURACION_ENLACE_MS = 60 * 60_000;

/**
 * Lo minimo que tarda en contestar `pedirRestablecimiento`. Cubre la consulta,
 * la escritura y el envio a Resend (unos cientos de ms) para que la respuesta
 * de un correo con cuenta no se distinga por el tiempo de la de uno sin ella.
 */
export const ESPERA_MINIMA_MS = 1_200;

const resumen = (token: string) => createHash('sha256').update(token).digest('hex');

const dormir = (ms: number) => new Promise((resolver) => setTimeout(resolver, ms));

/**
 * La base de los enlaces del correo.
 *
 * - `SCENTIFY_URL` si esta. En produccion es obligatoria: sin ella la base
 *   saldria de la peticion (Host, Origin…), que la escribe quien llama, y
 *   cualquiera podria hacer que el correo de otro llevase el token a su
 *   dominio. Sin ella en produccion, lanza: no se manda el enlace.
 * - Fuera de produccion (desarrollo, tests), el origen de la peticion.
 *
 * En los dos casos se queda solo el esquema, el host y el puerto (mas la ruta
 * de `SCENTIFY_URL`, que es de fiar), y solo vale http o https: nada de lo que
 * venga detras del host en una cabecera llega al correo.
 */
export function baseDeEnlaces(origen: string | null): string {
  const configurada = process.env.SCENTIFY_URL?.trim();
  if (configurada) {
    const url = urlWeb(configurada);
    if (!url) throw new Error('SCENTIFY_URL no es una URL http(s) válida.');
    return `${url.origin}${url.pathname}`.replace(/\/+$/, '');
  }
  if (process.env.NODE_ENV === 'production') {
    throw new Error('Falta SCENTIFY_URL: en producción los enlaces no salen de la petición.');
  }
  const url = origen ? urlWeb(origen) : null;
  if (!url) throw new Error('No se sabe a qué web mandar el enlace (origen no válido).');
  return url.origin;
}

function urlWeb(texto: string): URL | null {
  try {
    const url = new URL(texto);
    return url.protocol === 'https:' || url.protocol === 'http:' ? url : null;
  } catch {
    return null;
  }
}

const escaparHtml = (texto: string) =>
  texto.replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);

export type ResultadoPeticion = { ok: true } | { ok: false; esperar: number };

export async function pedirRestablecimiento(
  email: string,
  ip: string | null,
  /** El origen de la peticion; solo cuenta sin `SCENTIFY_URL` y fuera de produccion. */
  origen: string | null,
  { esperaMinimaMs = ESPERA_MINIMA_MS }: { esperaMinimaMs?: number } = {},
): Promise<ResultadoPeticion> {
  const inicio = Date.now();
  const correo = email.trim().toLowerCase();
  // Depende solo del correo y de la IP, no de si hay cuenta: no enumera.
  const reserva = await reservarIntento([
    claves.recuperarCorreo(correo),
    claves.recuperarCorreoDia(correo),
    ...claves.recuperarIp(ip),
  ]);
  if ('esperar' in reserva) return { ok: false, esperar: reserva.esperar };

  try {
    await mandarEnlace(correo, baseDeEnlaces(origen));
  } catch (error) {
    // Un fallo aqui (Resend caido, sin configurar, sin SCENTIFY_URL) no puede cambiar la
    // respuesta: delataria que la cuenta existe. Queda en el registro.
    console.error('[recuperar-clave]', error);
  }
  const falta = inicio + esperaMinimaMs - Date.now();
  if (falta > 0) await dormir(falta);
  return { ok: true };
}

async function mandarEnlace(correo: string, base: string): Promise<void> {
  const db = crearDb();
  const [usuario] = await db
    .select({ id: schema.usuario.id, email: schema.usuario.email })
    .from(schema.usuario)
    .where(eq(schema.usuario.email, correo))
    .limit(1);
  if (!usuario) return;

  const token = randomBytes(32).toString('base64url');
  await enUnaTransaccion((tx) => [
    // Solo vale el ultimo enlace pedido.
    tx.delete(schema.enlaceRestablecer).where(eq(schema.enlaceRestablecer.userId, usuario.id)),
    tx.insert(schema.enlaceRestablecer).values({
      userId: usuario.id,
      hash: resumen(token),
      caducaEn: new Date(Date.now() + DURACION_ENLACE_MS),
    }),
  ]);

  const enlace = `${base}/restablecer?token=${token}`;
  await enviarCorreo({
    para: usuario.email,
    asunto: 'Cambia tu contraseña de Scentify',
    texto: [
      'Hola:',
      '',
      'Alguien (seguramente tú) ha pedido cambiar la contraseña de tu cuenta de Scentify.',
      'Para elegir una nueva, abre este enlace:',
      '',
      enlace,
      '',
      'Caduca en una hora y solo sirve una vez. Al cambiarla se cerrará la sesión en todos tus dispositivos.',
      'Si no lo has pedido tú, ignora este correo: tu contraseña no cambia.',
    ].join('\n'),
    html: `<p>Hola:</p>
<p>Alguien (seguramente tú) ha pedido cambiar la contraseña de tu cuenta de Scentify.</p>
<p><a href="${escaparHtml(enlace)}">Elige una contraseña nueva</a></p>
<p>Caduca en una hora y solo sirve una vez. Al cambiarla se cerrará la sesión en todos tus dispositivos.</p>
<p>Si no lo has pedido tú, ignora este correo: tu contraseña no cambia.</p>`,
  });
}

export type ResultadoRestablecer =
  | { ok: true; userId: string }
  | { ok: false; motivo: 'CLAVE'; mensaje: string }
  | { ok: false; motivo: 'NO_VALIDO' | 'USADO' | 'CADUCADO'; mensaje: string }
  | { ok: false; motivo: 'ESPERA'; mensaje: string; esperar: number };

const fallo = (motivo: 'NO_VALIDO' | 'USADO' | 'CADUCADO'): ResultadoRestablecer => ({
  ok: false,
  motivo,
  mensaje: MENSAJES_RESTABLECER[motivo],
});

/**
 * Cambia la contraseña con el token del enlace. La nueva cumple la misma
 * regla que en el registro (`esquemaPassword`).
 */
export async function restablecerClave(
  token: string,
  nueva: string,
  ip: string | null = null,
  ahora = new Date(),
): Promise<ResultadoRestablecer> {
  const analisis = esquemaPassword.safeParse(nueva);
  if (!analisis.success) {
    return { ok: false, motivo: 'CLAVE', mensaje: analisis.error.issues[0]?.message ?? 'Contraseña no válida.' };
  }
  const reserva = await reservarIntento(claves.restablecerIp(ip), ahora);
  if ('esperar' in reserva) {
    return { ok: false, motivo: 'ESPERA', mensaje: MENSAJES_RESTABLECER.ESPERA, esperar: reserva.esperar };
  }

  return conReserva(reserva, async () => {
    const db = crearDb();
    const limpio = token.trim();
    if (!limpio || limpio.length > 200) return fallo('NO_VALIDO');
    const [enlace] = await db
      .select()
      .from(schema.enlaceRestablecer)
      .where(eq(schema.enlaceRestablecer.hash, resumen(limpio)))
      .limit(1);
    // Lo apuntado se queda como fallo.
    if (!enlace) return fallo('NO_VALIDO');
    if (enlace.usadoEn) return fallo('USADO');
    if (enlace.caducaEn.getTime() <= ahora.getTime()) return fallo('CADUCADO');

    const passwordHash = await hashearPassword(analisis.data);
    // Se marca usado solo si nadie se ha adelantado: dos envios a la vez del
    // mismo enlace no cambian la contraseña dos veces.
    const [reclamado] = await db
      .update(schema.enlaceRestablecer)
      .set({ usadoEn: ahora })
      .where(
        and(
          eq(schema.enlaceRestablecer.id, enlace.id),
          isNull(schema.enlaceRestablecer.usadoEn),
          gt(schema.enlaceRestablecer.caducaEn, ahora),
        ),
      )
      .returning({ id: schema.enlaceRestablecer.id });
    if (!reclamado) return fallo('USADO');

    const userId = enlace.userId;
    try {
      // La hora del corte de las cookies se toma justo antes de escribir, no
      // al empezar: una sesion abierta mientras se calculaba el hash (scrypt)
      // con la clave vieja tambien tiene que caer.
      const sesionesDesde = new Date();
      await enUnaTransaccion((tx) => [
        tx
          .update(schema.usuario)
          .set({
            passwordHash,
            sesionesDesde,
            // El enlace solo estaba en su correo: es suyo.
            correoVerificadoEn: sql`coalesce(${schema.usuario.correoVerificadoEn}, now())`,
          })
          .where(eq(schema.usuario.id, userId)),
        tx
          .delete(schema.enlaceRestablecer)
          .where(and(eq(schema.enlaceRestablecer.userId, userId), ne(schema.enlaceRestablecer.id, enlace.id))),
        // Los tokens de avisos cuelgan de estos y caen en cascada.
        tx.delete(schema.tokenApi).where(eq(schema.tokenApi.userId, userId)),
        // Los del navegador cuelgan solo de la cuenta: hay que quitarlos.
        tx.delete(schema.pushSuscripcion).where(eq(schema.pushSuscripcion.userId, userId)),
      ]);
    } catch (error) {
      // La contraseña no ha cambiado: el enlace no puede quedar gastado, o
      // quien lo reintente veria «ya se ha usado» y tendria que pedir otro.
      await db
        .update(schema.enlaceRestablecer)
        .set({ usadoEn: null })
        .where(and(eq(schema.enlaceRestablecer.id, enlace.id), eq(schema.enlaceRestablecer.usadoEn, ahora)))
        .catch(() => undefined);
      throw error;
    }
    await liberarIntento(reserva);

    // Los fallos de entrar con la clave vieja ya no significan nada.
    const [usuario] = await db
      .select({ email: schema.usuario.email })
      .from(schema.usuario)
      .where(eq(schema.usuario.id, userId));
    if (usuario) await olvidarCorreo(usuario.email);
    return { ok: true as const, userId };
  });
}

/** Para el cron: los enlaces caducados (usados o no) ya no sirven. */
export async function limpiarEnlacesCaducados(ahora = new Date()): Promise<number> {
  const borrados = await crearDb()
    .delete(schema.enlaceRestablecer)
    .where(lt(schema.enlaceRestablecer.caducaEn, ahora))
    .returning({ id: schema.enlaceRestablecer.id });
  return borrados.length;
}
