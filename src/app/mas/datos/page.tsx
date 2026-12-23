/** Seccion 9 — Datos: exportar la coleccion y los usos, y el JSON para IA. */
import { redirect } from 'next/navigation';
import { Cabecera } from '@/componentes/Cabecera';
import { usuarioActual } from '@/servicios/auth';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Datos' };

export const dynamic = 'force-dynamic';

export default async function PaginaDatos() {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  return (
    <div className="space-y-5">
      <Cabecera titulo="Tus datos" volver="/mas" />

      <section className="tarjeta space-y-2">
        <h2 className="font-semibold">Exportar</h2>
        <p className="text-sm text-texto-tenue">
          Tus datos son tuyos: llévatelos en CSV para abrirlos en cualquier hoja de cálculo.
        </p>
        <a href="/api/exportar/coleccion" className="boton-secundario w-full text-sm" download>
          Colección en CSV
        </a>
        <a href="/api/exportar/usos" className="boton-secundario w-full text-sm" download>
          Histórico de usos en CSV
        </a>
      </section>

      <section className="tarjeta space-y-2">
        <h2 className="font-semibold">Preguntar a una IA</h2>
        <p className="text-sm text-texto-tenue">
          Tu colección con sus notas, tus marcas y cómo la usas, en un JSON pensado para adjuntarlo
          en Claude o cualquier otro asistente y preguntarle qué notas te faltan o qué ponerte.
        </p>
        <a href="/api/exportar/ia" className="boton-primario w-full text-sm" download>
          Exportar colección para IA
        </a>
      </section>
    </div>
  );
}
