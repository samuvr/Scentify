/**
 * Seccion 8 — Consultas de estadisticas.
 *
 * Los perfumes LO_TUVE cuentan aqui con su historial completo, aunque esten
 * fuera de las recomendaciones (regla 4.2). El unico filtro por estado es el
 * de "sin usar en el periodo" (y el total de la rotacion), donde solo tiene
 * sentido mirar lo que tengo: los frascos LO_TENGO y los decants sin gastar.
 */
import 'server-only';
import { and, asc, desc, eq, gte, inArray, lte, sql, type SQL } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import {
  compararIndicadores,
  indiceRotacion,
  periodoAnterior,
  type Comparacion,
  type DesgloseAcierto,
  type Indicadores,
  type RangoFechas,
} from '@/dominio/estadisticas';
import type { DuracionPercibida, EstadoPerfume, Estacion, Momento } from '@/dominio/tipos';

/** Lo que se tiene hoy: los frascos y los decants que no se han acabado. */
const LO_QUE_TENGO: EstadoPerfume[] = ['LO_TENGO', 'DECANT'];

export interface FiltrosEstadisticas {
  momento?: Momento;
  contextoId?: string;
}

function condicionesUso(userId: string, rango: RangoFechas, filtros: FiltrosEstadisticas): SQL[] {
  const u = schema.uso;
  const lista: SQL[] = [
    eq(u.userId, userId),
    gte(u.fecha, rango.desde),
    lte(u.fecha, rango.hasta),
  ];
  if (filtros.momento) lista.push(eq(u.momento, filtros.momento));
  if (filtros.contextoId) lista.push(eq(u.contextoId, filtros.contextoId));
  return lista;
}

/** Indicadores agregados de un rango, para el propio periodo y para comparar. */
async function indicadoresDe(
  userId: string,
  rango: RangoFechas,
  filtros: FiltrosEstadisticas,
  totalColeccion: Promise<number>,
): Promise<Indicadores> {
  const db = crearDb();
  const u = schema.uso;
  const consulta = db
    .select({
      usos: sql<number>`count(*)::int`,
      perfumesDistintos: sql<number>`count(distinct ${u.perfumeId})::int`,
      totales: sql<number>`count(*) filter (where ${u.idoneidadPct} = 100)::int`,
    })
    .from(u)
    .where(and(...condicionesUso(userId, rango, filtros)));
  const [[fila], total] = await Promise.all([consulta, totalColeccion]);

  const usos = fila?.usos ?? 0;
  return {
    usos,
    perfumesDistintos: fila?.perfumesDistintos ?? 0,
    rotacion: indiceRotacion(fila?.perfumesDistintos ?? 0, total),
    tasaAcierto: usos === 0 ? 0 : Math.round((100 * (fila?.totales ?? 0)) / usos),
  };
}

export interface Estadisticas {
  indicadores: Indicadores;
  comparativa: Record<keyof Indicadores, Comparacion>;
  ranking: { id: string; nombre: string; marca: string; usos: number }[];
  sinUsar: { id: string; nombre: string; marca: string; ultimoUso: string | null }[];
  porFamilia: { nombre: string; usos: number }[];
  porNota: { nombre: string; usos: number }[];
  porContexto: { nombre: string; usos: number }[];
  porMomento: { momento: Momento; usos: number }[];
  heatmap: Map<string, number>;
  promedios: {
    spraysMedios: number | null;
    duracionMasFrecuente: DuracionPercibida | null;
    valoracionMedia: number | null;
  };
  porEstacion: { estacion: Estacion; usos: number }[];
  totalColeccion: number;
  /** De donde sale la tasa de acierto: aciertos y en que eje fallo el resto. */
  desgloseAcierto: DesgloseAcierto;
  /** Los perfumes con mas usos que no encajaban del todo, para ir a corregirlos. */
  masFallados: { id: string; nombre: string; marca: string; fallos: number }[];
}

export async function calcularEstadisticas(
  userId: string,
  rango: RangoFechas,
  filtros: FiltrosEstadisticas = {},
): Promise<Estadisticas> {
  const db = crearDb();
  const u = schema.uso;
  const p = schema.perfume;
  const f = schema.ficha;
  const donde = and(...condicionesUso(userId, rango, filtros));

  // El denominador de la rotacion es lo que tengo, no lo que tuve.
  const contando = db
    .select({ total: sql<number>`count(*)::int` })
    .from(p)
    .where(and(eq(p.userId, userId), inArray(p.estado, LO_QUE_TENGO), eq(p.archivado, false)))
    .then(([conteo]) => conteo?.total ?? 0);

  const anterior = periodoAnterior(rango);

  const [
    totalColeccion,
    indicadores,
    indicadoresAnteriores,
    ranking,
    porFamilia,
    porNota,
    porContexto,
    porMomento,
    porEstacion,
    diasConRegistro,
    promedios,
    [desglose],
    masFallados,
  ] = await Promise.all([
    contando,
    indicadoresDe(userId, rango, filtros, contando),
    indicadoresDe(userId, anterior, filtros, contando),

    db
      .select({
        id: p.id,
        nombre: f.nombre,
        marca: f.marca,
        usos: sql<number>`count(*)::int`,
      })
      .from(u)
      .innerJoin(p, eq(p.id, u.perfumeId))
      .innerJoin(f, eq(f.id, p.fichaId))
      .where(donde)
      .groupBy(p.id, f.nombre, f.marca)
      .orderBy(desc(sql`count(*)`), asc(f.nombre)),

    db
      .select({ nombre: schema.familia.nombre, usos: sql<number>`count(*)::int` })
      .from(u)
      .innerJoin(p, eq(p.id, u.perfumeId))
      .innerJoin(schema.fichaFamilia, eq(schema.fichaFamilia.fichaId, p.fichaId))
      .innerJoin(schema.familia, eq(schema.familia.id, schema.fichaFamilia.familiaId))
      .where(donde)
      .groupBy(schema.familia.nombre)
      .orderBy(desc(sql`count(*)`)),

    db
      .select({ nombre: schema.nota.nombre, usos: sql<number>`count(*)::int` })
      .from(u)
      .innerJoin(p, eq(p.id, u.perfumeId))
      .innerJoin(schema.fichaNota, eq(schema.fichaNota.fichaId, p.fichaId))
      .innerJoin(schema.nota, eq(schema.nota.id, schema.fichaNota.notaId))
      .where(donde)
      .groupBy(schema.nota.nombre)
      .orderBy(desc(sql`count(*)`))
      .limit(15),

    db
      .select({ nombre: schema.contexto.nombre, usos: sql<number>`count(*)::int` })
      .from(u)
      .innerJoin(schema.contexto, eq(schema.contexto.id, u.contextoId))
      .where(donde)
      .groupBy(schema.contexto.nombre)
      .orderBy(desc(sql`count(*)`)),

    db
      .select({ momento: u.momento, usos: sql<number>`count(*)::int` })
      .from(u)
      .where(donde)
      .groupBy(u.momento),

    db
      .select({ estacion: u.estacionEfectiva, usos: sql<number>`count(*)::int` })
      .from(u)
      .where(donde)
      .groupBy(u.estacionEfectiva),

    db
      .select({ fecha: sql<string>`${u.fecha}::text`, registros: sql<number>`count(*)::int` })
      .from(u)
      .where(donde)
      .groupBy(u.fecha),

    db
      .select({
        spraysMedios: sql<number | null>`round(avg(${u.sprays}))::int`,
        duracionMasFrecuente: sql<DuracionPercibida | null>`
          mode() within group (order by ${u.duracionPercibida})
        `,
        valoracionMedia: sql<number | null>`round(avg(${u.valoracionDia})::numeric, 1)::float8`,
      })
      .from(u)
      .where(donde),

    db
      .select({
        usos: sql<number>`count(*)::int`,
        aciertos: sql<number>`count(*) filter (where ${u.idoneidadPct} = 100)::int`,
        fallosContexto: sql<number>`count(*) filter (where (${u.idoneidadDetalle}->>'contexto')::boolean is false)::int`,
        fallosMomento: sql<number>`count(*) filter (where (${u.idoneidadDetalle}->>'momento')::boolean is false)::int`,
        fallosEstacion: sql<number>`count(*) filter (where (${u.idoneidadDetalle}->>'estacion')::boolean is false)::int`,
      })
      .from(u)
      .where(donde),

    db
      .select({
        id: p.id,
        nombre: f.nombre,
        marca: f.marca,
        fallos: sql<number>`count(*)::int`,
      })
      .from(u)
      .innerJoin(p, eq(p.id, u.perfumeId))
      .innerJoin(f, eq(f.id, p.fichaId))
      .where(and(donde, sql`${u.idoneidadPct} < 100`))
      .groupBy(p.id, f.nombre, f.marca)
      .orderBy(desc(sql`count(*)`), asc(f.nombre))
      .limit(5),
  ]);

  // Sin usar en el periodo: en coleccion y con cero registros en el rango,
  // ordenados por lo que llevan sin ponerse (los nunca usados, primero).
  // Con filtro de momento o contexto, «sin usar» es sin usar ASI: antes se
  // ignoraban y la lista no respondia a lo que se habia pedido.
  const delFiltro = sql.join(
    [
      sql`true`,
      ...(filtros.momento ? [sql`${u.momento} = ${filtros.momento}`] : []),
      ...(filtros.contextoId ? [sql`${u.contextoId} = ${filtros.contextoId}`] : []),
    ],
    sql` and `,
  );
  const sinUsar = await db
    .select({
      id: p.id,
      nombre: f.nombre,
      marca: f.marca,
      ultimoUso: sql<string | null>`(
        select max(fecha)::text from ${u} where ${u.perfumeId} = ${p.id} and ${delFiltro}
      )`,
    })
    .from(p)
    .innerJoin(f, eq(f.id, p.fichaId))
    .where(
      and(
        eq(p.userId, userId),
        inArray(p.estado, LO_QUE_TENGO),
        eq(p.archivado, false),
        sql`not exists (
          select 1 from ${u}
          where ${u.perfumeId} = ${p.id}
            and ${u.fecha} between ${rango.desde} and ${rango.hasta}
            and ${delFiltro}
        )`,
      ),
    )
    .orderBy(
      sql`(select max(fecha) from ${u} where ${u.perfumeId} = ${p.id} and ${delFiltro}) asc nulls first`,
      asc(f.nombre),
    );

  return {
    indicadores,
    comparativa: compararIndicadores(indicadores, indicadoresAnteriores),
    ranking,
    sinUsar,
    porFamilia,
    porNota,
    porContexto,
    porMomento,
    porEstacion,
    heatmap: new Map(diasConRegistro.map((d) => [d.fecha, d.registros])),
    promedios: {
      spraysMedios: promedios[0]?.spraysMedios ?? null,
      duracionMasFrecuente: promedios[0]?.duracionMasFrecuente ?? null,
      valoracionMedia: promedios[0]?.valoracionMedia ?? null,
    },
    totalColeccion,
    desgloseAcierto: desglose ?? {
      usos: 0,
      aciertos: 0,
      fallosContexto: 0,
      fallosMomento: 0,
      fallosEstacion: 0,
    },
    masFallados,
  };
}
