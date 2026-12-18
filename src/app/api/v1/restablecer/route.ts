/**
 * Cambiar la contraseña con el token del enlace del correo.
 *
 * POST { token, password } → 204. Cierra todas las sesiones de la cuenta: las
 * de la web y los tokens de la app (tambien el de quien llama, si tenia).
 *
 * Errores: 400 DATOS_NO_VALIDOS (contraseña corta, o el cuerpo sin `token` o
 * `password` como texto), 400 ENLACE_NO_VALIDO (tambien vacio o demasiado
 * largo), 410 ENLACE_USADO, 410 ENLACE_CADUCADO, 429 DEMASIADOS_INTENTOS.
 */
import { z } from 'zod';
import { cuerpo, demasiadosIntentos, ErrorApi, publica, sinContenido } from '@/servicios/api-v1';
import { ipDe } from '@/servicios/intentos';
import { restablecerClave } from '@/servicios/recuperar-clave';

export const dynamic = 'force-dynamic';

/**
 * Aqui solo la forma: el token (vacio, largo…) y la contraseña los mira
 * `restablecerClave`, para que un enlace mal copiado de ENLACE_NO_VALIDO y no
 * un DATOS_NO_VALIDOS que parezca de la contraseña.
 */
const esquemaCuerpo = z.object({ token: z.string(), password: z.string() });

export const POST = publica(async ({ peticion }) => {
  const { token, password } = await cuerpo(peticion, esquemaCuerpo);
  const resultado = await restablecerClave(token, password, ipDe((n) => peticion.headers.get(n)));
  if (resultado.ok) return sinContenido();
  switch (resultado.motivo) {
    case 'ESPERA':
      return demasiadosIntentos(resultado.esperar);
    case 'CLAVE':
      throw new ErrorApi(400, 'DATOS_NO_VALIDOS', resultado.mensaje, { campo: 'password' });
    case 'CADUCADO':
      throw new ErrorApi(410, 'ENLACE_CADUCADO', resultado.mensaje);
    case 'USADO':
      throw new ErrorApi(410, 'ENLACE_USADO', resultado.mensaje);
    case 'NO_VALIDO':
      throw new ErrorApi(400, 'ENLACE_NO_VALIDO', resultado.mensaje);
  }
});
