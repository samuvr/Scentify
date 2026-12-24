/**
 * El registro de llamadas a la IA (`llamada_ia`) y el tope diario.
 */
import 'server-only';
import { and, desc, eq, sql } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import type { Consumo } from '@/dominio/coste-ia';
import type { LlamadaIa, ValoracionFicha } from '@/dominio/estadisticas-ia';
import { normalizar } from '@/dominio/texto';
import { esAdmin } from '../admin';
import type { FichaDePrompt } from '@/dominio/ficha-por-prompt';
import { claves, gastarCupo } from '../intentos';
import { configIa, ErrorIa } from './config';

const t = schema.llamadaIa;

/** El dia empieza a medianoche en Madrid. */
const esDeHoy = sql`${t.creadoEn} >= date_trunc('day', now() at time zone 'Europe/Madrid') at time zone 'Europe/Madrid'`;

export async function usadasHoy(userId: string, tipo: 'FOTO' | 'FICHA'): Promise<number> {
  const [fila] = await crearDb()
    .select({ n: sql<number>`count(*)::int` })
    .from(t)
    .where(and(eq(t.userId, userId), eq(t.tipo, tipo), esDeHoy));
  return fila?.n ?? 0;
}

/** Lo que se cuenta por una llamada que aun no ha dicho cuanto ha costado. Por arriba. */
const RESERVA = { FOTO: 0.002, FICHA: 0.03 };

/** Dolares gastados hoy entre todos, con lo que esta en marcha. */
export async function gastadoHoy(): Promise<number> {
  const [fila] = await crearDb()
    .select({
      total: sql<number>`coalesce(sum(coalesce(${t.coste}, case when ${t.tipo} = 'FOTO' then ${RESERVA.FOTO}::float8 else ${RESERVA.FICHA}::float8 end)), 0)::float8`,
    })
    .from(t)
    .where(esDeHoy);
  return Number(fila?.total ?? 0);
}

export async function topesDe(userId: string) {
  const c = configIa();
  return (await esAdmin(userId)) ? c.topesAdmin : c.topes;
}

/**
 * Apunta la llamada antes de hacerla y comprueba el tope contandola ya. Asi
 * dos peticiones a la vez no se cuelan las dos por el ultimo hueco: en el peor
 * caso se rechazan ambas, nunca se pasa del tope.
 */
export async function reservarLlamada(
  userId: string,
  datos: Pick<typeof t.$inferInsert, 'tipo' | 'origen' | 'modelo' | 'nombre' | 'marca' | 'concentracion'>,
  /** De donde viene, para el tope por sitio. Sin ella (o quien administra) no se mira. */
  ip: string | null = null,
): Promise<string> {
  const db = crearDb();
  const [fila] = await db.insert(t).values({ userId, ...datos }).returning({ id: t.id });
  const [topes, usadas, gastado] = await Promise.all([
    topesDe(userId),
    usadasHoy(userId, datos.tipo),
    gastadoHoy(),
  ]);
  const tope = topes[datos.tipo];
  let motivo =
    usadas > tope
      ? `Has llegado al tope de hoy (${tope} ${datos.tipo === 'FOTO' ? 'fotos' : 'fichas'}). Mañana se reinicia.`
      : gastado > configIa().topeGasto
        ? 'La IA de Scentify ha llegado a su límite de hoy. Mañana vuelve a funcionar.'
        : null;
  // Lo ultimo: quien ya esta en su tope no gasta el de los que comparten wifi.
  if (!motivo && ip && !(await esAdmin(userId)) && !(await gastarCupo(claves.iaIp(ip, datos.tipo)))) {
    motivo = 'Se ha usado demasiado la IA desde esta conexión. Prueba mañana.';
  }
  if (motivo) {
    await db.delete(t).where(eq(t.id, fila!.id));
    throw new ErrorIa('TOPE', motivo);
  }
  return fila!.id;
}

/** Cierra la llamada con lo que ha gastado, haya salido bien o mal. */
export async function cerrarLlamada(
  id: string,
  cierre: {
    consumo: Consumo;
    ms: number;
    error?: string;
    resultado?: unknown;
    candidatos?: string[];
    nombre?: string | null;
    marca?: string | null;
    concentracion?: string | null;
  },
): Promise<void> {
  const { consumo: c, error, ms, ...resto } = cierre;
  await crearDb()
    .update(t)
    .set({
      ...resto,
      ms: Math.round(ms),
      estado: error ? 'ERROR' : 'OK',
      error: error?.slice(0, 500) ?? null,
      tokensEntrada: c.entrada,
      tokensCacheLectura: c.cacheLectura,
      tokensCacheEscritura: c.cacheEscritura,
      tokensSalida: c.salida,
      busquedas: c.busquedas,
      paginas: c.paginas,
      coste: c.coste,
    })
    .where(eq(t.id, id));
}

/** Guarda lo que marca quien ha hecho la prueba. Quien llama comprueba el permiso. */
export async function marcarLlamada(
  id: string,
  marcas: {
    aciertoMarca?: boolean | null;
    aciertoNombre?: boolean | null;
    aciertoConcentracion?: boolean | null;
    enCandidatos?: boolean | null;
    valoracion?: ValoracionFicha | null;
    nota?: string | null;
  },
): Promise<boolean> {
  if (Object.values(marcas).every((v) => v === undefined)) return false;
  const filas = await crearDb()
    .update(t)
    .set(marcas)
    .where(eq(t.id, id))
    .returning({ id: t.id });
  return filas.length > 0;
}

/** La ficha que genero una comparacion terminada, o null. */
export async function fichaDeComparacion(id: string) {
  const [fila] = await crearDb()
    .select({
      nombre: t.nombre,
      marca: t.marca,
      concentracion: t.concentracion,
      resultado: t.resultado,
    })
    .from(t)
    .where(and(eq(t.id, id), eq(t.origen, 'COMPARACION'), eq(t.estado, 'OK')));
  if (!fila?.resultado) return null;
  return { ...fila, ficha: fila.resultado as Omit<FichaDePrompt, 'contextoIds'> };
}

/**
 * El resumen y las fuentes de una ficha buscada con la IA de la app. Se leen
 * de lo registrado y no de lo que mande el navegador: la ficha es de todos, y
 * nadie debe poder colar en ella un texto o un enlace. Solo valen las propias
 * y para ese perfume; si no cuadra, el alta sigue sin ellas.
 */
export async function procedenciaDeFicha(
  userId: string,
  id: string | null | undefined,
  nombre: string,
): Promise<{ resumen?: string; fuentes?: string[] }> {
  if (!id) return {};
  const [fila] = await crearDb()
    .select({ nombre: t.nombre, resultado: t.resultado })
    .from(t)
    .where(and(eq(t.id, id), eq(t.userId, userId), eq(t.tipo, 'FICHA'), eq(t.estado, 'OK')));
  const ficha = fila?.resultado as Pick<FichaDePrompt, 'nombre' | 'resumen' | 'fuentes'> | null | undefined;
  if (!ficha) return {};
  const suyo = [fila!.nombre, ficha.nombre].some((n) => n && normalizar(n) === normalizar(nombre));
  return suyo ? { resumen: ficha.resumen ?? undefined, fuentes: ficha.fuentes } : {};
}

/** Todas las llamadas de la prueba, de la mas reciente, sin el resultado entero. */
export async function listarLlamadas(limite = 5000): Promise<LlamadaIa[]> {
  const filas = await crearDb()
    .select({
      id: t.id,
      creadoEn: t.creadoEn,
      tipo: t.tipo,
      origen: t.origen,
      modelo: t.modelo,
      estado: t.estado,
      nombre: t.nombre,
      marca: t.marca,
      concentracion: t.concentracion,
      candidatos: t.candidatos,
      tokensEntrada: t.tokensEntrada,
      tokensCacheLectura: t.tokensCacheLectura,
      tokensCacheEscritura: t.tokensCacheEscritura,
      tokensSalida: t.tokensSalida,
      busquedas: t.busquedas,
      paginas: t.paginas,
      ms: t.ms,
      coste: t.coste,
      error: t.error,
      aciertoMarca: t.aciertoMarca,
      aciertoNombre: t.aciertoNombre,
      aciertoConcentracion: t.aciertoConcentracion,
      enCandidatos: t.enCandidatos,
      valoracion: t.valoracion,
      nota: t.nota,
    })
    .from(t)
    .orderBy(desc(t.creadoEn))
    .limit(limite);
  return filas.map((f) => ({ ...f, candidatos: f.candidatos ?? [] }));
}
