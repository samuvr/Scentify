/**
 * Lo que se acaba de registrar, para el aviso con «Deshacer» y «Ajustar».
 * Vive fuera de las pantallas porque se registra desde la hoja (que se cierra
 * al guardar) y el aviso sale en Hoy o en el dia del calendario.
 */
import { useSyncExternalStore } from 'react';
import type { DuracionPercibida, Momento } from './tipos';

export interface Reciente {
  usoId: string;
  perfumeId: string;
  nombre: string;
  marca: string;
  decant?: boolean;
  spraysHabituales?: number | null;
  fecha: string;
  momento: Momento;
  contextoId: string;
  contexto: string;
  sprays: number | null;
  /** Lo rellenado al registrar: «Ajustar» lo lleva para no perderlo. */
  duracionPercibida?: DuracionPercibida | null;
  valoracionDia?: number | null;
  comentario?: string | null;
  estado: 'guardando' | 'guardado' | 'encolado';
  /** Cambia en cada registro: reinicia la cuenta atras del aviso. */
  marca_tiempo: number;
}

let actual: Reciente | null = null;
const oyentes = new Set<() => void>();

function avisar() {
  for (const o of oyentes) o();
}

export function mostrarReciente(r: Omit<Reciente, 'marca_tiempo'>) {
  actual = { ...r, marca_tiempo: Date.now() };
  avisar();
}

export function actualizarReciente(usoId: string, cambios: Partial<Reciente>) {
  if (!actual || actual.usoId !== usoId) return;
  actual = { ...actual, ...cambios };
  avisar();
}

export function ocultarReciente(usoId?: string) {
  if (!actual || (usoId && actual.usoId !== usoId)) return;
  actual = null;
  avisar();
}

export function useReciente(): Reciente | null {
  return useSyncExternalStore(
    (o) => {
      oyentes.add(o);
      return () => oyentes.delete(o);
    },
    () => actual,
    () => actual,
  );
}
