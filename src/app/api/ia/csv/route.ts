/** El registro de la prueba de IA en CSV. Solo para quien administra. */
import { serializarCsv } from '@/dominio/csv';
import { filasCsvIa } from '@/dominio/estadisticas-ia';
import { esAdmin } from '@/servicios/admin';
import { usuarioActual } from '@/servicios/auth';
import { listarLlamadas } from '@/servicios/ia/registro';

export async function GET() {
  const userId = await usuarioActual();
  if (!userId) return new Response('No autenticado', { status: 401 });
  if (!(await esAdmin(userId))) return new Response('No encontrado', { status: 404 });
  // El BOM hace que Excel lea bien las tildes.
  return new Response(`\uFEFF${serializarCsv(filasCsvIa(await listarLlamadas()))}`, {
    headers: {
      'Content-Type': 'text/csv; charset=utf-8',
      'Content-Disposition': `attachment; filename="scentify-prueba-ia-${new Date().toISOString().slice(0, 10)}.csv"`,
      'Cache-Control': 'private, no-store',
    },
  });
}
