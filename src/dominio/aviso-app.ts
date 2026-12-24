/**
 * El aviso diario en la app nativa, por el servicio de avisos de Expo.
 *
 * Es el mismo aviso que el de la web (`decidirAviso`), con otra envoltura.
 * Los botones de una notificacion nativa se declaran en la app por
 * «categorias» de titulos fijos, asi que aqui se elige la categoria segun que
 * botones hay, y lo que hace cada uno viaja en `data.acciones` con el mismo
 * `id` que el boton. Categorias que la app tiene que declarar:
 *
 * | categoria                    | botones (id)                              |
 * |------------------------------|-------------------------------------------|
 * | `registrar`                  | ninguno                                   |
 * | `registrar-repetir`          | `repetir`                                 |
 * | `registrar-habitual`         | `habitual`                                |
 * | `registrar-repetir-habitual` | `repetir`, `habitual`                     |
 * | `cerrar`                     | ninguno                                   |
 * | `cerrar-duracion`            | `duracion-DE_4_6H`, `duracion-MAS_8H`     |
 *
 * Funciones puras: el envio esta en `servicios/push-app.ts`.
 */
import type { AvisoDiario } from './aviso-diario';

/** Canal de Android del aviso, con vibración: la app lo crea con este id y lo dice en `PUT /push`. */
export const CANAL_ANDROID = 'recordatorio-2';
/** El de las versiones de la app que no dicen su canal (no vibraba). */
export const CANAL_ANDROID_ANTERIOR = 'recordatorio';

/** Un móvil al que avisar; `canal` es null si su versión de la app no lo dice. */
export interface MovilApp {
  token: string;
  canal: string | null;
}

/** Formato de los tokens que da Expo: `ExponentPushToken[…]` (o `ExpoPushToken[…]`). */
const TOKEN_EXPO = /^Expo(?:nent)?PushToken\[[A-Za-z0-9_-]{10,100}\]$/;

export function esTokenExpo(token: string): boolean {
  return TOKEN_EXPO.test(token);
}

export function categoriaDelAviso(aviso: AvisoDiario): string {
  if (aviso.tipo === 'cerrar') return aviso.acciones.length > 0 ? 'cerrar-duracion' : 'cerrar';
  const ids = aviso.acciones.map((a) => a.id);
  const partes = ['registrar'];
  if (ids.includes('repetir')) partes.push('repetir');
  if (ids.includes('habitual')) partes.push('habitual');
  return partes.join('-');
}

export interface MensajeExpo {
  to: string;
  title: string;
  body: string;
  sound: 'default';
  channelId: string;
  categoryId: string;
  /** Un dia: pasado eso, el aviso de «hoy» ya no tiene sentido. */
  ttl: number;
  data: {
    tipo: AvisoDiario['tipo'];
    url: string;
    urlSinAcciones: string;
    acciones: AvisoDiario['acciones'];
  };
}

export function mensajeExpo(movil: MovilApp, aviso: AvisoDiario): MensajeExpo {
  return {
    to: movil.token,
    title: aviso.titulo,
    body: aviso.cuerpo,
    sound: 'default',
    channelId: movil.canal ?? CANAL_ANDROID_ANTERIOR,
    categoryId: categoriaDelAviso(aviso),
    ttl: 60 * 60 * 24,
    data: {
      tipo: aviso.tipo,
      url: aviso.url,
      urlSinAcciones: aviso.urlSinAcciones,
      acciones: aviso.acciones,
    },
  };
}

/** Lo que devuelve Expo por cada mensaje enviado (un «ticket»). */
export type TicketExpo =
  | { status: 'ok'; id: string }
  | { status: 'error'; message?: string; details?: { error?: string } };

/** El movil ya no existe para Expo (app desinstalada, token revocado): hay que olvidarlo. */
export function tokenMuerto(respuesta: { status: string; details?: { error?: string } }): boolean {
  return respuesta.status === 'error' && respuesta.details?.error === 'DeviceNotRegistered';
}

/** Trozos de como mucho `tamano`: Expo admite 100 mensajes por peticion. */
export function enTrozos<T>(lista: T[], tamano = 100): T[][] {
  const trozos: T[][] = [];
  for (let i = 0; i < lista.length; i += tamano) trozos.push(lista.slice(i, i + tamano));
  return trozos;
}
