/**
 * Los usos en los que se ha contestado «Todavía no» a «¿Se ha acabado el
 * decant?», para no volver a preguntarlo en este movil. Los ultimos, en una
 * sola clave: antes habia una por uso y no se borraban nunca.
 */
import AsyncStorage from '@react-native-async-storage/async-storage';

const CLAVE = 'scentify.decants-siguen';
const PREFIJO_ANTERIOR = 'scentify.decant-sigue.';
const MAXIMO = 50;

let enMemoria: Promise<string[]> | null = null;

async function leer(): Promise<string[]> {
  const crudo = await AsyncStorage.getItem(CLAVE);
  if (crudo !== null) {
    try {
      return JSON.parse(crudo) as string[];
    } catch {
      return [];
    }
  }
  // La primera vez se recogen las claves sueltas de las versiones anteriores.
  const viejas = (await AsyncStorage.getAllKeys()).filter((k) => k.startsWith(PREFIJO_ANTERIOR));
  const ids = viejas.map((k) => k.slice(PREFIJO_ANTERIOR.length)).slice(-MAXIMO);
  await AsyncStorage.setItem(CLAVE, JSON.stringify(ids));
  for (const k of viejas) await AsyncStorage.removeItem(k);
  return ids;
}

function cargar(): Promise<string[]> {
  enMemoria ??= leer().catch(() => {
    enMemoria = null;
    return [];
  });
  return enMemoria;
}

export async function decantSigue(usoId: string): Promise<boolean> {
  return (await cargar()).includes(usoId);
}

export async function apuntarDecantSigue(usoId: string): Promise<void> {
  const ids = [...(await cargar()).filter((id) => id !== usoId), usoId].slice(-MAXIMO);
  enMemoria = Promise.resolve(ids);
  await AsyncStorage.setItem(CLAVE, JSON.stringify(ids));
}

/** Al cerrar sesion. */
export async function olvidarDecants(): Promise<void> {
  // Se lee antes por si quedaban claves sueltas: leerlas las borra.
  await cargar();
  enMemoria = null;
  await AsyncStorage.removeItem(CLAVE);
}
