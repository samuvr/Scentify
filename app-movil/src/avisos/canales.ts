/**
 * Los canales de Android de los avisos. El sonido y la vibración son del canal,
 * y Android no deja cambiarlos una vez creado (ni borrándolo y volviéndolo a
 * crear con el mismo id): para que vibren hizo falta un canal nuevo.
 */
import * as Notifications from 'expo-notifications';
import { Platform } from 'react-native';
import { color } from '~/tema';

/**
 * Crea el canal, con el sonido del sistema y vibración. Si el móvil aún tiene
 * el `anterior`, hereda su importancia: quien lo silenció o lo quitó en los
 * ajustes del sistema sigue igual. Si el canal ya existe, no lo cambia.
 */
export async function crearCanal(id: string, name: string, anterior: string): Promise<void> {
  if (Platform.OS !== 'android') return;
  const previo = await Notifications.getNotificationChannelAsync(anterior);
  await Notifications.setNotificationChannelAsync(id, {
    name,
    importance: previo?.importance ?? Notifications.AndroidImportance.DEFAULT,
    enableVibrate: true,
    lightColor: color.acento,
  });
}

/** Quita el canal anterior, cuando ya no llega nada por él. */
export async function quitarCanal(id: string): Promise<void> {
  if (Platform.OS === 'android') await Notifications.deleteNotificationChannelAsync(id);
}
