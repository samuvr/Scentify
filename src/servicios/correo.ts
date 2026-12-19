/**
 * Correos transaccionales: de momento, solo el enlace para restablecer la
 * contraseña. Se mandan por la API HTTP de Resend (sin SDK: es un POST).
 *
 * - Con `RESEND_API_KEY` y `SCENTIFY_CORREO_REMITENTE`, se envian de verdad.
 * - Sin ellas, en desarrollo y en los tests el correo se escribe en la
 *   consola (asi se puede seguir el enlace a mano) y no falla; en produccion
 *   es un error: un enlace que nunca llega no se puede dejar pasar callado.
 * - Los tests fijan su propio emisor con `fijarEmisorDeCorreo` y leen lo que
 *   se habria mandado, sin peticiones de verdad.
 */
import 'server-only';

export interface Correo {
  para: string;
  asunto: string;
  texto: string;
  html?: string;
}

export type EmisorDeCorreo = (correo: Correo) => Promise<void>;

const URL_RESEND = 'https://api.resend.com/emails';
const ESPERA_MS = 10_000;

let emisorDePruebas: EmisorDeCorreo | null = null;

/** Para los tests: sustituye el envio. Con null, vuelve el de verdad. */
export function fijarEmisorDeCorreo(emisor: EmisorDeCorreo | null): void {
  emisorDePruebas = emisor;
}

function configuracion(): { clave: string; remitente: string } | null {
  const clave = process.env.RESEND_API_KEY?.trim();
  const remitente = process.env.SCENTIFY_CORREO_REMITENTE?.trim();
  return clave && remitente ? { clave, remitente } : null;
}

/** ¿Se pueden mandar correos de verdad? */
export function correoConfigurado(): boolean {
  return configuracion() !== null;
}

async function enviarConResend(
  correo: Correo,
  { clave, remitente }: { clave: string; remitente: string },
): Promise<void> {
  const respuesta = await fetch(URL_RESEND, {
    method: 'POST',
    headers: { authorization: `Bearer ${clave}`, 'content-type': 'application/json' },
    body: JSON.stringify({
      from: remitente,
      to: [correo.para],
      subject: correo.asunto,
      text: correo.texto,
      ...(correo.html ? { html: correo.html } : {}),
    }),
    signal: AbortSignal.timeout(ESPERA_MS),
  });
  if (!respuesta.ok) {
    const detalle = await respuesta.text().catch(() => '');
    throw new Error(`Resend ha rechazado el correo (${respuesta.status}): ${detalle.slice(0, 300)}`);
  }
}

export async function enviarCorreo(correo: Correo): Promise<void> {
  if (emisorDePruebas) return emisorDePruebas(correo);
  const config = configuracion();
  if (config) return enviarConResend(correo, config);
  if (process.env.NODE_ENV === 'production') {
    throw new Error(
      'No se puede enviar correo: faltan RESEND_API_KEY y SCENTIFY_CORREO_REMITENTE en el entorno.',
    );
  }
  console.info(
    `[correo] Sin RESEND_API_KEY / SCENTIFY_CORREO_REMITENTE no se envía; esto es lo que llegaría.\n` +
      `Para: ${correo.para}\nAsunto: ${correo.asunto}\n\n${correo.texto}`,
  );
}
