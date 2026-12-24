/**
 * Avisos nativos (Expo → APNs/FCM). El servidor manda el recordatorio diario
 * con `categoryId` y en `data` las acciones (ver «Avisos» en docs/api-v1.md):
 * - un boton con `registrar` apunta ese uso (POST /usos, con
 *   la cola si no hay red) y lleva a Hoy, donde se ve;
 * - uno con `completar` pone la duracion (PATCH /usos/:id);
 * - tocar el aviso abre Hoy en el estado que diga `url`.
 *
 * Aparte esta «Qué me pongo a continuación», que programa el propio movil
 * (`siguiente.ts`) y abre Sugerir.
 *
 * El permiso se pide al abrir la app (`PermisosAlEntrar.ts`) y, si entonces no
 * se dio, al activar un recordatorio (`activarAvisos`).
 */
import Constants from 'expo-constants';
import * as Crypto from 'expo-crypto';
import * as Device from 'expo-device';
import * as Notifications from 'expo-notifications';
import { router } from 'expo-router';
import { useEffect } from 'react';
import { Platform } from 'react-native';
import { api } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { enviarOEncolar } from '~/datos/cola';
import { CANAL_ANDROID, CANAL_ANDROID_ANTERIOR } from '@/dominio/aviso-app';
import { crearCanal, quitarCanal } from './canales';
import { reprogramarSiguiente } from './siguiente';

interface PlantillaUso {
  perfumeId: string;
  nombre: string;
  momento: 'DIA' | 'NOCHE';
  contextoId: string;
  contexto: string;
  sprays: number | null;
  fecha: string;
}

interface AccionAviso {
  id: string;
  titulo: string;
  registrar?: PlantillaUso;
  completar?: { usoId: string; duracionPercibida: string };
}

interface DatosAviso {
  tipo?: 'registrar' | 'cerrar' | 'siguiente';
  /** En «siguiente»: para que dia se elige. */
  dia?: 'hoy' | 'manana';
  url?: string;
  urlSinAcciones?: string;
  acciones?: AccionAviso[];
}

const DURACIONES = [
  { id: 'duracion-DE_4_6H', titulo: '4-6 h' },
  { id: 'duracion-MAS_8H', titulo: 'Más de 8 h' },
];

/** Los botones de cada categoria (iOS los fija de antemano; el texto exacto va en el aviso). */
async function declararCategorias() {
  const boton = (identifier: string, buttonTitle: string) => ({
    identifier,
    buttonTitle,
    // Abre la app: sin una tarea en segundo plano (expo-task-manager), con la
    // app cerrada los oyentes no se llaman y el toque se perderia. Al abrirse,
    // `getLastNotificationResponse` la recoge y `responder` la procesa.
    options: { opensAppToForeground: true },
  });
  const repetir = boton('repetir', 'Repetir el de ayer');
  const habitual = boton('habitual', 'Lo de siempre');
  await Promise.all([
    Notifications.setNotificationCategoryAsync('registrar', []),
    Notifications.setNotificationCategoryAsync('registrar-repetir', [repetir]),
    Notifications.setNotificationCategoryAsync('registrar-habitual', [habitual]),
    Notifications.setNotificationCategoryAsync('registrar-repetir-habitual', [repetir, habitual]),
    Notifications.setNotificationCategoryAsync('cerrar', []),
    Notifications.setNotificationCategoryAsync(
      'cerrar-duracion',
      DURACIONES.map((d) => boton(d.id, d.titulo)),
    ),
  ]);
}

const prepararCanal = () => crearCanal(CANAL_ANDROID, 'Recordatorio diario', CANAL_ANDROID_ANTERIOR);

function idProyecto(): string | undefined {
  const extra = Constants.expoConfig?.extra as { eas?: { projectId?: string } } | undefined;
  return extra?.eas?.projectId ?? Constants.easConfig?.projectId;
}

/**
 * Manda el token al servidor (en cada arranque: puede cambiar). Sin permiso o
 * sin proyecto de EAS (desarrollo) no hace nada.
 */
async function registrarToken(): Promise<boolean> {
  if (!Device.isDevice || Platform.OS === 'web') return false;
  const { granted } = await Notifications.getPermissionsAsync();
  if (!granted) return false;
  const projectId = idProyecto();
  if (!projectId) return false;
  const { data: token } = await Notifications.getExpoPushTokenAsync({ projectId });
  if (Platform.OS === 'ios') {
    await api('PUT', '/push', { token, plataforma: 'ios' });
    return true;
  }
  // El servidor manda por el canal que se le diga aquí: tiene que existir ya, y
  // el anterior no se quita hasta que lo sabe.
  await prepararCanal();
  await api('PUT', '/push', { token, plataforma: 'android', canal: CANAL_ANDROID });
  await quitarCanal(CANAL_ANDROID_ANTERIOR).catch(() => undefined);
  return true;
}

/** Pide el permiso y registra el movil. Devuelve si quedan activos. */
export async function activarAvisos(): Promise<boolean> {
  await prepararCanal();
  const actual = await Notifications.getPermissionsAsync();
  const permiso = actual.granted ? actual : await Notifications.requestPermissionsAsync();
  if (!permiso.granted) return false;
  return registrarToken().catch(() => false);
}

/**
 * Al abrir la app: pide el permiso si aun se puede preguntar. Devuelve true
 * solo si se acaba de conceder.
 */
export async function pedirAvisosAlAbrir(): Promise<boolean> {
  if (Platform.OS === 'web') return false;
  const actual = await Notifications.getPermissionsAsync();
  if (actual.granted || !actual.canAskAgain) return false;
  // En Android 13 o posterior, sin un canal creado el sistema no pregunta.
  await prepararCanal();
  const { granted } = await Notifications.requestPermissionsAsync();
  if (granted) void registrarToken().catch(() => undefined);
  return granted;
}

export async function avisosPermitidos(): Promise<boolean> {
  if (Platform.OS === 'web') return false;
  return (await Notifications.getPermissionsAsync()).granted;
}

/**
 * Un UUID fijo para cada (aviso, boton): si la misma respuesta se procesa dos
 * veces, el servidor ve el mismo id y no duplica el uso.
 */
async function idDeRespuesta(respuesta: Notifications.NotificationResponse): Promise<string> {
  const h = await Crypto.digestStringAsync(
    Crypto.CryptoDigestAlgorithm.SHA256,
    `${respuesta.notification.request.identifier}:${respuesta.actionIdentifier}`,
  );
  const variante = ((parseInt(h[16]!, 16) & 0x3) | 0x8).toString(16);
  return `${h.slice(0, 8)}-${h.slice(8, 12)}-5${h.slice(13, 16)}-${variante}${h.slice(17, 20)}-${h.slice(20, 32)}`;
}

/**
 * El boton del aviso abre la app (ver `declararCategorias`): se lleva a Hoy,
 * donde se ve el uso nuevo o pendiente, y se confirma con un haptico. Si no
 * se ha podido guardar, se dice (`?aviso=error`) en vez de callarlo.
 */
function confirmarAccion(envio: Promise<{ encolado: boolean }>): Promise<void> {
  return envio.then(
    ({ encolado }) => {
      haptico.exito();
      router.navigate(`/hoy?aviso=${encolado ? 'pendiente' : 'guardado'}` as '/hoy');
    },
    () => {
      haptico.error();
      router.navigate('/hoy?aviso=error' as '/hoy');
    },
  );
}

/** Lo que pasa al tocar un boton del aviso o el aviso mismo. */
async function responder(respuesta: Notifications.NotificationResponse) {
  const datos = (respuesta.notification.request.content.data ?? {}) as DatosAviso;
  if (datos.tipo === 'siguiente') {
    // `en`: el mismo aviso dos dias seguidos son los mismos parametros, y
    // Sugerir no se enteraria de que tiene que volver a ese dia.
    router.navigate({ pathname: '/sugerir', params: { dia: datos.dia ?? 'hoy', en: String(Date.now()) } });
    return;
  }
  const accion = datos.acciones?.find((a) => a.id === respuesta.actionIdentifier);

  if (accion?.registrar) {
    const r = accion.registrar;
    // El mismo id en la cola y en el servidor: reintentar no duplica.
    const id = await idDeRespuesta(respuesta);
    await confirmarAccion(
      enviarOEncolar({
        id,
        metodo: 'POST',
        ruta: '/usos',
        cuerpo: {
          id,
          perfumeId: r.perfumeId,
          fecha: r.fecha,
          momento: r.momento,
          contextoId: r.contextoId,
          sprays: r.sprays,
        },
        descripcion: `${r.nombre} · ${r.momento === 'DIA' ? 'Día' : 'Noche'} · ${r.contexto}`,
      }),
    );
    return;
  }
  if (accion?.completar) {
    const c = accion.completar;
    await confirmarAccion(
      enviarOEncolar({
        id: `completar-${c.usoId}`,
        metodo: 'PATCH',
        ruta: `/usos/${c.usoId}`,
        cuerpo: { duracionPercibida: c.duracionPercibida },
        descripcion: 'Duración del día',
      }),
    );
    return;
  }
  // Toque en el aviso: sin botones (o en iOS sin desplegarlo) vale lo de
  // `urlSinAcciones`, que en «registrar» repite el de ayer con su Deshacer.
  const url =
    respuesta.actionIdentifier === Notifications.DEFAULT_ACTION_IDENTIFIER
      ? (datos.acciones?.length ? datos.url : datos.urlSinAcciones) ?? '/'
      : '/';
  // Las URL del aviso son las de la web («/?toque=ayer»); aqui Hoy es «/hoy».
  const consulta = url.startsWith('/?') ? url.slice(1) : '';
  router.navigate(`/hoy${consulta}` as '/hoy');
}

export function useAvisos(dentro: boolean) {
  useEffect(() => {
    if (!dentro || Platform.OS === 'web') return;
    Notifications.setNotificationHandler({
      handleNotification: async () => ({
        shouldShowBanner: true,
        shouldShowList: true,
        // Con la app abierta también suena y, en Android, vibra.
        shouldPlaySound: true,
        shouldSetBadge: false,
      }),
    });
    void prepararCanal();
    void declararCategorias().catch(() => undefined);
    void registrarToken().catch(() => undefined);
    void reprogramarSiguiente().catch(() => undefined);

    // Un aviso tocado con la app cerrada llega como «ultima respuesta».
    const ultima = Notifications.getLastNotificationResponse();
    if (ultima) {
      void responder(ultima);
      Notifications.clearLastNotificationResponse();
    }
    const sub = Notifications.addNotificationResponseReceivedListener((r) => {
      // El modulo nativo la guarda como «ultima» aunque la atienda el oyente:
      // se borra para no volver a procesarla al reentrar.
      Notifications.clearLastNotificationResponse();
      void responder(r);
    });
    return () => sub.remove();
  }, [dentro]);
}
