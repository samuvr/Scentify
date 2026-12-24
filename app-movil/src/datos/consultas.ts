/**
 * Datos con cache persistente: la app pinta al instante lo ultimo que vio
 * (aunque no haya red) y refresca detras. Es lo que hace que se sienta una
 * app y no una web: nada espera al servidor para aparecer.
 */
import AsyncStorage from '@react-native-async-storage/async-storage';
import { createAsyncStoragePersister } from '@tanstack/query-async-storage-persister';
import { defaultShouldDehydrateQuery, focusManager, type Query, QueryClient } from '@tanstack/react-query';
import { AppState, Platform } from 'react-native';
import { ErrorApi } from '~/api/cliente';
import { SEMANA, seGuardaEnElMovil } from './persistencia';

export const clienteConsultas = new QueryClient({
  defaultOptions: {
    queries: {
      // Pinta lo de la cache aunque no haya red, y pide detras.
      networkMode: 'offlineFirst',
      staleTime: 30_000,
      gcTime: SEMANA,
      retry: (intentos, error) =>
        !(error instanceof ErrorApi && error.estado >= 400 && error.estado < 500) && intentos < 2,
    },
    mutations: { networkMode: 'offlineFirst', retry: false },
  },
});

export const persistidor = createAsyncStoragePersister({
  storage: AsyncStorage,
  key: 'scentify.cache',
  throttleTime: 1000,
});

export const OPCIONES_PERSISTENCIA = {
  persister: persistidor,
  maxAge: SEMANA,
  dehydrateOptions: {
    shouldDehydrateQuery: (consulta: Query) =>
      defaultShouldDehydrateQuery(consulta) && seGuardaEnElMovil(consulta),
  },
  // Cambiar este numero tira la cache vieja si cambia la forma de los datos.
  buster: '2',
};

/** Al volver a la app se refresca lo que haya caducado. */
export function vigilarPrimerPlano() {
  if (Platform.OS === 'web') return () => undefined;
  const sub = AppState.addEventListener('change', (estado) => {
    focusManager.setFocused(estado === 'active');
  });
  return () => sub.remove();
}

/** Al cerrar sesion: nada de la cuenta anterior se queda en el movil. */
export async function olvidarCache() {
  clienteConsultas.clear();
  await persistidor.removeClient();
}

/** Claves de consulta: un sitio para que invalidar sea facil y sin erratas. */
export const claves = {
  hoy: ['hoy'] as const,
  ia: ['ia'] as const,
  recomendacion: (p: object) => ['recomendacion', p] as const,
  perfumes: (p: object) => ['perfumes', p] as const,
  perfume: (id: string) => ['perfume', id] as const,
  vocabulario: ['vocabulario'] as const,
  catalogo: (q: string) => ['catalogo', q] as const,
  estadisticas: (p: object) => ['estadisticas', p] as const,
  wishlist: (orden: string) => ['wishlist', orden] as const,
  ajustes: ['ajustes'] as const,
  calendario: (mes: string) => ['calendario', mes] as const,
  dia: (fecha: string) => ['dia', fecha] as const,
  analisis: ['analisis'] as const,
  yo: ['yo'] as const,
};

/** Tras registrar o tocar un uso cambia casi todo lo que depende de los usos. */
export function invalidarTrasUso() {
  for (const k of ['hoy', 'recomendacion', 'perfumes', 'perfume', 'estadisticas', 'calendario', 'dia', 'analisis']) {
    void clienteConsultas.invalidateQueries({ queryKey: [k] });
  }
}
