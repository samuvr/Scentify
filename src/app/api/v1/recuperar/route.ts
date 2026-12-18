/**
 * «He olvidado la contraseña» desde la app: manda el enlace por correo.
 *
 * POST { email } → 202 { mensaje }, haya o no cuenta con ese correo.
 * 400 si el correo no es válido; 429 DEMASIADOS_INTENTOS con Retry-After (y un
 * mensaje que recuerda que el ultimo enlace que haya llegado sigue valiendo).
 *
 * La base del enlace es `SCENTIFY_URL` (obligatoria en produccion); el origen
 * de la peticion, que lo escribe quien llama, solo cuenta en desarrollo.
 *
 * El cambio en si se hace en la web, con el enlace del correo (/restablecer).
 */
import { esquemaRecuperar, MENSAJE_RECUPERAR, mensajeEsperaRecuperar } from '@/dominio/esquemas';
import { cuerpo, demasiadosIntentos, json, publica } from '@/servicios/api-v1';
import { ipDe } from '@/servicios/intentos';
import { pedirRestablecimiento } from '@/servicios/recuperar-clave';

export const dynamic = 'force-dynamic';

export const POST = publica(async ({ peticion }) => {
  const { email } = await cuerpo(peticion, esquemaRecuperar);
  const resultado = await pedirRestablecimiento(
    email,
    ipDe((n) => peticion.headers.get(n)),
    new URL(peticion.url).origin,
  );
  if (!resultado.ok) demasiadosIntentos(resultado.esperar, mensajeEsperaRecuperar(resultado.esperar));
  return json({ mensaje: MENSAJE_RECUPERAR }, 202);
});
