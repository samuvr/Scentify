/**
 * «Decant nuevo» desde Hoy o el calendario: un decant, una muestra o el
 * probador de una tienda que te pones ahora. Se pega el enlace de Fragrantica
 * y se lee la ficha igual que en un alta; al guardar, queda como DECANT (en su
 * pestaña de la coleccion, y en las sugerencias hasta que se acabe) y se pasa
 * a registrar el uso, que pregunta si se ha acabado.
 */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { FormularioPerfume } from '@/componentes/FormularioPerfume';
import { VALORES_VACIOS } from '@/componentes/valores-perfume';
import { esFechaIso } from '@/dominio/navegacion';
import { datosDeUrlFragrantica } from '@/dominio/fragrantica';
import { usuarioActual } from '@/servicios/auth';
import {
  fichaParaAlta,
  fichaPorUrl,
  listarContextos,
  listarFamilias,
  listarNotas,
  loQueTengoDeFicha,
} from '@/servicios/consultas';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Decant nuevo' };

export const dynamic = 'force-dynamic';

export default async function PaginaDecant({
  searchParams,
}: {
  searchParams: Promise<{ url?: string; fecha?: string }>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  const previos = await searchParams;
  const fecha = previos.fecha && esFechaIso(previos.fecha) ? previos.fecha : undefined;
  const [contextos, familias, notas, fichaDeLaUrl] = await Promise.all([
    listarContextos(userId),
    listarFamilias(),
    listarNotas(),
    previos.url ? fichaPorUrl(previos.url) : null,
  ]);
  const [loMio, fichaCatalogo] = fichaDeLaUrl
    ? await Promise.all([loQueTengoDeFicha(userId, fichaDeLaUrl), fichaParaAlta(fichaDeLaUrl)])
    : [null, null];
  const desdeUrl = previos.url ? datosDeUrlFragrantica(previos.url) : null;
  const registrar = (id: string) =>
    fecha ? `/mas/calendario/${fecha}?elegir=${id}` : `/?elegir=${id}`;

  return (
    <div className="space-y-5">
      <header className="space-y-1">
        <h1 className="titulo">Decant nuevo</h1>
        <p className="text-sm text-texto-tenue">
          Un decant, una muestra o el probador de una tienda. Pega el enlace de Fragrantica: se
          guarda en tus decants y te lo sugeriré hasta que se acabe. Si es de un solo uso, al
          registrarlo dile que se ha acabado.
        </p>
      </header>

      {/*
        Ya guardado como frasco o como decant en uso: basta con registrar el
        uso. Un decant gastado, o un frasco que se tuvo, vuelve a estar en uso
        al guardarlo como decant nuevo: sigue el formulario.
      */}
      {loMio && (loMio.estado === 'LO_TENGO' || loMio.estado === 'DECANT') ? (
        <div className="tarjeta space-y-3">
          <p>
            {loMio.estado === 'DECANT'
              ? 'Ya lo tienes en tus decants.'
              : 'Este perfume ya está en tu colección, como frasco.'}
          </p>
          <Link href={registrar(loMio.id)} className="boton-primario w-full">
            Registrar el uso
          </Link>
        </div>
      ) : (
        <FormularioPerfume
          key={previos.url ?? ''}
          decantParaRegistrar
          fechaUso={fecha}
          iniciales={{
            ...VALORES_VACIOS,
            estado: 'DECANT',
            nombre: desdeUrl?.nombre || '',
            marca: desdeUrl?.marca || '',
            fragranticaUrl: previos.url ?? '',
          }}
          contextos={contextos.map((c) => ({ id: c.id, nombre: c.nombre }))}
          familias={familias.map((f) => ({ id: f.id, slug: f.slug, nombre: f.nombre }))}
          notasConocidas={notas.map((n) => n.nombre)}
          fichaCatalogo={fichaCatalogo}
        />
      )}
    </div>
  );
}
