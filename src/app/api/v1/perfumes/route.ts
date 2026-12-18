/**
 * Perfumes de la coleccion.
 *
 * GET  ?tipo=frascos|decants&q&estado&marca&familia&nota&contexto&estacion
 *      &momento&valoracion&archivados=1&orden&dir
 *   → 200 { perfumes, archivadosQueCoinciden }
 *   Los mismos filtros que la web. `fotoUrl` es la propia (por esta API, con
 *   token) o la del frasco de las fichas antiguas.
 *
 * POST { ...perfume, deseoId? } → 201 { id, deseoConvertido }
 *   El mismo cuerpo que el alta de la web (`esquemaPerfume`). Si ya tengo un
 *   frasco de esa ficha, 409 DUPLICADO con su `perfumeId`; para darlo de alta
 *   igual, `confirmarDuplicado: true`.
 */
import { esquemaPerfume } from '@/dominio/esquemas';
import { fotoDePerfume } from '@/dominio/foto';
import { consulta, conSesion, cuerpo, json } from '@/servicios/api-v1';
import { listarColeccion } from '@/servicios/consultas';
import { filtrosDeColeccion } from '@/servicios/pantallas';
import { crearPerfume, type DatosPerfume } from '@/servicios/perfumes';
import { marcarConvertido } from '@/servicios/wishlist';

export const dynamic = 'force-dynamic';

export const GET = conSesion(async ({ peticion, userId }) => {
  const filtros = filtrosDeColeccion(consulta(peticion));
  const perfumes = await listarColeccion(userId, filtros);
  // Si no sale nada, ¿lo habria con los archivados? Es la causa mas comun de
  // «no lo encuentro».
  const archivadosQueCoinciden =
    perfumes.length === 0 && !filtros.incluirArchivados
      ? (await listarColeccion(userId, { ...filtros, incluirArchivados: true })).length
      : 0;
  return json({
    perfumes: perfumes.map((p) => ({ ...p, fotoUrl: fotoDePerfume(p, 'miniatura', 'app') })),
    archivadosQueCoinciden,
  });
});

export const POST = conSesion(async ({ peticion, userId }) => {
  const { deseoId, ...datos } = await cuerpo(peticion, esquemaPerfume);
  const id = await crearPerfume(userId, datos as DatosPerfume);
  if (deseoId) await marcarConvertido(userId, deseoId, id);
  return json({ id, deseoConvertido: Boolean(deseoId) }, 201);
});
