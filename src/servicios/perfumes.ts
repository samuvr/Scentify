/**
 * Alta y edicion de perfumes (seccion 4.1).
 *
 * Un perfume de la coleccion son dos cosas:
 *  - su ficha, comun a todas las cuentas: nombre, marca, concentracion, anio,
 *    URL de Fragrantica, piramide y familias. Se da de alta una vez y el resto
 *    la encuentra hecha.
 *  - el frasco de cada uno (`perfume`): estado, valoracion, volumen, compra,
 *    notas personales, y sus contextos, estaciones y momentos, que son juicio
 *    propio y son lo que mueve la recomendacion.
 *
 * Las cardinalidades minimas —al menos un contexto, una estacion y un momento—
 * se validan aqui, porque son reglas que una tabla hija no puede imponer por si
 * sola. Las notas nuevas se crean al vuelo, deduplicando por nombre normalizado.
 */
import 'server-only';
import { and, eq, inArray, isNull, sql } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import type { ParecidosLeidos } from '@/dominio/parecidos';
import { claveBusqueda, normalizar } from '@/dominio/texto';
import { esDecant, type Estacion, type EstadoPerfume, type Momento } from '@/dominio/tipos';

export interface NotaDeEntrada {
  nombre: string;
  nivel: 'SALIDA' | 'CORAZON' | 'FONDO';
  orden?: number;
}

type Concentracion = 'EDC' | 'EDT' | 'EDP' | 'EXTRAIT' | 'PARFUM' | 'ACEITE' | 'OTRO';

export interface DatosPerfume {
  /**
   * La ficha del catalogo que se ha elegido al dar de alta. Con ella, lo que
   * venga en los campos de ficha la actualiza: es lo que el usuario tenia
   * delante en el formulario.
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
   * queda (el CSV y las copias no la traen); con null, se quita.
   */
  foto?: string | null;
  fragranticaUrl?: string | null;
  /**
   * «Esta fragancia me recuerda a», ya validado. Sin el, lo guardado se queda
   * como estaba: una lectura que no lo trae (la del servidor casi nunca lo
   * trae) no borra el de una lectura anterior.
   */
  parecidos?: ParecidosLeidos | null;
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
  | 'notas'
  | 'familiaIds'
>;

export class ErrorValidacion extends Error {}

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

/**
 * Devuelve los ids de las notas, creando las que no existan.
 * La deduplicacion es por `nombre_normalizado`, asi que "Ámbar" y "ambar" son
 * la misma nota y la estadistica por nota no se parte en dos.
 */
async function resolverNotas(nombres: string[]): Promise<Map<string, string>> {
  const db = crearDb();
  const normalizados = [...new Set(nombres.map(normalizar).filter(Boolean))];
  if (normalizados.length === 0) return new Map();

  const nuevas = nombres
    .map((nombre) => ({ nombre: nombre.trim(), nombreNormalizado: normalizar(nombre) }))
    .filter((n, i, lista) => n.nombreNormalizado && lista.findIndex((o) => o.nombreNormalizado === n.nombreNormalizado) === i);

  await db.insert(schema.nota).values(nuevas).onConflictDoNothing({
    target: schema.nota.nombreNormalizado,
  });

  const filas = await db
    .select({ id: schema.nota.id, normalizado: schema.nota.nombreNormalizado })
    .from(schema.nota)
    .where(inArray(schema.nota.nombreNormalizado, normalizados));

  return new Map(filas.map((f) => [f.normalizado, f.id]));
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

/** Reescribe la piramide y las familias de una ficha. Siempre a la vez. */
async function sincronizarFicha(fichaId: string, datos: DatosFicha): Promise<void> {
  const db = crearDb();
  const notas = await resolverNotas(datos.notas.map((n) => n.nombre));

  await Promise.all([
    db.delete(schema.fichaNota).where(eq(schema.fichaNota.fichaId, fichaId)),
    db.delete(schema.fichaFamilia).where(eq(schema.fichaFamilia.fichaId, fichaId)),
  ]);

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

  await Promise.all([
    filasNota.length ? db.insert(schema.fichaNota).values(filasNota) : null,
    familiaIds.length
      ? db
          .insert(schema.fichaFamilia)
          .values(familiaIds.map((familiaId, orden) => ({ fichaId, familiaId, orden })))
      : null,
  ]);
}

/**
 * Sobre una ficha que ya tenia otra persona, solo se rellena lo que falte.
 *
 * Es lo que pasa al dar de alta a mano, o importar un CSV, algo que ya estaba
 * en el catalogo sin haberlo elegido de la lista: quien lo escribe no ha visto
 * la ficha, y pisarla podria dejar sin notas a los demas.
 */
async function completarFicha(fichaId: string, datos: DatosFicha): Promise<void> {
  const db = crearDb();
  const { anioLanzamiento, fragranticaUrl, parecidos } = camposFicha(datos);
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

  // `sincronizarFicha` reescribe las dos cosas: lo que ya hubiera se conserva.
  const actuales = await leerPiramideYFamilias(fichaId);
  await sincronizarFicha(fichaId, {
    ...datos,
    notas: faltaPiramide ? datos.notas : actuales.notas,
    familiaIds: faltanFamilias ? datos.familiaIds : actuales.familiaIds,
  });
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

  const db = crearDb();
  try {
    await db
      .update(schema.ficha)
      .set({ ...camposFicha(datos), actualizadoEn: new Date() })
      .where(eq(schema.ficha.id, fichaId));
  } catch (error) {
    // Alguien ha creado esa misma ficha entre la comprobacion y el update.
    if (esClaveRepetida(error)) {
      const creada = await fichaConLaMismaClave(datos);
      if (creada) return creada;
    }
    throw error;
  }
  await sincronizarFicha(fichaId, datos);
  return fichaId;
}

/**
 * Busca la ficha por su clave y, si no existe, la crea. Si existe solo rellena
 * lo que le falte. Es la via del alta a mano, del CSV y de las copias.
 */
export async function resolverFicha(userId: string, datos: DatosFicha): Promise<string> {
  const existente = await fichaConLaMismaClave(datos);
  if (existente) {
    await completarFicha(existente, datos);
    return existente;
  }

  const db = crearDb();
  const [creada] = await db
    .insert(schema.ficha)
    .values({ ...camposFicha(datos), creadaPor: userId })
    // Carrera con otra alta de la misma ficha: gana la primera.
    .onConflictDoNothing()
    .returning({ id: schema.ficha.id });
  if (!creada) {
    const ganadora = await fichaConLaMismaClave(datos);
    if (!ganadora) throw new Error('No se pudo crear la ficha.');
    await completarFicha(ganadora, datos);
    return ganadora;
  }
  await sincronizarFicha(creada.id, datos);
  return creada.id;
}

/**
 * Refresca «Esta fragancia me recuerda a» de una ficha con lo que trae el
 * boton «Enviar a Scentify» sobre un perfume que ya se tiene. Si la ficha no
 * tenia URL de Fragrantica, se queda con esta: la proxima vez se reconoce a
 * la primera.
 */
export async function guardarParecidos(
  fichaId: string,
  parecidos: ParecidosLeidos,
  fragranticaUrl: string,
): Promise<void> {
  const db = crearDb();
  await db
    .update(schema.ficha)
    .set({
      parecidos,
      fragranticaUrl: sql`coalesce(${schema.ficha.fragranticaUrl}, ${fragranticaUrl})`,
    })
    .where(eq(schema.ficha.id, fichaId));
}

/** Una ficha sin ningun frasco que ha dejado de hacer falta tras moverlo. */
async function borrarFichaSiHuerfana(fichaId: string): Promise<void> {
  const db = crearDb();
  await db
    .delete(schema.ficha)
    .where(
      and(
        eq(schema.ficha.id, fichaId),
        sql`not exists (select 1 from ${schema.perfume} where ${schema.perfume.fichaId} = ${fichaId})`,
      ),
    );
}

/* ----------------------------------------------------------------- frasco */

/** Reescribe las tres tablas personales de un frasco. Siempre a la vez. */
async function sincronizarFrasco(
  perfumeId: string,
  datos: Pick<DatosPerfume, 'contextoIds' | 'estaciones' | 'momentos'>,
): Promise<void> {
  const db = crearDb();
  await Promise.all([
    db.delete(schema.perfumeContexto).where(eq(schema.perfumeContexto.perfumeId, perfumeId)),
    db.delete(schema.perfumeEstacion).where(eq(schema.perfumeEstacion.perfumeId, perfumeId)),
    db.delete(schema.perfumeMomento).where(eq(schema.perfumeMomento.perfumeId, perfumeId)),
  ]);
  await Promise.all([
    db
      .insert(schema.perfumeContexto)
      .values([...new Set(datos.contextoIds)].map((contextoId) => ({ perfumeId, contextoId }))),
    db
      .insert(schema.perfumeEstacion)
      .values([...new Set(datos.estaciones)].map((estacion) => ({ perfumeId, estacion }))),
    db
      .insert(schema.perfumeMomento)
      .values([...new Set(datos.momentos)].map((momento) => ({ perfumeId, momento }))),
  ]);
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

export async function crearPerfume(userId: string, datos: DatosPerfume): Promise<string> {
  validar(datos);
  await comprobarContextos(userId, datos.contextoIds);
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

  let fichaId: string;
  if (datos.fichaId) {
    const db = crearDb();
    const [elegida] = await db
      .select({
        id: schema.ficha.id,
        busquedaNormalizada: schema.ficha.busquedaNormalizada,
        concentracion: schema.ficha.concentracion,
      })
      .from(schema.ficha)
      .where(eq(schema.ficha.id, datos.fichaId))
      .limit(1);
    if (!elegida) throw new ErrorValidacion('Esa ficha ya no existe.');
    const clave = camposFicha(datos);
    const mismaFicha =
      clave.busquedaNormalizada === elegida.busquedaNormalizada &&
      (clave.concentracion ?? null) === (elegida.concentracion ?? null);
    // Un alta no renombra nunca la ficha de los demas. Si el nombre, la marca
    // o la concentracion ya no son los de la ficha elegida, es otro perfume:
    // se busca o se crea el suyo por su clave, como en el alta a mano.
    fichaId = mismaFicha ? await sobrescribirFicha(elegida.id, datos) : await resolverFicha(userId, datos);
  } else {
    fichaId = await resolverFicha(userId, datos);
  }

  const db = crearDb();
  const [creado] = await db
    .insert(schema.perfume)
    .values({ userId, fichaId, ...camposFrasco(datos) })
    .returning({ id: schema.perfume.id });

  if (!creado) throw new Error('No se pudo crear el perfume.');
  await sincronizarFrasco(creado.id, datos);
  return creado.id;
}

/**
 * Edita el frasco y su ficha. La ficha es de todos: corregir una nota aqui la
 * corrige para cualquiera que tenga el perfume, y es lo que se quiere en un
 * grupo que se fia de lo que da de alta.
 */
export async function actualizarPerfume(
  userId: string,
  perfumeId: string,
  datos: DatosPerfume,
): Promise<void> {
  validar(datos);
  await comprobarContextos(userId, datos.contextoIds);
  const db = crearDb();

  const actualizadas = await db
    .update(schema.perfume)
    .set({ ...camposFrasco(datos), actualizadoEn: new Date() })
    .where(and(eq(schema.perfume.userId, userId), eq(schema.perfume.id, perfumeId)))
    .returning({ id: schema.perfume.id, fichaId: schema.perfume.fichaId });

  const frasco = actualizadas[0];
  if (!frasco) throw new ErrorValidacion('Perfume no encontrado.');

  const fichaFinal = await sobrescribirFicha(frasco.fichaId, datos);
  if (fichaFinal !== frasco.fichaId) {
    await db
      .update(schema.perfume)
      .set({ fichaId: fichaFinal })
      .where(eq(schema.perfume.id, perfumeId));
    await borrarFichaSiHuerfana(frasco.fichaId);
  }
  await sincronizarFrasco(perfumeId, datos);
}

/**
 * Regla dura: un perfume nunca se borra, se archiva. No hay funcion de borrado
 * en todo el servicio, y la clave ajena de `uso` lo respalda en la base de datos.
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

/**
 * Cambia solo la concentracion de un frasco, como lo haria el formulario de
 * edicion con el resto de campos intactos: si ya hay una ficha con esa
 * concentracion, el frasco pasa a ella; si no, se corrige la suya.
 */
export async function cambiarConcentracion(
  userId: string,
  perfumeId: string,
  concentracion: Concentracion | null,
): Promise<void> {
  const db = crearDb();
  const [frasco] = await db
    .select({
      fichaId: schema.perfume.fichaId,
      nombre: schema.ficha.nombre,
      marca: schema.ficha.marca,
      concentracion: schema.ficha.concentracion,
      anioLanzamiento: schema.ficha.anioLanzamiento,
      fragranticaUrl: schema.ficha.fragranticaUrl,
    })
    .from(schema.perfume)
    .innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId))
    .where(and(eq(schema.perfume.userId, userId), eq(schema.perfume.id, perfumeId)))
    .limit(1);
  if (!frasco) throw new ErrorValidacion('Perfume no encontrado.');
  if (frasco.concentracion === concentracion) return;

  const { fichaId, ...ficha } = frasco;
  const fichaFinal = await sobrescribirFicha(fichaId, {
    ...ficha,
    ...(await leerPiramideYFamilias(fichaId)),
    concentracion,
  });
  if (fichaFinal !== fichaId) {
    await db
      .update(schema.perfume)
      .set({ fichaId: fichaFinal, actualizadoEn: new Date() })
      .where(eq(schema.perfume.id, perfumeId));
    await borrarFichaSiHuerfana(fichaId);
  }
}

/* -------------------------------------------- actualizacion desde CSV */

/** Lo que una fila de CSV puede cambiar de un frasco que ya existe. */
export interface CambiosFrascoImportado {
  contextoIds: string[];
  estaciones: Estacion[];
  momentos: Momento[];
  /** Solo se tocan los que vengan: `undefined` deja lo que hubiera. */
  estado?: EstadoPerfume;
  volumenMl?: number;
  fechaCompra?: string;
  valoracion?: number;
  notasPersonales?: string;
  /** La ficha solo se completa: lo que ya tenga no se pisa. */
  ficha: DatosFicha;
}

/**
 * Recategoriza un frasco propio con lo que trae una fila de CSV.
 *
 * Contextos, estaciones y momentos se reescriben, que es para lo que existe:
 * corregir la categorizacion de muchos frascos de una vez. Del resto del
 * frasco solo cambia lo que venga relleno, y la ficha, que es de todos, solo
 * se completa con lo que le falte, como en un alta por CSV.
 */
export async function actualizarFrascoImportado(
  userId: string,
  perfumeId: string,
  cambios: CambiosFrascoImportado,
): Promise<void> {
  if (cambios.contextoIds.length === 0) throw new ErrorValidacion('Marca al menos un contexto.');
  if (cambios.estaciones.length === 0) throw new ErrorValidacion('Marca al menos una estación.');
  if (cambios.momentos.length === 0) throw new ErrorValidacion('Marca al menos un momento del día.');
  await comprobarContextos(userId, cambios.contextoIds);

  const db = crearDb();
  const [frasco] = await db
    .update(schema.perfume)
    .set({
      estado: cambios.estado,
      volumenMl: cambios.volumenMl,
      fechaCompra: cambios.fechaCompra,
      valoracion: cambios.valoracion,
      notasPersonales: cambios.notasPersonales,
      actualizadoEn: new Date(),
    })
    .where(and(eq(schema.perfume.userId, userId), eq(schema.perfume.id, perfumeId)))
    .returning({ fichaId: schema.perfume.fichaId });
  if (!frasco) throw new ErrorValidacion('Perfume no encontrado.');

  await sincronizarFrasco(perfumeId, cambios);
  await completarFicha(frasco.fichaId, cambios.ficha);
}
