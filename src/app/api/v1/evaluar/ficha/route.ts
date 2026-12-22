/**
 * La valoracion automatica de una ficha del catalogo, sin marcar nada (ver
 * `servicios/valorar-ficha.ts`). Es lo que se enseña al elegir un perfume para
 * la wishlist, antes de guardarlo.
 *
 * GET ?id=uuid&contextos=uuid,uuid
 *   → { valoracion, miFrascoId }
 *   `contextos`, si se saben; sin ellos se deducen de lo que ya tengo.
 */
import { consulta, conSesion, esquemaId, json, noEncontrado, validar } from '@/servicios/api-v1';
import { miFrascoDeFicha } from '@/servicios/consultas';
import { valorarFicha } from '@/servicios/valorar-ficha';

export const dynamic = 'force-dynamic';

export const GET = conSesion(async ({ peticion, userId }) => {
  const { id, contextos } = consulta(peticion);
  const fichaId = validar(esquemaId, id);
  const contextoIds = (contextos ?? '')
    .split(',')
    .filter(Boolean)
    .slice(0, 50)
    .map((c) => validar(esquemaId, c));
  const [valoracion, miFrascoId] = await Promise.all([
    valorarFicha(userId, { fichaId, contextoIds }),
    miFrascoDeFicha(userId, fichaId),
  ]);
  if (!valoracion) noEncontrado('Esa ficha no existe.');
  return json({ valoracion, miFrascoId });
});
