/**
 * Registro diario.
 *
 * POST { id, perfumeId, fecha, momento, contextoId, ... }
 *   → 201 { id, yaExistia: false, idoneidad, estacion }
 *   → 200 { ..., yaExistia: true } si ese id ya estaba
 *   El id lo genera la app (UUID): la cola sin conexion puede reenviar el
 *   mismo registro sin duplicarlo.
 */
import { esquemaUso } from '@/dominio/esquemas';
import { conSesion, cuerpo, json } from '@/servicios/api-v1';
import { registrarUso, type DatosUso } from '@/servicios/usos';

export const dynamic = 'force-dynamic';

const esquema = esquemaUso.required({ id: true });

export const POST = conSesion(async ({ peticion, userId }) => {
  const resultado = await registrarUso(userId, (await cuerpo(peticion, esquema)) as DatosUso);
  return json(resultado, resultado.yaExistia ? 200 : 201);
});
