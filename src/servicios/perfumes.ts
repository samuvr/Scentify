/**
 * Alta y edicion de perfumes (seccion 4.1).
 *
 * Un perfume de la coleccion son dos cosas:
 *  - su ficha, comun a todas las cuentas: nombre, marca, concentracion, anio,
 *    URL de Fragrantica, piramide y familias. Se da de alta una vez y el resto
 *    la encuentra hecha. A partir de ahi solo la edita quien administra: los
 *    demas crean fichas nuevas, que pasan por su revision.
 *  - el frasco de cada uno (`perfume`): estado, valoracion, volumen, compra,
 *    notas personales, y sus contextos, estaciones y momentos, que son juicio
 *    propio y son lo que mueve la recomendacion.
 *
 * Las cardinalidades minimas —al menos un contexto, una estacion y un momento—
 * se validan aqui, porque son reglas que una tabla hija no puede imponer por si
 * sola. Las notas nuevas se crean al vuelo (`notas.ts`).
 */
import 'server-only';
import { and, eq, inArray, isNull, sql, type SQL } from 'drizzle-orm';
import { crearDb, enUnaTransaccion, schema, type Db } from '@/db';
import { decodificarFoto } from '@/dominio/foto';
import type { ParecidosLeidos } from '@/dominio/parecidos';
import { claveBusqueda, normalizar } from '@/dominio/texto';
import { esDecant, type Estacion, type EstadoPerfume, type Momento } from '@/dominio/tipos';
import { esAdmin } from './admin';
import { ErrorValidacion } from './errores';
import { procedenciaDeFicha } from './ia/registro';
import { claves, gastarCupo } from './intentos';
import { resolverNotas } from './notas';

export interface NotaDeEntrada {
  nombre: string;
  nivel: 'SALIDA' | 'CORAZON' | 'FONDO';
  orden?: number;
}

type Concentracion = 'EDC' | 'EDT' | 'EDP' | 'EXTRAIT' | 'PARFUM' | 'ACEITE' | 'OTRO';

export interface DatosPerfume {
  /**
   * La ficha del catalogo que se ha elegido al dar de alta. Lo que venga en
   * los campos de ficha solo la actualiza si quien guarda administra.
   */
  fichaId?: string | null;
  nombre: string;
  marca: string;
  concentracion?: Concentracion | null;
  anioLanzamiento?: number | null;
  volumenMl?: number | null;
  fechaCompra?: string | null;
  estado: EstadoPerfume;
  valoracion?: number | null;
  notasPersonales?: string | null;
  /**
   * Foto propia del frasco como data URL. Sin el campo, la que hubiera se
   * queda (el formulario no la manda si no se toca); con null, se quita.
   */
  foto?: string | null;
  fragranticaUrl?: string | null;
  /**
   * «Esta fragancia me recuerda a», ya validado. Sin el, lo guardado se queda
   * como estaba: una lectura que no lo trae (la del servidor casi nunca lo
   * trae) no borra el de una lectura anterior.
   */
  parecidos?: ParecidosLeidos | null;
  /** La busqueda con IA de la que sale: ver `procedenciaDeFicha`. */
  llamadaIaId?: string;
  /** Nunca de fuera: los pone `conProcedencia` o quien administra al comparar. */
  resumen?: string;
  fuentes?: string[];
  notas: NotaDeEntrada[];
  familiaIds: string[];
  contextoIds: string[];
  estaciones: Estacion[];
  momentos: Momento[];
  /** Dar de alta aunque ya haya un frasco propio de la misma ficha. */
  confirmarDuplicado?: boolean;
}

/** Lo que describe el perfume, comun a todas las cuentas. */
export type DatosFicha = Pick<
  DatosPerfume,
  | 'nombre'
  | 'marca'
  | 'concentracion'
  | 'anioLanzamiento'
  | 'fragranticaUrl'
  | 'parecidos'
  | 'llamadaIaId'
  | 'resumen'
  | 'fuentes'
  | 'notas'
  | 'familiaIds'
> & {
  /**
   * Estaciones y momentos que se proponen a quien la elija del catalogo. Solo
   * los trae una ficha creada sin frasco (desde la wishlist): con frasco, se
   * proponen los de ese frasco.
   */
  estacionesSugeridas?: Estacion[];
  momentosSugeridos?: Momento[];
};

export { ErrorValidacion };

/**
 * El alta seria un segundo frasco del mismo perfume. No es un error de datos:
 * se puede querer (dos frascos), pero se pregunta antes.
 */
export class ErrorDuplicado extends Error {
  constructor(readonly perfumeId: string) {
    super('Ya tienes este perfume en tu colección.');
  }
}

/**
 * Las cardinalidades minimas valen para todas las vias de alta, incluida la
 * importacion CSV: un perfume a medio categorizar no sirve para el motor de
 * recomendacion.
 */
function validar(datos: DatosPerfume): void {
  if (!datos.nombre.trim()) throw new ErrorValidacion('El nombre es obligatorio.');
  if (!datos.marca.trim()) throw new ErrorValidacion('La marca es obligatoria.');
  if (datos.contextoIds.length === 0) {
    throw new ErrorValidacion('Marca al menos un contexto.');
  }
  if (datos.estaciones.length === 0) throw new ErrorValidacion('Marca al menos una estación.');
  if (datos.momentos.length === 0) throw new ErrorValidacion('Marca al menos un momento del día.');
}

/**
 * Los contextos son de cada usuario. La clave ajena de `perfume_contexto` solo
 * exige que existan, asi que sin esto se podria colgar un perfume de un
 * contexto de otra cuenta.
 */
async function comprobarContextos(userId: string, contextoIds: string[]): Promise<void> {
  const unicos = [...new Set(contextoIds)];
  const db = crearDb();
  const mios = await db
    .select({ id: schema.contexto.id })
    .from(schema.contexto)
    .where(and(eq(schema.contexto.userId, userId), inArray(schema.contexto.id, unicos)));
  if (mios.length !== unicos.length) throw new ErrorValidacion('Contexto no encontrado.');
}

/* ------------------------------------------------------------------ ficha */

/** Lo que se guarda en la fila `ficha`, sin la piramide ni las familias. */
function camposFicha(datos: DatosFicha) {
  return {
    nombre: datos.nombre.trim(),
    marca: datos.marca.trim(),
    busquedaNormalizada: claveBusqueda(datos.nombre, datos.marca),
    concentracion: datos.concentracion ?? null,
    anioLanzamiento: datos.anioLanzamiento ?? null,
    fragranticaUrl: datos.fragranticaUrl ?? null,
    // undefined y no null: drizzle no incluye la columna y lo que hubiera sigue.
    parecidos: datos.parecidos ?? undefined,
    resumen: datos.resumen || undefined,
    fuentes: datos.fuentes?.length ? datos.fuentes : undefined,
    estacionesSugeridas: datos.estacionesSugeridas?.length ? datos.estacionesSugeridas : undefined,
    momentosSugeridos: datos.momentosSugeridos?.length ? datos.momentosSugeridos : undefined,
  };
}

/** La ficha con el mismo nombre, marca y concentracion, si ya existe. */
async function fichaConLaMismaClave(datos: DatosFicha): Promise<string | null> {
  const { busquedaNormalizada, concentracion } = camposFicha(datos);
  const db = crearDb();
  const [fila] = await db
    .select({ id: schema.ficha.id })
    .from(schema.ficha)
    .where(
      and(
        eq(schema.ficha.busquedaNormalizada, busquedaNormalizada),
        concentracion
          ? eq(schema.ficha.concentracion, concentracion)
          : isNull(schema.ficha.concentracion),
      ),
    )
    .limit(1);
  return fila?.id ?? null;
}

/** La foto propia de un frasco, solo para su dueño, o null. */
export async function fotoPropia(
  userId: string,
  perfumeId: string,
): Promise<{ bytes: Buffer; tipo: string } | null> {
  const [fila] = await crearDb()
    .select({ foto: schema.perfume.foto })
    .from(schema.perfume)
    .where(and(eq(schema.perfume.userId, userId), eq(schema.perfume.id, perfumeId)))
    .limit(1);
  return fila?.foto ? decodificarFoto(fila.foto) : null;
}

/**
 * La ficha del catalogo con la misma clave (nombre + marca + concentracion),
 * si ya existe. Para avisar antes de un alta de que ya se tiene.
 */
export async function fichaPorClave(
  datos: Pick<DatosFicha, 'nombre' | 'marca' | 'concentracion'>,
): Promise<string | null> {
  return fichaConLaMismaClave({ ...datos, notas: [], familiaIds: [] });
}

/** La piramide y las familias de una ficha que no las tiene, para una transaccion. */
function altaDePiramide(
  tx: Db,
  fichaId: string,
  datos: Pick<DatosFicha, 'notas' | 'familiaIds'>,
  notas: Map<string, string>,
): PromiseLike<unknown>[] {
  const filasNota = datos.notas
    .map((n, i) => {
      const notaId = notas.get(normalizar(n.nombre));
      return notaId ? { fichaId, notaId, nivel: n.nivel, orden: n.orden ?? i } : null;
    })
    .filter((f): f is NonNullable<typeof f> => f !== null)
    // Un perfume puede repetir la misma nota en dos niveles, pero no dos veces
    // en el mismo: la clave primaria lo rechazaria.
    .filter(
      (f, i, lista) => lista.findIndex((o) => o.notaId === f.notaId && o.nivel === f.nivel) === i,
    );
  const familiaIds = [...new Set(datos.familiaIds)];
  return [
    ...(filasNota.length ? [tx.insert(schema.fichaNota).values(filasNota)] : []),
    ...(familiaIds.length
      ? [
          tx
            .insert(schema.fichaFamilia)
            .values(familiaIds.map((familiaId, orden) => ({ fichaId, familiaId, orden }))),
        ]
      : []),
  ];
}

/**
 * Cambia la piramide y las familias de una ficha por otras. En la transaccion
 * tiene que ir detras de algo que bloquee la fila de la ficha: asi dos
 * guardados a la vez van uno detras de otro, sin chocar ni mezclarse.
 */
const cambioDePiramide = (...[tx, fichaId, ...resto]: Parameters<typeof altaDePiramide>) => [
  tx.delete(schema.fichaNota).where(eq(schema.fichaNota.fichaId, fichaId)),
  tx.delete(schema.fichaFamilia).where(eq(schema.fichaFamilia.fichaId, fichaId)),
  ...altaDePiramide(tx, fichaId, ...resto),
];

/**
 * Sobre una ficha que ya tenia otra persona, solo se rellena lo que falte.
 *
 * Es lo que pasa al dar de alta a mano, o importar un CSV, algo que ya estaba
 * en el catalogo sin haberlo elegido de la lista: quien lo escribe no ha visto
 * la ficha, y pisarla podria dejar sin notas a los demas. Y solo mientras la
 * ficha este por revisar: una ya revisada, o del catalogo precargado, no la
 * toca nadie mas que quien administra.
 */
async function completarFicha(userId: string, fichaId: string, datos: DatosFicha): Promise<void> {
  const db = crearDb();
  if (!(await esAdmin(userId))) {
    const [ficha] = await db
      .select({ revisadaEn: schema.ficha.revisadaEn, deCatalogo: schema.ficha.deCatalogo })
      .from(schema.ficha)
      .where(eq(schema.ficha.id, fichaId));
    if (!ficha || ficha.revisadaEn || ficha.deCatalogo) return;
  }
  const {
    anioLanzamiento,
    fragranticaUrl,
    parecidos,
    resumen,
    fuentes,
    estacionesSugeridas,
    momentosSugeridos,
  } = camposFicha(datos);
  await db
    .update(schema.ficha)
    .set({
      anioLanzamiento: sql`coalesce(${schema.ficha.anioLanzamiento}, ${anioLanzamiento})`,
      fragranticaUrl: sql`coalesce(${schema.ficha.fragranticaUrl}, ${fragranticaUrl})`,
    })
    .where(eq(schema.ficha.id, fichaId));
  if (parecidos) {
    await db
      .update(schema.ficha)
      .set({ parecidos })
      .where(and(eq(schema.ficha.id, fichaId), isNull(schema.ficha.parecidos)));
  }
  if (resumen) {
    await db
      .update(schema.ficha)
      .set({ resumen })
      .where(and(eq(schema.ficha.id, fichaId), isNull(schema.ficha.resumen)));
  }
  if (fuentes) {
    await db
      .update(schema.ficha)
      .set({ fuentes })
      .where(and(eq(schema.ficha.id, fichaId), isNull(schema.ficha.fuentes)));
  }
  if (estacionesSugeridas) {
    await db
      .update(schema.ficha)
      .set({ estacionesSugeridas })
      .where(and(eq(schema.ficha.id, fichaId), isNull(schema.ficha.estacionesSugeridas)));
  }
  if (momentosSugeridos) {
    await db
      .update(schema.ficha)
      .set({ momentosSugeridos })
      .where(and(eq(schema.ficha.id, fichaId), isNull(schema.ficha.momentosSugeridos)));
  }

  const [tiene] = await db
    .select({
      notas: sql<number>`(select count(*)::int from ${schema.fichaNota} where ficha_id = ${fichaId})`,
      familias: sql<number>`(select count(*)::int from ${schema.fichaFamilia} where ficha_id = ${fichaId})`,
    })
    .from(schema.ficha)
    .where(eq(schema.ficha.id, fichaId));
  const faltaPiramide = (tiene?.notas ?? 0) === 0 && datos.notas.length > 0;
  const faltanFamilias = (tiene?.familias ?? 0) === 0 && datos.familiaIds.length > 0;
  if (!faltaPiramide && !faltanFamilias) return;

  // Se reescriben las dos cosas: lo que ya hubiera se conserva.
  const actuales = await leerPiramideYFamilias(fichaId);
  const piramide = {
    notas: faltaPiramide ? datos.notas : actuales.notas,
    familiaIds: faltanFamilias ? datos.familiaIds : actuales.familiaIds,
  };
  const notas = await resolverNotas(userId, piramide.notas.map((n) => n.nombre));
  await enUnaTransaccion((tx) => [
    tx.select({ id: schema.ficha.id }).from(schema.ficha).where(eq(schema.ficha.id, fichaId)).for('update'),
    ...cambioDePiramide(tx, fichaId, piramide, notas),
  ]);
}

async function leerPiramideYFamilias(fichaId: string) {
  const db = crearDb();
  const [notas, familias] = await Promise.all([
    db
      .select({ nombre: schema.nota.nombre, nivel: schema.fichaNota.nivel, orden: schema.fichaNota.orden })
      .from(schema.fichaNota)
      .innerJoin(schema.nota, eq(schema.nota.id, schema.fichaNota.notaId))
      .where(eq(schema.fichaNota.fichaId, fichaId))
      .orderBy(schema.fichaNota.orden),
    db
      .select({ id: schema.fichaFamilia.familiaId })
      .from(schema.fichaFamilia)
      .where(eq(schema.fichaFamilia.fichaId, fichaId))
      .orderBy(schema.fichaFamilia.orden),
  ]);
  return { notas, familiaIds: familias.map((f) => f.id) };
}

/**
 * El `userId` de un alta que solo vale si `yaHay` no encuentra nada: si lo
 * encuentra queda en null y la fila no entra (`noCabe`). Con la fila de la
 * cuenta bloqueada antes en la misma transaccion (`bloquearCuenta`), dos altas
 * iguales a la vez (un doble toque) no se cuelan las dos.
 */
export const siNoHay = (userId: string, yaHay: SQL) =>
  sql`(select ${userId}::uuid where not exists (${yaHay}))`;

export const bloquearCuenta = (tx: Db, userId: string) =>
  tx
    .select({ id: schema.usuario.id })
    .from(schema.usuario)
    .where(eq(schema.usuario.id, userId))
    .for('no key update');

/** Violacion de NOT NULL: la de `siNoHay`. */
export const noCabe = (error: unknown) => (error as { code?: string })?.code === '23502';

const esClaveRepetida = (error: unknown) => (error as { code?: string })?.code === '23505';

/**
 * Sobrescribe una ficha con lo del formulario.
 *
 * Si el nuevo nombre, marca y concentracion ya son de otra ficha, devuelve esa
 * otra en vez de fallar: quien corrige "EDT" por "EDP" quiere su frasco en la
 * ficha del EDP, no un error.
 */
async function sobrescribirFicha(fichaId: string, datos: DatosFicha): Promise<string> {
  const otra = await fichaConLaMismaClave(datos);
  if (otra && otra !== fichaId) return otra;

  const campos = camposFicha(datos);
  // Solo llega aqui quien administra: sin tope de notas nuevas.
  const notas = await resolverNotas(null, datos.notas.map((n) => n.nombre));
  const f = schema.ficha;
  // Si cambia que perfume es, lo que un administrador vio ya no vale: con otro
  // nombre o marca la foto seria la de otro frasco, y con cualquier cambio de
  // clave la ficha vuelve a «Nuevas» para que alguien la mire. Se decide en el
  // propio UPDATE, contra lo que habia en la fila.
  const mismoPerfume = sql`${f.busquedaNormalizada} = ${campos.busquedaNormalizada}`;
  const mismaClave = sql`${mismoPerfume} and ${f.concentracion} is not distinct from ${campos.concentracion}::concentracion`;
  try {
    await enUnaTransaccion((tx) => [
      tx
        .update(f)
        .set({
          ...campos,
          foto: sql`case when ${mismoPerfume} then ${f.foto} end`,
          fotoEn: sql`case when ${mismoPerfume} then ${f.fotoEn} end`,
          revisadaEn: sql`case when ${mismaClave} then ${f.revisadaEn} end`,
          actualizadoEn: new Date(),
        })
        .where(eq(f.id, fichaId)),
      ...cambioDePiramide(tx, fichaId, datos, notas),
    ]);
  } catch (error) {
    // Alguien ha creado esa misma ficha entre la comprobacion y el update.
    if (esClaveRepetida(error)) {
      const creada = await fichaConLaMismaClave(datos);
      if (creada) return creada;
    }
    throw error;
  }
  return fichaId;
}

/** Añade el resumen y las fuentes de la busqueda con IA, si la hubo. */
async function conProcedencia<D extends DatosFicha>(userId: string, datos: D): Promise<D> {
  return { ...datos, ...(await procedenciaDeFicha(userId, datos.llamadaIaId, datos.nombre)) };
}

/**
 * Busca la ficha por su clave y, si no existe, la crea. Si existe solo rellena
 * lo que le falte. Es la via del alta.
 */
export async function resolverFicha(userId: string, entrada: DatosFicha): Promise<string> {
  const datos = await conProcedencia(userId, entrada);
  const existente = await fichaConLaMismaClave(datos);
  if (existente) {
    await completarFicha(userId, existente, datos);
    return existente;
  }

  if (!(await gastarCupo(claves.fichasNuevas(userId))) && !(await esAdmin(userId))) {
    throw new ErrorValidacion('Hoy has añadido demasiados perfumes nuevos al catálogo. Prueba mañana.');
  }
  const notas = await resolverNotas(userId, datos.notas.map((n) => n.nombre));
  const id = crypto.randomUUID();
  try {
    await enUnaTransaccion((tx) => [
      tx.insert(schema.ficha).values({ id, ...camposFicha(datos), creadaPor: userId }),
      ...altaDePiramide(tx, id, datos, notas),
    ]);
    return id;
  } catch (error) {
    // Carrera con otra alta de la misma ficha: gana la primera.
    const ganadora = esClaveRepetida(error) ? await fichaConLaMismaClave(datos) : null;
    if (!ganadora) throw error;
    await completarFicha(userId, ganadora, datos);
    return ganadora;
  }
}

/**
 * Corrige una ficha desde el portal, la tenga o no quien administra. Quien
 * llama comprueba el permiso. Lo que el portal no enseña («me recuerda a», la
 * URL de Fragrantica) se queda como estaba; el resumen y las fuentes, si no vienen.
 */
export async function editarFicha(
  fichaId: string,
  datos: Omit<DatosFicha, 'fragranticaUrl' | 'parecidos'>,
): Promise<'guardada' | 'ya-existe' | 'no-existe'> {
  const [actual] = await crearDb()
    .select({ fragranticaUrl: schema.ficha.fragranticaUrl })
    .from(schema.ficha)
    .where(eq(schema.ficha.id, fichaId));
  if (!actual) return 'no-existe';
  const final = await sobrescribirFicha(fichaId, { ...datos, fragranticaUrl: actual.fragranticaUrl });
  return final === fichaId ? 'guardada' : 'ya-existe';
}

/** Una ficha sin ningun frasco ni deseo que ha dejado de hacer falta tras moverlo. */
async function borrarFichaSiHuerfana(fichaId: string): Promise<void> {
  const db = crearDb();
  await db
    .delete(schema.ficha)
    .where(
      and(
        eq(schema.ficha.id, fichaId),
        sql`not exists (select 1 from ${schema.perfume} where ${schema.perfume.fichaId} = ${fichaId})`,
        sql`not exists (select 1 from ${schema.wishlist} where ${schema.wishlist.fichaId} = ${fichaId})`,
      ),
    );
}

/* ----------------------------------------------------------------- frasco */

/** Las marcas de un frasco que no las tiene, para una transaccion. */
function altaDeMarcas(
  tx: Db,
  perfumeId: string,
  datos: Pick<DatosPerfume, 'contextoIds' | 'estaciones' | 'momentos'>,
): PromiseLike<unknown>[] {
  // `onConflictDoNothing` por las marcas que se añaden sueltas desde una
  // propuesta (`recategorizacion.ts`), que no pasan por la fila del perfume.
  return [
    tx
      .insert(schema.perfumeContexto)
      .values([...new Set(datos.contextoIds)].map((contextoId) => ({ perfumeId, contextoId })))
      .onConflictDoNothing(),
    tx
      .insert(schema.perfumeEstacion)
      .values([...new Set(datos.estaciones)].map((estacion) => ({ perfumeId, estacion })))
      .onConflictDoNothing(),
    tx
      .insert(schema.perfumeMomento)
      .values([...new Set(datos.momentos)].map((momento) => ({ perfumeId, momento })))
      .onConflictDoNothing(),
  ];
}

function camposFrasco(datos: DatosPerfume) {
  return {
    volumenMl: datos.volumenMl ?? null,
    fechaCompra: datos.fechaCompra ?? null,
    estado: datos.estado,
    valoracion: datos.valoracion ?? null,
    notasPersonales: datos.notasPersonales ?? null,
    // undefined y no null: drizzle no incluye la columna y la foto sigue.
    foto: datos.foto,
  };
}

/** Cuando se puso la foto, que es la version de su direccion: solo cambia con ella. */
const fotoEnNueva = (foto: string | null | undefined) =>
  foto === undefined
    ? undefined
    : foto === null
      ? null
      : sql`case when ${schema.perfume.foto} is distinct from ${foto} then now() else ${schema.perfume.fotoEn} end`;

/**
 * Mi frasco de la ficha a la que iria este alta, si ya lo tengo: la elegida
 * del catalogo o la que tenga el mismo nombre, marca y concentracion. Se mira
 * ANTES de tocar ninguna ficha.
 */
async function frascoPropioIgual(
  userId: string,
  datos: DatosPerfume,
): Promise<{ id: string; estado: EstadoPerfume } | null> {
  const fichaId = datos.fichaId ?? (await fichaConLaMismaClave(datos));
  if (!fichaId) return null;
  const db = crearDb();
  // Un frasco de verdad antes que un decant: es el que importa para avisar.
  const [fila] = await db
    .select({ id: schema.perfume.id, estado: schema.perfume.estado })
    .from(schema.perfume)
    .where(and(eq(schema.perfume.userId, userId), eq(schema.perfume.fichaId, fichaId)))
    .orderBy(sql`${schema.perfume.estado} in ('DECANT', 'DECANT_GASTADO')`, schema.perfume.creadoEn)
    .limit(1);
  return fila ?? null;
}

/** Si lo que se da de alta sigue siendo la ficha que se eligio del catalogo. */
export async function esLaFichaElegida(
  datos: DatosFicha & { fichaId?: string | null },
): Promise<boolean> {
  if (!datos.fichaId) return false;
  const [elegida] = await crearDb()
    .select({
      busquedaNormalizada: schema.ficha.busquedaNormalizada,
      concentracion: schema.ficha.concentracion,
    })
    .from(schema.ficha)
    .where(eq(schema.ficha.id, datos.fichaId))
    .limit(1);
  if (!elegida) throw new ErrorValidacion('Esa ficha ya no existe.');
  const clave = camposFicha(datos);
  return (
    clave.busquedaNormalizada === elegida.busquedaNormalizada &&
    clave.concentracion === elegida.concentracion
  );
}

export async function crearPerfume(userId: string, entrada: DatosPerfume): Promise<string> {
  validar(entrada);
  await comprobarContextos(userId, entrada.contextoIds);
  // Si el nombre, la marca o la concentracion ya no son los de la ficha
  // elegida, es otro perfume: se busca o se crea el suyo por su clave, como en
  // el alta a mano. Un alta no renombra nunca la ficha de los demas.
  const datos = (await esLaFichaElegida(entrada)) ? entrada : { ...entrada, fichaId: null };
  // Compartir desde Fragrantica algo que ya tienes creaba un segundo frasco
  // sin avisar: el aviso de «Ya lo tienes» solo existia en el paso 1.
  const existente = await frascoPropioIgual(userId, datos);
  if (existente) {
    // Del mismo perfume se tiene el frasco o el decant, nunca los dos: cada
    // alta reutiliza el que hay, con su historial de usos.
    if (esDecant(datos.estado)) {
      // Un decant de lo que ya esta en uso (el frasco o el mismo decant) no es
      // nada nuevo: se registra el uso con el que hay.
      if (existente.estado === 'LO_TENGO' || existente.estado === 'DECANT') return existente.id;
      // Un decant nuevo de lo que se tuvo, o de uno que se gasto: vuelve a
      // estar en uso, como decant.
      await actualizarPerfume(userId, existente.id, datos);
      return existente.id;
    }
    // Comprar lo que se tenia en decant lo convierte en el frasco, con su
    // historial de usos: no quedan dos perfumes iguales, uno de ellos huerfano.
    if (esDecant(existente.estado)) {
      await actualizarPerfume(userId, existente.id, datos);
      return existente.id;
    }
    if (!datos.confirmarDuplicado) throw new ErrorDuplicado(existente.id);
  }

  const fichaId = !datos.fichaId
    ? await resolverFicha(userId, datos)
    : (await esAdmin(userId))
      ? await sobrescribirFicha(datos.fichaId, await conProcedencia(userId, datos))
      : datos.fichaId;

  const id = crypto.randomUUID();
  const fotoEn = datos.foto ? new Date() : null;
  // Con `existente`, ya ha dicho que quiere otro igual.
  const dueno = existente
    ? userId
    : siNoHay(userId, sql`select 1 from ${schema.perfume} p where p.user_id = ${userId} and p.ficha_id = ${fichaId}`);
  try {
    await enUnaTransaccion((tx) => [
      bloquearCuenta(tx, userId),
      tx.insert(schema.perfume).values({ id, userId: dueno, fichaId, fotoEn, ...camposFrasco(datos) }),
      ...altaDeMarcas(tx, id, datos),
    ]);
  } catch (error) {
    // Otra alta igual ha entrado mientras: se decide de nuevo, ya con ella.
    if (!existente && noCabe(error)) return crearPerfume(userId, { ...entrada, fichaId });
    throw error;
  }
  return id;
}

/**
 * Edita el frasco. La ficha es de todos, asi que solo la cambia quien
 * administra: a los demas, lo que manden de ella se les ignora (el formulario
 * lo manda siempre) y lo suyo se guarda igual.
 */
export async function actualizarPerfume(
  userId: string,
  perfumeId: string,
  datos: DatosPerfume,
): Promise<void> {
  validar(datos);
  await comprobarContextos(userId, datos.contextoIds);
  const db = crearDb();

  const mio = and(eq(schema.perfume.userId, userId), eq(schema.perfume.id, perfumeId));
  const [frasco] = await db.select({ fichaId: schema.perfume.fichaId }).from(schema.perfume).where(mio);
  if (!frasco) throw new ErrorValidacion('Perfume no encontrado.');

  const fichaFinal = (await esAdmin(userId))
    ? await sobrescribirFicha(frasco.fichaId, await conProcedencia(userId, datos))
    : frasco.fichaId;
  const cambiaDeFicha = fichaFinal !== frasco.fichaId;

  // El UPDATE va primero: bloquea la fila, y otro guardado del mismo perfume
  // espera en vez de chocar o dejar mezcladas las marcas de los dos.
  await enUnaTransaccion((tx) => [
    tx
      .update(schema.perfume)
      .set({
        ...camposFrasco(datos),
        fotoEn: fotoEnNueva(datos.foto),
        ...(cambiaDeFicha ? { fichaId: fichaFinal } : {}),
        actualizadoEn: new Date(),
      })
      .where(mio),
    tx.delete(schema.perfumeContexto).where(eq(schema.perfumeContexto.perfumeId, perfumeId)),
    tx.delete(schema.perfumeEstacion).where(eq(schema.perfumeEstacion.perfumeId, perfumeId)),
    tx.delete(schema.perfumeMomento).where(eq(schema.perfumeMomento.perfumeId, perfumeId)),
    ...altaDeMarcas(tx, perfumeId, datos),
  ]);
  if (cambiaDeFicha) await borrarFichaSiHuerfana(frasco.fichaId);
}

/**
 * Regla dura: un perfume nunca se borra, se archiva. Su dueño no tiene forma de
 * borrarlo, y la clave ajena de `uso` lo respalda en la base de datos. La
 * excepcion es quien administra: `borrarFicha`, en `admin.ts`.
 */
export async function archivarPerfume(
  userId: string,
  perfumeId: string,
  archivado: boolean,
): Promise<void> {
  const db = crearDb();
  await db
    .update(schema.perfume)
    .set({ archivado, actualizadoEn: new Date() })
    .where(and(eq(schema.perfume.userId, userId), eq(schema.perfume.id, perfumeId)));
}

/**
 * Marcar LO_TUVE saca de recomendaciones pero no toca el historico (4.2).
 * Solo entre frascos: un decant se mueve con `marcarDecantGastado`, y pasa a
 * frasco al editarlo desde «Lo he comprado».
 */
export async function cambiarEstado(
  userId: string,
  perfumeId: string,
  estado: 'LO_TENGO' | 'LO_TUVE',
): Promise<void> {
  const db = crearDb();
  await db
    .update(schema.perfume)
    .set({ estado, actualizadoEn: new Date() })
    .where(
      and(
        eq(schema.perfume.userId, userId),
        eq(schema.perfume.id, perfumeId),
        inArray(schema.perfume.estado, ['LO_TENGO', 'LO_TUVE']),
      ),
    );
}

/**
 * «¿Se ha acabado?»: un decant pasa a gastado (sale de las sugerencias y
 * conserva sus usos) o vuelve a estar en uso. Solo mueve decants: un frasco
 * no se convierte en decant por esta via. Devuelve si habia un decant que mover.
 */
export async function marcarDecantGastado(
  userId: string,
  perfumeId: string,
  gastado: boolean,
): Promise<boolean> {
  const db = crearDb();
  const filas = await db
    .update(schema.perfume)
    .set({ estado: gastado ? 'DECANT_GASTADO' : 'DECANT', actualizadoEn: new Date() })
    .where(
      and(
        eq(schema.perfume.userId, userId),
        eq(schema.perfume.id, perfumeId),
        inArray(schema.perfume.estado, ['DECANT', 'DECANT_GASTADO']),
      ),
    )
    .returning({ id: schema.perfume.id });
  return filas.length > 0;
}
