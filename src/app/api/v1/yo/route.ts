/**
 * GET    → { id, email }: la cuenta del token.
 * DELETE { password } → 204: borra la cuenta y todo lo suyo (ver
 *   `servicios/cuenta.ts`). Pide la contraseña porque no tiene vuelta atras.
 *   Si no es la suya, 403 CREDENCIALES_INCORRECTAS (no 401: la sesion sigue
 *   valiendo y la app no debe echar al usuario). Tras 5 fallos en 15 min,
 *   429 DEMASIADOS_INTENTOS.
 */
import { z } from 'zod';
import { datosDeUsuario } from '@/servicios/auth';
import { borrarCuenta } from '@/servicios/cuenta';
import {
  conSesion,
  cuerpo,
  demasiadosIntentos,
  ErrorApi,
  json,
  noEncontrado,
  sinContenido,
} from '@/servicios/api-v1';

export const dynamic = 'force-dynamic';

export const GET = conSesion(async ({ userId }) => {
  return json((await datosDeUsuario(userId)) ?? noEncontrado('La cuenta ya no existe.'));
});

export const DELETE = conSesion(async ({ peticion, userId }) => {
  const { password } = await cuerpo(
    peticion,
    z.object({ password: z.string().min(1, 'Escribe tu contraseña.').max(200) }).strict(),
  );
  const borrado = await borrarCuenta(userId, password);
  if (borrado.resultado === 'esperar') demasiadosIntentos(borrado.segundos);
  if (borrado.resultado === 'contrasena-incorrecta') {
    throw new ErrorApi(403, 'CREDENCIALES_INCORRECTAS', 'La contraseña no es correcta.');
  }
  return sinContenido();
});
