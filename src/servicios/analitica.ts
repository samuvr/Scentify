/**
 * Los numeros del panel de administracion. Salen todos de lo que la app ya
 * guarda para funcionar (mas `usuario.ultima_actividad_en`): no hay analitica
 * de terceros ni se registra que hace cada cual.
 *
 * Quien borra su cuenta desaparece tambien de aqui, asi que son cifras de las
 * cuentas que hay hoy, no un historico de altas.
 */
import 'server-only';
import { desc, gte, sql, type AnyColumn } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import { rellenarSemanas, type Semana } from '@/dominio/semanas';
import { fechaEnZona, ZONA_POR_DEFECTO } from '@/dominio/zona';

const u = schema.usuario;
const DIA_MS = 86_400_000;
export const SEMANAS = 12;

const hace = (dias: number, ahora: Date) => new Date(ahora.getTime() - dias * DIA_MS).toISOString();
const desde = (columna: AnyColumn, dias: number, ahora: Date) =>
  sql<number>`count(*) filter (where ${columna} >= ${hace(dias, ahora)}::timestamptz)::int`;

export async function resumenDeUsuarios(ahora = new Date()) {
  const [fila] = await crearDb()
    .select({
      total: sql<number>`count(*)::int`,
      nuevos7: desde(u.creadoEn, 7, ahora),
      nuevos30: desde(u.creadoEn, 30, ahora),
      activos1: desde(u.ultimaActividadEn, 1, ahora),
      activos7: desde(u.ultimaActividadEn, 7, ahora),
      activos30: desde(u.ultimaActividadEn, 30, ahora),
      conGoogle: sql<number>`count(${u.googleSub})::int`,
      conPerfume: sql<number>`count(*) filter (where exists (
        select 1 from ${schema.perfume} p where p.user_id = ${u}.id))::int`,
      conUso: sql<number>`count(*) filter (where exists (
        select 1 from ${schema.uso} r where r.user_id = ${u}.id))::int`,
    })
    .from(u);
  return fila!;
}

export async function resumenDeContenido(ahora = new Date()) {
  const db = crearDb();
  const [[perfumes], [usos]] = await Promise.all([
    db
      .select({ total: sql<number>`count(*)::int`, nuevos7: desde(schema.perfume.creadoEn, 7, ahora) })
      .from(schema.perfume),
    db
      .select({ total: sql<number>`count(*)::int`, nuevos7: desde(schema.uso.creadoEn, 7, ahora) })
      .from(schema.uso),
  ]);
  return { perfumes: perfumes!, usos: usos! };
}

/** Altas y registros de uso por semana, las ultimas doce. */
export async function porSemanas(ahora = new Date()): Promise<{ altas: Semana[]; usos: Semana[] }> {
  const hoy = fechaEnZona(ZONA_POR_DEFECTO, ahora);
  // Una semana de mas: la primera se completa y lo que sobre se descarta.
  const limite = new Date(ahora.getTime() - (SEMANAS + 1) * 7 * DIA_MS);
  const contar = async (tabla: typeof schema.usuario | typeof schema.uso) => {
    const semana = sql<string>`to_char(date_trunc('week', ${tabla.creadoEn} at time zone '${sql.raw(ZONA_POR_DEFECTO)}'), 'YYYY-MM-DD')`;
    const filas = await crearDb()
      .select({ desde: semana, total: sql<number>`count(*)::int` })
      .from(tabla)
      .where(gte(tabla.creadoEn, limite))
      .groupBy(sql`1`);
    return rellenarSemanas(filas, hoy, SEMANAS);
  };
  const [altas, usos] = await Promise.all([contar(schema.usuario), contar(schema.uso)]);
  return { altas, usos };
}

export type OrdenUsuarios = 'recientes' | 'activos';
export const LIMITE_USUARIOS = 200;

/** Las cuentas, con cuanto usan la app. Nada de que tienen ni que se ponen. */
export async function listarUsuarios(orden: OrdenUsuarios) {
  return crearDb()
    .select({
      id: u.id,
      email: u.email,
      creadoEn: u.creadoEn,
      ultimaActividadEn: u.ultimaActividadEn,
      conGoogle: sql<boolean>`${u.googleSub} is not null`,
      perfumes: sql<number>`(select count(*)::int from ${schema.perfume} p where p.user_id = ${u}.id)`,
      usos: sql<number>`(select count(*)::int from ${schema.uso} r where r.user_id = ${u}.id)`,
    })
    .from(u)
    .orderBy(
      orden === 'activos' ? sql`${u.ultimaActividadEn} desc nulls last` : desc(u.creadoEn),
      desc(u.creadoEn),
    )
    .limit(LIMITE_USUARIOS);
}

/** Las fichas que mas gente tiene. */
export async function perfumesPopulares(cuantos = 5) {
  const gente = sql<number>`count(distinct ${schema.perfume.userId})::int`;
  return crearDb()
    .select({
      id: schema.ficha.id,
      nombre: schema.ficha.nombre,
      marca: schema.ficha.marca,
      gente,
    })
    .from(schema.perfume)
    .innerJoin(schema.ficha, sql`${schema.ficha.id} = ${schema.perfume.fichaId}`)
    .groupBy(schema.ficha.id)
    .orderBy(desc(gente), schema.ficha.nombre)
    .limit(cuantos);
}
