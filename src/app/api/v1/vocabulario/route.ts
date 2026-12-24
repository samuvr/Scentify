/**
 * GET → lo que necesitan los formularios: mis contextos (con sus ajustes),
 * las familias, las notas conocidas y las marcas de mi coleccion. Cambia poco:
 * la app lo guarda y lo refresca de vez en cuando.
 */
import { conSesion, json } from '@/servicios/api-v1';
import {
  listarContextos,
  listarFamilias,
  listarNotas,
  marcasDeLaColeccion,
} from '@/servicios/consultas';

export const dynamic = 'force-dynamic';

export const GET = conSesion(async ({ userId }) => {
  const [contextos, familias, notas, marcas] = await Promise.all([
    listarContextos(userId),
    listarFamilias(),
    listarNotas(userId),
    marcasDeLaColeccion(userId),
  ]);
  return json({
    contextos,
    familias: familias.map((f) => ({ id: f.id, slug: f.slug, nombre: f.nombre })),
    notas: notas.map((n) => ({ id: n.id, nombre: n.nombre })),
    marcas,
  });
});
