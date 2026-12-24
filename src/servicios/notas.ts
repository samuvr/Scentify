/**
 * Las notas olfativas: un vocabulario comun a todas las cuentas, que crece con
 * lo que se escribe en las altas.
 */
import 'server-only';
import { inArray } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import { normalizar } from '@/dominio/texto';
import { esAdmin } from './admin';
import { ErrorValidacion } from './errores';
import { claves, gastarCupo } from './intentos';

/**
 * Los ids de las notas por su nombre normalizado, en el orden en que llegan,
 * creando las que falten. «Ámbar» y «ambar» son la misma nota: asi la
 * estadistica por nota no se parte en dos.
 *
 * Las nuevas tienen un tope al dia por cuenta (null: sin tope). Hay que llamarla ANTES de
 * escribir la ficha o el deseo: si se pasa, lanza y no queda nada a medias.
 */
export async function resolverNotas(
  userId: string | null,
  nombres: string[],
): Promise<Map<string, string>> {
  const pedidas = new Map<string, string>();
  for (const nombre of nombres) {
    const clave = normalizar(nombre);
    if (clave && !pedidas.has(clave)) pedidas.set(clave, nombre.trim());
  }
  if (pedidas.size === 0) return new Map();

  const db = crearDb();
  const buscar = () =>
    db
      .select({ id: schema.nota.id, clave: schema.nota.nombreNormalizado })
      .from(schema.nota)
      .where(inArray(schema.nota.nombreNormalizado, [...pedidas.keys()]));

  let filas = await buscar();
  const conocidas = new Set(filas.map((f) => f.clave));
  const nuevas = [...pedidas].filter(([clave]) => !conocidas.has(clave));
  if (nuevas.length > 0) {
    const cabe =
      !userId || (await gastarCupo(claves.notasNuevas(userId), nuevas.length)) || (await esAdmin(userId));
    if (!cabe) {
      throw new ErrorValidacion('Hoy has añadido demasiadas notas nuevas. Prueba mañana.');
    }
    await db
      .insert(schema.nota)
      .values(nuevas.map(([nombreNormalizado, nombre]) => ({ nombre, nombreNormalizado, propuesta: true })))
      .onConflictDoNothing({ target: schema.nota.nombreNormalizado });
    filas = await buscar();
  }

  const porClave = new Map(filas.map((f) => [f.clave, f.id]));
  return new Map(
    [...pedidas.keys()].flatMap((clave) => {
      const id = porClave.get(clave);
      return id ? [[clave, id] as const] : [];
    }),
  );
}
