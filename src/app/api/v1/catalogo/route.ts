/**
 * Catalogo comun de fichas, para el alta.
 *
 * GET ?q=texto → { resultados }  fichas que encajan, y si ya tengo un frasco de cada una
 * GET ?id=uuid → { ficha }       una ficha entera, para rellenar el alta con ella
 */
import { consulta, conSesion, esquemaId, json, noEncontrado, validar } from '@/servicios/api-v1';
import { buscarEnCatalogo, fichaParaAlta } from '@/servicios/consultas';

export const dynamic = 'force-dynamic';

export const GET = conSesion(async ({ peticion, userId }) => {
  const { id, q } = consulta(peticion);
  if (id) {
    const ficha = await fichaParaAlta(validar(esquemaId, id));
    return json({ ficha: ficha ?? noEncontrado('Esa ficha no existe.') });
  }
  return json({ resultados: await buscarEnCatalogo(userId, q ?? '') });
});
