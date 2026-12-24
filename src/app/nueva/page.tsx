/**
 * «Nueva fragancia» desde Hoy o el calendario: lo que te pones ahora y aun no
 * esta en tu coleccion. Un frasco recien comprado, o un decant, una muestra o
 * el probador de una tienda: se elige arriba. Los mismos pasos que un alta
 * (con la ficha con IA); al guardar se pasa a registrar el uso. Un decant
 * queda en su pestaña de la coleccion y en las sugerencias hasta que se
 * acabe, y el registro pregunta si se ha acabado.
 *
 * `?tipo=frasco|decant` elige de entrada (por defecto, decant: es lo mas
 * habitual que no este ya guardado) y `?nombre=` lo trae escrito desde el
 * buscador de Hoy.
 */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { FormularioPerfume } from '@/componentes/FormularioPerfume';
import { VALORES_VACIOS } from '@/componentes/valores-perfume';
import { esFechaIso } from '@/dominio/navegacion';
import { Cabecera } from '@/componentes/Cabecera';
import { usuarioActual } from '@/servicios/auth';
import {
  fichaParaAlta,
  fichaPorUrl,
  listarContextos,
  listarFamilias,
  listarNotas,
  loQueTengoDeFicha,
} from '@/servicios/consultas';
import { opcionesIa } from '@/servicios/ia/config';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Nueva fragancia' };

export const dynamic = 'force-dynamic';

export default async function PaginaNuevaFragancia({
  searchParams,
}: {
  searchParams: Promise<{ url?: string; fecha?: string; tipo?: string; nombre?: string }>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  const previos = await searchParams;
  const fecha = previos.fecha && esFechaIso(previos.fecha) ? previos.fecha : undefined;
  const frasco = previos.tipo === 'frasco';
  const [ia, contextos, familias, notas, fichaDeLaUrl] = await Promise.all([
    opcionesIa(userId),
    listarContextos(userId),
    listarFamilias(),
    listarNotas(userId),
    previos.url ? fichaPorUrl(previos.url) : null,
  ]);
  const [loMio, fichaCatalogo] = fichaDeLaUrl
    ? await Promise.all([loQueTengoDeFicha(userId, fichaDeLaUrl), fichaParaAlta(fichaDeLaUrl)])
    : [null, null];
  const registrar = (id: string) =>
    fecha ? `/mas/calendario/${fecha}?elegir=${id}` : `/?elegir=${id}`;

  return (
    <div className="space-y-5">
      <Cabecera
        titulo="Nueva fragancia"
        tarea volver="/"
        descripcion={
          <>Un frasco recién comprado, o un decant, una muestra o el probador de una tienda. Elige
          qué es, escribe el nombre y la marca y rellena la ficha con IA; al guardarla pasas a
          registrar el uso. Un decant te lo sugeriré hasta que se acabe: si es de un solo uso, al
          registrarlo dile que se ha acabado.</>
        }
      />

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
          key={`${previos.url ?? ''}|${previos.tipo ?? ''}|${previos.nombre ?? ''}`}
          paraRegistrar
          fechaUso={fecha}
          iniciales={{
            ...VALORES_VACIOS,
            estado: frasco ? 'LO_TENGO' : 'DECANT',
            nombre: previos.nombre?.slice(0, 200) ?? '',
            marca: '',
            fragranticaUrl: previos.url ?? '',
          }}
          contextos={contextos.map((c) => ({ id: c.id, nombre: c.nombre }))}
          familias={familias.map((f) => ({ id: f.id, slug: f.slug, nombre: f.nombre }))}
          notasConocidas={notas.map((n) => n.nombre)}
          ia={ia}
          fichaCatalogo={fichaCatalogo}
        />
      )}
    </div>
  );
}
