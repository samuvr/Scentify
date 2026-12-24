/**
 * Avisos de la app nativa.
 *
 * PUT    { token, plataforma: 'ios'|'android', canal? } → 204
 *   Da de alta el token de Expo de este movil, colgado de esta sesion. La app
 *   lo manda en cada arranque (el token puede cambiar), y de paso se guarda la
 *   zona horaria del movil para la hora del recordatorio. `canal` es el canal
 *   de Android que ha creado; las versiones que no lo mandan usan el anterior.
 * DELETE { token } → 204
 *   Baja del token (el usuario ha quitado los avisos). Al cerrar sesion no
 *   hace falta: el token se va con la sesion.
 */
import { z } from 'zod';
import { CANAL_ANDROID, CANAL_ANDROID_ANTERIOR, esTokenExpo } from '@/dominio/aviso-app';
import { conSesion, cuerpo, sinContenido } from '@/servicios/api-v1';
import { guardarAjuste } from '@/servicios/ajustes';
import { borrarTokenApp, guardarTokenApp } from '@/servicios/push-app';
import { leerRecordatorio } from '@/servicios/recordatorio';

export const dynamic = 'force-dynamic';

const esquemaToken = z.string().refine(esTokenExpo, 'No es un token de avisos de Expo.');

const esquemaAlta = z
  .object({
    token: esquemaToken,
    plataforma: z.enum(['ios', 'android']),
    canal: z.enum([CANAL_ANDROID, CANAL_ANDROID_ANTERIOR]).optional(),
  })
  .strict();

export const PUT = conSesion(async ({ peticion, userId, tokenId, zona }) => {
  const { token, plataforma, canal } = await cuerpo(peticion, esquemaAlta);
  await guardarTokenApp({ userId, tokenId }, token, plataforma, canal);
  // El cron no tiene peticion de la que sacar la zona: se guarda con el ajuste.
  const recordatorio = await leerRecordatorio(userId);
  if (recordatorio.zona !== zona) await guardarAjuste(userId, 'recordatorio', { ...recordatorio, zona });
  return sinContenido();
});

export const DELETE = conSesion(async ({ peticion, userId }) => {
  const { token } = await cuerpo(peticion, z.object({ token: z.string().max(200) }).strict());
  await borrarTokenApp(userId, token);
  return sinContenido();
});
