/**
 * El token de la API en el llavero del sistema (Keychain / Keystore), no en
 * AsyncStorage. Se lee una vez y se guarda en memoria. En la vista web (solo
 * para desarrollo) no hay llavero: va a AsyncStorage (localStorage).
 */
import AsyncStorage from '@react-native-async-storage/async-storage';
import * as SecureStore from 'expo-secure-store';
import { Platform } from 'react-native';

const CLAVE = 'scentify.token';
const web = Platform.OS === 'web';
let enMemoria: string | null | undefined;

export async function leerToken(): Promise<string | null> {
  if (enMemoria === undefined) {
    enMemoria = web ? await AsyncStorage.getItem(CLAVE) : await SecureStore.getItemAsync(CLAVE);
  }
  return enMemoria;
}

export async function guardarToken(token: string): Promise<void> {
  enMemoria = token;
  if (web) await AsyncStorage.setItem(CLAVE, token);
  else await SecureStore.setItemAsync(CLAVE, token);
}

export async function borrarToken(): Promise<void> {
  enMemoria = null;
  if (web) await AsyncStorage.removeItem(CLAVE);
  else await SecureStore.deleteItemAsync(CLAVE);
}

/** El token ya leido (sin esperar): `undefined` si aun no se ha leido. */
export function tokenLeido(): string | null | undefined {
  return enMemoria;
}
