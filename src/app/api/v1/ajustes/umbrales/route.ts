/**
 * PUT { umbralVerano, umbralVeranoEntretiempo, umbralEntretiempo,
 *       umbralEntretiempoInvierno, bochornoHumedadPct, bochornoTemperaturaMin,
 *       bochornoIncremento } → 204
 *   Los siete a la vez: se validan juntos (el orden entre ellos importa).
 */
import { MENSAJE_UMBRALES, validarUmbrales } from '@/dominio/estacion';
import { conSesion, ErrorApi, sinContenido } from '@/servicios/api-v1';
import { guardarUmbrales } from '@/servicios/ajustes';

export const dynamic = 'force-dynamic';

export const PUT = conSesion(async ({ peticion, userId }) => {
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
  await guardarUmbrales(userId, resultado.umbrales);
  return sinContenido();
});
