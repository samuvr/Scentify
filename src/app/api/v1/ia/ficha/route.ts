/**
 * POST { nombre, marca, concentracion?, origen: FOTO|FORMULARIO } → { llamadaId, ficha }
 *   Busca la ficha en internet, sin guardar nada. Tarda uno o dos minutos y
 *   responde con latido (ver `conLatido`).
 */
import { esquemaFichaIa } from '@/dominio/esquemas';
import { conSesion, cuerpo } from '@/servicios/api-v1';
import { generarFicha } from '@/servicios/ia/ficha';
import { ipDe } from '@/servicios/intentos';
import { conLatido, exigirPermisoIa } from '@/servicios/ia/para-app';

export const dynamic = 'force-dynamic';
export const maxDuration = 300;

export const POST = conSesion(async ({ peticion, userId }) => {
  await exigirPermisoIa(userId);
  const datos = await cuerpo(peticion, esquemaFichaIa);
  const ip = ipDe((n) => peticion.headers.get(n));
  return conLatido(userId, () => generarFicha(userId, datos, ip));
});
