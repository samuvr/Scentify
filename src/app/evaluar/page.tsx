/**
 * ¿Merece la pena comprarlo? Los mismos pasos que el alta (ficha con IA,
 * notas, estaciones, momentos y contextos) y, en vez de guardar,
 * que aportaria a la coleccion: si llena casillas flojas del reparto o cae
 * donde ya vas servido, y si se parece a algo que ya tienes. No se guarda
 * nada salvo que se pulse «Lo he comprado» o «Guardar en la wishlist».
 *
 * Acepta los mismos parametros que el alta, para llegar desde la wishlist o
 * desde «Compartir → Scentify» con lo que ya se sabe.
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

export const metadata: Metadata = { title: '¿Merece la pena?' };

export const dynamic = 'force-dynamic';

export default async function PaginaEvaluar({
  searchParams,
}: {
  searchParams: Promise<{
    nombre?: string;
    marca?: string;
    url?: string;
    respuesta?: string;
    deseo?: string;
    /** La ficha del catalogo, si ya se sabe (desde un deseo). */
    ficha?: string;
    contextos?: string;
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
    esUuid(previos.ficha) ? previos.ficha : previos.url ? fichaPorUrl(previos.url) : null,
  ]);
  const [miFrasco, fichaCatalogo] = fichaDeLaUrl
    ? await Promise.all([miFrascoDeFicha(userId, fichaDeLaUrl), fichaParaAlta(fichaDeLaUrl)])
    : [null, null];
  const sinFrecuencia = contextos.every((c) => c.usosSemana === null);

  return (
    <div className="space-y-5">
      <Cabecera
        titulo="¿Merece la pena?"
        volver="/mas/wishlist"
        descripcion={
          <>Rellena la ficha con IA y marca para qué lo usarías. Te digo si llena huecos de tu
          colección o cae donde ya vas servido. No se guarda nada hasta que lo compres.</>
        }
      />
      {miFrasco ? (
        <p className="aviso-atencion">
          Este perfume ya está en tu colección.{' '}
          <Link href={`/coleccion/${miFrasco}`} className="underline">
            Ver el que tienes
          </Link>
        </p>
      ) : null}
      {sinFrecuencia ? (
        <p className="aviso-atencion">
          Ninguno de tus contextos tiene dicho cuántas veces lo usas a la semana, y sin eso no se
          puede valorar.{' '}
          <Link href="/mas/contextos" className="underline">
            Ponlo en Contextos
          </Link>
        </p>
      ) : null}
      <FormularioPerfume
        key={previos.respuesta ?? previos.url ?? ''}
        evaluar
        ia={ia}
        iniciales={{
          ...VALORES_VACIOS,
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
        deseoId={esUuid(previos.deseo) ? previos.deseo : undefined}
      />
    </div>
  );
}
