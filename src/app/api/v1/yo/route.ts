/** GET → { id, email }: la cuenta del token. */
import { datosDeUsuario } from '@/servicios/auth';
import { conSesion, json, noEncontrado } from '@/servicios/api-v1';

export const dynamic = 'force-dynamic';

export const GET = conSesion(async ({ userId }) => {
  return json((await datosDeUsuario(userId)) ?? noEncontrado('La cuenta ya no existe.'));
});
