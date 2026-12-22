/**
 * Catalogo comun de fichas, para el alta.
 *
 * GET ?q=texto → { resultados }  fichas que encajan, y si ya tengo un frasco de cada una
 * GET ?id=uuid → { ficha }       una ficha entera, para rellenar el alta con ella
 * POST { ...ficha }  → 201 { ficha }  crea la ficha sin darla de alta en la coleccion
 *   Para la wishlist, cuando lo que se busca no esta. Si ya hay una con el
 *   mismo nombre, marca y concentracion, devuelve esa.
 *
 * Cada una lleva `fotoUrl`: la de la ficha (publica) o la de Fragrantica, o null.
 */
import { esquemaFichaNueva } from '@/dominio/esquemas';
import { fotoDeFicha } from '@/dominio/foto';
import { consulta, conSesion, cuerpo, esquemaId, json, noEncontrado, validar } from '@/servicios/api-v1';
import { buscarEnCatalogo, fichaParaAlta } from '@/servicios/consultas';
import { crearFichaDeCatalogo } from '@/servicios/wishlist';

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

export const POST = conSesion(async ({ peticion, userId }) => {
  const id = await crearFichaDeCatalogo(userId, await cuerpo(peticion, esquemaFichaNueva));
  const ficha = await fichaParaAlta(id);
  if (!ficha) noEncontrado('Esa ficha no existe.');
  return json({ ficha: { ...ficha, fotoUrl: fotoDeFicha(ficha, 'grande') } }, 201);
});
