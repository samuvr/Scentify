/**
 * Seccion 9 — Exportacion: la coleccion y los usos en CSV, para llevarse los
 * datos, y la coleccion en JSON para preguntarle a una IA.
 *
 * La importacion CSV, la copia JSON de ida y vuelta y la hoja Excel se
 * retiraron: los datos viven en la base (con ramas de seguridad de Neon antes
 * de cada migracion) y las altas en lote se hacen con el prompt de varios
 * perfumes.
 */
import 'server-only';
import { and, asc, eq, inArray, isNull, sql } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import { CABECERAS_COLECCION, serializarCsv, SEPARADOR_LISTA } from '@/dominio/csv';
import { documentoParaIa, type PerfumeExportable } from '@/dominio/exportacion-ia';
import type { DuracionPercibida } from '@/dominio/tipos';

/* ------------------------------------------------------------ exportacion */

/**
 * La coleccion entera, con sus listas ya agrupadas por frasco. La comparten el
 * CSV y la exportacion para IA, que solo difieren en como lo escriben.
 */
async function leerColeccionDetallada(
  userId: string,
): Promise<(PerfumeExportable & { fragranticaUrl: string | null })[]> {
  const db = crearDb();

  const perfumes = await db
    .select({
      id: schema.perfume.id,
      nombre: schema.ficha.nombre,
      marca: schema.ficha.marca,
      concentracion: schema.ficha.concentracion,
      anioLanzamiento: schema.ficha.anioLanzamiento,
      fragranticaUrl: schema.ficha.fragranticaUrl,
      volumenMl: schema.perfume.volumenMl,
      fechaCompra: schema.perfume.fechaCompra,
      estado: schema.perfume.estado,
      archivado: schema.perfume.archivado,
      valoracion: schema.perfume.valoracion,
      notasPersonales: schema.perfume.notasPersonales,
    })
    .from(schema.perfume)
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .where(eq(schema.perfume.userId, userId))
    .orderBy(asc(schema.ficha.marca), asc(schema.ficha.nombre));

  const ids = perfumes.map((p) => p.id);
  if (ids.length === 0) return [];

  const u = schema.uso;
  const [notas, familias, contextos, estaciones, momentos, usos] = await Promise.all([
    // La piramide y las familias son de la ficha; se leen por el frasco para
    // seguir agrupando por perfume como el resto de columnas.
    db
      .select({
        perfumeId: schema.perfume.id,
        nivel: schema.fichaNota.nivel,
        nombre: schema.nota.nombre,
        orden: schema.fichaNota.orden,
      })
      .from(schema.perfume)
      .innerJoin(schema.fichaNota, eq(schema.fichaNota.fichaId, schema.perfume.fichaId))
      .innerJoin(schema.nota, eq(schema.nota.id, schema.fichaNota.notaId))
      .where(inArray(schema.perfume.id, ids))
      .orderBy(asc(schema.fichaNota.orden)),
    db
      .select({ perfumeId: schema.perfume.id, nombre: schema.familia.nombre })
      .from(schema.perfume)
      .innerJoin(schema.fichaFamilia, eq(schema.fichaFamilia.fichaId, schema.perfume.fichaId))
      .innerJoin(schema.familia, eq(schema.familia.id, schema.fichaFamilia.familiaId))
      .where(inArray(schema.perfume.id, ids))
      .orderBy(asc(schema.fichaFamilia.orden)),
    db
      .select({ perfumeId: schema.perfumeContexto.perfumeId, nombre: schema.contexto.nombre })
      .from(schema.perfumeContexto)
      .innerJoin(schema.contexto, eq(schema.contexto.id, schema.perfumeContexto.contextoId))
      .where(inArray(schema.perfumeContexto.perfumeId, ids)),
    db.select().from(schema.perfumeEstacion).where(inArray(schema.perfumeEstacion.perfumeId, ids)),
    db.select().from(schema.perfumeMomento).where(inArray(schema.perfumeMomento.perfumeId, ids)),
    db
      .select({
        perfumeId: u.perfumeId,
        vecesUsado: sql<number>`count(*)::int`,
        ultimoUso: sql<string | null>`max(${u.fecha})::text`,
        spraysHabituales: sql<number | null>`round(avg(${u.sprays}))::int`,
        valoracionMedia: sql<number | null>`round(avg(${u.valoracionDia})::numeric, 1)::float8`,
        duracionEsperada: sql<DuracionPercibida | null>`
          mode() within group (order by ${u.duracionPercibida})
        `,
      })
      .from(u)
      .where(eq(u.userId, userId))
      .groupBy(u.perfumeId),
  ]);

  const juntar = <T, V = string>(filas: T[], id: (f: T) => string, valor: (f: T) => V) => {
    const mapa = new Map<string, V[]>();
    for (const fila of filas) {
      const lista = mapa.get(id(fila)) ?? [];
      lista.push(valor(fila));
      mapa.set(id(fila), lista);
    }
    return mapa;
  };

  const porNivel = (nivel: 'SALIDA' | 'CORAZON' | 'FONDO') =>
    juntar(
      notas.filter((n) => n.nivel === nivel),
      (n) => n.perfumeId,
      (n) => n.nombre,
    );

  const salida = porNivel('SALIDA');
  const corazon = porNivel('CORAZON');
  const fondo = porNivel('FONDO');
  const porFamilia = juntar(familias, (f) => f.perfumeId, (f) => f.nombre);
  const porContexto = juntar(contextos, (c) => c.perfumeId, (c) => c.nombre);
  const porEstacion = juntar(estaciones, (e) => e.perfumeId, (e) => e.estacion);
  const porMomento = juntar(momentos, (m) => m.perfumeId, (m) => m.momento);
  const porUso = new Map(usos.map((x) => [x.perfumeId, x]));

  return perfumes.map((p) => ({
    ...p,
    notas: {
      salida: salida.get(p.id) ?? [],
      corazon: corazon.get(p.id) ?? [],
      fondo: fondo.get(p.id) ?? [],
    },
    familias: porFamilia.get(p.id) ?? [],
    contextos: porContexto.get(p.id) ?? [],
    estaciones: porEstacion.get(p.id) ?? [],
    momentos: porMomento.get(p.id) ?? [],
    uso: porUso.get(p.id) ?? null,
  }));
}

export async function exportarColeccionCsv(userId: string): Promise<string> {
  const perfumes = await leerColeccionDetallada(userId);
  const unir = (lista: string[]) => lista.join(SEPARADOR_LISTA);

  const filas = perfumes.map((p) => [
    p.nombre,
    p.marca,
    p.concentracion ?? '',
    p.anioLanzamiento?.toString() ?? '',
    p.volumenMl?.toString() ?? '',
    p.fechaCompra ?? '',
    p.estado,
    p.valoracion?.toString() ?? '',
    unir(p.notas.salida),
    unir(p.notas.corazon),
    unir(p.notas.fondo),
    unir(p.familias),
    unir(p.contextos),
    unir(p.estaciones),
    unir(p.momentos),
    p.fragranticaUrl ?? '',
    p.notasPersonales ?? '',
  ]);

  return serializarCsv([[...CABECERAS_COLECCION], ...filas]);
}

/**
 * La coleccion en JSON legible para pegarsela a una IA y preguntarle. Ver
 * `dominio/exportacion-ia.ts`. La ubicacion la pasa la ruta, que es quien
 * tiene la peticion para resolverla en modo automatico.
 */
export async function exportarColeccionIa(
  userId: string,
  ubicacion: string | null,
  hoy: string,
) {
  const [perfumes, deseos] = await Promise.all([
    leerColeccionDetallada(userId),
    crearDb()
      .select({
        nombre: schema.wishlist.nombre,
        marca: schema.wishlist.marca,
        prioridad: schema.wishlist.prioridad,
        precioObjetivo: schema.wishlist.precioObjetivo,
        notas: schema.wishlist.notas,
      })
      .from(schema.wishlist)
      // Lo ya comprado esta en la coleccion; repetirlo como deseo confunde.
      .where(and(eq(schema.wishlist.userId, userId), isNull(schema.wishlist.convertidoAPerfumeId)))
      .orderBy(asc(schema.wishlist.creadoEn)),
  ]);
  return documentoParaIa({ perfumes, deseos, ubicacion, hoy });
}

const CABECERAS_USOS = [
  'fecha',
  'perfume',
  'marca',
  'momento',
  'contexto',
  'sprays',
  'duracion_percibida',
  'valoracion_dia',
  'idoneidad_pct',
  'idoneidad_momento',
  'idoneidad_contexto',
  'idoneidad_estacion',
  'estacion_efectiva',
  'estaciones_efectivas',
  'origen_estacion',
  'comentario',
] as const;

export async function exportarUsosCsv(userId: string): Promise<string> {
  const db = crearDb();
  const usos = await db
    .select({
      fecha: schema.uso.fecha,
      perfume: schema.ficha.nombre,
      marca: schema.ficha.marca,
      momento: schema.uso.momento,
      contexto: schema.contexto.nombre,
      sprays: schema.uso.sprays,
      duracionPercibida: schema.uso.duracionPercibida,
      valoracionDia: schema.uso.valoracionDia,
      idoneidadPct: schema.uso.idoneidadPct,
      idoneidadDetalle: schema.uso.idoneidadDetalle,
      estacionEfectiva: schema.uso.estacionEfectiva,
      estacionesEfectivas: schema.uso.estacionesEfectivas,
      origenEstacion: schema.uso.origenEstacion,
      comentario: schema.uso.comentario,
    })
    .from(schema.uso)
    .innerJoin(schema.perfume, eq(schema.perfume.id, schema.uso.perfumeId))
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .innerJoin(schema.contexto, eq(schema.contexto.id, schema.uso.contextoId))
    .where(eq(schema.uso.userId, userId))
    .orderBy(asc(schema.uso.fecha));

  const filas = usos.map((u) => [
    u.fecha,
    u.perfume,
    u.marca,
    u.momento,
    u.contexto,
    u.sprays?.toString() ?? '',
    u.duracionPercibida ?? '',
    u.valoracionDia?.toString() ?? '',
    String(u.idoneidadPct),
    String(u.idoneidadDetalle?.momento ?? ''),
    String(u.idoneidadDetalle?.contexto ?? ''),
    String(u.idoneidadDetalle?.estacion ?? ''),
    u.estacionEfectiva,
    u.estacionesEfectivas.join(SEPARADOR_LISTA),
    u.origenEstacion,
    u.comentario ?? '',
  ]);

  return serializarCsv([[...CABECERAS_USOS], ...filas]);
}
