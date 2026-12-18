/**
 * Catalogo comun de fichas, para el alta.
 *
 * GET ?q=texto → { resultados }  fichas que encajan, y si ya tengo un frasco de cada una
 * GET ?id=uuid → { ficha }       una ficha entera, para rellenar el alta con ella
 *
 * Cada una lleva `fotoUrl`: la de la ficha (publica) o la de Fragrantica, o null.
 */
import { fotoDeFicha } from '@/dominio/foto';
import { consulta, conSesion, esquemaId, json, noEncontrado, validar } from '@/servicios/api-v1';
import { buscarEnCatalogo, fichaParaAlta } from '@/servicios/consultas';

export const dynamic = 'force-dynamic';

export const GET = conSesion(async ({ peticion, userId }) => {
  const { id, q } = consulta(peticion);
  if (id) {
    const ficha = await fichaParaAlta(validar(esquemaId, id));
    if (!ficha) noEncontrado('Esa ficha no existe.');
    return json({ ficha: { ...ficha, fotoUrl: fotoDeFicha(ficha, 'grande') } });
  }
  const resultados = await buscarEnCatalogo(userId, q ?? '');
  return json({
    resultados: resultados.map((r) => ({ ...r, fotoUrl: fotoDeFicha(r, 'miniatura') })),
  });
});
