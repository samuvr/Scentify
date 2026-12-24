/**
 * Seccion 4.1 — Alta de perfume: un frasco o un decant, segun se elija arriba
 * del formulario. Desde la pestaña Decants (o con `tipo=decant`) empieza en
 * Decant.
 */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { FormularioPerfume } from '@/componentes/FormularioPerfume';
import { VALORES_VACIOS } from '@/componentes/valores-perfume';
import { esUuid } from '@/dominio/navegacion';
import { Cabecera } from '@/componentes/Cabecera';
import { usuarioActual } from '@/servicios/auth';
import {
  fichaParaAlta,
  fichaPorUrl,
  listarContextos,
  listarFamilias,
  listarNotas,
  miFrascoDeFicha,
} from '@/servicios/consultas';
import { opcionesIa } from '@/servicios/ia/config';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Añadir perfume' };

export const dynamic = 'force-dynamic';

export default async function PaginaNuevoPerfume({
  searchParams,
}: {
  searchParams: Promise<{
    nombre?: string;
    marca?: string;
    url?: string;
    compartido?: string;
    respuesta?: string;
    deseo?: string;
    /** La ficha del catalogo, si ya se sabe (desde un deseo). */
    ficha?: string;
    contextos?: string;
    tipo?: string;
  }>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  const previos = await searchParams;
  const [ia, contextos, familias, notas, fichaDeLaUrl] = await Promise.all([
    opcionesIa(userId),
    listarContextos(userId),
    listarFamilias(),
    listarNotas(userId),
    // Desde un deseo con la URL de una ficha antigua: si esa ficha ya esta
    // en el catalogo, se usa tal cual.
    esUuid(previos.ficha) ? previos.ficha : previos.url ? fichaPorUrl(previos.url) : null,
  ]);
  const [miFrasco, fichaCatalogo] = fichaDeLaUrl
    ? await Promise.all([miFrascoDeFicha(userId, fichaDeLaUrl), fichaParaAlta(fichaDeLaUrl)])
    : [null, null];
  const decant = previos.tipo === 'decant';

  return (
    <div className="space-y-5">
      <Cabecera titulo={decant ? 'Añadir decant' : 'Añadir perfume'} tarea volver="/coleccion" />
      {miFrasco ? (
        <p className="aviso-atencion">
          Este perfume ya está en tu colección.{' '}
          <Link href={`/coleccion/${miFrasco}`} className="underline">
            Ver el que tienes
          </Link>
        </p>
      ) : null}
      {/*
        Llegando con la ficha compartida desde el agente de IA puede que aun no
        se haya comprado: se ofrece valorarla antes.
      */}
      {!decant && !previos.deseo && previos.respuesta ? (
        <Link
          href={`/evaluar?${new URLSearchParams({ respuesta: previos.respuesta })}`}
          className="tarjeta block"
        >
          <p className="font-semibold">¿Aún no lo has comprado?</p>
          <p className="text-sm text-texto-tenue">
            Mira antes si merece la pena: qué huecos de tu colección llenaría.
          </p>
        </Link>
      ) : null}
      {!previos.respuesta && !previos.deseo && !previos.url ? (
        <p className="text-sm text-texto-tenue">
          ¿Tienes varios?{' '}
          <Link href="/coleccion/varios" className="underline">
            Añádelos a la vez
          </Link>{' '}
          con un solo prompt.
        </p>
      ) : null}
      {previos.compartido === 'no-reconocido' ? (
        <p className="aviso-atencion">
          Lo compartido no era la respuesta del agente de IA con la ficha. Sigue aquí: escribe el
          nombre y la marca, y en el siguiente paso tienes el prompt.
        </p>
      ) : null}
      <FormularioPerfume
        key={previos.respuesta ?? previos.url ?? ''}
        // Prerrellenado al convertir un deseo de la wishlist (4.5).
        iniciales={{
          ...VALORES_VACIOS,
          estado: decant ? 'DECANT' : 'LO_TENGO',
          nombre: previos.nombre || '',
          marca: previos.marca || '',
          fragranticaUrl: previos.url ?? '',
          contextoIds: (previos.contextos ?? '')
            .split(',')
            .filter((id) => contextos.some((c) => c.id === id)),
        }}
        contextos={contextos.map((c) => ({ id: c.id, nombre: c.nombre }))}
        familias={familias.map((f) => ({ id: f.id, slug: f.slug, nombre: f.nombre }))}
        notasConocidas={notas.map((n) => n.nombre)}
        respuestaInicial={previos.respuesta}
        fichaCatalogo={miFrasco ? null : fichaCatalogo}
        ia={ia}
        deseoId={esUuid(previos.deseo) ? previos.deseo : undefined}
      />
    </div>
  );
}
