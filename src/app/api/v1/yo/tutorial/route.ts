/** POST → 204: tutorial terminado o saltado; no se vuelve a enseñar solo. */
import { conSesion, sinContenido } from '@/servicios/api-v1';
import { marcarTutorialVisto } from '@/servicios/auth';

export const dynamic = 'force-dynamic';

export const POST = conSesion(async ({ userId }) => {
  await marcarTutorialVisto(userId);
  return sinContenido();
});
