/**
 * Un perfume de la coleccion.
 *
 * PUT   { ...perfume }                         → 200 { id }   edicion completa, como el formulario
 * PATCH { estado?, archivado?, decantGastado? } → 200 { id }   los cambios de un toque de la ficha
 *   estado: LO_TENGO | LO_TUVE (solo entre frascos); decantGastado: «¿Se ha acabado?».
 */
import { z } from 'zod';
import { esquemaPerfume } from '@/dominio/esquemas';
import { conSesion, cuerpo, ErrorApi, esquemaId, json, noEncontrado, validar } from '@/servicios/api-v1';
import { nombreDePerfume } from '@/servicios/consultas';
import {
  actualizarPerfume,
  archivarPerfume,
  cambiarEstado,
  marcarDecantGastado,
  type DatosPerfume,
} from '@/servicios/perfumes';

export const dynamic = 'force-dynamic';

/** El perfume tiene que ser de la cuenta: si no, 404 (no se dice si existe). */
async function exigirPerfume(userId: string, id: string): Promise<string> {
  const perfumeId = validar(esquemaId, id);
  if (!(await nombreDePerfume(userId, perfumeId))) noEncontrado('Ese perfume no está en tu colección.');
  return perfumeId;
}

export const PUT = conSesion<{ id: string }>(async ({ peticion, params, userId }) => {
  const perfumeId = await exigirPerfume(userId, params.id);
  const { deseoId: _deseo, ...datos } = await cuerpo(peticion, esquemaPerfume);
  await actualizarPerfume(userId, perfumeId, datos as DatosPerfume);
  return json({ id: perfumeId });
});

const esquemaCambios = z
  .object({
    estado: z.enum(['LO_TENGO', 'LO_TUVE']).optional(),
    archivado: z.boolean().optional(),
    decantGastado: z.boolean().optional(),
  })
  .strict()
  .refine((c) => Object.keys(c).length > 0, 'No hay nada que cambiar.');

export const PATCH = conSesion<{ id: string }>(async ({ peticion, params, userId }) => {
  const perfumeId = await exigirPerfume(userId, params.id);
  const cambios = await cuerpo(peticion, esquemaCambios);
  if (cambios.decantGastado !== undefined) {
    const movido = await marcarDecantGastado(userId, perfumeId, cambios.decantGastado);
    if (!movido) throw new ErrorApi(422, 'DATOS_NO_VALIDOS', 'Solo un decant se puede dar por acabado.');
  }
  if (cambios.estado) await cambiarEstado(userId, perfumeId, cambios.estado);
  if (cambios.archivado !== undefined) await archivarPerfume(userId, perfumeId, cambios.archivado);
  return json({ id: perfumeId });
});
