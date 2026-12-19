/** Hapticos con nombre de intencion, para que sean coherentes en toda la app. */
import * as Haptics from 'expo-haptics';
import { Platform } from 'react-native';

const nativo = Platform.OS !== 'web';

export const haptico = {
  /** Tocar algo que cambia una seleccion (chip, pestaña). */
  seleccion: () => nativo && void Haptics.selectionAsync(),
  /** Pulsar un boton. */
  toque: () => nativo && void Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light),
  /** Algo se ha guardado. */
  exito: () => nativo && void Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success),
  /** Algo ha fallado. */
  error: () => nativo && void Haptics.notificationAsync(Haptics.NotificationFeedbackType.Error),
};
