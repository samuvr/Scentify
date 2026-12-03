/**
 * Cuentas desechables para los tests de integracion.
 *
 * Antes todos compartian el primer usuario sembrado, y cada corrida le dejaba
 * perfumes, usos y contextos de mas. Los tests que cuentan cosas («la copia
 * trae seis contextos», «lo de siempre es el mas usado») fallaban a partir de
 * la segunda corrida contra la misma base. Ahora cada bloque crea su propia
 * cuenta, sembrada igual que una real con `sembrar_usuario()`, y la borra al
 * terminar: se puede lanzar la suite tantas veces como haga falta.
 */
import { randomUUID } from 'node:crypto';
import { and, eq, notExists, sql } from 'drizzle-orm';

import { crearDb, schema } from '@/db';

/** Crea una cuenta nueva con sus seis contextos y sus umbrales por defecto. */
export async function crearUsuarioDePruebas(etiqueta = 'pruebas'): Promise<string> {
  const db = crearDb();
  const [usuario] = await db
    .insert(schema.usuario)
    .values({ email: `${etiqueta}-${randomUUID()}@ejemplo.com`, passwordHash: '!' })
    .returning({ id: schema.usuario.id });
  await db.execute(sql`select sembrar_usuario(${usuario!.id}::uuid)`);
  return usuario!.id;
}

/**
 * Borra la cuenta y todo lo suyo, incluidas las fichas que dio de alta y que ya
 * no usa nadie (las fichas sobreviven a las cuentas, asi que no caen solas).
 *
 * El orden importa: los usos apuntan a perfumes y los perfumes a contextos con
 * `restrict`, asi que se quitan a mano antes de dejar que la cascada haga el
 * resto.
 */
export async function borrarUsuarioDePruebas(id: string | undefined): Promise<void> {
  if (!id) return;
  const db = crearDb();
  await db.delete(schema.uso).where(eq(schema.uso.userId, id));
  await db.delete(schema.perfume).where(eq(schema.perfume.userId, id));
  await db
    .delete(schema.ficha)
    .where(
      and(
        eq(schema.ficha.creadaPor, id),
        notExists(
          db
            .select({ uno: sql`1` })
            .from(schema.perfume)
            .where(eq(schema.perfume.fichaId, schema.ficha.id)),
        ),
      ),
    );
  await db.delete(schema.usuario).where(eq(schema.usuario.id, id));
}
