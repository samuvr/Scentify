/**
 * Cola sin conexion: lo que se registra sin red se guarda en el movil y se
 * envia en cuanto la hay. Solo entran operaciones que se pueden repetir sin
 * duplicar nada: `POST /usos` lleva un id generado aqui (el servidor contesta
 * 200 si ya existia), y `PATCH`/`DELETE /usos/:id` son idempotentes.
 */
import AsyncStorage from '@react-native-async-storage/async-storage';
import { AppState } from 'react-native';
import { api, ErrorApi } from '~/api/cliente';
import { invalidarTrasUso } from './consultas';

const CLAVE = 'scentify.cola';

export interface Pendiente {
  id: string;
  metodo: 'POST' | 'PATCH' | 'DELETE' | 'PUT';
  ruta: string;
  cuerpo?: unknown;
  /** Para enseñarlo: «Asad · Día · Oficina». */
  descripcion: string;
  creadoEn: number;
}

type Oyente = (pendientes: Pendiente[]) => void;
const oyentes = new Set<Oyente>();
let cola: Pendiente[] | null = null;
let vaciando: Promise<void> | null = null;

async function cargar(): Promise<Pendiente[]> {
  if (cola === null) {
    try {
      cola = JSON.parse((await AsyncStorage.getItem(CLAVE)) ?? '[]') as Pendiente[];
    } catch {
      cola = [];
    }
  }
  return cola;
}

async function guardar(nueva: Pendiente[]) {
  cola = nueva;
  await AsyncStorage.setItem(CLAVE, JSON.stringify(nueva));
  for (const o of oyentes) o(nueva);
}

export function escucharCola(o: Oyente): () => void {
  oyentes.add(o);
  void cargar().then(o);
  return () => oyentes.delete(o);
}

/**
 * Intenta enviar ya; si no hay red, lo deja en la cola y devuelve
 * `encolado: true` para que la pantalla diga «se enviará al tener conexión».
 * Cualquier otro error (datos no validos, etc.) se lanza: no tiene sentido
 * reintentarlo.
 */
export async function enviarOEncolar<T>(p: Omit<Pendiente, 'creadoEn'>): Promise<{ encolado: boolean; datos?: T }> {
  try {
    const datos = await api<T>(p.metodo, p.ruta, p.cuerpo);
    invalidarTrasUso();
    return { encolado: false, datos };
  } catch (error) {
    if (!(error instanceof ErrorApi) || error.codigo !== 'SIN_CONEXION') throw error;
    const actual = await cargar();
    await guardar([...actual.filter((x) => x.id !== p.id), { ...p, creadoEn: Date.now() }]);
    return { encolado: true };
  }
}

/** Envia lo pendiente, en orden. Para en cuanto no hay red. */
export function vaciarCola(): Promise<void> {
  if (vaciando) return vaciando;
  vaciando = (async () => {
    let enviado = false;
    for (;;) {
      const actual = await cargar();
      const siguiente = actual[0];
      if (!siguiente) break;
      try {
        await api(siguiente.metodo, siguiente.ruta, siguiente.cuerpo);
        enviado = true;
      } catch (error) {
        if (error instanceof ErrorApi && (error.codigo === 'SIN_CONEXION' || error.estado === 401)) break;
        if (error instanceof ErrorApi && error.estado >= 500) break;
        // 404 de un DELETE ya hecho, o datos que el servidor no acepta: no se
        // arreglan reintentando. Se descarta para no atascar la cola.
      }
      await guardar((await cargar()).filter((x) => x.id !== siguiente.id));
    }
    if (enviado) invalidarTrasUso();
  })().finally(() => {
    vaciando = null;
  });
  return vaciando;
}

export async function olvidarCola() {
  await guardar([]);
}

/** Al volver a la app y cada minuto mientras haya algo pendiente. */
export function vigilarCola(): () => void {
  void vaciarCola();
  const sub = AppState.addEventListener('change', (e) => {
    if (e === 'active') void vaciarCola();
  });
  const intervalo = setInterval(() => {
    if (cola && cola.length > 0) void vaciarCola();
  }, 60_000);
  return () => {
    sub.remove();
    clearInterval(intervalo);
  };
}
