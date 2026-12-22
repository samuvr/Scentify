/**
 * Lectura y escritura de la tabla `ajuste` (clave-valor).
 *
 * Los umbrales de la seccion 7.1 son comunes a todas las cuentas y se editan
 * desde `/admin` (tabla `ajuste_global`), asi que nunca se leen de una
 * constante: siempre de aqui, con los valores por defecto del dominio como red
 * de seguridad si falta alguna clave.
 */
import 'server-only';
import { and, eq, inArray, sql } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import { headers } from 'next/headers';
import { UMBRALES_POR_DEFECTO, type UmbralesEstacion } from '@/dominio/estacion';
import type { AjusteContexto } from '@/dominio/contextos';
import {
  UBICACION_POR_DEFECTO,
  interpretarAjusteUbicacion,
  ubicacionDesdeCabeceras,
  type Ubicacion,
} from '@/dominio/ubicacion';

export type { Ubicacion };

export interface Configuracion {
  /** La ubicacion ya resuelta: la fija, o la de la conexion en modo automatico. */
  ubicacion: Ubicacion;
  modoUbicacion: 'auto' | 'fija';
  /**
   * En modo automatico, false si la peticion no traia geolocalizacion (fuera
   * de Vercel, en el cron) y se ha caido a la ubicacion por defecto.
   */
  ubicacionDetectada: boolean;
  umbrales: UmbralesEstacion;
}

/** Ubicacion de la peticion en curso, o null si no hay peticion o no la trae. */
async function ubicacionDeLaPeticion(): Promise<Ubicacion | null> {
  try {
    const cabeceras = await headers();
    return ubicacionDesdeCabeceras((nombre) => cabeceras.get(nombre));
  } catch {
    // Fuera de una peticion (scripts, tests) `headers()` lanza.
    return null;
  }
}

const CLAVES_UMBRAL: Record<keyof UmbralesEstacion, string> = {
  umbralVerano: 'umbral_verano',
  umbralVeranoEntretiempo: 'umbral_verano_entretiempo',
  umbralEntretiempo: 'umbral_entretiempo',
  umbralEntretiempoInvierno: 'umbral_entretiempo_invierno',
  bochornoHumedadPct: 'bochorno_humedad_pct',
  bochornoTemperaturaMin: 'bochorno_temperatura_min',
  bochornoIncremento: 'bochorno_incremento',
};

/** Los umbrales que haya en unas filas clave-valor; lo que falte, por defecto. */
function umbralesDe(filas: { clave: string; valor: unknown }[]): UmbralesEstacion {
  const mapa = new Map(filas.map((f) => [f.clave, f.valor]));
  const umbrales = { ...UMBRALES_POR_DEFECTO };
  for (const [campo, clave] of Object.entries(CLAVES_UMBRAL) as [
    keyof UmbralesEstacion,
    string,
  ][]) {
    const valor = mapa.get(clave);
    if (typeof valor === 'number' && Number.isFinite(valor)) umbrales[campo] = valor;
  }
  return umbrales;
}

const claves = Object.values(CLAVES_UMBRAL);

/** Los umbrales de temperatura, los mismos para todas las cuentas. */
export async function leerUmbrales(): Promise<UmbralesEstacion> {
  const g = schema.ajusteGlobal;
  return umbralesDe(
    await crearDb().select({ clave: g.clave, valor: g.valor }).from(g).where(inArray(g.clave, claves)),
  );
}

/**
 * Para el portal: los umbrales en vigor y, mientras no se hayan guardado
 * nunca, los que tenia en su cuenta quien administra (de cuando eran de cada
 * uno), para que pueda aplicarlos a todos sin volver a escribirlos.
 */
export async function umbralesParaAdministrar(
  userId: string,
): Promise<{ umbrales: UmbralesEstacion; propuestos: UmbralesEstacion | null }> {
  const db = crearDb();
  const [globales, propios] = await Promise.all([
    db
      .select({ clave: schema.ajusteGlobal.clave, valor: schema.ajusteGlobal.valor })
      .from(schema.ajusteGlobal)
      .where(inArray(schema.ajusteGlobal.clave, claves)),
    db
      .select({ clave: schema.ajuste.clave, valor: schema.ajuste.valor })
      .from(schema.ajuste)
      .where(and(eq(schema.ajuste.userId, userId), inArray(schema.ajuste.clave, claves))),
  ]);
  const umbrales = umbralesDe(globales);
  const suyos = umbralesDe(propios);
  const distintos = (Object.keys(umbrales) as (keyof UmbralesEstacion)[]).some(
    (k) => umbrales[k] !== suyos[k],
  );
  return {
    umbrales,
    propuestos: globales.length === 0 && propios.length > 0 && distintos ? suyos : null,
  };
}

export async function leerConfiguracion(userId: string): Promise<Configuracion> {
  const [crudo, umbrales] = await Promise.all([leerAjuste(userId, 'ubicacion'), leerUmbrales()]);

  // Sin ajuste guardado, automatica: la ubicacion por defecto solo tiene
  // sentido para quien vive alli.
  const ajuste = interpretarAjusteUbicacion(crudo) ?? { modo: 'auto' as const };
  if (ajuste.modo === 'fija') {
    const { lat, lon, etiqueta } = ajuste;
    return { ubicacion: { lat, lon, etiqueta }, modoUbicacion: 'fija', ubicacionDetectada: true, umbrales };
  }

  const detectada = await ubicacionDeLaPeticion();
  return {
    ubicacion: detectada ?? UBICACION_POR_DEFECTO,
    modoUbicacion: 'auto',
    ubicacionDetectada: detectada !== null,
    umbrales,
  };
}

/** El valor de una clave, o null si no esta guardada. */
export async function leerAjuste(userId: string, clave: string): Promise<unknown> {
  const db = crearDb();
  const [fila] = await db
    .select({ valor: schema.ajuste.valor })
    .from(schema.ajuste)
    .where(and(eq(schema.ajuste.userId, userId), eq(schema.ajuste.clave, clave)))
    .limit(1);
  return fila?.valor ?? null;
}

export async function guardarAjuste(
  userId: string,
  clave: string,
  valor: unknown,
): Promise<void> {
  const db = crearDb();
  await db
    .insert(schema.ajuste)
    .values({ userId, clave, valor })
    .onConflictDoUpdate({
      target: [schema.ajuste.userId, schema.ajuste.clave],
      set: { valor, actualizadoEn: new Date() },
    });
}

/** Guarda los umbrales de todas las cuentas. Quien llama comprueba el permiso. */
export async function guardarUmbrales(umbrales: UmbralesEstacion): Promise<void> {
  const g = schema.ajusteGlobal;
  await crearDb()
    .insert(g)
    .values(
      (Object.entries(CLAVES_UMBRAL) as [keyof UmbralesEstacion, string][]).map(
        ([campo, clave]) => ({ clave, valor: umbrales[campo] }),
      ),
    )
    .onConflictDoUpdate({
      target: g.clave,
      set: { valor: sql`excluded.valor`, actualizadoEn: new Date() },
    });
}

/**
 * Guarda lo que cada contexto dice de si mismo: si es atemporal, en que
 * momentos existe, cuantas veces a la semana se usa y que parte de noche. Solo
 * toca los contextos del usuario; un id ajeno se ignora.
 */
export async function guardarContextos(
  userId: string,
  ajustes: ReadonlyMap<string, AjusteContexto & { atemporal: boolean }>,
): Promise<void> {
  const db = crearDb();
  const propios = await db
    .select({ id: schema.contexto.id })
    .from(schema.contexto)
    .where(eq(schema.contexto.userId, userId));
  for (const { id } of propios) {
    const ajuste = ajustes.get(id);
    if (!ajuste) continue;
    await db
      .update(schema.contexto)
      .set({
        atemporal: ajuste.atemporal,
        momentos: ajuste.momentos,
        usosSemana: ajuste.usosSemana,
        pctNoche: ajuste.pctNoche,
      })
      .where(and(eq(schema.contexto.userId, userId), eq(schema.contexto.id, id)));
  }
}
