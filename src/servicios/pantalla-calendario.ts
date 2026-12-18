/**
 * Calendario de registros (feature #21), montado en un solo sitio para la web
 * (`/mas/calendario`) y para la app nativa (`/api/v1/calendario`): las dos
 * marcan los mismos dias como registrados o sin registrar.
 *
 * Devuelve datos planos (cadenas 'YYYY-MM' y 'YYYY-MM-DD', sin Map ni Date):
 * se serializan a JSON tal cual. Las semanas y los textos los pinta cada
 * cliente; la web usa `semanas`, la app recibe `diaSemanaInicial`.
 */
import 'server-only';
import {
  desplazarMes,
  limitesDelMes,
  mesDe,
  semanasDelMes,
  type DiaCalendario,
} from '@/dominio/calendario';
import { desplazarDias, hoyIso, usosDelDia, usosPorDia } from './usos';

/** Un mes del calendario, con las semanas para la web. */
export async function mesDelCalendario(userId: string, hoy: string, mes: string = mesDe(hoy)) {
  const { desde, hasta } = limitesDelMes(mes);
  const semanas = semanasDelMes(mes, await usosPorDia(userId, desde, hasta), hoy);

  const primera = semanas[0] ?? [];
  const dias = semanas.flat().filter((d): d is DiaCalendario => d !== null);
  return {
    mes,
    hoy,
    mesActual: mesDe(hoy),
    anterior: desplazarMes(mes, -1),
    siguiente: desplazarMes(mes, 1),
    /** Huecos antes del dia 1 con la semana en lunes: 0 = lunes … 6 = domingo. */
    diaSemanaInicial: primera.findIndex((d) => d !== null),
    semanas,
    dias,
    registrados: dias.filter((d) => d.estado === 'REGISTRADO').length,
    sinRegistro: dias.filter((d) => d.estado === 'SIN_REGISTRO').length,
  };
}

/** `GET /api/v1/calendario`: el mes sin la cuadricula, que es cosa de la app. */
export async function datosDelCalendario(userId: string, zona: string, mes?: string) {
  const { semanas: _semanas, ...datos } = await mesDelCalendario(userId, hoyIso(zona), mes);
  return datos;
}

/** Lo que se sabe de un dia sin ir a la base: si es hoy, si ya ha llegado y sus vecinos. */
export function diaDelCalendario(fecha: string, hoy: string) {
  return {
    fecha,
    hoy,
    esHoy: fecha === hoy,
    pasado: fecha <= hoy,
    anterior: desplazarDias(fecha, -1),
    siguiente: desplazarDias(fecha, 1),
  };
}

/** `GET /api/v1/calendario/:fecha`: el dia y lo registrado, con la forma de `TarjetaUso`. */
export async function datosDelDia(userId: string, zona: string, fecha: string) {
  return {
    ...diaDelCalendario(fecha, hoyIso(zona)),
    usos: await usosDelDia(userId, fecha),
  };
}
