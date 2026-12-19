/**
 * Pasar un prompt a la IA que use cada uno: se copia al portapapeles (lo
 * normal es pegarlo en otra app) y se ofrece tambien la hoja de compartir.
 */
import * as Clipboard from 'expo-clipboard';
import { Alert, Platform, Share } from 'react-native';
import { haptico } from './hapticos';

async function compartir(prompt: string) {
  try {
    await Share.share({ message: prompt });
  } catch {
    // Cancelado o sin hoja de compartir: ya esta copiado.
  }
}

export async function entregarPrompt(prompt: string): Promise<void> {
  let copiado = false;
  try {
    copiado = await Clipboard.setStringAsync(prompt);
  } catch {
    copiado = false;
  }
  if (!copiado) {
    await compartir(prompt);
    return;
  }
  haptico.exito();
  if (Platform.OS === 'web') return;
  Alert.alert('Prompt copiado', 'Pégalo en tu asistente de IA y, cuando conteste, copia su respuesta y vuelve aquí.', [
    { text: 'Compartir…', onPress: () => void compartir(prompt) },
    { text: 'Vale', style: 'cancel' },
  ]);
}
