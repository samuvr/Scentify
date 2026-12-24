/**
 * Seccion 7.1 — Fuente de tiempo: Open-Meteo, gratuita y sin API key.
 *
 * Una llamada al dia por ubicacion, cacheada en `clima_diario`. La cache tiene
 * un segundo uso: un registro con fecha pasada se calcula con el tiempo que hizo
 * realmente ese dia, no con el de hoy. Los dias futuros (sugerir para mañana, un
 * viaje) son prevision: no van a la tabla, solo un rato en memoria.
 *
 * Si la peticion falla, devuelve null. Quien llama se cae al calendario: ninguna
 * pantalla se queda bloqueada porque Open-Meteo no responda.
 */
import 'server-only';
import { and, eq, sql } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import type { ClimaDia } from '@/dominio/estacion';
import type { Ubicacion } from './ajustes';

/** El endpoint de prevision cubre hasta 92 dias hacia atras; mas alla, el archivo. */
const DIAS_MAX_PREVISION = 92;
const TIMEOUT_MS = 6000;
/** Tras un fallo no se vuelve a preguntar lo mismo en este rato. */
const MEMORIA_FALLO_MS = 5 * 60_000;
/** Lo que vale una prevision: Open-Meteo la renueva cada pocas horas. */
const MEMORIA_PREVISION_MS = 2 * 3_600_000;
const MAXIMO_EN_MEMORIA = 500;
const DIA_MS = 86_400_000;

interface RespuestaOpenMeteo {
  daily?: {
    time?: string[];
    temperature_2m_max?: (number | null)[];
    temperature_2m_min?: (number | null)[];
    relative_humidity_2m_mean?: (number | null)[];
  };
}

const aIso = (fecha: Date | string): string =>
  typeof fecha === 'string' ? fecha.slice(0, 10) : fecha.toISOString().slice(0, 10);

function diasDesde(iso: string): number {
  const hoy = Date.parse(`${new Date().toISOString().slice(0, 10)}T00:00:00Z`);
  return Math.round((hoy - Date.parse(`${iso}T00:00:00Z`)) / 86_400_000);
}

/** De proceso: en Vercel dura lo que la funcion siga caliente. Es solo un ahorro. */
const fallos = new Map<string, number>();
const previsiones = new Map<string, { clima: ClimaDia; en: number }>();

function recordar<T>(mapa: Map<string, T>, clave: string, valor: T): void {
  mapa.delete(clave);
  mapa.set(clave, valor);
  // Un Map recuerda el orden de entrada: el primero es el mas viejo.
  if (mapa.size > MAXIMO_EN_MEMORIA) mapa.delete(mapa.keys().next().value!);
}

const claveDe = (u: Ubicacion, iso: string) => `${u.lat.toFixed(5)},${u.lon.toFixed(5)},${iso}`;

/** Solo para los tests: el proceso como recien arrancado. */
export function olvidarClimaEnMemoria(): void {
  fallos.clear();
  previsiones.clear();
}

function urlPara(ubicacion: Ubicacion, desde: string, hasta: string): string {
  const antiguedad = diasDesde(desde);
  const base =
    antiguedad > DIAS_MAX_PREVISION
      ? 'https://archive-api.open-meteo.com/v1/archive'
      : 'https://api.open-meteo.com/v1/forecast';

  const parametros = new URLSearchParams({
    latitude: String(ubicacion.lat),
    longitude: String(ubicacion.lon),
    daily: 'temperature_2m_max,temperature_2m_min,relative_humidity_2m_mean',
    timezone: 'auto',
    start_date: desde,
    end_date: hasta,
  });
  return `${base}?${parametros}`;
}

/** El tiempo de cada dia entre dos fechas, en una peticion. Null si falla. */
async function consultarOpenMeteo(
  ubicacion: Ubicacion,
  desde: string,
  hasta: string,
): Promise<Map<string, ClimaDia> | null> {
  const clave = claveDe(ubicacion, `${desde}/${hasta}`);
  const fallo = fallos.get(clave);
  if (fallo !== undefined && Date.now() - fallo < MEMORIA_FALLO_MS) return null;
  try {
    const respuesta = await fetch(urlPara(ubicacion, desde, hasta), {
      signal: AbortSignal.timeout(TIMEOUT_MS),
      headers: { accept: 'application/json' },
    });
    if (!respuesta.ok) {
      recordar(fallos, clave, Date.now());
      // El ultimo dia de la prevision depende de la hora del destino: si se
      // pasa por uno, se pierde ese y no el viaje entero.
      if (respuesta.status === 400 && hasta > desde) {
        return consultarOpenMeteo(ubicacion, desde, diaAnterior(hasta));
      }
      return null;
    }
    const { daily } = (await respuesta.json()) as RespuestaOpenMeteo;
    const dias = new Map<string, ClimaDia>();
    for (const [i, fecha] of (daily?.time ?? []).entries()) {
      const max = daily?.temperature_2m_max?.[i];
      const min = daily?.temperature_2m_min?.[i];
      if (typeof max !== 'number' || typeof min !== 'number') continue;
      const humedad = daily?.relative_humidity_2m_mean?.[i];
      dias.set(fecha, {
        temperaturaMax: max,
        temperaturaMin: min,
        humedadMedia: typeof humedad === 'number' ? humedad : null,
      });
    }
    if (dias.size === 0) recordar(fallos, clave, Date.now());
    return dias;
  } catch {
    // Timeout, DNS, sin conexion, respuesta ilegible: todo cae al mismo sitio.
    recordar(fallos, clave, Date.now());
    return null;
  }
}

const diaAnterior = (iso: string) =>
  new Date(Date.parse(`${iso}T00:00:00Z`) - DIA_MS).toISOString().slice(0, 10);

/**
 * El tiempo de varios dias, en el mismo orden (null donde no se sabe). Los que
 * aun no han llegado van juntos en una sola peticion; los demas, por la cache.
 */
export async function obtenerClimas(
  ubicacion: Ubicacion,
  fechas: string[],
): Promise<(ClimaDia | null)[]> {
  const enMemoria = (iso: string) => {
    const guardada = previsiones.get(claveDe(ubicacion, iso));
    return guardada && Date.now() - guardada.en < MEMORIA_PREVISION_MS ? guardada.clima : null;
  };
  const futuras = fechas.filter((f) => diasDesde(f) < 0);
  const faltan = futuras.filter((f) => !enMemoria(f)).sort();
  const pedidas = faltan.length
    ? await consultarOpenMeteo(ubicacion, faltan[0]!, faltan.at(-1)!)
    : null;
  for (const [iso, clima] of pedidas ?? []) {
    recordar(previsiones, claveDe(ubicacion, iso), { clima, en: Date.now() });
  }
  return Promise.all(
    fechas.map((f) =>
      diasDesde(f) < 0 ? (pedidas?.get(f) ?? enMemoria(f)) : climaDeDiaLlegado(ubicacion, f),
    ),
  );
}

/**
 * Clima de un dia concreto, de la cache si esta y de Open-Meteo si no.
 * Devuelve null cuando no hay forma de saberlo.
 */
export async function obtenerClima(
  ubicacion: Ubicacion,
  fecha: Date | string = new Date(),
): Promise<ClimaDia | null> {
  const [clima] = await obtenerClimas(ubicacion, [aIso(fecha)]);
  return clima ?? null;
}

/**
 * Lo guardado mientras el dia aun no habia acabado era prevision. Con el dia ya
 * cerrado en cualquier huso (el ultimo va doce horas por detras de UTC) se pide
 * una vez lo que hizo de verdad.
 */
function eraPrevision(iso: string, obtenidoEn: Date): boolean {
  const cierre = Date.parse(`${iso}T00:00:00Z`) + DIA_MS * 1.5;
  return Date.now() >= cierre && obtenidoEn.getTime() < cierre;
}

/** Hoy o un dia pasado: se guarda en `clima_diario`. */
async function climaDeDiaLlegado(ubicacion: Ubicacion, iso: string): Promise<ClimaDia | null> {
  const db = crearDb();
  const lat = ubicacion.lat.toFixed(5);
  const lon = ubicacion.lon.toFixed(5);

  const [fila] = await db
    .select()
    .from(schema.climaDiario)
    .where(
      and(
        eq(schema.climaDiario.lat, lat),
        eq(schema.climaDiario.lon, lon),
        eq(schema.climaDiario.fecha, iso),
      ),
    )
    .limit(1);
  const cacheado: ClimaDia | null = fila
    ? {
        temperaturaMax: Number(fila.temperaturaMax),
        temperaturaMin: Number(fila.temperaturaMin),
        humedadMedia: fila.humedadMedia === null ? null : Number(fila.humedadMedia),
      }
    : null;
  if (fila && !eraPrevision(iso, new Date(fila.obtenidoEn))) return cacheado;

  const clima = (await consultarOpenMeteo(ubicacion, iso, iso))?.get(iso);
  if (!clima) return cacheado;

  const valores = {
    temperaturaMax: clima.temperaturaMax.toFixed(1),
    temperaturaMin: clima.temperaturaMin.toFixed(1),
    humedadMedia: typeof clima.humedadMedia === 'number' ? clima.humedadMedia.toFixed(2) : null,
  };
  await db
    .insert(schema.climaDiario)
    .values({ lat, lon, fecha: iso, ...valores })
    .onConflictDoUpdate({
      target: [schema.climaDiario.lat, schema.climaDiario.lon, schema.climaDiario.fecha],
      set: { ...valores, obtenidoEn: sql`now()` },
    });

  return clima;
}

/** Para el cron: lo de hace mas de tres meses se vuelve a pedir si hace falta. */
export async function limpiarClimaViejo(): Promise<void> {
  await crearDb()
    .delete(schema.climaDiario)
    .where(sql`${schema.climaDiario.fecha} < current_date - 90`);
}

interface RespuestaGeocodificacion {
  results?: { name: string; latitude: number; longitude: number; admin1?: string; country?: string }[];
}

/**
 * Lugares que se llaman asi, con el geocodificador de Open-Meteo. Varios,
 * porque «Valencia» o «Santiago» no dicen cual: el que elige es el usuario.
 * Lista vacia si no existe; null si no se ha podido preguntar (sin red, fallo
 * del servicio), que no es lo mismo y la pantalla lo dice distinto.
 */
export async function buscarLugares(nombre: string, cuantos = 5): Promise<Ubicacion[] | null> {
  try {
    const parametros = new URLSearchParams({
      name: nombre,
      count: String(cuantos),
      language: 'es',
      format: 'json',
    });
    const respuesta = await fetch(`https://geocoding-api.open-meteo.com/v1/search?${parametros}`, {
      signal: AbortSignal.timeout(TIMEOUT_MS),
      headers: { accept: 'application/json' },
    });
    if (!respuesta.ok) return null;
    const lugares = ((await respuesta.json()) as RespuestaGeocodificacion).results ?? [];
    return lugares.map((lugar) => ({
      lat: lugar.latitude,
      lon: lugar.longitude,
      etiqueta: [lugar.name, lugar.admin1, lugar.country].filter(Boolean).join(', '),
    }));
  } catch {
    return null;
  }
}

/** Coordenadas de un lugar por su nombre: el primero que encuentre. */
export async function geocodificar(nombre: string): Promise<Ubicacion | null> {
  return (await buscarLugares(nombre, 1))?.[0] ?? null;
}
