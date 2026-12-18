/**
 * Sesion de la app nativa.
 *
 * POST   { email, password, dispositivo? } → 201 { token, caducaEn, usuario }
 * DELETE                                  → 204, cierra la de este dispositivo
 * DELETE ?todas=1                         → 204, cierra la de todos
 */
import { z } from 'zod';
import { comprobarCredenciales, datosDeUsuario } from '@/servicios/auth';
import { conSesion, cuerpo, ErrorApi, json, publica, sinContenido } from '@/servicios/api-v1';
import { crearToken, revocarToken, revocarTokens } from '@/servicios/tokens';

export const dynamic = 'force-dynamic';

const esquema = z.object({
  email: z.string().trim().min(1, 'Falta el correo.').max(200),
  password: z.string().min(1, 'Falta la contraseña.').max(200),
  dispositivo: z.string().max(120).nullish(),
});

export const POST = publica(async ({ peticion }) => {
  const { email, password, dispositivo } = await cuerpo(peticion, esquema);
  const userId = await comprobarCredenciales(email, password);
  if (!userId) {
    throw new ErrorApi(401, 'CREDENCIALES_INCORRECTAS', 'Correo o contraseña incorrectos.');
  }
  const { token, caducaEn } = await crearToken(userId, dispositivo);
  return json({ token, caducaEn, usuario: await datosDeUsuario(userId) }, 201);
});

export const DELETE = conSesion(async ({ peticion, userId, tokenId }) => {
  if (new URL(peticion.url).searchParams.get('todas') === '1') await revocarTokens(userId);
  else await revocarToken(tokenId);
  return sinContenido();
});
