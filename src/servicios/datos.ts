/**
 * Seccion 9 — Exportacion, importacion y copia de seguridad.
 *
 * "No es opcional: se introduce mucha informacion a mano y perderla seria
 * inaceptable." Asi que: CSV de coleccion y de usos, JSON completo de ida y
 * vuelta, e importacion con previsualizacion antes de tocar nada.
 */
import 'server-only';
import { and, asc, eq, inArray, isNull, sql } from 'drizzle-orm';
import { crearDb, enUnaTransaccion, schema, type Db } from '@/db';
import {
  analizarCsvColeccion,
  CABECERAS_COLECCION,
  serializarCsv,
  SEPARADOR_LISTA,
  compararCategorizacion,
  frascosQueCasan,
  type CambiosCategorizacion,
  type Categorizacion,
  type ErrorFila,
  type FilaColeccion,
  type FrascoExistente,
  type ModoDuplicados,
} from '@/dominio/csv';
import { idDeFichaFragrantica } from '@/dominio/fragrantica';
import { parecidosValidos } from '@/dominio/parecidos';
import { claveBusqueda, normalizar } from '@/dominio/texto';
import { actualizarFrascoImportado, crearPerfume, resolverFicha } from './perfumes';
import { documentoParaIa, type PerfumeExportable } from '@/dominio/exportacion-ia';
import type { DuracionPercibida, Estacion, Momento } from '@/dominio/tipos';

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

/* ------------------------------------------------------------- importacion */

export interface PrevisualizacionImportacion {
  filas: FilaColeccion[];
  errores: ErrorFila[];
  cabecerasDesconocidas: string[];
  /** Contextos y familias del fichero que no existen todavia. */
  contextosDesconocidos: string[];
  familiasDesconocidas: string[];
  /** Nombres que ya estan en la coleccion, para avisar del duplicado. */
  duplicados: string[];
  /**
   * Lo que cambiaria en cada fila que ya esta en la coleccion si se elige
   * actualizar. `cambios` es `null` cuando la categorizacion ya es la misma.
   */
  actualizaciones: ActualizacionPrevista[];
}

export interface ActualizacionPrevista {
  linea: number;
  nombre: string;
  marca: string;
  /** Cuantos frascos propios se tocarian (mas de uno si estaba repetido). */
  frascos: number;
  cambios: CambiosCategorizacion | null;
}

interface FrascoParaImportar extends FrascoExistente, Categorizacion {}

/**
 * Mis frascos, con lo que hace falta para casarlos con una fila y su
 * categorizacion actual. Los contextos van con el nombre guardado.
 */
async function leerFrascos(db: Db, userId: string): Promise<FrascoParaImportar[]> {
  const perfumes = await db
    .select({
      id: schema.perfume.id,
      clave: schema.ficha.busquedaNormalizada,
      concentracion: schema.ficha.concentracion,
      fragranticaUrl: schema.ficha.fragranticaUrl,
    })
    .from(schema.perfume)
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .where(eq(schema.perfume.userId, userId))
    .orderBy(asc(schema.perfume.creadoEn));

  if (perfumes.length === 0) return [];
  const ids = perfumes.map((p) => p.id);

  const [contextos, estaciones, momentos] = await Promise.all([
    db
      .select({ perfumeId: schema.perfumeContexto.perfumeId, valor: schema.contexto.nombre })
      .from(schema.perfumeContexto)
      .innerJoin(schema.contexto, eq(schema.contexto.id, schema.perfumeContexto.contextoId))
      .where(inArray(schema.perfumeContexto.perfumeId, ids)),
    db
      .select({ perfumeId: schema.perfumeEstacion.perfumeId, valor: schema.perfumeEstacion.estacion })
      .from(schema.perfumeEstacion)
      .where(inArray(schema.perfumeEstacion.perfumeId, ids)),
    db
      .select({ perfumeId: schema.perfumeMomento.perfumeId, valor: schema.perfumeMomento.momento })
      .from(schema.perfumeMomento)
      .where(inArray(schema.perfumeMomento.perfumeId, ids)),
  ]);
  const agrupar = (filas: { perfumeId: string; valor: string }[]) => {
    const mapa = new Map<string, string[]>();
    for (const f of filas) mapa.set(f.perfumeId, [...(mapa.get(f.perfumeId) ?? []), f.valor]);
    return mapa;
  };
  const [ctx, est, mom] = [agrupar(contextos), agrupar(estaciones), agrupar(momentos)];

  return perfumes.map((p) => ({
    id: p.id,
    clave: p.clave,
    concentracion: p.concentracion,
    idFragrantica: p.fragranticaUrl ? idDeFichaFragrantica(p.fragranticaUrl) : null,
    contextos: ctx.get(p.id) ?? [],
    estaciones: est.get(p.id) ?? [],
    momentos: mom.get(p.id) ?? [],
  }));
}

export async function previsualizarImportacion(
  userId: string,
  texto: string,
): Promise<PrevisualizacionImportacion> {
  const analisis = analizarCsvColeccion(texto);
  const db = crearDb();

  const [contextos, familias, misFrascos] = await Promise.all([
    db.select().from(schema.contexto).where(eq(schema.contexto.userId, userId)),
    db.select().from(schema.familia),
    leerFrascos(db, userId),
  ]);

  // El nombre guardado de cada contexto, por su nombre normalizado y su slug.
  const nombreContexto = new Map<string, string>();
  for (const c of contextos) {
    nombreContexto.set(normalizar(c.nombre), c.nombre);
    nombreContexto.set(c.slug, c.nombre);
  }
  const nombresFamilia = new Set(familias.flatMap((f) => [normalizar(f.nombre), f.slug]));

  const contextosDesconocidos = new Set<string>();
  const familiasDesconocidas = new Set<string>();
  const duplicados: string[] = [];
  const actualizaciones: ActualizacionPrevista[] = [];
  const errores = [...analisis.errores];
  const importables: typeof analisis.filas = [];

  for (const fila of analisis.filas) {
    const resueltos = fila.contextos
      .map((c) => nombreContexto.get(normalizar(c)))
      .filter((c): c is string => Boolean(c));
    for (const c of fila.contextos) {
      if (!nombreContexto.has(normalizar(c))) contextosDesconocidos.add(c);
    }
    for (const f of fila.familias) {
      if (!nombresFamilia.has(normalizar(f))) familiasDesconocidas.add(f);
    }

    // El CSV traia contextos, pero ninguno existe en la coleccion: la fila no
    // se puede importar sin saltarse la regla de "minimo un contexto".
    if (resueltos.length === 0) {
      errores.push({
        linea: fila.linea,
        motivo: `Ningún contexto reconocido (${fila.contextos.join(', ')}). Créalo antes de importar.`,
      });
      continue;
    }

    const frascos = frascosQueCasan(fila, misFrascos);
    if (frascos.length > 0) {
      duplicados.push(`${fila.nombre} · ${fila.marca}`);
      const nueva = { contextos: resueltos, estaciones: fila.estaciones, momentos: fila.momentos };
      const cambios =
        frascos.map((f) => compararCategorizacion(f, nueva)).find((c) => c !== null) ?? null;
      actualizaciones.push({
        linea: fila.linea,
        nombre: fila.nombre,
        marca: fila.marca,
        frascos: frascos.length,
        cambios,
      });
    }
    importables.push(fila);
  }

  return {
    ...analisis,
    filas: importables,
    errores: errores.sort((a, b) => a.linea - b.linea),
    contextosDesconocidos: [...contextosDesconocidos],
    familiasDesconocidas: [...familiasDesconocidas],
    duplicados,
    actualizaciones,
  };
}

export interface ResultadoImportacionFinal {
  creados: number;
  /** Filas que han actualizado uno o mas frascos que ya estaban. */
  actualizados: number;
  omitidos: number;
  errores: string[];
}

/**
 * Importa las filas validas.
 *
 * Exige lo mismo que el alta manual: al menos un contexto, una estacion y un
 * momento. Las filas que no llegan se rechazan en la previsualizacion, con su
 * numero de linea y el motivo, antes de tocar la base de datos.
 *
 * Las filas cuyo perfume ya esta en la coleccion siguen `modo`: se omiten, se
 * usan para recategorizar el frasco que hay, o se dan de alta otra vez.
 */
export async function importarColeccion(
  userId: string,
  filas: FilaColeccion[],
  opciones: { modo: ModoDuplicados },
): Promise<ResultadoImportacionFinal> {
  const db = crearDb();
  const [contextos, familias, misFrascos] = await Promise.all([
    db.select().from(schema.contexto).where(eq(schema.contexto.userId, userId)),
    db.select().from(schema.familia),
    leerFrascos(db, userId),
  ]);

  const idContexto = new Map<string, string>();
  for (const c of contextos) {
    idContexto.set(normalizar(c.nombre), c.id);
    idContexto.set(c.slug, c.id);
  }
  const idFamilia = new Map<string, string>();
  for (const f of familias) {
    idFamilia.set(normalizar(f.nombre), f.id);
    idFamilia.set(f.slug, f.id);
  }
  // Las claves dadas de alta en esta misma importacion, para no repetirlas.
  const creadasAhora = new Set<string>();

  const resultado: ResultadoImportacionFinal = {
    creados: 0,
    actualizados: 0,
    omitidos: 0,
    errores: [],
  };

  for (const fila of filas) {
    const clave = claveBusqueda(fila.nombre, fila.marca);
    const notas = [
      ...fila.notasSalida.map((nombre) => ({ nombre, nivel: 'SALIDA' as const })),
      ...fila.notasCorazon.map((nombre) => ({ nombre, nivel: 'CORAZON' as const })),
      ...fila.notasFondo.map((nombre) => ({ nombre, nivel: 'FONDO' as const })),
    ];
    const familiaIds = fila.familias
      .map((f) => idFamilia.get(normalizar(f)))
      .filter((id): id is string => Boolean(id));
    const contextoIds = [
      ...new Set(
        fila.contextos
          .map((c) => idContexto.get(normalizar(c)))
          .filter((id): id is string => Boolean(id)),
      ),
    ];
    const frascos = frascosQueCasan(fila, misFrascos);
    const yaEsta = frascos.length > 0 || creadasAhora.has(clave);

    try {
      if (yaEsta && opciones.modo === 'omitir') {
        resultado.omitidos += 1;
        continue;
      }

      if (yaEsta && opciones.modo === 'actualizar') {
        // Repetida dentro del mismo fichero y dada de alta hace un momento.
        if (frascos.length === 0) {
          resultado.omitidos += 1;
          continue;
        }
        for (const frasco of frascos) {
          await actualizarFrascoImportado(userId, frasco.id, {
            contextoIds,
            estaciones: fila.estaciones as Estacion[],
            momentos: fila.momentos as Momento[],
            estado: fila.estadoIndicado ? fila.estado : undefined,
            volumenMl: fila.volumenMl ?? undefined,
            fechaCompra: fila.fechaCompra ?? undefined,
            valoracion: fila.valoracion ?? undefined,
            notasPersonales: fila.notasPersonales ?? undefined,
            ficha: {
              nombre: fila.nombre,
              marca: fila.marca,
              concentracion: fila.concentracion as never,
              anioLanzamiento: fila.anioLanzamiento,
              fragranticaUrl: fila.fragranticaUrl,
              notas,
              familiaIds,
            },
          });
        }
        resultado.actualizados += 1;
        continue;
      }

      await crearPerfume(userId, {
        nombre: fila.nombre,
        marca: fila.marca,
        concentracion: fila.concentracion as never,
        anioLanzamiento: fila.anioLanzamiento,
        volumenMl: fila.volumenMl,
        fechaCompra: fila.fechaCompra,
        estado: fila.estado,
        valoracion: fila.valoracion,
        notasPersonales: fila.notasPersonales,
        fragranticaUrl: fila.fragranticaUrl,
        // La importacion decide los duplicados con su propio modo.
        confirmarDuplicado: true,
        notas,
        familiaIds,
        contextoIds,
        estaciones: fila.estaciones as Estacion[],
        momentos: fila.momentos as Momento[],
      });
      creadasAhora.add(clave);
      resultado.creados += 1;
    } catch (error) {
      resultado.errores.push(
        `${fila.nombre} · ${fila.marca}: ${error instanceof Error ? error.message : 'error'}`,
      );
    }
  }

  return resultado;
}

/* ------------------------------------------------------------------ backup */

/**
 * Volcado completo. Lo que sale de aqui vuelve a entrar tal cual.
 *
 * Version 2: los perfumes son frascos que apuntan a `fichas`, y la copia lleva
 * las fichas de mis frascos con su piramide y familias. Asi se puede restaurar
 * en otra base, o despues de que otra persona haya cambiado la ficha.
 */
export async function copiaCompleta(userId: string) {
  const db = crearDb();
  const perfumes = await db
    .select()
    .from(schema.perfume)
    .where(eq(schema.perfume.userId, userId));
  const ids = perfumes.map((p) => p.id);
  const fichaIds = [...new Set(perfumes.map((p) => p.fichaId))];
  // Las tablas hijas no llevan `user_id`: se filtran por los perfumes propios
  // en la consulta, no despues, para no leer las filas de las demas cuentas.
  // Con `inArray` vacio no hay consulta valida; sin perfumes no hay hijas.
  const conIds = <T>(consulta: () => Promise<T[]>) =>
    ids.length === 0 ? Promise.resolve([] as T[]) : consulta();

  const [contextos, usos, deseos, ajustes, notas, familias, fichas, fn, ff, pc, pe, pm, wn] =
    await Promise.all([
      db.select().from(schema.contexto).where(eq(schema.contexto.userId, userId)),
      db.select().from(schema.uso).where(eq(schema.uso.userId, userId)),
      db.select().from(schema.wishlist).where(eq(schema.wishlist.userId, userId)),
      db.select().from(schema.ajuste).where(eq(schema.ajuste.userId, userId)),
      db.select().from(schema.nota),
      db.select().from(schema.familia),
      conIds(() => db.select().from(schema.ficha).where(inArray(schema.ficha.id, fichaIds))),
      conIds(() =>
        db.select().from(schema.fichaNota).where(inArray(schema.fichaNota.fichaId, fichaIds)),
      ),
      conIds(() =>
        db.select().from(schema.fichaFamilia).where(inArray(schema.fichaFamilia.fichaId, fichaIds)),
      ),
      conIds(() =>
        db
          .select()
          .from(schema.perfumeContexto)
          .where(inArray(schema.perfumeContexto.perfumeId, ids)),
      ),
      conIds(() =>
        db
          .select()
          .from(schema.perfumeEstacion)
          .where(inArray(schema.perfumeEstacion.perfumeId, ids)),
      ),
      conIds(() =>
        db.select().from(schema.perfumeMomento).where(inArray(schema.perfumeMomento.perfumeId, ids)),
      ),
      // Las notas de fondo de mis deseos, para el aviso de solapamiento.
      db
        .select({
          wishlistId: schema.wishlistNota.wishlistId,
          notaId: schema.wishlistNota.notaId,
          orden: schema.wishlistNota.orden,
        })
        .from(schema.wishlistNota)
        .innerJoin(schema.wishlist, eq(schema.wishlist.id, schema.wishlistNota.wishlistId))
        .where(eq(schema.wishlist.userId, userId)),
    ]);

  return {
    version: 2 as const,
    generado: new Date().toISOString(),
    perfumes,
    fichas,
    fichaNota: fn,
    fichaFamilia: ff,
    contextos,
    usos,
    wishlist: deseos,
    ajustes,
    notas,
    familias,
    perfumeContexto: pc,
    perfumeEstacion: pe,
    perfumeMomento: pm,
    wishlistNota: wn,
  };
}

/**
 * `wishlistNota` es opcional porque las copias anteriores no la llevaban: se
 * restauran igual, solo que sin las notas de fondo de los deseos.
 */
export type Copia = Omit<Awaited<ReturnType<typeof copiaCompleta>>, 'wishlistNota'> & {
  wishlistNota?: Awaited<ReturnType<typeof copiaCompleta>>['wishlistNota'];
};

type FilaFicha = Copia['fichas'][number];

/**
 * Las copias de antes de las fichas compartidas llevaban la ficha dentro de
 * cada perfume y la piramide en `perfumeNota`/`perfumeFamilia`. Se traducen a
 * la forma nueva: una ficha por perfume, con el mismo id, y al restaurar ya se
 * juntan con las que existan.
 */
interface CopiaV1 extends Omit<Copia, 'version' | 'perfumes' | 'fichas' | 'fichaNota' | 'fichaFamilia'> {
  version: 1;
  perfumes: (Omit<Copia['perfumes'][number], 'fichaId' | 'foto'> &
    Pick<FilaFicha, 'nombre' | 'marca' | 'concentracion' | 'anioLanzamiento' | 'fragranticaUrl'>)[];
  perfumeNota: { perfumeId: string; notaId: string; nivel: 'SALIDA' | 'CORAZON' | 'FONDO'; orden: number }[];
  perfumeFamilia: { perfumeId: string; familiaId: string; orden: number }[];
}

export function aVersion2(copia: Copia | CopiaV1): Copia {
  if (copia.version === 2) return copia;
  if (copia.version !== 1) throw new Error('Versión de copia no soportada.');
  const { perfumeNota, perfumeFamilia, ...resto } = copia;
  return {
    ...resto,
    version: 2,
    perfumes: copia.perfumes.map((p) => ({
      id: p.id,
      userId: p.userId,
      fichaId: p.id,
      volumenMl: p.volumenMl,
      fechaCompra: p.fechaCompra,
      estado: p.estado,
      valoracion: p.valoracion,
      notasPersonales: p.notasPersonales,
      foto: null,
      archivado: p.archivado,
      creadoEn: p.creadoEn,
      actualizadoEn: p.actualizadoEn,
    })),
    fichas: copia.perfumes.map((p) => ({
      id: p.id,
      nombre: p.nombre,
      marca: p.marca,
      busquedaNormalizada: claveBusqueda(p.nombre, p.marca),
      concentracion: p.concentracion,
      anioLanzamiento: p.anioLanzamiento,
      fragranticaUrl: p.fragranticaUrl,
      parecidos: null,
      estacionesSugeridas: null,
      momentosSugeridos: null,
      resumen: null,
      fuentes: null,
      deCatalogo: false,
      creadaPor: p.userId,
      creadoEn: p.creadoEn,
      actualizadoEn: p.actualizadoEn,
    })),
    fichaNota: perfumeNota.map(({ perfumeId, ...n }) => ({ ...n, fichaId: perfumeId })),
    fichaFamilia: perfumeFamilia.map(({ perfumeId, ...f }) => ({ ...f, fichaId: perfumeId })),
  };
}

/**
 * Restauracion: reemplaza TODO lo del usuario por lo que traiga la copia.
 * Destructivo a proposito; la pantalla lo confirma antes de llamar aqui.
 *
 * Las fichas no se reemplazan, porque son de todos: cada ficha de la copia se
 * junta con la que ya haya con el mismo nombre, marca y concentracion, y solo
 * se le rellena lo que le falte. Si no existe, se crea.
 */
export async function restaurarCopia(userId: string, entrada: Copia | CopiaV1): Promise<void> {
  // Todo lo que puede fallar se hace ANTES de borrar nada. La copia llega de
  // un fichero: las fechas vienen como texto y una fecha rota tiene que parar
  // la restauracion con la cuenta intacta, no a mitad con la cuenta vacia.
  const copia = conFechas(aVersion2(entrada));
  const db = crearDb();

  // El vocabulario es global: se completa, no se reemplaza.
  if (copia.notas.length > 0) {
    await db.insert(schema.nota).values(copia.notas).onConflictDoNothing();
  }
  if (copia.familias.length > 0) {
    await db.insert(schema.familia).values(copia.familias).onConflictDoNothing();
  }

  // Las notas y familias de la copia se resuelven por nombre y slug, no por
  // id: en otra base la misma nota puede tener otro id.
  const [familiasBase, notasBase] = await Promise.all([
    db.select().from(schema.familia),
    db.select({ id: schema.nota.id, normalizado: schema.nota.nombreNormalizado }).from(schema.nota),
  ]);
  const familiaPorSlug = new Map(familiasBase.map((f) => [f.slug, f.id]));
  const notaPorNormalizado = new Map(notasBase.map((n) => [n.normalizado, n.id]));
  const slugDeFamilia = new Map(copia.familias.map((f) => [f.id, f.slug]));
  const nombreDeNota = new Map(copia.notas.map((n) => [n.id, n.nombre]));
  const notaReal = new Map(
    copia.notas.map((n) => [n.id, notaPorNormalizado.get(n.nombreNormalizado)]),
  );

  // Las fichas son de todos: resolverlas solo junta o crea, nunca quita nada,
  // asi que tambien va antes de borrar lo propio.
  const fichaReal = new Map<string, string>();
  for (const ficha of copia.fichas) {
    const notas = copia.fichaNota
      .filter((n) => n.fichaId === ficha.id)
      .sort((a, b) => a.orden - b.orden)
      .map((n) => ({ nombre: nombreDeNota.get(n.notaId) ?? '', nivel: n.nivel, orden: n.orden }))
      .filter((n) => n.nombre);
    const familiaIds = copia.fichaFamilia
      .filter((f) => f.fichaId === ficha.id)
      .sort((a, b) => a.orden - b.orden)
      .map((f) => familiaPorSlug.get(slugDeFamilia.get(f.familiaId) ?? ''))
      .filter((id): id is string => Boolean(id));
    fichaReal.set(
      ficha.id,
      await resolverFicha(userId, {
        nombre: ficha.nombre,
        marca: ficha.marca,
        concentracion: ficha.concentracion,
        anioLanzamiento: ficha.anioLanzamiento,
        fragranticaUrl: ficha.fragranticaUrl,
        // La copia viene de un fichero y la ficha es de todos: lo que no tenga
        // la forma esperada se queda fuera. Las copias de antes no lo llevan.
        parecidos: parecidosValidos(ficha.parecidos),
        notas,
        familiaIds,
      }),
    );
  }

  const conUsuario = <T extends object>(filas: T[]) => filas.map((f) => ({ ...f, userId }));

  /*
   * Las filas que cuelgan de un perfume o de un contexto solo entran si ese
   * perfume o contexto viene en la misma copia. El `user_id` de perfumes,
   * contextos y usos se fuerza al de la sesion, pero las tablas hijas no lo
   * tienen: una copia manipulada podria meter contextos o usos en los
   * perfumes de otra cuenta con solo poner sus ids.
   */
  const perfumes = copia.perfumes
    .filter((p) => fichaReal.has(p.fichaId))
    .map((p) => ({ ...p, fichaId: fichaReal.get(p.fichaId)! }));
  const perfumesCopia = new Set(perfumes.map((p) => p.id));
  const contextosCopia = new Set(copia.contextos.map((c) => c.id));
  const deMisPerfumes = <T extends { perfumeId: string }>(filas: T[]) =>
    filas.filter((f) => perfumesCopia.has(f.perfumeId));
  const perfumeEstacion = deMisPerfumes(copia.perfumeEstacion);
  const perfumeMomento = deMisPerfumes(copia.perfumeMomento);
  const perfumeContexto = deMisPerfumes(copia.perfumeContexto).filter((f) =>
    contextosCopia.has(f.contextoId),
  );
  const usos = deMisPerfumes(copia.usos).filter((u) => contextosCopia.has(u.contextoId));
  const deseos = copia.wishlist.map((d) =>
    d.convertidoAPerfumeId && !perfumesCopia.has(d.convertidoAPerfumeId)
      ? { ...d, convertidoAPerfumeId: null }
      : d,
  );
  const deseosCopia = new Set(deseos.map((d) => d.id));
  const wishlistNota = (copia.wishlistNota ?? [])
    .filter((n) => deseosCopia.has(n.wishlistId))
    .map((n) => ({ ...n, notaId: notaReal.get(n.notaId) }))
    .filter((n): n is typeof n & { notaId: string } => Boolean(n.notaId));

  // Borrar lo propio y meter lo de la copia, en una sola transaccion: si algo
  // falla a mitad, la cuenta se queda como estaba.
  const misPerfumes = (q: Db) =>
    q.select({ id: schema.perfume.id }).from(schema.perfume).where(eq(schema.perfume.userId, userId));

  await enUnaTransaccion((q) => [
    // Orden inverso al de las dependencias: primero lo que apunta a otros.
    q.delete(schema.uso).where(eq(schema.uso.userId, userId)),
    q.delete(schema.wishlist).where(eq(schema.wishlist.userId, userId)),
    q.delete(schema.recomendacionDescarte).where(eq(schema.recomendacionDescarte.userId, userId)),
    q.delete(schema.perfumeContexto).where(inArray(schema.perfumeContexto.perfumeId, misPerfumes(q))),
    q.delete(schema.perfumeEstacion).where(inArray(schema.perfumeEstacion.perfumeId, misPerfumes(q))),
    q.delete(schema.perfumeMomento).where(inArray(schema.perfumeMomento.perfumeId, misPerfumes(q))),
    q.delete(schema.perfume).where(eq(schema.perfume.userId, userId)),
    q.delete(schema.contexto).where(eq(schema.contexto.userId, userId)),
    q.delete(schema.ajuste).where(eq(schema.ajuste.userId, userId)),

    ...(copia.contextos.length ? [q.insert(schema.contexto).values(conUsuario(copia.contextos))] : []),
    ...(perfumes.length ? [q.insert(schema.perfume).values(conUsuario(perfumes))] : []),
    ...(perfumeContexto.length ? [q.insert(schema.perfumeContexto).values(perfumeContexto)] : []),
    ...(perfumeEstacion.length ? [q.insert(schema.perfumeEstacion).values(perfumeEstacion)] : []),
    ...(perfumeMomento.length ? [q.insert(schema.perfumeMomento).values(perfumeMomento)] : []),
    ...(usos.length ? [q.insert(schema.uso).values(conUsuario(usos))] : []),
    ...(deseos.length ? [q.insert(schema.wishlist).values(conUsuario(deseos))] : []),
    ...(wishlistNota.length ? [q.insert(schema.wishlistNota).values(wishlistNota)] : []),
    ...(copia.ajustes.length ? [q.insert(schema.ajuste).values(conUsuario(copia.ajustes))] : []),
  ]);
}

/** Campos de fecha y hora que llevan las filas de una copia. */
const CAMPOS_FECHA = ['creadoEn', 'actualizadoEn'] as const;

/**
 * Devuelve la copia con las fechas como `Date`. `JSON.parse` las deja en
 * texto, y Drizzle espera un `Date` en las columnas `timestamp`: sin esto, la
 * primera insercion fallaba con «toISOString is not a function».
 */
function conFechas(copia: Copia): Copia {
  const revivir = <T>(filas: T[], tabla: string): T[] =>
    filas.map((fila) => {
      const nueva: Record<string, unknown> = { ...(fila as Record<string, unknown>) };
      for (const campo of CAMPOS_FECHA) {
        const valor = nueva[campo];
        if (valor === undefined || valor === null || valor instanceof Date) continue;
        const fecha = new Date(valor as string);
        if (typeof valor !== 'string' || Number.isNaN(fecha.getTime())) {
          throw new Error(`Copia no válida: «${String(valor)}» no es una fecha (${tabla}).`);
        }
        nueva[campo] = fecha;
      }
      return nueva as T;
    });

  return {
    ...copia,
    // Las copias de cuando los decants se llamaban muestras dicen MUESTRA.
    perfumes: revivir(copia.perfumes, 'perfumes').map((p) =>
      (p.estado as string) === 'MUESTRA' ? { ...p, estado: 'DECANT' as const } : p,
    ),
    fichas: revivir(copia.fichas, 'fichas'),
    contextos: revivir(copia.contextos, 'contextos'),
    usos: revivir(copia.usos, 'usos'),
    wishlist: revivir(copia.wishlist, 'wishlist'),
    ajustes: revivir(copia.ajustes, 'ajustes'),
    notas: revivir(copia.notas, 'notas'),
    familias: revivir(copia.familias, 'familias'),
  };
}
