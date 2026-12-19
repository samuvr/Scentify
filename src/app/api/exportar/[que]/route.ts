/** Descargas de la seccion 9: CSV de coleccion, CSV de usos y JSON para IA. */
import { usuarioActual } from '@/servicios/auth';
import { descargaDeExportacion, esExportacion } from '@/servicios/exportar';

const HOY = () => new Date().toISOString().slice(0, 10);

export async function GET(_p: Request, contexto: { params: Promise<{ que: string }> }) {
  const userId = await usuarioActual();
  if (!userId) return new Response('No autenticado', { status: 401 });

  const { que } = await contexto.params;
  if (!esExportacion(que)) return new Response('No encontrado', { status: 404 });
  return descargaDeExportacion(userId, que, HOY());
}
