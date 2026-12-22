/**
 * «Qué me pongo a continuación»: el aviso para elegir el perfume, el mismo
 * día (antes de vestirse) o la noche anterior (al preparar la mochila). Se
 * programa en el propio móvil, no lo manda el servidor: así llega a la hora
 * exacta que se elija y sin conexión. El ajuste vive aquí, en este móvil.
 *
 * Al tocarlo se abre Sugerir, para hoy o para mañana (ver `avisos.ts`).
 */
import AsyncStorage from '@react-native-async-storage/async-storage';
import * as Notifications from 'expo-notifications';
import { useFocusEffect } from 'expo-router';
import { useCallback, useState } from 'react';
import { Platform } from 'react-native';
import { color } from '~/tema';

const CLAVE = 'scentify.siguiente';
const ID = 'que-me-pongo';
const CANAL = 'que-me-pongo';

export interface AvisoSiguiente {
  activo: boolean;
  hora: number;
  minuto: number;
  /** Para qué día se elige: ese mismo o el siguiente. */
  para: 'hoy' | 'manana';
}

/** La hora que se propone para cada día. */
export const HORA_PROPUESTA = { hoy: 8, manana: 21 } as const;

export const SIGUIENTE_INICIAL: AvisoSiguiente = {
  activo: false,
  hora: HORA_PROPUESTA.manana,
  minuto: 0,
  para: 'manana',
};

export async function leerSiguiente(): Promise<AvisoSiguiente> {
  try {
    const crudo = await AsyncStorage.getItem(CLAVE);
    return crudo ? { ...SIGUIENTE_INICIAL, ...(JSON.parse(crudo) as Partial<AvisoSiguiente>) } : SIGUIENTE_INICIAL;
  } catch {
    return SIGUIENTE_INICIAL;
  }
}

/** Deja programado lo que diga el ajuste. El identificador fijo evita duplicarlo. */
async function programar(a: AvisoSiguiente): Promise<void> {
  if (Platform.OS === 'web') return;
  await Notifications.cancelScheduledNotificationAsync(ID);
  if (!a.activo) return;
  if (Platform.OS === 'android') {
    await Notifications.setNotificationChannelAsync(CANAL, {
      name: 'Qué me pongo a continuación',
      importance: Notifications.AndroidImportance.DEFAULT,
      lightColor: color.acento,
    });
  }
  await Notifications.scheduleNotificationAsync({
    identifier: ID,
    content:
      a.para === 'manana'
        ? { title: '¿Qué te pones mañana?', body: 'Elige ya el perfume y déjalo preparado.', data: { tipo: 'siguiente', dia: 'manana' } }
        : { title: '¿Qué te pones hoy?', body: 'Mira qué te sugiero con el tiempo que hace.', data: { tipo: 'siguiente', dia: 'hoy' } },
    trigger: {
      type: Notifications.SchedulableTriggerInputTypes.DAILY,
      hour: a.hora,
      minute: a.minuto,
      channelId: CANAL,
    },
  });
}

export async function guardarSiguiente(a: AvisoSiguiente): Promise<void> {
  // Primero se programa: si el sistema lo rechaza, no queda guardado como activo.
  await programar(a);
  await AsyncStorage.setItem(CLAVE, JSON.stringify(a));
}

/** Al entrar en la app: el sistema puede haberlo perdido (copia restaurada, reinstalación). */
export async function reprogramarSiguiente(): Promise<void> {
  const a = await leerSiguiente();
  if (a.activo) await programar(a);
}

/** Al cerrar la sesión, el móvil deja de avisar. */
export async function olvidarSiguiente(): Promise<void> {
  await AsyncStorage.removeItem(CLAVE);
  if (Platform.OS !== 'web') await Notifications.cancelScheduledNotificationAsync(ID);
}

/** El ajuste guardado; se relee al enfocar la pantalla. */
export function useSiguiente() {
  const [ajuste, setAjuste] = useState<AvisoSiguiente | null>(null);
  useFocusEffect(
    useCallback(() => {
      void leerSiguiente().then(setAjuste);
    }, []),
  );
  return { ajuste, setAjuste };
}
