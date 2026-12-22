/**
 * La IA del alta: leer la foto de un frasco y buscar una ficha en internet.
 * Son las rutas de `src/app/api/v1/ia`; las claves y los topes, en el servidor.
 */
import AsyncStorage from '@react-native-async-storage/async-storage';
import { useQuery } from '@tanstack/react-query';
import type { FichaDePrompt } from '@/dominio/ficha-por-prompt';
import type { LecturaFoto } from '@/dominio/lectura-foto';
import { api, apiLarga, ErrorApi, esSinConexion, get } from '~/api/cliente';
import { claves } from '~/datos/consultas';
import { confirmar } from '~/pantallas/coleccion/acciones';
import type { Concentracion } from '~/pantallas/coleccion/tipos';

export type { FichaDePrompt, LecturaFoto };

export interface OpcionesIa {
  foto: boolean;
  ficha: boolean;
}

export interface Candidato {
  id: string;
  nombre: string;
  marca: string;
  concentracion: Concentracion | null;
  anioLanzamiento: number | null;
  fotoUrl: string | null;
  /** Mismo nombre, no solo parecido. */
  igual: boolean;
  /** Propuesto por el color del frasco, no por lo leido. */
  porColor?: boolean;
  miPerfumeId: string | null;
}

export interface FotoLeida {
  llamadaId: string;
  lectura: LecturaFoto;
  candidatos: Candidato[];
}

const NADA: OpcionesIa = { foto: false, ficha: false };

/** Que se enseña. Si no se sabe (sin red, servidor antiguo), nada: queda el prompt. */
export function useIa(): OpcionesIa {
  const { data } = useQuery({
    queryKey: claves.ia,
    queryFn: () => get<{ ia: OpcionesIa | null }>('/ia'),
    staleTime: 10 * 60_000,
  });
  return data?.ia ?? NADA;
}

export const leerFoto = (foto: string) => apiLarga<FotoLeida>('/ia/foto', { foto }, 75_000);

export interface Buscado {
  nombre: string;
  marca: string;
  concentracion: string | null;
}

export const buscarCandidatos = (p: Buscado) =>
  api<{ candidatos: Candidato[] }>('POST', '/ia/candidatos', p).then((r) => r.candidatos);

export const buscarFicha = (p: Buscado, origen: 'FOTO' | 'FORMULARIO') =>
  apiLarga<{ llamadaId: string; ficha: FichaDePrompt }>('/ia/ficha', { ...p, origen }, 290_000);

export function mensajeDeFallo(e: unknown): string {
  if (esSinConexion(e)) return 'Se ha cortado la conexión. Inténtalo otra vez.';
  if (e instanceof ErrorApi || e instanceof Error) return e.message;
  return 'No se ha podido completar. Inténtalo otra vez.';
}

/* --------------------------------------------------------------- permiso */

const CLAVE_PERMISO = 'scentify.ia.permiso';

/**
 * La primera vez se dice que sale del movil y a quien, y se espera un si:
 * Apple lo exige para mandar datos a una IA de otra empresa.
 */
export async function permitirIa(): Promise<boolean> {
  if ((await AsyncStorage.getItem(CLAVE_PERMISO).catch(() => null)) === '1') return true;
  const si = await confirmar(
    'Usar la IA de Scentify',
    'La foto del frasco, o el nombre del perfume con los nombres de tus contextos, se envían a Claude (Anthropic). Para buscar la ficha también se busca el perfume en Google con Serper. No se envía tu correo ni quién eres, y Scentify no guarda la foto.',
    'Permitir',
  );
  if (si) await AsyncStorage.setItem(CLAVE_PERMISO, '1').catch(() => undefined);
  return si;
}
