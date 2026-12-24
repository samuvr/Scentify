/**
 * Sesion de la app nativa.
 *
 * POST   { email, password, dispositivo? } → 201 { token, caducaEn, usuario }
 * DELETE                                  → 204, cierra la de este dispositivo
 * DELETE ?todas=1                         → 204, cierra la de todos, tambien los navegadores
 *
 * Tras muchos fallos seguidos, 429 DEMASIADOS_INTENTOS con Retry-After.
 */
import { z } from 'zod';
import { datosDeUsuario, entrar } from '@/servicios/auth';
import { ipDe } from '@/servicios/intentos';
import {
  conSesion,
  cuerpo,
  demasiadosIntentos,
  ErrorApi,
  json,
  publica,
  sinContenido,
} from '@/servicios/api-v1';
import { cerrarTodasLasSesiones, crearToken, revocarToken } from '@/servicios/tokens';

export const dynamic = 'force-dynamic';

const esquema = z.object({
  email: z.string().trim().min(1, 'Falta el correo.').max(200),
  password: z.string().min(1, 'Falta la contraseña.').max(200),
  dispositivo: z.string().max(120).nullish(),
});

export const POST = publica(async ({ peticion }) => {
  const { email, password, dispositivo } = await cuerpo(peticion, esquema);
  const resultado = await entrar(email, password, ipDe((n) => peticion.headers.get(n)));
  if (!resultado.ok) {
    if (resultado.esperar) demasiadosIntentos(resultado.esperar);
    throw new ErrorApi(401, 'CREDENCIALES_INCORRECTAS', 'Correo o contraseña incorrectos.');
  }
  const { userId } = resultado;
  const { token, caducaEn } = await crearToken(userId, dispositivo);
  return json({ token, caducaEn, usuario: await datosDeUsuario(userId) }, 201);
});

export const DELETE = conSesion(async ({ peticion, userId, tokenId }) => {
  if (new URL(peticion.url).searchParams.get('todas') === '1') await cerrarTodasLasSesiones(userId);
  else await revocarToken(tokenId);
  return sinContenido();
});
