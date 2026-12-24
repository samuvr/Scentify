/**
 * Cola sin conexion: lo que se registra sin red se guarda en el movil y se
 * envia en cuanto la hay. Solo entran operaciones que se pueden repetir sin
 * duplicar nada: `POST /usos` lleva un id generado aqui (el servidor contesta
 * 200 si ya existia), y `PATCH`/`DELETE /usos/:id` son idempotentes.
 */
import AsyncStorage from '@react-native-async-storage/async-storage';
import { AppState } from 'react-native';
import { api, ErrorApi } from '~/api/cliente';
import { leerToken } from '~/sesion/token';
import { invalidarTrasUso } from './consultas';

const CLAVE = 'scentify.cola';
const CLAVE_DESCARTADOS = 'scentify.cola.descartados';
/** De quien es lo pendiente: si entra otra cuenta en el movil, no se le envia. */
const CLAVE_DUENO = 'scentify.cola.dueno';

export interface Pendiente {
  id: string;
  metodo: 'POST' | 'PATCH' | 'DELETE' | 'PUT';
  ruta: string;
  cuerpo?: unknown;
  /** Para enseñarlo: «Asad · Día · Oficina». */
  descripcion: string;
  creadoEn: number;
}

/** Lo que estaba en la cola y el servidor ha rechazado: hay que decirlo. */
export interface Descartado {
  id: string;
  descripcion: string;
  motivo: string;
  en: number;
}

type Oyente = (pendientes: Pendiente[]) => void;
const oyentes = new Set<Oyente>();
let cola: Pendiente[] | null = null;
let vaciando: Promise<void> | null = null;

type OyenteDescartados = (descartados: Descartado[]) => void;
const oyentesDescartados = new Set<OyenteDescartados>();
let descartados: Descartado[] | null = null;

async function cargarDescartados(): Promise<Descartado[]> {
  if (descartados === null) {
    try {
      descartados = JSON.parse((await AsyncStorage.getItem(CLAVE_DESCARTADOS)) ?? '[]') as Descartado[];
    } catch {
      descartados = [];
    }
  }
  return descartados;
}

async function guardarDescartados(nuevos: Descartado[]) {
  descartados = nuevos;
  await AsyncStorage.setItem(CLAVE_DESCARTADOS, JSON.stringify(nuevos));
  for (const o of oyentesDescartados) o(nuevos);
}

/**
 * Lo que se ha perdido de la cola (el servidor no lo ha aceptado), para
 * enseñarlo: «No se ha podido guardar: Asad · Día · Oficina — motivo».
 */
export function escucharDescartados(o: OyenteDescartados): () => void {
  oyentesDescartados.add(o);
  void cargarDescartados().then(o);
  return () => oyentesDescartados.delete(o);
}

/** Tras enseñarlos (o al cerrarlos el usuario). */
export async function olvidarDescartados(ids?: string[]) {
  const actuales = await cargarDescartados();
  await guardarDescartados(ids ? actuales.filter((d) => !ids.includes(d.id)) : []);
}

/** Los usos a los que afecta una operacion: el `:id` de `/usos/:id` y `cuerpo.id`. */
function usosDe(p: Pick<Pendiente, 'ruta' | 'cuerpo'>): string[] {
  const ids: string[] = [];
  const enRuta = /^\/usos\/([^/?]+)/.exec(p.ruta)?.[1];
  if (enRuta) ids.push(enRuta);
  const id = (p.cuerpo as { id?: unknown } | undefined)?.id;
  if (typeof id === 'string') ids.push(id);
  return ids;
}

/**
 * Cuenta tambien la que lleva el mismo id (tocar otra vez el mismo campo): si
 * la nueva se enviara antes, la vieja llegaria despues y la pisaria.
 */
function hayAnteriorSobre(pendientes: Pendiente[], p: Pick<Pendiente, 'ruta' | 'cuerpo'>): boolean {
  const usos = usosDe(p);
  return usos.length > 0 && pendientes.some((x) => usosDe(x).some((u) => usos.includes(u)));
}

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
  const encolar = async () => {
    const actual = await cargar();
    await guardar([...actual.filter((x) => x.id !== p.id), { ...p, creadoEn: Date.now() }]);
    return { encolado: true };
  };
  // Si algo anterior sobre el mismo uso (su alta, por ejemplo) sigue en la
  // cola, no se puede adelantar: un DELETE o un PATCH sobre un id que el
  // servidor aun no tiene daria 404 y el alta llegaria despues. Se envia la
  // cola primero; si no se vacia, va detras.
  if (hayAnteriorSobre(await cargar(), p)) {
    await vaciarCola().catch(() => undefined);
    if (hayAnteriorSobre(await cargar(), p)) {
      const r = await encolar();
      void vaciarCola().catch(() => undefined);
      return r;
    }
  }
  try {
    const datos = await api<T>(p.metodo, p.ruta, p.cuerpo);
    invalidarTrasUso();
    return { encolado: false, datos };
  } catch (error) {
    if (!(error instanceof ErrorApi) || error.codigo !== 'SIN_CONEXION') throw error;
    return encolar();
  }
}

/** Envia lo pendiente, en orden. Para en cuanto no hay red. */
export function vaciarCola(): Promise<void> {
  if (vaciando) return vaciando;
  vaciando = (async () => {
    let enviado = false;
    // Sin sesion no se intenta: daria 401 y no es culpa de lo pendiente.
    const token = await leerToken().catch(() => null);
    if (!token) return;
    for (;;) {
      const actual = await cargar();
      const siguiente = actual[0];
      if (!siguiente) break;
      try {
        await api(siguiente.metodo, siguiente.ruta, siguiente.cuerpo);
        enviado = true;
      } catch (error) {
        if (!(error instanceof ErrorApi)) break;
        if (error.codigo === 'SIN_CONEXION' || error.estado === 401 || error.estado === 429) break;
        if (error.estado >= 500) break;
        // 404 de un DELETE ya hecho: es lo que se queria.
        const yaHecho = siguiente.metodo === 'DELETE' && error.codigo === 'NO_ENCONTRADO';
        if (!yaHecho) {
          // Datos que el servidor no acepta (el perfume se ha borrado desde
          // la web, por ejemplo): no se arreglan reintentando. Se quita para
          // no atascar la cola, pero se guarda para avisar.
          const previos = await cargarDescartados();
          await guardarDescartados([
            ...previos.filter((d) => d.id !== siguiente.id),
            { id: siguiente.id, descripcion: siguiente.descripcion, motivo: error.message, en: Date.now() },
          ]);
        }
      }
      // Por referencia y no por id: mientras se enviaba puede haber entrado en
      // la cola otra con el mismo id y un valor mas nuevo, y esa sigue pendiente.
      await guardar((await cargar()).filter((x) => x !== siguiente));
    }
    if (enviado) invalidarTrasUso();
  })().finally(() => {
    vaciando = null;
  });
  return vaciando;
}

export async function olvidarCola() {
  await guardar([]);
  await guardarDescartados([]);
  await AsyncStorage.removeItem(CLAVE_DUENO);
}

/**
 * Al entrar: lo pendiente se conserva si vuelve a entrar la misma cuenta (un
 * 401 no lo borra) y se tira si entra otra (o si no se sabe de quien era).
 * Devuelve si antes habia otra cuenta en el movil.
 */
export async function asignarCola(usuarioId: string): Promise<boolean> {
  const dueno = await AsyncStorage.getItem(CLAVE_DUENO).catch(() => null);
  if (dueno === usuarioId) return false;
  if ((await cargar()).length > 0) await guardar([]);
  if ((await cargarDescartados()).length > 0) await guardarDescartados([]);
  await AsyncStorage.setItem(CLAVE_DUENO, usuarioId);
  return dueno !== null;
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
