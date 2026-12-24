/**
 * Capa de lectura. Todo lo que las pantallas necesitan saber de la base de datos.
 *
 * Las consultas devuelven las formas que espera el dominio (`PerfumeCandidato`,
 * `PerfumeIdoneidad`, `PromediosPerfume`) para que la logica pura no tenga que
 * conocer el esquema.
 */
import 'server-only';
import { and, asc, desc, eq, getTableColumns, gte, inArray, like, lte, ne, sql } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import { idDeFichaFragrantica } from '@/dominio/fragrantica';
import { fotoDePerfume } from '@/dominio/foto';
import { parecidosValidos } from '@/dominio/parecidos';
import { sentidoPorDefecto, type OrdenColeccion, type SentidoOrden } from '@/dominio/orden-coleccion';
import {
  admiteMomento,
  DIAS_FRECUENCIA_REAL,
  frecuenciaReal,
  momentosDe,
  type FrecuenciaReal,
} from '@/dominio/contextos';
import type { PerfumeConNotas } from '@/dominio/parecido-notas';
import type { PerfumeCandidato } from '@/dominio/recomendacion';
import {
  esDecant,
  type DuracionPercibida,
  type Estacion,
  type EstadoPerfume,
  type Momento,
  type PerfumeIdoneidad,
  type PromediosPerfume,
} from '@/dominio/tipos';
import {
  MINIMO_CARACTERES_BUSQUEDA,
  normalizar,
  palabrasDeBusqueda,
} from '@/dominio/texto';

/**
 * Condicion de busqueda por palabras sueltas: cada una tiene que estar en la
 * clave normalizada, en cualquier orden. Antes era una subcadena literal de
 * «nombre marca» y «lattafa khamrah» o «club nuit» no encontraban nada. Se
 * mira tambien la clave sin espacios para que «9pm» encuentre «9 PM».
 */
/** Escapa los comodines de LIKE en un texto que se busca tal cual. */
function escaparLike(texto: string): string {
  return texto.replace(/[\\%_]/g, (c) => `\\${c}`);
}

function coincidePorPalabras(columna: typeof schema.ficha.busquedaNormalizada, texto: string) {
  const palabras = palabrasDeBusqueda(texto).map((p) => p.replace(/[\\%_]/g, (c) => `\\${c}`));
  return and(
    ...palabras.map(
      (p) => sql`(${columna} ilike ${`%${p}%`} or replace(${columna}, ' ', '') ilike ${`%${p}%`})`,
    ),
  );
}

/* ------------------------------------------------------------- contextos */

export async function listarContextos(userId: string) {
  const db = crearDb();
  return db
    .select()
    .from(schema.contexto)
    .where(and(eq(schema.contexto.userId, userId), eq(schema.contexto.archivado, false)))
    .orderBy(asc(schema.contexto.orden));
}

/* -------------------------------------------- agregados por perfume (4.3) */

/**
 * Subconsultas de historial, reutilizadas por la recomendacion y por la ficha.
 * Se calculan en SQL para no traerse el historial entero a memoria.
 */
function agregadosDeUso(userId: string) {
  const u = schema.uso;
  return crearDb()
    .select({
      perfumeId: u.perfumeId,
      vecesUsado: sql<number>`count(*)::int`.as('veces_usado'),
      ultimoUso: sql<string | null>`max(${u.fecha})::text`.as('ultimo_uso'),
      spraysHabituales: sql<number | null>`round(avg(${u.sprays}))::int`.as('sprays_habituales'),
      valoracionMedia: sql<number | null>`round(avg(${u.valoracionDia})::numeric, 1)::float8`.as(
        'valoracion_media',
      ),
      duracionEsperada: sql<DuracionPercibida | null>`
        mode() within group (order by ${u.duracionPercibida})
      `.as('duracion_esperada'),
    })
    .from(u)
    .where(eq(u.userId, userId))
    .groupBy(u.perfumeId)
    .as('agregados');
}

/** Las tres listas N:M de un perfume, en un solo viaje por tabla. */
export async function marcasDePerfume(perfumeIds: string[]) {
  const vacio = {
    contextos: new Map<string, string[]>(),
    estaciones: new Map<string, Estacion[]>(),
    momentos: new Map<string, Momento[]>(),
  };
  if (perfumeIds.length === 0) return vacio;

  const db = crearDb();
  const [contextos, estaciones, momentos] = await Promise.all([
    db
      .select()
      .from(schema.perfumeContexto)
      .where(inArray(schema.perfumeContexto.perfumeId, perfumeIds)),
    db
      .select()
      .from(schema.perfumeEstacion)
      .where(inArray(schema.perfumeEstacion.perfumeId, perfumeIds)),
    db
      .select()
      .from(schema.perfumeMomento)
      .where(inArray(schema.perfumeMomento.perfumeId, perfumeIds)),
  ]);

  const agrupar = <T>(filas: { perfumeId: string }[], valor: (f: never) => T) => {
    const mapa = new Map<string, T[]>();
    for (const fila of filas) {
      const lista = mapa.get(fila.perfumeId) ?? [];
      lista.push(valor(fila as never));
      mapa.set(fila.perfumeId, lista);
    }
    return mapa;
  };

  return {
    contextos: agrupar<string>(contextos, (f: { contextoId: string }) => f.contextoId),
    estaciones: agrupar<Estacion>(estaciones, (f: { estacion: Estacion }) => f.estacion),
    momentos: agrupar<Momento>(momentos, (f: { momento: Momento }) => f.momento),
  };
}

/* ----------------------------------------------------------- recomendacion */

/**
 * Toda la coleccion en la forma que espera el motor de recomendacion.
 * Los filtros duros los aplica el dominio, no la consulta, para que el mismo
 * dato sirva tambien a la deteccion de huecos de la fase 2.
 */
export async function candidatosParaRecomendar(
  userId: string,
  /** Solo este, para la ficha de un perfume. */
  perfumeId?: string,
): Promise<PerfumeCandidato[]> {
  const db = crearDb();
  const agregados = agregadosDeUso(userId);

  const perfumes = await db
    .select({
      id: schema.perfume.id,
      nombre: schema.ficha.nombre,
      marca: schema.ficha.marca,
      estado: schema.perfume.estado,
      archivado: schema.perfume.archivado,
      vecesUsado: agregados.vecesUsado,
      ultimoUso: agregados.ultimoUso,
      spraysHabituales: agregados.spraysHabituales,
      valoracionMedia: agregados.valoracionMedia,
      duracionEsperada: agregados.duracionEsperada,
    })
    .from(schema.perfume)
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .leftJoin(agregados, eq(agregados.perfumeId, schema.perfume.id))
    .where(
      and(
        eq(schema.perfume.userId, userId),
        perfumeId ? eq(schema.perfume.id, perfumeId) : undefined,
      ),
    );

  const marcas = await marcasDePerfume(perfumes.map((p) => p.id));

  return perfumes.map((p) => ({
    id: p.id,
    nombre: p.nombre,
    marca: p.marca,
    estado: p.estado,
    archivado: p.archivado,
    momentos: marcas.momentos.get(p.id) ?? [],
    contextos: marcas.contextos.get(p.id) ?? [],
    estaciones: marcas.estaciones.get(p.id) ?? [],
    ultimoUso: p.ultimoUso ?? null,
    vecesUsado: p.vecesUsado ?? 0,
    promedios: {
      spraysHabituales: p.spraysHabituales ?? null,
      duracionEsperada: p.duracionEsperada ?? null,
      valoracionMedia: p.valoracionMedia ?? null,
    },
  }));
}

/** Ids descartados hoy con el boton "Otro" (seccion 7.2). */
export async function descartesDeHoy(userId: string, hoy: string): Promise<string[]> {
  const db = crearDb();
  const filas = await db
    .select({ perfumeId: schema.recomendacionDescarte.perfumeId })
    .from(schema.recomendacionDescarte)
    .where(
      and(
        eq(schema.recomendacionDescarte.userId, userId),
        eq(schema.recomendacionDescarte.fecha, hoy),
      ),
    );
  return filas.map((f) => f.perfumeId);
}

/* ---------------------------------------------------------------- perfume */

export async function marcasParaIdoneidad(
  perfumeId: string,
): Promise<PerfumeIdoneidad> {
  const marcas = await marcasDePerfume([perfumeId]);
  return {
    momentos: marcas.momentos.get(perfumeId) ?? [],
    contextos: marcas.contextos.get(perfumeId) ?? [],
    estaciones: marcas.estaciones.get(perfumeId) ?? [],
  };
}

export async function promediosDePerfume(
  userId: string,
  perfumeId: string,
): Promise<PromediosPerfume & { vecesUsado: number; ultimoUso: string | null }> {
  const db = crearDb();
  const u = schema.uso;
  const [fila] = await db
    .select({
      vecesUsado: sql<number>`count(*)::int`,
      ultimoUso: sql<string | null>`max(${u.fecha})::text`,
      spraysHabituales: sql<number | null>`round(avg(${u.sprays}))::int`,
      valoracionMedia: sql<number | null>`round(avg(${u.valoracionDia})::numeric, 1)::float8`,
      duracionEsperada: sql<DuracionPercibida | null>`
        mode() within group (order by ${u.duracionPercibida})
      `,
    })
    .from(u)
    .where(and(eq(u.userId, userId), eq(u.perfumeId, perfumeId)));

  return {
    vecesUsado: fila?.vecesUsado ?? 0,
    ultimoUso: fila?.ultimoUso ?? null,
    spraysHabituales: fila?.spraysHabituales ?? null,
    valoracionMedia: fila?.valoracionMedia ?? null,
    duracionEsperada: fila?.duracionEsperada ?? null,
  };
}

/* ------------------------------------------------------- busqueda (6.1) */

/**
 * Busqueda del registro diario: desde el tercer caracter, por nombre y marca,
 * insensible a acentos y mayusculas, solo perfumes no archivados.
 */
export async function buscarEnColeccion(userId: string, texto: string, limite = 8) {
  const consulta = normalizar(texto);
  if (consulta.length < MINIMO_CARACTERES_BUSQUEDA) return [];

  const db = crearDb();
  return db
    .select({
      id: schema.perfume.id,
      nombre: schema.ficha.nombre,
      marca: schema.ficha.marca,
      estado: schema.perfume.estado,
    })
    .from(schema.perfume)
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .where(
      and(
        eq(schema.perfume.userId, userId),
        eq(schema.perfume.archivado, false),
        coincidePorPalabras(schema.ficha.busquedaNormalizada, consulta),
      ),
    )
    .orderBy(asc(schema.ficha.nombre))
    .limit(limite);
}

/** Accesos rapidos del registro diario: los 5 usados mas recientemente. */
export async function usadosRecientemente(userId: string, limite = 5) {
  const db = crearDb();
  const u = schema.uso;
  return db
    .select({
      id: schema.perfume.id,
      nombre: schema.ficha.nombre,
      marca: schema.ficha.marca,
      ultimoUso: sql<string>`max(${u.fecha})::text`,
      // Para el registro de un toque: los sprays van con la media de siempre.
      spraysHabituales: sql<number | null>`round(avg(${u.sprays}))::int`,
    })
    .from(u)
    .innerJoin(schema.perfume, eq(schema.perfume.id, u.perfumeId))
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .where(and(eq(u.userId, userId), eq(schema.perfume.archivado, false)))
    .groupBy(schema.perfume.id, schema.ficha.nombre, schema.ficha.marca)
    .orderBy(desc(sql`max(${u.fecha})`))
    .limit(limite);
}

/**
 * La coleccion activa en version ligera, para buscar en el propio movil desde
 * Hoy. Son de 20 a 200 filas y van dentro del HTML que guarda el service
 * worker: sin conexion, el buscador sigue encontrando cualquier frasco, no
 * solo los accesos rapidos.
 */
export async function coleccionParaRegistro(userId: string) {
  const db = crearDb();
  const u = schema.uso;
  return db
    .select({
      id: schema.perfume.id,
      nombre: schema.ficha.nombre,
      marca: schema.ficha.marca,
      clave: schema.ficha.busquedaNormalizada,
      // Los decants tambien se buscan: se registran igual que un frasco.
      decant: sql<boolean>`${schema.perfume.estado} in ('DECANT', 'DECANT_GASTADO')`,
      spraysHabituales: sql<number | null>`(
        select round(avg(${u.sprays}))::int from ${u}
        where ${u.perfumeId} = ${schema.perfume.id} and ${u.userId} = ${userId}
      )`,
    })
    .from(schema.perfume)
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .where(and(eq(schema.perfume.userId, userId), eq(schema.perfume.archivado, false)))
    .orderBy(asc(schema.ficha.nombre));
}

/** Boton "Repetir el de ayer". */
export async function usoDeAyer(userId: string, ayer: string) {
  const db = crearDb();
  const [fila] = await db
    .select({
      perfumeId: schema.uso.perfumeId,
      nombre: schema.ficha.nombre,
      marca: schema.ficha.marca,
      momento: schema.uso.momento,
      contextoId: schema.uso.contextoId,
      contexto: schema.contexto.nombre,
      sprays: schema.uso.sprays,
    })
    .from(schema.uso)
    .innerJoin(schema.perfume, eq(schema.perfume.id, schema.uso.perfumeId))
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .innerJoin(schema.contexto, eq(schema.contexto.id, schema.uso.contextoId))
    .where(and(eq(schema.uso.userId, userId), eq(schema.uso.fecha, ayer)))
    .orderBy(desc(schema.uso.creadoEn))
    .limit(1);
  return fila ?? null;
}

/**
 * «Lo de siempre» del aviso de la noche: el perfume que mas te has puesto
 * desde `desde`, con su momento y su contexto mas frecuentes y su media de
 * sprays. Solo entre los que sigues teniendo.
 */
/** Ventana de «lo de siempre»: el mas usado de los ultimos 30 dias. */
export const DIAS_HABITUAL = 30;

export async function perfumeHabitual(userId: string, desde: string) {
  const db = crearDb();
  const u = schema.uso;
  const [fila] = await db
    .select({
      perfumeId: u.perfumeId,
      nombre: schema.ficha.nombre,
      momento: sql<Momento>`mode() within group (order by ${u.momento})`,
      contextoId: sql<string>`mode() within group (order by ${u.contextoId})`,
      sprays: sql<number | null>`round(avg(${u.sprays}))::int`,
    })
    .from(u)
    .innerJoin(schema.perfume, eq(schema.perfume.id, u.perfumeId))
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .where(
      and(
        eq(u.userId, userId),
        gte(u.fecha, desde),
        inArray(schema.perfume.estado, ['LO_TENGO', 'DECANT']),
        eq(schema.perfume.archivado, false),
      ),
    )
    .groupBy(u.perfumeId, schema.ficha.nombre)
    .orderBy(desc(sql`count(*)`), desc(sql`max(${u.fecha})`))
    .limit(1);
  if (!fila) return null;
  const [contexto] = await db
    .select({
      nombre: schema.contexto.nombre,
      atemporal: schema.contexto.atemporal,
      momentos: schema.contexto.momentos,
    })
    .from(schema.contexto)
    .where(eq(schema.contexto.id, fila.contextoId))
    .limit(1);
  // Momento y contexto salen de modas separadas: si el contexto no existe en
  // ese momento (la oficina de noche), manda el contexto.
  const momento =
    contexto && !admiteMomento(contexto, fila.momento) ? momentosDe(contexto)[0]! : fila.momento;
  return { ...fila, momento, contexto: contexto?.nombre ?? '' };
}

/**
 * Contexto que mas se usa en este momento del dia y en este tipo de dia
 * (laborable o fin de semana). Es el valor por defecto del registro: el martes
 * por la manana suele ser Oficina, el sabado por la noche no.
 *
 * Cae al contexto mas usado en ese momento sin mirar el dia, y si no hay
 * historial devuelve null para que se use el primero de la lista.
 */
export async function contextoHabitual(
  userId: string,
  momento: Momento,
  finDeSemana: boolean,
): Promise<string | null> {
  const db = crearDb();
  const u = schema.uso;
  // isodow: 6 sabado, 7 domingo.
  const esFinde = sql`(extract(isodow from ${u.fecha}) >= 6)`;
  const [fila] = await db
    .select({ contextoId: u.contextoId })
    .from(u)
    .where(and(eq(u.userId, userId), eq(u.momento, momento)))
    .groupBy(u.contextoId)
    .orderBy(
      desc(sql`count(*) filter (where ${esFinde} = ${finDeSemana}::boolean)`),
      desc(sql`count(*)`),
      desc(sql`max(${u.fecha})`),
    )
    .limit(1);
  return fila?.contextoId ?? null;
}

/** Aviso de posible duplicado: mismo perfume, misma fecha (seccion 6.1). */
export async function yaRegistradoEse(
  userId: string,
  perfumeId: string,
  fecha: string,
): Promise<boolean> {
  const db = crearDb();
  const [fila] = await db
    .select({ id: schema.uso.id })
    .from(schema.uso)
    .where(
      and(
        eq(schema.uso.userId, userId),
        eq(schema.uso.perfumeId, perfumeId),
        eq(schema.uso.fecha, fecha),
      ),
    )
    .limit(1);
  return Boolean(fila);
}

/* -------------------------------------------------------------- coleccion */

export interface FiltrosColeccion {
  texto?: string;
  /**
   * La pestaña: los frascos (lo que tengo y lo que tuve) o los decants (en
   * uso y gastados). Nunca se mezclan. Por defecto, los frascos.
   */
  tipo?: 'frascos' | 'decants';
  /** Un estado concreto dentro de la pestaña. */
  estado?: EstadoPerfume;
  marca?: string;
  familiaId?: string;
  notaId?: string;
  estacion?: Estacion;
  contextoId?: string;
  momento?: Momento;
  valoracionMinima?: number;
  incluirArchivados?: boolean;
  orden?: OrdenColeccion;
  /** Sin sentido, el natural de cada orden: ver `sentidoPorDefecto`. */
  sentido?: SentidoOrden;
}

export async function listarColeccion(userId: string, filtros: FiltrosColeccion = {}) {
  const db = crearDb();
  const agregados = agregadosDeUso(userId);
  const p = schema.perfume;
  const f = schema.ficha;

  const condiciones = [eq(p.userId, userId)];
  if (!filtros.incluirArchivados) condiciones.push(eq(p.archivado, false));
  const deLaPestana: EstadoPerfume[] =
    filtros.tipo === 'decants' ? ['DECANT', 'DECANT_GASTADO'] : ['LO_TENGO', 'LO_TUVE'];
  condiciones.push(
    filtros.estado && deLaPestana.includes(filtros.estado)
      ? eq(p.estado, filtros.estado)
      : inArray(p.estado, deLaPestana),
  );
  if (filtros.marca) condiciones.push(eq(f.marca, filtros.marca));
  if (filtros.valoracionMinima) condiciones.push(gte(p.valoracion, filtros.valoracionMinima));
  if (filtros.texto && normalizar(filtros.texto).length > 0) {
    condiciones.push(coincidePorPalabras(f.busquedaNormalizada, filtros.texto)!);
  }
  if (filtros.familiaId) {
    condiciones.push(
      sql`exists (select 1 from ${schema.fichaFamilia} ff
                  where ff.ficha_id = ${p.fichaId} and ff.familia_id = ${filtros.familiaId})`,
    );
  }
  if (filtros.notaId) {
    condiciones.push(
      sql`exists (select 1 from ${schema.fichaNota} fn
                  where fn.ficha_id = ${p.fichaId} and fn.nota_id = ${filtros.notaId})`,
    );
  }
  if (filtros.contextoId) {
    condiciones.push(
      sql`exists (select 1 from ${schema.perfumeContexto} pc
                  where pc.perfume_id = ${p.id} and pc.contexto_id = ${filtros.contextoId})`,
    );
  }
  if (filtros.estacion) {
    condiciones.push(
      sql`exists (select 1 from ${schema.perfumeEstacion} pe
                  where pe.perfume_id = ${p.id} and pe.estacion = ${filtros.estacion})`,
    );
  }
  if (filtros.momento) {
    condiciones.push(
      sql`exists (select 1 from ${schema.perfumeMomento} pm
                  where pm.perfume_id = ${p.id} and pm.momento = ${filtros.momento})`,
    );
  }

  const criterio = filtros.orden ?? 'nombre';
  const columna = {
    nombre: f.nombre,
    marca: f.marca,
    'ultimo-uso': agregados.ultimoUso,
    'mas-usado': agregados.vecesUsado,
  }[criterio];
  // Los sin estrenar van siempre al final, se ordene en un sentido o en otro.
  const sentido = sql.raw(
    (filtros.sentido ?? sentidoPorDefecto(criterio)) === 'desc' ? 'desc' : 'asc',
  );
  const orden = sql`${columna} ${sentido} nulls last`;

  return db
    .select({
      id: p.id,
      nombre: f.nombre,
      marca: f.marca,
      estado: p.estado,
      archivado: p.archivado,
      valoracion: p.valoracion,
      concentracion: f.concentracion,
      fichaId: p.fichaId,
      fragranticaUrl: f.fragranticaUrl,
      // Solo si la hay: la foto en si se pide aparte, por su ruta.
      tieneFoto: sql<boolean>`${p.foto} is not null`,
      fotoDeFichaEn: f.fotoEn,
      fotoEn: p.fotoEn,
      // Sale en `GET /perfumes`: hay versiones de la app instaladas.
      actualizadoEn: p.actualizadoEn,
      vecesUsado: agregados.vecesUsado,
      ultimoUso: agregados.ultimoUso,
      // Las familias por relevancia, para el filete de color de la lista: se
      // pinta la primera que tenga tono (ver `tonoDePerfume`).
      familias: sql<{ slug: string; nombre: string }[]>`(
        select coalesce(
          json_agg(json_build_object('slug', fa.slug, 'nombre', fa.nombre) order by ff.orden),
          '[]'::json
        )
        from ${schema.fichaFamilia} ff
        join ${schema.familia} fa on fa.id = ff.familia_id
        where ff.ficha_id = ${p.fichaId}
      )`,
    })
    .from(p)
    .innerJoin(f, eq(f.id, p.fichaId))
    .leftJoin(agregados, eq(agregados.perfumeId, p.id))
    .where(and(...condiciones))
    .orderBy(orden);
}

/** Marcas distintas, para el desplegable de filtros. */
export async function marcasDeLaColeccion(userId: string): Promise<string[]> {
  const db = crearDb();
  const filas = await db
    .selectDistinct({ marca: schema.ficha.marca })
    .from(schema.perfume)
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .where(eq(schema.perfume.userId, userId))
    .orderBy(asc(schema.ficha.marca));
  return filas.map((f) => f.marca);
}

/** Las notas que aparecen en alguna ficha de la coleccion, para filtrar por nota. */
export async function notasDeLaColeccion(userId: string) {
  const db = crearDb();
  const filas = await db
    .selectDistinct({ id: schema.nota.id, nombre: schema.nota.nombre })
    .from(schema.perfume)
    .innerJoin(schema.fichaNota, eq(schema.fichaNota.fichaId, schema.perfume.fichaId))
    .innerJoin(schema.nota, eq(schema.nota.id, schema.fichaNota.notaId))
    .where(eq(schema.perfume.userId, userId));
  const orden = new Intl.Collator('es', { sensitivity: 'base' });
  return filas.sort((a, b) => orden.compare(a.nombre, b.nombre));
}

/**
 * La piramide de cada perfume que tengo (ni archivados ni «lo tuve»), para
 * buscar los que se parecen a uno que aun no tengo.
 */
export async function piramidesDeLaColeccion(userId: string): Promise<PerfumeConNotas[]> {
  const db = crearDb();
  const filas = await db
    .select({
      id: schema.perfume.id,
      nombre: schema.ficha.nombre,
      marca: schema.ficha.marca,
      nota: schema.nota.nombre,
      nivel: schema.fichaNota.nivel,
    })
    .from(schema.perfume)
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .innerJoin(schema.fichaNota, eq(schema.fichaNota.fichaId, schema.perfume.fichaId))
    .innerJoin(schema.nota, eq(schema.nota.id, schema.fichaNota.notaId))
    .where(
      and(
        eq(schema.perfume.userId, userId),
        eq(schema.perfume.estado, 'LO_TENGO'),
        eq(schema.perfume.archivado, false),
      ),
    );
  const porPerfume = new Map<string, PerfumeConNotas>();
  for (const f of filas) {
    const actual = porPerfume.get(f.id) ?? { id: f.id, nombre: f.nombre, marca: f.marca, notas: [] };
    actual.notas.push({ nombre: f.nota, nivel: f.nivel });
    porPerfume.set(f.id, actual);
  }
  return [...porPerfume.values()];
}

/* ------------------------------------------------------------------ ficha */

/**
 * Cuantas veces te has puesto algo en cada contexto, momento y estacion
 * efectiva desde una fecha. Pondera los huecos por lo que vives de verdad.
 */
export async function usosPorCombinacion(
  userId: string,
  desde: string,
): Promise<{ contextoId: string; momento: Momento; estacion: Estacion; usos: number }[]> {
  const db = crearDb();
  const u = schema.uso;
  return db
    .select({
      contextoId: u.contextoId,
      momento: u.momento,
      estacion: u.estacionEfectiva,
      usos: sql<number>`count(*)::int`,
    })
    .from(u)
    .where(and(eq(u.userId, userId), gte(u.fecha, desde)))
    .groupBy(u.contextoId, u.momento, u.estacionEfectiva);
}

/**
 * Cuantas veces has usado de verdad cada contexto en los ultimos 90 dias, para
 * enseñarlo al lado de la frecuencia que dices. Una ocasion es un dia y un
 * momento: dos perfumes la misma noche cuentan una vez.
 */
export async function frecuenciaRealDeContextos(
  userId: string,
  hoy: string,
): Promise<Map<string, FrecuenciaReal>> {
  const db = crearDb();
  const u = schema.uso;
  const dia = (iso: string) => Date.parse(`${iso}T00:00:00Z`) / 86_400_000;
  const desde = new Date((dia(hoy) - (DIAS_FRECUENCIA_REAL - 1)) * 86_400_000)
    .toISOString()
    .slice(0, 10);
  const ocasion = sql`(${u.fecha}::text || ${u.momento}::text)`;
  const [filas, [primero]] = await Promise.all([
    db
      .select({
        contextoId: u.contextoId,
        ocasiones: sql<number>`count(distinct ${ocasion})::int`,
        noches: sql<number>`count(distinct ${u.fecha}) filter (where ${u.momento} = 'NOCHE')::int`,
      })
      .from(u)
      .where(and(eq(u.userId, userId), gte(u.fecha, desde), lte(u.fecha, hoy)))
      .groupBy(u.contextoId),
    db
      .select({ fecha: sql<string | null>`min(${u.fecha})::text` })
      .from(u)
      .where(eq(u.userId, userId)),
  ]);
  if (!primero?.fecha) return new Map();
  // Dias con historial, contando hoy: con dos semanas de registros no se
  // divide entre trece.
  return frecuenciaReal(filas, Math.round(dia(hoy) - dia(primero.fecha)) + 1);
}

/** Solo el nombre, para el titulo de la pestaña: no merece cargar la ficha entera. */
export async function nombreDePerfume(userId: string, perfumeId: string): Promise<string | null> {
  const db = crearDb();
  const [fila] = await db
    .select({ nombre: schema.ficha.nombre })
    .from(schema.perfume)
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .where(and(eq(schema.perfume.userId, userId), eq(schema.perfume.id, perfumeId)))
    .limit(1);
  return fila?.nombre ?? null;
}

export async function fichaDePerfume(userId: string, perfumeId: string) {
  const db = crearDb();
  const { foto: _foto, ...sinFoto } = getTableColumns(schema.perfume);
  const [fila] = await db
    .select({
      // La foto no viaja con la ficha (son decenas de kB): se sirve por su ruta,
      // y aqui basta saber si la hay.
      frasco: {
        ...sinFoto,
        tieneFoto: sql<boolean>`${schema.perfume.foto} is not null`,
      },
      // Sin `ficha.foto`, que es la imagen entera: basta saber cuando se puso.
      ficha: {
        id: schema.ficha.id,
        nombre: schema.ficha.nombre,
        marca: schema.ficha.marca,
        concentracion: schema.ficha.concentracion,
        anioLanzamiento: schema.ficha.anioLanzamiento,
        fragranticaUrl: schema.ficha.fragranticaUrl,
        fotoEn: schema.ficha.fotoEn,
        parecidos: schema.ficha.parecidos,
      },
    })
    .from(schema.perfume)
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .where(and(eq(schema.perfume.userId, userId), eq(schema.perfume.id, perfumeId)))
    .limit(1);
  if (!fila) return null;
  const fichaId = fila.ficha.id;
  // Frasco y ficha en un solo objeto: las pantallas no tienen por que saber
  // que parte es de todos y que parte es solo mia.
  const perfume = {
    ...fila.frasco,
    nombre: fila.ficha.nombre,
    marca: fila.ficha.marca,
    concentracion: fila.ficha.concentracion,
    anioLanzamiento: fila.ficha.anioLanzamiento,
    fragranticaUrl: fila.ficha.fragranticaUrl,
    fotoDeFichaEn: fila.ficha.fotoEn,
  };

  const [notas, familias, marcas, promedios, historial, [compartida]] = await Promise.all([
    db
      .select({
        id: schema.nota.id,
        nombre: schema.nota.nombre,
        nivel: schema.fichaNota.nivel,
        orden: schema.fichaNota.orden,
      })
      .from(schema.fichaNota)
      .innerJoin(schema.nota, eq(schema.nota.id, schema.fichaNota.notaId))
      .where(eq(schema.fichaNota.fichaId, fichaId))
      .orderBy(asc(schema.fichaNota.orden)),
    db
      .select({
        id: schema.familia.id,
        nombre: schema.familia.nombre,
        orden: schema.fichaFamilia.orden,
      })
      .from(schema.fichaFamilia)
      .innerJoin(schema.familia, eq(schema.familia.id, schema.fichaFamilia.familiaId))
      .where(eq(schema.fichaFamilia.fichaId, fichaId))
      .orderBy(asc(schema.fichaFamilia.orden)),
    marcasDePerfume([perfumeId]),
    promediosDePerfume(userId, perfumeId),
    historialDePerfume(userId, perfumeId),
    db
      .select({ personas: sql<number>`count(distinct ${schema.perfume.userId})::int` })
      .from(schema.perfume)
      .where(and(eq(schema.perfume.fichaId, fichaId), ne(schema.perfume.userId, userId))),
  ]);

  const [frecuentes] = await db
    .select({
      contextoMasFrecuente: sql<string | null>`mode() within group (order by ${schema.uso.contextoId})`,
      estacionMasFrecuente: sql<Estacion | null>`mode() within group (order by ${schema.uso.estacionEfectiva})`,
    })
    .from(schema.uso)
    .where(and(eq(schema.uso.userId, userId), eq(schema.uso.perfumeId, perfumeId)));

  return {
    perfume,
    /** Cuantas personas mas tienen este perfume, y veran lo que se cambie en la ficha. */
    compartidaCon: compartida?.personas ?? 0,
    notas,
    familias,
    /** «Esta fragancia me recuerda a», tal y como se leyo la ultima vez. */
    parecidos: parecidosValidos(fila.ficha.parecidos),
    contextos: marcas.contextos.get(perfumeId) ?? [],
    estaciones: marcas.estaciones.get(perfumeId) ?? [],
    momentos: marcas.momentos.get(perfumeId) ?? [],
    promedios,
    historial,
    contextoMasFrecuente: frecuentes?.contextoMasFrecuente ?? null,
    estacionMasFrecuente: frecuentes?.estacionMasFrecuente ?? null,
  };
}

export async function historialDePerfume(userId: string, perfumeId: string) {
  const db = crearDb();
  return db
    .select({
      id: schema.uso.id,
      fecha: schema.uso.fecha,
      momento: schema.uso.momento,
      contextoId: schema.uso.contextoId,
      contexto: schema.contexto.nombre,
      sprays: schema.uso.sprays,
      duracionPercibida: schema.uso.duracionPercibida,
      valoracionDia: schema.uso.valoracionDia,
      idoneidadPct: schema.uso.idoneidadPct,
      idoneidadDetalle: schema.uso.idoneidadDetalle,
      estacionEfectiva: schema.uso.estacionEfectiva,
      comentario: schema.uso.comentario,
    })
    .from(schema.uso)
    .innerJoin(schema.contexto, eq(schema.contexto.id, schema.uso.contextoId))
    .where(and(eq(schema.uso.userId, userId), eq(schema.uso.perfumeId, perfumeId)))
    .orderBy(desc(schema.uso.fecha), desc(schema.uso.creadoEn));
}

/* -------------------------------------------------- vocabulario y wishlist */

/**
 * Las notas que se proponen al escribir. Una que ha escrito otra cuenta no
 * sale hasta que esta en una ficha revisada; las propias, desde el principio.
 */
export async function listarNotas(userId: string) {
  const { nota, fichaNota, ficha, perfume, wishlistNota, wishlist } = schema;
  return crearDb()
    .select({ id: nota.id, nombre: nota.nombre })
    .from(nota)
    .where(
      sql`not ${nota.propuesta}
        or exists (
          select 1 from ${fichaNota}
          join ${ficha} on ${ficha.id} = ${fichaNota.fichaId}
          where ${fichaNota.notaId} = ${nota.id} and (
            ${ficha.revisadaEn} is not null or ${ficha.deCatalogo} or ${ficha.creadaPor} = ${userId}
            or exists (
              select 1 from ${perfume}
              where ${perfume.fichaId} = ${ficha.id} and ${perfume.userId} = ${userId}
            )
          )
        )
        or exists (
          select 1 from ${wishlistNota}
          join ${wishlist} on ${wishlist.id} = ${wishlistNota.wishlistId}
          where ${wishlistNota.notaId} = ${nota.id} and ${wishlist.userId} = ${userId}
        )`,
    )
    .orderBy(asc(nota.nombre));
}

export async function listarFamilias() {
  const db = crearDb();
  const familias = await db.select().from(schema.familia);
  // En español y en JS: con la ordenacion por defecto de Postgres, «Ámbar»
  // acaba detras de «Verde», y una intercalacion ICU no esta en todas partes.
  const orden = new Intl.Collator('es', { sensitivity: 'base' });
  return familias.sort((a, b) => orden.compare(a.nombre, b.nombre));
}

/* --------------------------------------------------------------- catalogo */

/**
 * Fichas del catalogo comun que encajan con lo escrito, para no dar de alta
 * dos veces lo que otra persona ya ha metido. Dice ademas si ya lo tengo, que
 * es el aviso de duplicado de la seccion 4.1.
 */
export async function buscarEnCatalogo(userId: string, texto: string, limite = 8) {
  const consulta = normalizar(texto);
  if (consulta.length < MINIMO_CARACTERES_BUSQUEDA) return [];
  const db = crearDb();
  const f = schema.ficha;
  const p = schema.perfume;
  return db
    .select({
      id: f.id,
      nombre: f.nombre,
      marca: f.marca,
      concentracion: f.concentracion,
      anioLanzamiento: f.anioLanzamiento,
      fragranticaUrl: f.fragranticaUrl,
      fotoEn: f.fotoEn,
      // Calificado a mano: sin joins, Drizzle escribe las columnas sin tabla y
      // dentro de la subconsulta "id" seria el del perfume, no el de la ficha.
      /**
       * El frasco propio con esta ficha, si ya lo tengo. Un decant no
       * cuenta: darlo de alta como frasco lo convierte en el frasco.
       */
      miPerfumeId: sql<string | null>`(
        select fr.id from ${p} fr
        where fr.ficha_id = ${f}.id and fr.user_id = ${userId} and fr.estado not in ('DECANT', 'DECANT_GASTADO')
        order by fr.creado_en limit 1
      )`,
      personas: sql<number>`(
        select count(distinct fr.user_id)::int from ${p} fr where fr.ficha_id = ${f}.id
      )`,
    })
    .from(f)
    .where(coincidePorPalabras(f.busquedaNormalizada, consulta))
    // Con el catalogo precargado hay cientos de coincidencias parciales, y en
    // orden alfabetico «sauvage» enseñaba antes «Eau Sauvage» que «Sauvage».
    // Primero lo que empieza por lo escrito, luego lo que tiene una palabra que
    // empieza asi; dentro de cada grupo, lo que mas gente tiene y el nombre mas
    // corto (el original antes que sus flankers).
    .orderBy(
      sql`case
        when ${f.busquedaNormalizada} like ${`${escaparLike(consulta)}%`} then 0
        when ${f.busquedaNormalizada} like ${`% ${escaparLike(consulta)}%`} then 1
        else 2 end`,
      sql`(select count(distinct fr.user_id) from ${p} fr where fr.ficha_id = ${f}.id) desc`,
      sql`length(${f.nombre})`,
      asc(f.nombre),
      asc(f.marca),
    )
    .limit(limite);
}

/**
 * Condicion «esta ficha es la de esa URL de Fragrantica». Por el numero de la
 * ficha y no por la URL entera: la misma ficha se guarda a veces desde
 * fragrantica.es y otras desde .com, o con un `#` detras.
 */
function esLaFichaDe(url: string) {
  const id = idDeFichaFragrantica(url);
  return id
    ? like(schema.ficha.fragranticaUrl, `%-${id}.html%`)
    : eq(schema.ficha.fragranticaUrl, url.trim());
}

/** La ficha con esa URL de Fragrantica (las antiguas la guardan), si existe. */
export async function fichaPorUrl(url: string) {
  const db = crearDb();
  const [fila] = await db
    .select({ id: schema.ficha.id })
    .from(schema.ficha)
    .where(esLaFichaDe(url))
    .orderBy(asc(schema.ficha.creadoEn))
    .limit(1);
  return fila?.id ?? null;
}

/** Mi frasco de esa ficha, si ya lo tengo. Los decants no cuentan. */
export async function miFrascoDeFicha(userId: string, fichaId: string) {
  const fila = await loQueTengoDeFicha(userId, fichaId);
  return fila && !esDecant(fila.estado) ? fila.id : null;
}

/**
 * Lo que tengo guardado de esa ficha: el frasco si lo hay y, si no, el
 * decant. Del mismo perfume se tiene uno u otro, nunca los dos.
 */
export async function loQueTengoDeFicha(
  userId: string,
  fichaId: string,
): Promise<{ id: string; estado: EstadoPerfume } | null> {
  const db = crearDb();
  const [fila] = await db
    .select({ id: schema.perfume.id, estado: schema.perfume.estado })
    .from(schema.perfume)
    .where(and(eq(schema.perfume.userId, userId), eq(schema.perfume.fichaId, fichaId)))
    .orderBy(
      sql`${schema.perfume.estado} in ('DECANT', 'DECANT_GASTADO')`,
      asc(schema.perfume.creadoEn),
    )
    .limit(1);
  return fila ?? null;
}

/**
 * Todo lo necesario para dar de alta un frasco desde una ficha del catalogo.
 *
 * Las estaciones y los momentos son personales, pero para no empezar de cero
 * se proponen los de quien la dio de alta primero. Los contextos no: son de
 * cada cuenta y no se pueden trasladar.
 */
export async function fichaParaAlta(fichaId: string) {
  const db = crearDb();
  // Todo menos la foto, que es la imagen entera y se sirve por su ruta.
  const { foto: _foto, ...columnas } = getTableColumns(schema.ficha);
  const [ficha] = await db
    .select(columnas)
    .from(schema.ficha)
    .where(eq(schema.ficha.id, fichaId))
    .limit(1);
  if (!ficha) return null;

  const [notas, familias, [primero]] = await Promise.all([
    db
      .select({ nombre: schema.nota.nombre, nivel: schema.fichaNota.nivel })
      .from(schema.fichaNota)
      .innerJoin(schema.nota, eq(schema.nota.id, schema.fichaNota.notaId))
      .where(eq(schema.fichaNota.fichaId, fichaId))
      .orderBy(asc(schema.fichaNota.orden)),
    db
      .select({ id: schema.fichaFamilia.familiaId })
      .from(schema.fichaFamilia)
      .where(eq(schema.fichaFamilia.fichaId, fichaId))
      .orderBy(asc(schema.fichaFamilia.orden)),
    db
      .select({ id: schema.perfume.id })
      .from(schema.perfume)
      .where(eq(schema.perfume.fichaId, fichaId))
      .orderBy(asc(schema.perfume.creadoEn))
      .limit(1),
  ]);
  const marcas = await marcasDePerfume(primero ? [primero.id] : []);

  return {
    id: ficha.id,
    nombre: ficha.nombre,
    marca: ficha.marca,
    concentracion: ficha.concentracion,
    anioLanzamiento: ficha.anioLanzamiento,
    fragranticaUrl: ficha.fragranticaUrl,
    fotoEn: ficha.fotoEn,
    notas,
    familiaIds: familias.map((f) => f.id),
    // Las del primer frasco; si nadie la tiene aun, las sugeridas del catalogo.
    estaciones: primero
      ? (marcas.estaciones.get(primero.id) ?? [])
      : (ficha.estacionesSugeridas ?? []),
    momentos: primero ? (marcas.momentos.get(primero.id) ?? []) : (ficha.momentosSugeridos ?? []),
  };
}

export type FichaParaAlta = NonNullable<Awaited<ReturnType<typeof fichaParaAlta>>>;

/**
 * La foto de cada perfume (por id) en la forma de la app: para las listas que
 * salen del motor de recomendacion, que no trae los datos de la foto.
 */
export async function fotosDePerfumes(userId: string, ids: string[]): Promise<Map<string, string | null>> {
  if (ids.length === 0) return new Map();
  const db = crearDb();
  const p = schema.perfume;
  const f = schema.ficha;
  const filas = await db
    .select({
      id: p.id,
      fichaId: p.fichaId,
      fragranticaUrl: f.fragranticaUrl,
      tieneFoto: sql<boolean>`${p.foto} is not null`,
      fotoDeFichaEn: f.fotoEn,
      fotoEn: p.fotoEn,
    })
    .from(p)
    .innerJoin(f, eq(f.id, p.fichaId))
    .where(and(eq(p.userId, userId), inArray(p.id, ids)));
  return new Map(filas.map((fila) => [fila.id, fotoDePerfume(fila, 'miniatura', 'app')]));
}
