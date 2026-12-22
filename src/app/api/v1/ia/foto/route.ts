/**
 * POST { foto } (data URL JPEG) → { llamadaId, lectura, candidatos }
 *   Lee la etiqueta de un frasco. Responde con latido (ver `conLatido`).
 */
import { esquemaFotoIa } from '@/dominio/esquemas';
import { conSesion, cuerpo } from '@/servicios/api-v1';
import { leerFoto } from '@/servicios/ia/foto';
import { conFotoUrl, conLatido, exigirPermisoIa } from '@/servicios/ia/para-app';

export const dynamic = 'force-dynamic';
export const maxDuration = 60;

export const POST = conSesion(async ({ peticion, userId }) => {
  await exigirPermisoIa(userId);
  const { foto } = await cuerpo(peticion, esquemaFotoIa);
  return conLatido(userId, async () => {
    const r = await leerFoto(userId, foto);
    return { ...r, candidatos: conFotoUrl(r.candidatos) };
  });
});
