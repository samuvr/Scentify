/**
 * POST { nombre, marca, concentracion? } → { candidatos }
 *   Las fichas del catalogo que se parecen. No llama a la IA ni gasta tope.
 */
import { esquemaBuscadoIa } from '@/dominio/esquemas';
import { conSesion, cuerpo, json } from '@/servicios/api-v1';
import { candidatosDelCatalogo } from '@/servicios/ia/catalogo';
import { conFotoUrl, exigirPermisoIa } from '@/servicios/ia/para-app';

export const dynamic = 'force-dynamic';

export const POST = conSesion(async ({ peticion, userId }) => {
  await exigirPermisoIa(userId);
  const d = await cuerpo(peticion, esquemaBuscadoIa);
  const { candidatos } = await candidatosDelCatalogo(userId, {
    ...d,
    concentracion: d.concentracion ?? null,
  });
  return json({ candidatos: conFotoUrl(candidatos) });
});
