/**
 * Borrar la cuenta (Apple 5.1.1(v) y Google Play: desde dentro de la app, y
 * con una pagina publica que explique como).
 *
 * Se borra todo lo de la cuenta: colección, fotos propias, usos, wishlist,
 * ajustes, sesiones de la app y tokens de avisos. Casi todo cae solo por la
 * cascada desde `usuario`, pero los usos apuntan a perfumes y contextos con
 * RESTRICT, que se comprueba al instante, asi que van antes a mano.
 *
 * Las fichas del catalogo son de todos: las que dio de alta esta cuenta y
 * tiene alguien mas se quedan (sin autor, `creada_por` pasa a null); las que
 * solo tenia ella se borran con su piramide.
 *
 * Todo en una transaccion: o se borra entero o no se borra nada.
 */
import 'server-only';
import { and, eq, inArray, notExists, sql } from 'drizzle-orm';
import { crearDb, enUnaTransaccion, schema } from '@/db';
import { passwordCorrecta, SIN_CLAVE } from './auth';
import { claves, conReserva, olvidarCorreo, olvidarFallos, reservarIntento } from './intentos';

/**
 * Confirma algo irreversible: con la contraseña o, si la cuenta no tiene
 * (entra solo con Google), escribiendo su correo.
 */
async function confirmaLaCuenta(userId: string, confirmacion: string): Promise<boolean> {
  const [usuario] = await crearDb()
    .select({ hash: schema.usuario.passwordHash, email: schema.usuario.email })
    .from(schema.usuario)
    .where(eq(schema.usuario.id, userId))
    .limit(1);
  if (!usuario) return false;
  if (usuario.hash === SIN_CLAVE) return confirmacion.trim().toLowerCase() === usuario.email;
  return passwordCorrecta(confirmacion, usuario.hash);
}

export type ResultadoBorrado =
  | { resultado: 'borrada' }
  | { resultado: 'contrasena-incorrecta' }
  /** Demasiados fallos: quien tiene la sesion robada no puede probar sin fin. */
  | { resultado: 'esperar'; segundos: number };

/** Borra la cuenta entera si la contraseña (o, sin ella, el correo) es la suya. */
export async function borrarCuenta(
  userId: string,
  confirmacion: string,
): Promise<ResultadoBorrado> {
  const limitadas = [claves.cuenta(userId)];
  const reserva = await reservarIntento(limitadas);
  if ('esperar' in reserva) return { resultado: 'esperar', segundos: reserva.esperar };
  return conReserva(reserva, async () => {
    // Si no es la suya, lo apuntado se queda como fallo.
    if (!(await confirmaLaCuenta(userId, confirmacion))) {
      return { resultado: 'contrasena-incorrecta' as const };
    }
    const [usuario] = await crearDb()
      .select({ email: schema.usuario.email })
      .from(schema.usuario)
      .where(eq(schema.usuario.id, userId));
    await borrarTodoDe(userId);
    // La cuenta ya no existe: tampoco lo que se guardaba de su correo.
    await olvidarFallos(limitadas);
    if (usuario) await olvidarCorreo(usuario.email);
    return { resultado: 'borrada' as const };
  });
}

/** El borrado en si, sin comprobar nada. */
export async function borrarTodoDe(userId: string): Promise<void> {
  await enUnaTransaccion((db) => [
    db.delete(schema.uso).where(eq(schema.uso.userId, userId)),
    db.delete(schema.perfume).where(eq(schema.perfume.userId, userId)),
    db
      .delete(schema.ficha)
      .where(
        and(
          eq(schema.ficha.creadaPor, userId),
          notExists(
            db
              .select({ uno: sql`1` })
              .from(schema.perfume)
              .where(eq(schema.perfume.fichaId, schema.ficha.id)),
          ),
        ),
      ),
    // Los recibos de Expo apuntan al token, no al usuario: no caen en cascada.
    db.delete(schema.pushReciboPendiente).where(
      inArray(
        schema.pushReciboPendiente.token,
        db
          .select({ token: schema.pushTokenApp.token })
          .from(schema.pushTokenApp)
          .where(eq(schema.pushTokenApp.userId, userId)),
      ),
    ),
    db.delete(schema.usuario).where(eq(schema.usuario.id, userId)),
  ]);
}
