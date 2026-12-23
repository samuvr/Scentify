/**
 * «Varios a la vez»: una tanda de perfumes con un solo prompt de IA. Ver
 * `componentes/AltaVarios.tsx`.
 */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { AltaVarios } from '@/componentes/AltaVarios';
import { Cabecera } from '@/componentes/Cabecera';
import { usuarioActual } from '@/servicios/auth';
import { listarContextos, listarFamilias } from '@/servicios/consultas';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Varios a la vez' };

export const dynamic = 'force-dynamic';

export default async function PaginaVarios({
  searchParams,
}: {
  searchParams: Promise<{ compartido?: string }>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  const [{ compartido }, contextos, familias] = await Promise.all([
    searchParams,
    listarContextos(userId),
    listarFamilias(),
  ]);

  return (
    <div className="space-y-5">
      <Cabecera
        titulo="Varios a la vez"
        tarea volver="/coleccion"
        descripcion={
          <>Un solo prompt para tu agente de IA con toda la lista; revisas lo que encuentre y lo
          guardas de golpe. ¿Solo uno?{' '}
          <Link href="/coleccion/nuevo" className="underline">
            Añádelo suelto
          </Link>
          .</>
        }
      />
      <AltaVarios
        contextos={contextos.map((c) => ({ id: c.id, nombre: c.nombre }))}
        familias={familias.map((f) => ({ id: f.id, slug: f.slug, nombre: f.nombre }))}
        compartido={compartido === '1'}
      />
    </div>
  );
}
