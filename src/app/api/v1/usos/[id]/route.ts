/**
 * Un registro del diario.
 *
 * PATCH  { sprays?, duracionPercibida?, valoracionDia?, comentario? } → 204
 *   El cierre del dia: solo cambia lo que llega; null lo deja en blanco.
 * PUT    { id, perfumeId, fecha, ... } → 201 { id, idoneidad, estacion }
 *   «Ajustar»: sustituye este registro por otro nuevo (con su propio id), en
 *   una sola operacion. Cambiar perfume, momento o contexto cambia la
 *   idoneidad, que nunca se edita.
 * DELETE → 204
 */
import { esquemaCamposUso, esquemaUso } from '@/dominio/esquemas';
import { conSesion, cuerpo, esquemaId, json, noEncontrado, sinContenido, validar } from '@/servicios/api-v1';
import { borrarUso, completarUso, reemplazarUso, type DatosUso } from '@/servicios/usos';

export const dynamic = 'force-dynamic';

export const PATCH = conSesion<{ id: string }>(async ({ peticion, params, userId }) => {
  const usoId = validar(esquemaId, params.id);
  const campos = await cuerpo(peticion, esquemaCamposUso);
  if (!(await completarUso(userId, usoId, campos))) noEncontrado('Ese registro no existe.');
  return sinContenido();
});

export const PUT = conSesion<{ id: string }>(async ({ peticion, params, userId }) => {
  const viejoId = validar(esquemaId, params.id);
  const nuevo = await cuerpo(peticion, esquemaUso.required({ id: true }));
  const resultado = await reemplazarUso(userId, viejoId, nuevo as DatosUso);
  return json(resultado, 201);
});

export const DELETE = conSesion<{ id: string }>(async ({ params, userId }) => {
  if (!(await borrarUso(userId, validar(esquemaId, params.id)))) noEncontrado('Ese registro no existe.');
  return sinContenido();
});
