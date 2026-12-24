/**
 * El perfume que se quiere no esta en Scentify: se da de alta como al añadirlo
 * a la coleccion (con la IA o con su prompt), pero solo se crea su ficha.
 */
import { redirect } from 'next/navigation';
import { FormularioPerfume } from '@/componentes/FormularioPerfume';
import { VALORES_VACIOS } from '@/componentes/valores-perfume';
import { Cabecera } from '@/componentes/Cabecera';
import { usuarioActual } from '@/servicios/auth';
import { listarContextos, listarFamilias, listarNotas } from '@/servicios/consultas';
import { opcionesIa } from '@/servicios/ia/config';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Perfume nuevo' };

export const dynamic = 'force-dynamic';

export default async function PaginaFichaNueva({
  searchParams,
}: {
  searchParams: Promise<{ nombre?: string; marca?: string; volver?: string }>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');
  const { nombre, marca, volver } = await searchParams;
  const [ia, contextos, familias, notas] = await Promise.all([
    opcionesIa(userId),
    listarContextos(userId),
    listarFamilias(),
    listarNotas(userId),
  ]);

  return (
    <div className="space-y-5">
      <Cabecera
        titulo="Perfume nuevo"
        tarea volver="/mas/wishlist"
        descripcion={
          <>Rellena su ficha como si fuera uno tuyo. No se añade a tu colección: al terminar sigues
          con el deseo, ya con su valoración.</>
        }
      />
      <FormularioPerfume
        ia={ia}
        // Solo los parametros: el destino es siempre la pantalla del deseo.
        paraWishlist={{ alElegir: `/mas/wishlist/nuevo${volver ? `?${new URLSearchParams(volver)}` : ''}` }}
        iniciales={{ ...VALORES_VACIOS, nombre: nombre ?? '', marca: marca ?? '' }}
        contextos={contextos.map((c) => ({ id: c.id, nombre: c.nombre }))}
        familias={familias.map((f) => ({ id: f.id, slug: f.slug, nombre: f.nombre }))}
        notasConocidas={notas.map((n) => n.nombre)}
      />
    </div>
  );
}
