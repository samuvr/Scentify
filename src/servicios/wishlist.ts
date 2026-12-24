/**
 * Seccion 4.5 — Wishlist, con los tres niveles de prioridad.
 *
 * Un deseo apunta a una ficha del catalogo: el nombre, la marca y las notas
 * salen de ella, y la app valora sola si se parece a lo que ya tengo y si
 * aporta algo (`valorar-ficha.ts`). El usuario solo pone la prioridad, el
 * precio objetivo y sus notas.
 *
 * Quedan deseos sin ficha: los de antes que no encajan con ninguna, y los de
 * una ficha borrada. Valen con su nombre y su marca, y al listarlos se vuelve
 * a buscar si ya hay una ficha para ellos.
 */
import 'server-only';
import { and, asc, eq, inArray, isNull, ne, sql } from 'drizzle-orm';
import type { z } from 'zod';
import { crearDb, enUnaTransaccion, schema, type Db } from '@/db';
import type { esquemaDeseo, esquemaFichaNueva } from '@/dominio/esquemas';
import { fotoDeFicha } from '@/dominio/foto';
import { detectarSolapamiento, explicarSolapamiento, type Solapamiento } from '@/dominio/solapamiento';
import { claveBusqueda } from '@/dominio/texto';
import { fichaPorUrl } from './consultas';
import { resolverNotas } from './notas';
import { bloquearCuenta, esLaFichaElegida, noCabe, resolverFicha, siNoHay } from './perfumes';
import { valorarFicha, valorarFichas, type ValoracionFicha } from './valorar-ficha';

export type DatosDeseo = z.input<typeof esquemaDeseo>;

/** Ese perfume ya esta en la wishlist. */
export class ErrorDeseoRepetido extends Error {
  constructor(readonly deseoId: string) {
    super('Ya lo tienes en la wishlist.');
  }
}

/** La ficha que se ha elegido no existe (o ya no). */
export class ErrorFichaDesconocida extends Error {
  constructor() {
    super('Ese perfume ya no está en el catálogo. Búscalo otra vez.');
  }
}

/**
 * Crea la ficha en el catalogo comun sin darla de alta en ninguna coleccion,
 * o devuelve la que ya hubiera con el mismo nombre, marca y concentracion.
 */
export async function crearFichaDeCatalogo(
  userId: string,
  ficha: z.output<typeof esquemaFichaNueva>,
): Promise<string> {
  const { estaciones, momentos, ...datos } = ficha;
  return resolverFicha(userId, {
    ...datos,
    estacionesSugeridas: estaciones,
    momentosSugeridos: momentos,
  });
}

/**
 * La unica ficha con ese nombre y esa marca, o null si no hay ninguna o hay
 * varias (el EDT y el EDP): ahi no se adivina, lo elige quien lo edite.
 */
async function fichaUnicaDe(nombre: string, marca: string): Promise<string | null> {
  const filas = await crearDb()
    .select({ id: schema.ficha.id })
    .from(schema.ficha)
    .where(eq(schema.ficha.busquedaNormalizada, claveBusqueda(nombre, marca)))
    .limit(2);
  return filas.length === 1 ? filas[0]!.id : null;
}

/** De que perfume es el deseo: la ficha y, siempre, su nombre y su marca. */
async function perfumeDelDeseo(userId: string, datos: DatosDeseo) {
  const nueva = datos.ficha as z.output<typeof esquemaFichaNueva> | undefined;
  // Con las dos cosas (desde «¿Merece la pena?»), manda la elegida mientras no
  // se le haya cambiado el nombre, la marca o la concentracion.
  const elegida =
    datos.fichaId && nueva && !(await esLaFichaElegida({ ...nueva, fichaId: datos.fichaId }))
      ? null
      : datos.fichaId;
  const fichaId =
    elegida ??
    (nueva ? await crearFichaDeCatalogo(userId, nueva) : null) ??
    (datos.fragranticaUrl ? await fichaPorUrl(datos.fragranticaUrl) : null) ??
    (await fichaUnicaDe(datos.nombre ?? '', datos.marca ?? ''));
  if (!fichaId) {
    return {
      fichaId: null,
      nombre: datos.nombre!.trim(),
      marca: datos.marca!.trim(),
      fragranticaUrl: datos.fragranticaUrl?.trim() || null,
    };
  }
  const [ficha] = await crearDb()
    .select({
      nombre: schema.ficha.nombre,
      marca: schema.ficha.marca,
      fragranticaUrl: schema.ficha.fragranticaUrl,
    })
    .from(schema.ficha)
    .where(eq(schema.ficha.id, fichaId))
    .limit(1);
  if (!ficha) throw new ErrorFichaDesconocida();
  return { fichaId, ...ficha };
}

/** El deseo pendiente (sin conseguir) que ya tengo de esa ficha, aparte de `salvo`. */
async function deseoDeFicha(userId: string, fichaId: string, salvo?: string): Promise<string | null> {
  const w = schema.wishlist;
  const [fila] = await crearDb()
    .select({ id: w.id })
    .from(w)
    .where(
      and(
        eq(w.userId, userId),
        eq(w.fichaId, fichaId),
        isNull(w.convertidoAPerfumeId),
        salvo ? ne(w.id, salvo) : undefined,
      ),
    )
    .limit(1);
  return fila?.id ?? null;
}

const mismoDeseo = (userId: string, fichaId: string, salvo?: string) =>
  sql`select 1 from ${schema.wishlist} d where d.user_id = ${userId} and d.ficha_id = ${fichaId}
      and d.convertido_a_perfume_id is null ${salvo ? sql`and d.id <> ${salvo}` : sql``}`;

/** Lo que dice `siNoHay` cuando otro guardado igual ha entrado a la vez. */
async function guardarSinRepetir(
  userId: string,
  fichaId: string | null,
  salvo: string | undefined,
  escribir: () => Promise<void>,
): Promise<void> {
  try {
    await escribir();
  } catch (error) {
    const repetido = fichaId && noCabe(error) ? await deseoDeFicha(userId, fichaId, salvo) : null;
    throw repetido ? new ErrorDeseoRepetido(repetido) : error;
  }
}

const loDelUsuario = (datos: DatosDeseo) => ({
  prioridad: datos.prioridad,
  precioObjetivo: datos.precioObjetivo == null ? null : Number(datos.precioObjetivo).toFixed(2),
  notas: datos.notas?.trim() || null,
  // undefined y no null: drizzle no toca la columna si no llega el campo.
  contextoIds:
    datos.contextoIds === undefined ? undefined : datos.contextoIds?.length ? datos.contextoIds : null,
});

export async function crearDeseo(userId: string, datos: DatosDeseo): Promise<string> {
  const perfume = await perfumeDelDeseo(userId, datos);
  if (perfume.fichaId) {
    const repetido = await deseoDeFicha(userId, perfume.fichaId);
    if (repetido) throw new ErrorDeseoRepetido(repetido);
  }
  const notas = await resolverNotas(userId, perfume.fichaId ? [] : (datos.notasFondo ?? []));
  const id = crypto.randomUUID();
  const dueno = perfume.fichaId ? siNoHay(userId, mismoDeseo(userId, perfume.fichaId)) : userId;
  await guardarSinRepetir(userId, perfume.fichaId, undefined, () =>
    enUnaTransaccion((tx) => [
      bloquearCuenta(tx, userId),
      tx.insert(schema.wishlist).values({ id, userId: dueno, ...perfume, ...loDelUsuario(datos) }),
      ...altaDeNotasFondo(tx, id, notas),
    ]),
  );
  return id;
}

export async function actualizarDeseo(
  userId: string,
  id: string,
  datos: DatosDeseo,
): Promise<boolean> {
  const db = crearDb();
  const w = schema.wishlist;
  const [actual] = await db
    .select({
      fichaId: w.fichaId,
      nombre: sql<string>`coalesce(${schema.ficha.nombre}, ${w.nombre})`,
      marca: sql<string>`coalesce(${schema.ficha.marca}, ${w.marca})`,
    })
    .from(w)
    .leftJoin(schema.ficha, eq(schema.ficha.id, w.fichaId))
    .where(and(eq(w.userId, userId), eq(w.id, id)))
    .limit(1);
  // Antes de nada: ni la ficha nueva ni las notas de fondo se tocan si no es suyo.
  if (!actual) return false;

  // Una version antigua de la app no manda la ficha, solo el nombre: si es el
  // mismo, sigue con la que tenia (buscarla otra vez podria dar otra, o nada).
  const elMismo =
    !datos.fichaId &&
    !datos.ficha &&
    claveBusqueda(datos.nombre ?? '', datos.marca ?? '') === claveBusqueda(actual.nombre, actual.marca);
  const perfume = await perfumeDelDeseo(
    userId,
    elMismo && actual.fichaId ? { ...datos, fichaId: actual.fichaId } : datos,
  );
  if (perfume.fichaId) {
    const repetido = await deseoDeFicha(userId, perfume.fichaId, id);
    if (repetido) throw new ErrorDeseoRepetido(repetido);
  }
  const notas = await resolverNotas(userId, perfume.fichaId ? [] : (datos.notasFondo ?? []));
  const dueno = perfume.fichaId ? siNoHay(userId, mismoDeseo(userId, perfume.fichaId, id)) : userId;
  // La cuenta primero: dos guardados a la vez van uno detras de otro.
  await guardarSinRepetir(userId, perfume.fichaId, id, () =>
    enUnaTransaccion((tx) => [
      bloquearCuenta(tx, userId),
      tx.update(w).set({ userId: dueno, ...perfume, ...loDelUsuario(datos) }).where(eq(w.id, id)),
      tx.delete(schema.wishlistNota).where(eq(schema.wishlistNota.wishlistId, id)),
      ...altaDeNotasFondo(tx, id, notas),
    ]),
  );
  return true;
}

/* ------------------------------------------------------------- la lista */

/**
 * Los deseos sin ficha que ahora encajan con una del catalogo se enlazan. Una
 * consulta por lista, y solo mientras quede alguno sin ella.
 */
async function enlazarConFichas(userId: string): Promise<void> {
  const db = crearDb();
  const w = schema.wishlist;
  const sueltos = await db
    .select({ id: w.id, nombre: w.nombre, marca: w.marca })
    .from(w)
    .where(and(eq(w.userId, userId), isNull(w.fichaId), isNull(w.convertidoAPerfumeId)));
  if (sueltos.length === 0) return;

  const claves = sueltos.map((d) => claveBusqueda(d.nombre, d.marca));
  const fichas = await db
    .select({ id: schema.ficha.id, clave: schema.ficha.busquedaNormalizada })
    .from(schema.ficha)
    .where(inArray(schema.ficha.busquedaNormalizada, claves));
  for (const [i, deseo] of sueltos.entries()) {
    const suyas = fichas.filter((f) => f.clave === claves[i]);
    if (suyas.length !== 1 || (await deseoDeFicha(userId, suyas[0]!.id))) continue;
    const fichaId = suyas[0]!.id;
    await enUnaTransaccion((tx) => [
      bloquearCuenta(tx, userId),
      tx
        .update(w)
        .set({ fichaId })
        .where(and(eq(w.id, deseo.id), isNull(w.fichaId), sql`not exists (${mismoDeseo(userId, fichaId)})`)),
    ]);
  }
}

export type OrdenWishlist = 'prioridad' | 'antiguedad';

export async function listarWishlist(userId: string, orden: OrdenWishlist = 'prioridad') {
  await enlazarConFichas(userId);
  const db = crearDb();
  const w = schema.wishlist;
  const f = schema.ficha;
  // El enum esta declarado de menos a mas urgente, asi que para ordenar por
  // prioridad hay que ir al reves.
  const criterio =
    orden === 'prioridad'
      ? sql`case ${w.prioridad}
              when 'LO_NECESITO' then 0 when 'LO_QUIERO' then 1 else 2 end, ${w.creadoEn} asc`
      : asc(w.creadoEn);
  const filas = await db
    .select({
      id: w.id,
      fichaId: w.fichaId,
      nombre: sql<string>`coalesce(${f.nombre}, ${w.nombre})`,
      marca: sql<string>`coalesce(${f.marca}, ${w.marca})`,
      concentracion: f.concentracion,
      fotoEn: f.fotoEn,
      fragranticaUrl: sql<string | null>`coalesce(${f.fragranticaUrl}, ${w.fragranticaUrl})`,
      prioridad: w.prioridad,
      precioObjetivo: w.precioObjetivo,
      notas: w.notas,
      contextoIds: w.contextoIds,
      convertidoAPerfumeId: w.convertidoAPerfumeId,
      creadoEn: w.creadoEn,
    })
    .from(w)
    .leftJoin(f, eq(f.id, w.fichaId))
    .where(eq(w.userId, userId))
    .orderBy(criterio);
  return filas.map(({ fotoEn, ...d }) => ({
    ...d,
    fotoUrl: d.fichaId
      ? fotoDeFicha({ id: d.fichaId, fotoEn, fragranticaUrl: d.fragranticaUrl }, 'miniatura')
      : null,
  }));
}

export type DeseoDeLista = Awaited<ReturnType<typeof listarWishlist>>[number];

/** Lo que se enseña de la valoracion en la lista: el veredicto y a que se parece. */
export function resumenDeValoracion(v: ValoracionFicha) {
  return {
    veredicto: v.evaluacion.veredicto,
    titulo: v.titulo,
    resumen: v.resumen,
    parecidos: v.evaluacion.parecidos.map((p) => ({ perfumeId: p.perfumeId, nombre: p.nombre })),
  };
}

export type ResumenValoracion = ReturnType<typeof resumenDeValoracion>;

/**
 * La pantalla de la wishlist, igual en la web y en la app: los deseos
 * pendientes, cada uno con su valoracion automatica, y los conseguidos.
 */
export async function pantallaWishlist(userId: string, orden: OrdenWishlist) {
  const todos = await listarWishlist(userId, orden);
  const pendientes = todos.filter((d) => !d.convertidoAPerfumeId);
  const [valoraciones, fondos] = await Promise.all([
    valorarFichas(
      userId,
      pendientes.flatMap((d) =>
        d.fichaId ? [{ fichaId: d.fichaId, contextoIds: d.contextoIds }] : [],
      ),
    ),
    notasFondoDeDeseos(pendientes.map((d) => d.id)),
  ]);
  return {
    deseos: pendientes.map((d) => {
      const v = d.fichaId ? valoraciones.get(d.fichaId) : undefined;
      return {
        ...d,
        notasFondo: fondos.get(d.id) ?? [],
        valoracion: v ? resumenDeValoracion(v) : null,
      };
    }),
    conseguidos: todos.filter((d) => d.convertidoAPerfumeId),
  };
}

/** Devuelve si habia un deseo suyo que borrar. */
export async function borrarDeseo(userId: string, id: string): Promise<boolean> {
  const db = crearDb();
  const borrados = await db
    .delete(schema.wishlist)
    .where(and(eq(schema.wishlist.userId, userId), eq(schema.wishlist.id, id)))
    .returning({ id: schema.wishlist.id });
  return borrados.length > 0;
}

/** "Convertir en coleccion": marca el deseo como convertido (4.5). */
export async function marcarConvertido(
  userId: string,
  deseoId: string,
  perfumeId: string,
): Promise<void> {
  const db = crearDb();
  await db
    .update(schema.wishlist)
    .set({ convertidoAPerfumeId: perfumeId })
    .where(and(eq(schema.wishlist.userId, userId), eq(schema.wishlist.id, deseoId)));
}

/* ------------------------------------------------------- notas de fondo */

/** Las notas de fondo de un deseo que no las tiene, para una transaccion. */
const altaDeNotasFondo = (tx: Db, deseoId: string, notas: Map<string, string>) =>
  notas.size === 0
    ? []
    : [
        tx
          .insert(schema.wishlistNota)
          .values([...notas.values()].map((notaId, orden) => ({ wishlistId: deseoId, notaId, orden }))),
      ];

/** Las notas de fondo de cada deseo: las de su ficha o, sin ella, las que se escribieron. */
async function notasFondoDeDeseos(deseoIds: string[]): Promise<Map<string, string[]>> {
  const mapa = new Map<string, string[]>();
  if (deseoIds.length === 0) return mapa;
  const db = crearDb();
  const w = schema.wishlist;
  const [deFicha, escritas] = await Promise.all([
    db
      .select({ id: w.id, nombre: schema.nota.nombre })
      .from(w)
      .innerJoin(schema.fichaNota, eq(schema.fichaNota.fichaId, w.fichaId))
      .innerJoin(schema.nota, eq(schema.nota.id, schema.fichaNota.notaId))
      .where(and(inArray(w.id, deseoIds), eq(schema.fichaNota.nivel, 'FONDO')))
      .orderBy(schema.fichaNota.orden),
    db
      .select({ id: w.id, nombre: schema.nota.nombre })
      .from(w)
      .innerJoin(schema.wishlistNota, eq(schema.wishlistNota.wishlistId, w.id))
      .innerJoin(schema.nota, eq(schema.nota.id, schema.wishlistNota.notaId))
      .where(and(inArray(w.id, deseoIds), isNull(w.fichaId)))
      .orderBy(schema.wishlistNota.orden),
  ]);
  for (const { id, nombre } of [...deFicha, ...escritas]) {
    mapa.set(id, [...(mapa.get(id) ?? []), nombre]);
  }
  return mapa;
}

export async function notasFondoDeDeseo(deseoId: string): Promise<string[]> {
  return (await notasFondoDeDeseos([deseoId])).get(deseoId) ?? [];
}

/**
 * Seccion 10.2 — Perfumes de la coleccion que comparten tres o mas notas de
 * fondo con estas. Avisa, no bloquea.
 */
export async function solapamientoConLaColeccion(
  userId: string,
  notasFondo: string[],
): Promise<Solapamiento[]> {
  if (notasFondo.length === 0) return [];
  const db = crearDb();

  const filas = await db
    .select({
      id: schema.perfume.id,
      nombre: schema.ficha.nombre,
      marca: schema.ficha.marca,
      nota: schema.nota.nombre,
    })
    .from(schema.perfume)
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .innerJoin(schema.fichaNota, eq(schema.fichaNota.fichaId, schema.perfume.fichaId))
    .innerJoin(schema.nota, eq(schema.nota.id, schema.fichaNota.notaId))
    .where(
      and(
        eq(schema.perfume.userId, userId),
        // «Que ya tienes»: ni los archivados ni los que marcaste como «lo tuve».
        eq(schema.perfume.estado, 'LO_TENGO'),
        eq(schema.perfume.archivado, false),
        eq(schema.fichaNota.nivel, 'FONDO'),
      ),
    );

  const porPerfume = new Map<
    string,
    { id: string; nombre: string; marca: string; notasFondo: string[] }
  >();
  for (const fila of filas) {
    const actual = porPerfume.get(fila.id) ?? {
      id: fila.id,
      nombre: fila.nombre,
      marca: fila.marca,
      notasFondo: [],
    };
    actual.notasFondo.push(fila.nota);
    porPerfume.set(fila.id, actual);
  }

  return detectarSolapamiento(notasFondo, [...porPerfume.values()]);
}

/**
 * Lo que se dice al guardar un deseo: el aviso de la seccion 10.2 en una frase
 * (null si no se parece a nada de la coleccion) y su valoracion automatica.
 * Nada de esto bloquea: el deseo ya esta guardado.
 */
export async function loQueSeDiceDelDeseo(userId: string, deseoId: string) {
  const [deseo] = await crearDb()
    .select({ fichaId: schema.wishlist.fichaId, contextoIds: schema.wishlist.contextoIds })
    .from(schema.wishlist)
    .where(and(eq(schema.wishlist.userId, userId), eq(schema.wishlist.id, deseoId)))
    .limit(1);
  const [solapamientos, valoracion] = await Promise.all([
    notasFondoDeDeseo(deseoId).then((notas) => solapamientoConLaColeccion(userId, notas)),
    deseo?.fichaId
      ? valorarFicha(userId, { fichaId: deseo.fichaId, contextoIds: deseo.contextoIds })
      : null,
  ]);
  const detalle = solapamientos.map((s) => `${s.nombre} (${s.comunes.join(', ')})`).join(' · ');
  return {
    aviso: solapamientos.length > 0 ? `${explicarSolapamiento(solapamientos)} ${detalle}` : null,
    valoracion: valoracion ? resumenDeValoracion(valoracion) : null,
  };
}
