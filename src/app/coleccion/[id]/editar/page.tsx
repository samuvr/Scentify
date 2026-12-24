/**
 * Edicion de la ficha: abre en la revision de una pantalla, con los pasos a
 * mano para corregir. Con ?ia=1 abre en el paso de rehacer la ficha con IA.
 * Lo comun de la ficha solo lo cambia quien administra.
 */
import { urlDeFotoPropia } from '@/dominio/foto';
import { notFound, redirect } from 'next/navigation';
import { FormularioPerfume } from '@/componentes/FormularioPerfume';
import type { ValoresPerfume } from '@/componentes/valores-perfume';
import { esAdmin } from '@/servicios/admin';
import { Cabecera } from '@/componentes/Cabecera';
import { usuarioActual } from '@/servicios/auth';
import {
  fichaDePerfume,
  listarContextos,
  listarFamilias,
  listarNotas,
  nombreDePerfume,
} from '@/servicios/consultas';
import { esUuid } from '@/dominio/navegacion';
import { esDecant } from '@/dominio/tipos';
import { hoyIso } from '@/servicios/usos';
import { zonaDelUsuario } from '@/servicios/zona';
import { opcionesIa } from '@/servicios/ia/config';
import type { Metadata } from 'next';

export async function generateMetadata({
  params,
}: {
  params: Promise<{ id: string }>;
}): Promise<Metadata> {
  const userId = await usuarioActual();
  const { id } = await params;
  const nombre = userId && esUuid(id) ? await nombreDePerfume(userId, id) : null;
  return { title: nombre ? `Editar ${nombre}` : 'Editar perfume' };
}

export const dynamic = 'force-dynamic';

export default async function PaginaEditar({
  params,
  searchParams,
}: {
  params: Promise<{ id: string }>;
  searchParams: Promise<{ ia?: string; comprado?: string }>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  const { id } = await params;
  const { ia, comprado } = await searchParams;
  if (!esUuid(id)) notFound();
  const [opciones, ficha, contextos, familias, notas, fichaEditable] = await Promise.all([
    opcionesIa(userId),
    fichaDePerfume(userId, id),
    listarContextos(userId),
    listarFamilias(),
    listarNotas(userId),
    esAdmin(userId),
  ]);
  if (!ficha) notFound();
  // «Lo he comprado» desde un decant: pasa a frascos al guardar, con la compra
  // fechada hoy y el inventario abierto para el volumen (los ml del decant no
  // son los del frasco).
  const recienComprado = comprado === '1' && esDecant(ficha.perfume.estado);

  const iniciales: ValoresPerfume = {
    nombre: ficha.perfume.nombre,
    marca: ficha.perfume.marca,
    concentracion: ficha.perfume.concentracion ?? '',
    anioLanzamiento: ficha.perfume.anioLanzamiento?.toString() ?? '',
    volumenMl: recienComprado ? '' : (ficha.perfume.volumenMl?.toString() ?? ''),
    fechaCompra: ficha.perfume.fechaCompra ?? (recienComprado ? hoyIso(await zonaDelUsuario()) : ''),
    estado: recienComprado ? 'LO_TENGO' : ficha.perfume.estado,
    valoracion: ficha.perfume.valoracion?.toString() ?? '',
    notasPersonales: ficha.perfume.notasPersonales ?? '',
    fragranticaUrl: ficha.perfume.fragranticaUrl ?? '',
    notas: ficha.notas.map((n) => ({ nombre: n.nombre, nivel: n.nivel })),
    familiaIds: ficha.familias.map((f) => f.id),
    contextoIds: ficha.contextos,
    estaciones: ficha.estaciones,
    momentos: ficha.momentos,
  };

  return (
    <div className="space-y-5">
      <Cabecera titulo={`Editar ${ficha.perfume.nombre}`} tarea volver={`/coleccion/${ficha.perfume.id}`} />
      <FormularioPerfume
        perfumeId={ficha.perfume.id}
        iniciales={iniciales}
        compartidaCon={ficha.compartidaCon}
        fichaEditable={fichaEditable}
        // Lo que trae es de la ficha, y esa solo la cambia quien administra.
        ia={fichaEditable ? opciones : null}
        contextos={contextos.map((c) => ({ id: c.id, nombre: c.nombre }))}
        familias={familias.map((f) => ({ id: f.id, slug: f.slug, nombre: f.nombre }))}
        notasConocidas={notas.map((n) => n.nombre)}
        abrirConIa={fichaEditable && ia === '1'}
        recienComprado={recienComprado}
        fotoActual={
          ficha.perfume.tieneFoto
            ? urlDeFotoPropia(ficha.perfume.id, ficha.perfume.actualizadoEn)
            : null
        }
        hayFotoDeFicha={ficha.perfume.fotoDeFichaEn !== null}
      />
    </div>
  );
}
