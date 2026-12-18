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
import { passwordCorrecta } from './auth';

/** Comprueba la contraseña de la cuenta, para confirmar algo irreversible. */
export async function contrasenaDeLaCuenta(userId: string, clave: string): Promise<boolean> {
  const [usuario] = await crearDb()
    .select({ hash: schema.usuario.passwordHash })
    .from(schema.usuario)
    .where(eq(schema.usuario.id, userId))
    .limit(1);
  if (!usuario) return false;
  return passwordCorrecta(clave, usuario.hash);
}

export type ResultadoBorrado = 'borrada' | 'contrasena-incorrecta';

/** Borra la cuenta entera si la contraseña es la suya. */
export async function borrarCuenta(userId: string, clave: string): Promise<ResultadoBorrado> {
  if (!(await contrasenaDeLaCuenta(userId, clave))) return 'contrasena-incorrecta';
  await borrarTodoDe(userId);
  return 'borrada';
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
