/**
 * El registro de llamadas a la IA (`llamada_ia`) y el tope diario.
 */
import 'server-only';
import { and, desc, eq, sql } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import type { Consumo } from '@/dominio/coste-ia';
import type { LlamadaIa, ValoracionFicha } from '@/dominio/estadisticas-ia';
import type { FichaDePrompt } from '@/dominio/ficha-por-prompt';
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

/**
 * Apunta la llamada antes de hacerla y comprueba el tope contandola ya. Asi
 * dos peticiones a la vez no se cuelan las dos por el ultimo hueco: en el peor
 * caso se rechazan ambas, nunca se pasa del tope.
 */
export async function reservarLlamada(
  userId: string,
  datos: Pick<typeof t.$inferInsert, 'tipo' | 'origen' | 'modelo' | 'nombre' | 'marca' | 'concentracion'>,
): Promise<string> {
  const db = crearDb();
  const [fila] = await db.insert(t).values({ userId, ...datos }).returning({ id: t.id });
  const tope = configIa().topes[datos.tipo];
  if ((await usadasHoy(userId, datos.tipo)) > tope) {
    await db.delete(t).where(eq(t.id, fila!.id));
    throw new ErrorIa(
      'TOPE',
      `Has llegado al tope de hoy (${tope} ${datos.tipo === 'FOTO' ? 'fotos' : 'fichas'}). Mañana se reinicia.`,
    );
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
