/**
 * PUT { umbralVerano, umbralVeranoEntretiempo, umbralEntretiempo,
 *       umbralEntretiempoInvierno, bochornoHumedadPct, bochornoTemperaturaMin,
 *       bochornoIncremento } → 204
 *   Los siete a la vez: se validan juntos (el orden entre ellos importa).
 *   Son comunes a todas las cuentas, asi que solo quien administra puede
 *   cambiarlos (403 para el resto). La app ya no los enseña: se cambian en
 *   `/admin`. La ruta queda para las versiones instaladas que aun la llaman.
 */
import { MENSAJE_UMBRALES, validarUmbrales } from '@/dominio/estacion';
import { conSesion, ErrorApi, sinContenido } from '@/servicios/api-v1';
import { esAdmin } from '@/servicios/admin';
import { guardarUmbrales } from '@/servicios/ajustes';

export const dynamic = 'force-dynamic';

export const PUT = conSesion(async ({ peticion, userId }) => {
  if (!(await esAdmin(userId))) {
    throw new ErrorApi(403, 'PROHIBIDO', 'Los umbrales de temperatura los fija quien administra Scentify.');
  }
  const entrada: unknown = await peticion.json().catch(() => null);
  if (!entrada || typeof entrada !== 'object' || Array.isArray(entrada)) {
    throw new ErrorApi(400, 'DATOS_NO_VALIDOS', 'El cuerpo no es un objeto JSON.');
  }
  const resultado = validarUmbrales(entrada as Record<string, unknown>);
  if (!resultado.ok) {
    throw new ErrorApi(422, 'DATOS_NO_VALIDOS', MENSAJE_UMBRALES[resultado.error], {
      motivo: resultado.error,
    });
  }
  await guardarUmbrales(resultado.umbrales);
  return sinContenido();
});
