/**
 * El token de la API en el llavero del sistema (Keychain / Keystore), no en
 * AsyncStorage. Se lee una vez y se guarda en memoria. En la vista web (solo
 * para desarrollo) no hay llavero: va a AsyncStorage (localStorage).
 */
import AsyncStorage from '@react-native-async-storage/async-storage';
import * as SecureStore from 'expo-secure-store';
import { Platform } from 'react-native';

const CLAVE = 'scentify.token';
/** Sesiones de las que se salio sin red: faltan por cerrar en el servidor. */
const CLAVE_POR_CERRAR = 'scentify.token.por-cerrar';
const MAXIMO_POR_CERRAR = 5;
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

/** Nunca valen como sesion de la app: solo para cerrarlos (`cerrarPendientes`). */
export async function leerPorCerrar(): Promise<string[]> {
  try {
    const crudo = web ? await AsyncStorage.getItem(CLAVE_POR_CERRAR) : await SecureStore.getItemAsync(CLAVE_POR_CERRAR);
    const lista: unknown = JSON.parse(crudo ?? '[]');
    return Array.isArray(lista) ? lista.filter((t): t is string => typeof t === 'string') : [];
  } catch {
    return [];
  }
}

export async function guardarPorCerrar(tokens: string[]): Promise<void> {
  if (tokens.length === 0) {
    if (web) await AsyncStorage.removeItem(CLAVE_POR_CERRAR);
    else await SecureStore.deleteItemAsync(CLAVE_POR_CERRAR);
    return;
  }
  const valor = JSON.stringify(tokens.slice(-MAXIMO_POR_CERRAR));
  if (web) await AsyncStorage.setItem(CLAVE_POR_CERRAR, valor);
  else await SecureStore.setItemAsync(CLAVE_POR_CERRAR, valor);
}
