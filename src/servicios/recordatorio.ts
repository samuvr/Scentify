/**
 * Seccion 10.4 — Recordatorio diario.
 *
 * Si a cierta hora no hay ningun registro del dia, llega un aviso al movil.
 * En la web va por Web Push con VAPID, que no necesita ningun servicio de
 * terceros ni cuenta de pago: el navegador da un endpoint y el servidor le
 * escribe. En la app nativa, el mismo aviso va por Expo (`push-app.ts`).
 *
 * La tarea programada puede dispararse mas de una vez (o reintentarse), asi que
 * el envio queda anotado en `recordatorio_enviado` y el segundo intento del
 * mismo dia no hace nada.
 */
import 'server-only';
import { and, desc, eq, inArray, notInArray, sql } from 'drizzle-orm';
import webpush from 'web-push';
import { crearDb, schema } from '@/db';
import { elegirZona, fechaEnZona, ZONA_POR_DEFECTO } from '@/dominio/zona';
import { decidirAviso } from '@/dominio/aviso-diario';
import { mensajeExpo, type MensajeExpo } from '@/dominio/aviso-app';
import { esEndpointDePush } from '@/dominio/push-web';
import { enviarAExpo, movilesAppDe } from './push-app';
import { DIAS_HABITUAL, perfumeHabitual, usoDeAyer } from './consultas';
import { desplazarDias, usosDelDia } from './usos';

/** «Lo de siempre» se mira en este ultimo tramo, no en todo el historial. */

export interface AjusteRecordatorio {
  activo: boolean;
  /** Hora local, 0-23. */
  hora: number;
  /** Zona horaria del usuario al guardarlo; las filas antiguas no la tienen. */
  zona?: string;
  /**
   * «Pregúntame qué tal»: si ya hay algo registrado sin duracion o sin
   * valorar, el aviso lo pregunta. Sin el campo (ajustes de antes), si.
   */
  cierre?: boolean;
}

export const RECORDATORIO_POR_DEFECTO: AjusteRecordatorio = { activo: false, hora: 21, cierre: true };

/**
 * La hora mas tardia a la que puede salir el aviso.
 *
 * El cron de `vercel.json` corre una vez al dia a las 20:00 UTC (el plan
 * Hobby no admite mas): las 21:00 en invierno y las 22:00 en verano en la
 * España peninsular. El aviso sale si la hora local ya ha pasado la
 * configurada, asi que una hora mas tardia que la de esa pasada no saldria
 * nunca: el tope es 21.
 *
 * Con una pasada cada hora (`SCENTIFY_CRON_CADA_HORA=1`: el workflow
 * `.github/workflows/recordatorio-cada-hora.yml`, o un cron horario en un
 * plan Pro) el aviso sale a la hora local de cada uno, en cualquier zona, y
 * el tope sube a las 23.
 */
export function horaMaximaSegun(cadaHora: string | undefined): number {
  return cadaHora === '1' ? 23 : 21;
}

export const HORA_MAXIMA_RECORDATORIO = horaMaximaSegun(process.env.SCENTIFY_CRON_CADA_HORA);

export { ZONA_POR_DEFECTO };

/** El ajuste del recordatorio de un usuario, con los valores por defecto. */
export async function leerRecordatorio(userId: string): Promise<AjusteRecordatorio> {
  const [fila] = await crearDb()
    .select({ valor: schema.ajuste.valor })
    .from(schema.ajuste)
    .where(and(eq(schema.ajuste.userId, userId), eq(schema.ajuste.clave, 'recordatorio')))
    .limit(1);
  return { ...RECORDATORIO_POR_DEFECTO, ...((fila?.valor as Partial<AjusteRecordatorio>) ?? {}) };
}

/** Hora local actual en una zona, 0-23. */
export function horaLocal(zona = ZONA_POR_DEFECTO, ahora = new Date()): number {
  return Number(
    new Intl.DateTimeFormat('en-GB', { timeZone: zona, hour: '2-digit', hour12: false }).format(
      ahora,
    ),
  );
}

export function fechaLocal(zona = ZONA_POR_DEFECTO, ahora = new Date()): string {
  return fechaEnZona(zona, ahora);
}

function configurarVapid(): boolean {
  const publica = process.env.VAPID_PUBLIC_KEY;
  const privada = process.env.VAPID_PRIVATE_KEY;
  const contacto = process.env.VAPID_SUBJECT ?? 'mailto:scentify@localhost';
  if (!publica || !privada) return false;
  webpush.setVapidDetails(contacto, publica, privada);
  return true;
}

/** Navegadores con avisos por cuenta; al pasarse, se olvida el mas antiguo. */
const MAXIMO_SUSCRIPCIONES = 10;

export async function guardarSuscripcion(
  userId: string,
  suscripcion: { endpoint: string; keys: { p256dh: string; auth: string } },
): Promise<void> {
  const db = crearDb();
  await db
    .insert(schema.pushSuscripcion)
    .values({
      endpoint: suscripcion.endpoint,
      userId,
      p256dh: suscripcion.keys.p256dh,
      auth: suscripcion.keys.auth,
    })
    .onConflictDoUpdate({
      target: schema.pushSuscripcion.endpoint,
      set: {
        userId,
        p256dh: suscripcion.keys.p256dh,
        auth: suscripcion.keys.auth,
        creadoEn: new Date(),
      },
    });
  const { pushSuscripcion: p } = schema;
  const recientes = db
    .select({ endpoint: p.endpoint })
    .from(p)
    .where(eq(p.userId, userId))
    .orderBy(desc(p.creadoEn))
    .limit(MAXIMO_SUSCRIPCIONES);
  await db.delete(p).where(and(eq(p.userId, userId), notInArray(p.endpoint, recientes)));
}

/** Solo la del propio usuario: el endpoint lo manda el cliente. */
export async function borrarSuscripcion(userId: string, endpoint: string): Promise<void> {
  const db = crearDb();
  await db
    .delete(schema.pushSuscripcion)
    .where(
      and(eq(schema.pushSuscripcion.userId, userId), eq(schema.pushSuscripcion.endpoint, endpoint)),
    );
}

export interface ResultadoRecordatorios {
  revisados: number;
  /** A navegadores (Web Push). */
  enviados: number;
  /** A la app nativa (Expo). */
  enviadosApp: number;
  omitidos: string[];
}

interface EnvioWeb {
  userId: string;
  endpoint: string;
  claves: { p256dh: string; auth: string };
  cuerpo: string;
}

/** Lo que se espera a cada navegador, y a todos juntos. */
const PLAZO_ENVIO_WEB_MS = 4_000;
const PLAZO_WEB_MS = 60_000;
const ENVIOS_WEB_A_LA_VEZ = 20;

/**
 * Los avisos a navegadores, varios a la vez y con plazo. La direccion la pone
 * cada usuario, asi que alguna puede no contestar nunca: no puede frenar a los
 * demas ni dejar la pasada colgada.
 */
async function enviarAWeb(envios: EnvioWeb[], resultado: ResultadoRecordatorios): Promise<void> {
  const limite = Date.now() + PLAZO_WEB_MS;
  const cola = [...envios];

  const enviarUno = async (e: EnvioWeb) => {
    // Guardada antes de comprobarse al darla de alta.
    if (!esEndpointDePush(e.endpoint)) return borrarSuscripcion(e.userId, e.endpoint);
    let temporizador: ReturnType<typeof setTimeout> | undefined;
    try {
      await Promise.race([
        webpush.sendNotification({ endpoint: e.endpoint, keys: e.claves }, e.cuerpo, {
          timeout: PLAZO_ENVIO_WEB_MS,
        }),
        // El de web-push es de inactividad: un goteo de datos no lo dispara.
        new Promise<never>((_, rechazar) => {
          temporizador = setTimeout(() => rechazar(new Error('Sin respuesta')), PLAZO_ENVIO_WEB_MS);
        }),
      ]);
      resultado.enviados += 1;
    } catch (error) {
      // 404 y 410 significan que la suscripcion ya no vale: se limpia.
      const estado = (error as { statusCode?: number }).statusCode;
      if (estado === 404 || estado === 410) await borrarSuscripcion(e.userId, e.endpoint);
      else resultado.omitidos.push(`${e.endpoint.slice(0, 40)}…: ${String(error)}`);
    } finally {
      clearTimeout(temporizador);
    }
  };

  await Promise.all(
    Array.from({ length: ENVIOS_WEB_A_LA_VEZ }, async () => {
      while (cola.length > 0 && Date.now() < limite) {
        await enviarUno(cola.shift()!).catch((error) => resultado.omitidos.push(String(error)));
      }
    }),
  );
  if (cola.length > 0) resultado.omitidos.push(`${cola.length} avisos web sin enviar: se acabó el tiempo.`);
}

/**
 * Recorre los usuarios con recordatorio activo y, pasada su hora, decide UN
 * aviso: registrar el dia (si no hay nada) o cerrarlo (si falta duracion o
 * valoracion). Si no queda nada pendiente, no se avisa.
 */
export async function enviarRecordatoriosPendientes(
  ahora = new Date(),
  pedir: typeof fetch = fetch,
  /** Solo estos usuarios: para los tests, que corren a la vez y no deben verse. */
  soloDe?: string[],
): Promise<ResultadoRecordatorios> {
  const resultado: ResultadoRecordatorios = {
    revisados: 0,
    enviados: 0,
    enviadosApp: 0,
    omitidos: [],
  };
  // Sin VAPID no hay avisos al navegador, pero la app nativa no lo necesita.
  const conVapid = configurarVapid();
  if (!conVapid) resultado.omitidos.push('Sin claves VAPID: no se avisa a los navegadores.');
  // Se juntan y se envian al final: primero los de la app, que van de cien en
  // cien a un solo sitio, y luego los de los navegadores, que pueden tardar.
  const mensajesApp: MensajeExpo[] = [];
  const enviosWeb: EnvioWeb[] = [];

  const db = crearDb();
  const configuraciones = await db
    .select({ userId: schema.ajuste.userId, valor: schema.ajuste.valor })
    .from(schema.ajuste)
    .where(
      and(
        eq(schema.ajuste.clave, 'recordatorio'),
        soloDe ? inArray(schema.ajuste.userId, soloDe) : undefined,
      ),
    );

  for (const { userId, valor } of configuraciones) {
    // Un fallo con uno no deja sin aviso a los demas.
    try {
      const ajuste = valor as Partial<AjusteRecordatorio> | null;
      if (!ajuste?.activo) continue;
      resultado.revisados += 1;

      // Una hora guardada antes de existir el tope (22, 23) se trata como la
      // ultima posible: mejor el aviso un poco antes que ninguno.
      const hora = Math.min(
        typeof ajuste.hora === 'number' ? ajuste.hora : RECORDATORIO_POR_DEFECTO.hora,
        HORA_MAXIMA_RECORDATORIO,
      );
      const zona = elegirZona(ajuste.zona);
      if (horaLocal(zona, ahora) < hora) continue;

      const hoy = fechaLocal(zona, ahora);

      const [usosDeHoy, ayer, habitual] = await Promise.all([
        usosDelDia(userId, hoy),
        usoDeAyer(userId, desplazarDias(hoy, -1)),
        perfumeHabitual(userId, desplazarDias(hoy, -DIAS_HABITUAL)),
      ]);
      const aviso = decidirAviso({
        hoy,
        usosDeHoy,
        ayer,
        habitual,
        preguntarCierre: ajuste.cierre !== false,
      });
      if (!aviso) continue;

      // Sin claves VAPID, quien solo tiene navegadores no puede recibir nada:
      // no se anota, y si se arreglan las claves una segunda pasada aun avisa.
      const moviles = await movilesAppDe(userId);
      if (!conVapid && moviles.length === 0) continue;

      // Anotar antes de enviar: si el envio falla a medias, no se repite el aviso
      // a las suscripciones que si lo recibieron.
      const anotado = await db
        .insert(schema.recordatorioEnviado)
        .values({ userId, fecha: hoy })
        .onConflictDoNothing()
        .returning({ fecha: schema.recordatorioEnviado.fecha });
      if (anotado.length === 0) continue;

      for (const movil of moviles) mensajesApp.push(mensajeExpo(movil, aviso));

      const suscripciones = conVapid
        ? await db
            .select()
            .from(schema.pushSuscripcion)
            .where(eq(schema.pushSuscripcion.userId, userId))
        : [];

      const cuerpo = JSON.stringify({
        titulo: aviso.titulo,
        cuerpo: aviso.cuerpo,
        url: aviso.url,
        urlSinAcciones: aviso.urlSinAcciones,
        acciones: aviso.acciones,
        usuarioId: userId,
      });
      for (const s of suscripciones) {
        enviosWeb.push({
          userId,
          endpoint: s.endpoint,
          claves: { p256dh: s.p256dh, auth: s.auth },
          cuerpo,
        });
      }
    } catch (error) {
      console.error('[recordatorio]', error);
      resultado.omitidos.push(`Un usuario: ${String(error)}`);
    }
  }

  if (mensajesApp.length > 0) {
    const app = await enviarAExpo(mensajesApp, pedir);
    resultado.enviadosApp = app.enviados;
    resultado.omitidos.push(...app.errores);
  }
  await enviarAWeb(enviosWeb, resultado);

  return resultado;
}

/** Limpia los registros de envio viejos, que solo sirven para el dia en curso. */
export async function limpiarRecordatoriosViejos(): Promise<void> {
  const db = crearDb();
  await db
    .delete(schema.recordatorioEnviado)
    .where(sql`${schema.recordatorioEnviado.fecha} < current_date - 7`);
}
