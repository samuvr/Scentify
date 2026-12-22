/**
 * Ubicacion aproximada para el tiempo (#28 del plan):
 * - El permiso se pide al abrir la app (`avisos/PermisosAlEntrar`); si no se
 *   dio, se puede dar en Tú › Ubicación.
 * - Concedido: se toma sola, «mientras se usa» y aproximada; se reutiliza unas
 *   horas y se guarda redondeada a ~1 km. No hay historial: solo la ultima.
 * - Denegado: se pregunta la ciudad una vez y se usa esa.
 * Viaja al servidor en `X-Ubicacion` («lat,lon,etiqueta»).
 */
import AsyncStorage from '@react-native-async-storage/async-storage';
import * as Location from 'expo-location';

const CLAVE = 'scentify.ubicacion';
const VIGENCIA_MS = 3 * 60 * 60 * 1000;
/** Una ubicacion del movil mas vieja que esto ya no se manda. */
const CADUCIDAD_MS = 24 * 60 * 60 * 1000;

export interface UbicacionGuardada {
  lat: number;
  lon: number;
  etiqueta: string | null;
  /** 'movil': del GPS/red; 'ciudad': elegida a mano tras denegar el permiso. */
  origen: 'movil' | 'ciudad';
  en: number;
}

/** Dos decimales: lo mismo que promete la politica de privacidad. */
export const redondear = (n: number) => Math.round(n * 100) / 100;

let enMemoria: UbicacionGuardada | null | undefined;
let refrescando: Promise<void> | null = null;

export async function ubicacionGuardada(): Promise<UbicacionGuardada | null> {
  if (enMemoria === undefined) {
    try {
      const crudo = await AsyncStorage.getItem(CLAVE);
      enMemoria = crudo ? (JSON.parse(crudo) as UbicacionGuardada) : null;
    } catch {
      enMemoria = null;
    }
  }
  return enMemoria;
}

async function guardar(u: UbicacionGuardada | null) {
  enMemoria = u;
  if (u) await AsyncStorage.setItem(CLAVE, JSON.stringify(u));
  else await AsyncStorage.removeItem(CLAVE);
}

export async function guardarCiudad(lat: number, lon: number, etiqueta: string) {
  await guardar({ lat: redondear(lat), lon: redondear(lon), etiqueta, origen: 'ciudad', en: Date.now() });
}

export async function olvidarUbicacion() {
  await guardar(null);
}

export type EstadoPermiso = 'concedido' | 'denegado' | 'sin-preguntar';

export async function estadoPermiso(): Promise<EstadoPermiso> {
  const p = await Location.getForegroundPermissionsAsync();
  if (p.granted) return 'concedido';
  return p.canAskAgain ? 'sin-preguntar' : 'denegado';
}

/** Pide el permiso (tras la explicacion) y, si se concede, toma la ubicacion. */
export async function pedirPermiso(): Promise<EstadoPermiso> {
  const p = await Location.requestForegroundPermissionsAsync();
  if (!p.granted) return 'denegado';
  await refrescar(true);
  return 'concedido';
}

/**
 * Al abrir la app: solo espera a la respuesta del usuario; la ubicacion se
 * toma detras y `alTenerla` avisa. Concedido, se usa la del movil: la ciudad
 * que se hubiera elegido por no tener permiso deja de mandar.
 */
export async function pedirAlAbrir(alTenerla: () => void): Promise<void> {
  const p = await Location.requestForegroundPermissionsAsync();
  if (!p.granted) return;
  if ((await ubicacionGuardada())?.origen === 'ciudad') await olvidarUbicacion();
  void refrescar(true)
    .then(alTenerla)
    .catch(() => undefined);
}

async function refrescar(forzar = false): Promise<void> {
  const actual = await ubicacionGuardada();
  if (actual?.origen === 'ciudad') return;
  if (!(await Location.getForegroundPermissionsAsync()).granted) {
    // Permiso quitado en Ajustes: no se sigue mandando la de antes.
    if (actual) await guardar(null);
    return;
  }
  if (!forzar && actual && Date.now() - actual.en < VIGENCIA_MS) return;
  const posicion =
    (await Location.getLastKnownPositionAsync({ maxAge: VIGENCIA_MS })) ??
    (await Location.getCurrentPositionAsync({ accuracy: Location.Accuracy.Low }));
  await guardar({
    lat: redondear(posicion.coords.latitude),
    lon: redondear(posicion.coords.longitude),
    etiqueta: null,
    origen: 'movil',
    en: Date.now(),
  });
}

/** Refresca en segundo plano si toca; nunca hace esperar a una peticion. */
export function refrescarSiToca(): void {
  if (refrescando) return;
  refrescando = refrescar()
    .catch(() => undefined)
    .finally(() => {
      refrescando = null;
    });
}

/** El valor de `X-Ubicacion`, o null (el servidor usara la IP). */
export async function cabeceraUbicacion(): Promise<string | null> {
  refrescarSiToca();
  const u = await ubicacionGuardada();
  if (!u) return null;
  // La del movil caduca: si no se ha podido tomar otra, puede ser de otra ciudad.
  if (u.origen === 'movil' && Date.now() - u.en > CADUCIDAD_MS) return null;
  const base = `${u.lat},${u.lon}`;
  return u.etiqueta ? `${base},${encodeURIComponent(u.etiqueta)}` : base;
}
