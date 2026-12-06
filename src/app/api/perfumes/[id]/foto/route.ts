/**
 * La foto propia de un frasco (ver `perfume.foto`). Solo para su dueño.
 *
 * La direccion lleva `?v=` con la fecha de la ultima edicion, asi que la
 * respuesta se puede cachear sin miedo: una foto nueva cambia la direccion.
 */
import { and, eq } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import { usuarioActual } from '@/servicios/auth';
import { esUuid } from '@/dominio/navegacion';
import { decodificarFoto } from '@/dominio/foto';

export async function GET(_peticion: Request, contexto: { params: Promise<{ id: string }> }) {
  const userId = await usuarioActual();
  if (!userId) return new Response('No autenticado', { status: 401 });

  const { id } = await contexto.params;
  if (!esUuid(id)) return new Response('No encontrado', { status: 404 });

  const db = crearDb();
  const [fila] = await db
    .select({ foto: schema.perfume.foto })
    .from(schema.perfume)
    .where(and(eq(schema.perfume.userId, userId), eq(schema.perfume.id, id)))
    .limit(1);
  const foto = fila?.foto ? decodificarFoto(fila.foto) : null;
  if (!foto) return new Response('No encontrado', { status: 404 });

  return new Response(new Uint8Array(foto.bytes), {
    headers: {
      'Content-Type': foto.tipo,
      'Cache-Control': 'private, max-age=31536000, immutable',
      'X-Content-Type-Options': 'nosniff',
    },
  });
}
