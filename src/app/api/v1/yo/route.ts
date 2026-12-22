/**
 * GET    → { id, email, tieneContrasena, conGoogle, tutorialVisto }
 * DELETE { password } → 204: borra la cuenta y todo lo suyo (ver
 *   `servicios/cuenta.ts`). Pide la contraseña porque no tiene vuelta atras; si
 *   la cuenta no tiene (`tieneContrasena: false`), { email } con su correo.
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
  const datos = await cuerpo(
    peticion,
    z
      .object({ password: z.string().max(200).optional(), email: z.string().max(200).optional() })
      .strict()
      .refine((d) => d.password || d.email, 'Escribe tu contraseña.'),
  );
  const borrado = await borrarCuenta(userId, (datos.password || datos.email)!);
  if (borrado.resultado === 'esperar') demasiadosIntentos(borrado.segundos);
  if (borrado.resultado === 'contrasena-incorrecta') {
    throw new ErrorApi(
      403,
      'CREDENCIALES_INCORRECTAS',
      datos.email ? 'Ese no es el correo de tu cuenta.' : 'La contraseña no es correcta.',
    );
  }
  return sinContenido();
});
