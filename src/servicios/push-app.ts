/**
 * Avisos de la app nativa: alta y baja de los tokens de Expo y envio por su
 * servicio de avisos (que los entrega por FCM en Android y APNs en iPhone).
 *
 * - El token cuelga de la sesion del movil (`push_token_app.sesion_id`): al
 *   cerrar sesion se va con ella.
 * - Expo responde a cada envio con un «ticket»; si el movil ya no existe lo
 *   dice ahi o, mas tarde, en el recibo. Los recibos se miran en la siguiente
 *   pasada del cron, y los tokens muertos se borran.
 * - `EXPO_ACCESS_TOKEN` es opcional: solo hace falta si en Expo se activa el
 *   envio con autenticacion («enhanced security for push notifications»).
 */
import 'server-only';
import { and, eq, gt, inArray, lt } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import { enTrozos, tokenMuerto, type MensajeExpo, type MovilApp, type TicketExpo } from '@/dominio/aviso-app';

const URL_ENVIO = 'https://exp.host/--/api/v2/push/send';
const URL_RECIBOS = 'https://exp.host/--/api/v2/push/getReceipts';

/** Los recibos tardan en estar; antes de esto no se preguntan. */
const ESPERA_RECIBO_MS = 15 * 60 * 1000;
/** Expo guarda los recibos un dia; pasado eso no vale la pena preguntar. */
const CADUCIDAD_RECIBO_MS = 24 * 60 * 60 * 1000;

export type Plataforma = 'ios' | 'android';

/**
 * Guarda el token del movil de esta sesion. Si ya existia (la app lo manda en
 * cada arranque, o el movil ha cambiado de cuenta), pasa a esta sesion.
 */
export async function guardarTokenApp(
  sesion: { userId: string; tokenId: string },
  token: string,
  plataforma: Plataforma,
  canal: string | null = null,
): Promise<void> {
  const ahora = new Date();
  await crearDb()
    .insert(schema.pushTokenApp)
    .values({ token, userId: sesion.userId, sesionId: sesion.tokenId, plataforma, canal })
    .onConflictDoUpdate({
      target: schema.pushTokenApp.token,
      set: { userId: sesion.userId, sesionId: sesion.tokenId, plataforma, canal, actualizadoEn: ahora },
    });
}

/** Baja de un token, solo si es de esa cuenta. Devuelve si habia algo que borrar. */
export async function borrarTokenApp(userId: string, token: string): Promise<boolean> {
  const filas = await crearDb()
    .delete(schema.pushTokenApp)
    .where(and(eq(schema.pushTokenApp.userId, userId), eq(schema.pushTokenApp.token, token)))
    .returning({ token: schema.pushTokenApp.token });
  return filas.length > 0;
}

/**
 * Los moviles (token y canal) con la sesion aun valida. Una sesion caducada se
 * borra en la limpieza del cron, pero hasta entonces su token sigue en la
 * tabla y no debe recibir nada.
 */
export async function movilesAppDe(userId: string, ahora = new Date()): Promise<MovilApp[]> {
  return crearDb()
    .select({ token: schema.pushTokenApp.token, canal: schema.pushTokenApp.canal })
    .from(schema.pushTokenApp)
    .innerJoin(schema.tokenApi, eq(schema.tokenApi.id, schema.pushTokenApp.sesionId))
    .where(and(eq(schema.pushTokenApp.userId, userId), gt(schema.tokenApi.caducaEn, ahora)));
}

async function olvidarTokens(tokens: string[]): Promise<void> {
  if (tokens.length === 0) return;
  await crearDb().delete(schema.pushTokenApp).where(inArray(schema.pushTokenApp.token, tokens));
}

function cabeceras(): Record<string, string> {
  const acceso = process.env.EXPO_ACCESS_TOKEN;
  return {
    accept: 'application/json',
    'accept-encoding': 'gzip, deflate',
    'content-type': 'application/json',
    ...(acceso ? { authorization: `Bearer ${acceso}` } : {}),
  };
}

export interface ResultadoEnvioApp {
  enviados: number;
  /** Tokens borrados porque el movil ya no existe. */
  olvidados: number;
  errores: string[];
}

/**
 * Envia los mensajes en trozos de 100. Un fallo de red o de Expo en un trozo
 * no para los demas: se anota y se sigue.
 */
export async function enviarAExpo(
  mensajes: MensajeExpo[],
  pedir: typeof fetch = fetch,
): Promise<ResultadoEnvioApp> {
  const resultado: ResultadoEnvioApp = { enviados: 0, olvidados: 0, errores: [] };
  const db = crearDb();
  for (const trozo of enTrozos(mensajes)) {
    let tickets: TicketExpo[];
    try {
      const respuesta = await pedir(URL_ENVIO, {
        method: 'POST',
        headers: cabeceras(),
        body: JSON.stringify(trozo),
        signal: AbortSignal.timeout(15_000),
      });
      const cuerpo = (await respuesta.json().catch(() => null)) as {
        data?: TicketExpo[];
        errors?: { message?: string }[];
      } | null;
      if (!respuesta.ok || !Array.isArray(cuerpo?.data)) {
        resultado.errores.push(
          `Expo ${respuesta.status}: ${cuerpo?.errors?.[0]?.message ?? 'respuesta inesperada'}`,
        );
        continue;
      }
      tickets = cuerpo.data;
    } catch (error) {
      resultado.errores.push(`Expo: ${String(error)}`);
      continue;
    }

    const muertos: string[] = [];
    const pendientes: { ticketId: string; token: string }[] = [];
    trozo.forEach((mensaje, i) => {
      const ticket = tickets[i];
      if (!ticket) return;
      if (ticket.status === 'ok') {
        resultado.enviados += 1;
        pendientes.push({ ticketId: ticket.id, token: mensaje.to });
      } else if (tokenMuerto(ticket)) {
        muertos.push(mensaje.to);
      } else {
        resultado.errores.push(`Expo: ${ticket.details?.error ?? ticket.message ?? 'error'}`);
      }
    });
    await olvidarTokens(muertos);
    resultado.olvidados += muertos.length;
    if (pendientes.length > 0) {
      await db.insert(schema.pushReciboPendiente).values(pendientes).onConflictDoNothing();
    }
  }
  return resultado;
}

/**
 * Mira los recibos de envios anteriores y borra los tokens de moviles que ya
 * no existen. Los recibos leidos, y los demasiado viejos, se quitan.
 */
export async function comprobarRecibos(
  ahora = new Date(),
  pedir: typeof fetch = fetch,
): Promise<{ revisados: number; olvidados: number; errores: string[] }> {
  const db = crearDb();
  const resultado = { revisados: 0, olvidados: 0, errores: [] as string[] };
  await db
    .delete(schema.pushReciboPendiente)
    .where(
      lt(schema.pushReciboPendiente.creadoEn, new Date(ahora.getTime() - CADUCIDAD_RECIBO_MS)),
    );
  const pendientes = await db
    .select({ ticketId: schema.pushReciboPendiente.ticketId, token: schema.pushReciboPendiente.token })
    .from(schema.pushReciboPendiente)
    .where(
      lt(schema.pushReciboPendiente.creadoEn, new Date(ahora.getTime() - ESPERA_RECIBO_MS)),
    );

  for (const trozo of enTrozos(pendientes, 300)) {
    let recibos: Record<string, { status: string; details?: { error?: string } }>;
    try {
      const respuesta = await pedir(URL_RECIBOS, {
        method: 'POST',
        headers: cabeceras(),
        body: JSON.stringify({ ids: trozo.map((p) => p.ticketId) }),
        signal: AbortSignal.timeout(15_000),
      });
      const cuerpo = (await respuesta.json().catch(() => null)) as { data?: typeof recibos } | null;
      if (!respuesta.ok || !cuerpo?.data || typeof cuerpo.data !== 'object') {
        resultado.errores.push(`Recibos de Expo: ${respuesta.status}`);
        continue;
      }
      recibos = cuerpo.data;
    } catch (error) {
      resultado.errores.push(`Recibos de Expo: ${String(error)}`);
      continue;
    }

    const leidos = trozo.filter((p) => recibos[p.ticketId]);
    const muertos = leidos.filter((p) => tokenMuerto(recibos[p.ticketId]!)).map((p) => p.token);
    for (const p of leidos) {
      const recibo = recibos[p.ticketId]!;
      if (recibo.status === 'error' && !tokenMuerto(recibo)) {
        resultado.errores.push(`Recibo de Expo: ${recibo.details?.error ?? 'error'}`);
      }
    }
    await olvidarTokens([...new Set(muertos)]);
    resultado.revisados += leidos.length;
    resultado.olvidados += new Set(muertos).size;
    if (leidos.length > 0) {
      await db.delete(schema.pushReciboPendiente).where(
        inArray(
          schema.pushReciboPendiente.ticketId,
          leidos.map((p) => p.ticketId),
        ),
      );
    }
  }
  return resultado;
}
