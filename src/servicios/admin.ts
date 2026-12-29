/**
 * Portal de administracion: revisar las fichas que entran a mano y ponerles
 * foto (ver docs/plan-apps-nativas.md, «Fotos y portal de revision»).
 *
 * Quien administra se decide por id de usuario, en `SCENTIFY_ADMINS`
 * (separados por comas). Por id y no por correo: los correos no se verifican
 * al registrarse, y cualquiera podria crear una cuenta con el de un
 * administrador que aun no tuviera cuenta. Asi tampoco hace falta tocar la
 * base para dar o quitar el permiso, y una cuenta no puede darselo a si misma.
 *
 * Las fichas son comunes a todas las cuentas: lo que se cambie aqui lo ve
 * cualquiera que tenga ese perfume. Por eso solo las edita quien administra.
 */
import 'server-only';
import { and, asc, desc, eq, inArray, isNull, sql } from 'drizzle-orm';
import { notFound, redirect } from 'next/navigation';
import { crearDb, enUnaTransaccion, schema } from '@/db';
import { decodificarFoto } from '@/dominio/foto';
import { normalizar } from '@/dominio/texto';
import { usuarioActual } from './auth';

/** Los ids con permiso, en minusculas. Lo que no parezca un id se ignora. */
export function idsAdmin(valor = process.env.SCENTIFY_ADMINS): Set<string> {
  return new Set(
    (valor ?? '')
      .split(',')
      .map((c) => c.trim().toLowerCase())
      .filter((c) => /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/.test(c)),
  );
}

export async function esAdmin(userId: string): Promise<boolean> {
  return idsAdmin().has(userId.toLowerCase());
}

/**
 * Para las paginas y acciones del portal. Sin sesion, al login; con sesion
 * pero sin permiso, 404: el portal no existe para quien no lo administra.
 */
export async function exigirAdmin(): Promise<string> {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');
  if (!(await esAdmin(userId))) notFound();
  return userId;
}

const f = schema.ficha;

/**
 * Cuantos frascos (de cualquier cuenta, archivados incluidos) cuelgan de la
 * ficha. Calificado a mano: en una consulta de una sola tabla drizzle escribe
 * las columnas sin tabla, y dentro de la subconsulta `id` seria el del frasco.
 */
const frascos = sql<number>`(
  select count(*)::int from ${schema.perfume} p where p.ficha_id = ${f}.id
)`;

const columnasDeLista = {
  id: f.id,
  nombre: f.nombre,
  marca: f.marca,
  concentracion: f.concentracion,
  anioLanzamiento: f.anioLanzamiento,
  fragranticaUrl: f.fragranticaUrl,
  fotoEn: f.fotoEn,
  revisadaEn: f.revisadaEn,
  deCatalogo: f.deCatalogo,
  creadoEn: f.creadoEn,
  frascos,
};

export type FichaDeLista = {
  id: string;
  nombre: string;
  marca: string;
  concentracion: string | null;
  anioLanzamiento: number | null;
  fragranticaUrl: string | null;
  fotoEn: Date | null;
  revisadaEn: Date | null;
  deCatalogo: boolean;
  creadoEn: Date;
  frascos: number;
};

/** Tope de cada lista: el portal es para ir despachando, no para paginar. */
const LIMITE = 100;

/** Las dadas de alta a mano que nadie ha revisado aun, de la mas reciente. */
export async function fichasNuevas(): Promise<FichaDeLista[]> {
  return crearDb()
    .select(columnasDeLista)
    .from(f)
    .where(and(eq(f.deCatalogo, false), isNull(f.revisadaEn)))
    .orderBy(desc(f.creadoEn))
    .limit(LIMITE);
}

/**
 * Las que no tienen foto propia de ficha, primero las que mas gente tiene:
 * una foto ahi luce en mas colecciones. Las que solo tienen la de Fragrantica
 * cuentan como sin foto, porque esa se quita antes de publicar.
 */
export async function fichasSinFoto(): Promise<FichaDeLista[]> {
  return crearDb()
    .select(columnasDeLista)
    .from(f)
    .where(isNull(f.fotoEn))
    .orderBy(desc(frascos), asc(f.marca), asc(f.nombre))
    .limit(LIMITE);
}

/** Cualquier ficha, revisada o no: para corregir una que ya no esta en las listas. */
export async function buscarFichas(texto: string): Promise<FichaDeLista[]> {
  const palabras = normalizar(texto).split(/\s+/).filter(Boolean).slice(0, 8);
  if (palabras.length === 0) return [];
  return crearDb()
    .select(columnasDeLista)
    .from(f)
    .where(and(...palabras.map((p) => sql`position(${p} in ${f.busquedaNormalizada}) > 0`)))
    .orderBy(asc(f.nombre), asc(f.marca))
    .limit(LIMITE);
}

export async function resumenDelPortal(): Promise<{ nuevas: number; sinFoto: number }> {
  const [fila] = await crearDb()
    .select({
      nuevas: sql<number>`count(*) filter (where not ${f.deCatalogo} and ${f.revisadaEn} is null)::int`,
      sinFoto: sql<number>`count(*) filter (where ${f.fotoEn} is null)::int`,
    })
    .from(f);
  return fila ?? { nuevas: 0, sinFoto: 0 };
}

/** Lo que hace falta para revisar una ficha: datos, piramide, familias y quien la tiene. */
export async function fichaParaRevisar(fichaId: string) {
  const db = crearDb();
  const [ficha] = await db
    .select({ ...columnasDeLista, resumen: f.resumen, fuentes: f.fuentes })
    .from(f)
    .where(eq(f.id, fichaId))
    .limit(1);
  if (!ficha) return null;

  const [notas, familias] = await Promise.all([
    db
      .select({ nombre: schema.nota.nombre, nivel: schema.fichaNota.nivel })
      .from(schema.fichaNota)
      .innerJoin(schema.nota, eq(schema.nota.id, schema.fichaNota.notaId))
      .where(eq(schema.fichaNota.fichaId, fichaId))
      .orderBy(asc(schema.fichaNota.orden)),
    db
      .select({ id: schema.familia.id, nombre: schema.familia.nombre })
      .from(schema.fichaFamilia)
      .innerJoin(schema.familia, eq(schema.familia.id, schema.fichaFamilia.familiaId))
      .where(eq(schema.fichaFamilia.fichaId, fichaId))
      .orderBy(asc(schema.fichaFamilia.orden)),
  ]);
  return {
    ...ficha,
    notas,
    familias: familias.map((x) => x.nombre),
    familiaIds: familias.map((x) => x.id),
  };
}

export type FichaParaRevisar = NonNullable<Awaited<ReturnType<typeof fichaParaRevisar>>>;

/**
 * Pone (data URL) o quita (null) la foto de la ficha. Devuelve false si la
 * ficha no existe. La validacion de forma y tamaño la hace el esquema; aqui
 * se comprueba ademas que de verdad se decodifica como imagen.
 */
export async function ponerFotoDeFicha(fichaId: string, foto: string | null): Promise<boolean> {
  if (foto !== null && !decodificarFoto(foto)) throw new Error('FOTO_NO_VALIDA');
  const filas = await crearDb()
    .update(f)
    .set({ foto, fotoEn: foto === null ? null : new Date() })
    .where(eq(f.id, fichaId))
    .returning({ id: f.id });
  return filas.length > 0;
}

/** Marca la ficha como revisada (o la devuelve a la lista de nuevas). */
export async function marcarRevisada(fichaId: string, revisada = true): Promise<boolean> {
  const filas = await crearDb()
    .update(f)
    .set({ revisadaEn: revisada ? new Date() : null })
    .where(eq(f.id, fichaId))
    .returning({ id: f.id });
  return filas.length > 0;
}

/** A cuanta gente y a cuanto historial afecta borrar la ficha. */
export async function alcanceDeBorrar(
  fichaId: string,
): Promise<{ frascos: number; cuentas: number; usos: number }> {
  const [fila] = await crearDb()
    .select({
      frascos: sql<number>`count(distinct ${schema.perfume.id})::int`,
      cuentas: sql<number>`count(distinct ${schema.perfume.userId})::int`,
      usos: sql<number>`count(${schema.uso.id})::int`,
    })
    .from(schema.perfume)
    .leftJoin(schema.uso, eq(schema.uso.perfumeId, schema.perfume.id))
    .where(eq(schema.perfume.fichaId, fichaId));
  return fila ?? { frascos: 0, cuentas: 0, usos: 0 };
}

/**
 * Borra una ficha para todos: con ella se van los frascos y decants de todas
 * las cuentas y sus usos. Es la unica excepcion a «un perfume nunca se borra»,
 * y no se puede deshacer.
 *
 * `confirmados` son los frascos que se enseñaron al pedir la confirmacion. Si
 * ya no son esos, no se borra nada: se estaria borrando algo no avisado.
 *
 * Los deseos pendientes se quedan con su nombre y marca, sin ficha. Los ya
 * conseguidos con uno de esos frascos se borran: sin el frasco volverian a
 * salir como pendientes.
 */
export async function borrarFicha(
  fichaId: string,
  confirmados: number,
): Promise<'borrada' | 'sin-confirmar' | 'no-existe'> {
  const [ficha] = await crearDb()
    .select({ frascos })
    .from(f)
    .where(eq(f.id, fichaId))
    .limit(1);
  if (!ficha) return 'no-existe';
  if (ficha.frascos !== confirmados) return 'sin-confirmar';

  // El orden importa: usos y frascos cuelgan con RESTRICT. Si entra uno nuevo a
  // mitad, la base rechaza el borrado y se deshace entero.
  await enUnaTransaccion((db) => {
    const suyos = db
      .select({ id: schema.perfume.id })
      .from(schema.perfume)
      .where(eq(schema.perfume.fichaId, fichaId));
    return [
      db.delete(schema.uso).where(inArray(schema.uso.perfumeId, suyos)),
      db.delete(schema.wishlist).where(inArray(schema.wishlist.convertidoAPerfumeId, suyos)),
      db.delete(schema.perfume).where(eq(schema.perfume.fichaId, fichaId)),
      db.delete(f).where(eq(f.id, fichaId)),
    ];
  });
  return 'borrada';
}

/** La foto de la ficha, para servirla, o null. */
export async function fotoDeFichaGuardada(
  fichaId: string,
): Promise<{ tipo: string; bytes: Buffer } | null> {
  const [fila] = await crearDb()
    .select({ foto: f.foto })
    .from(f)
    .where(eq(f.id, fichaId))
    .limit(1);
  return fila?.foto ? decodificarFoto(fila.foto) : null;
}
