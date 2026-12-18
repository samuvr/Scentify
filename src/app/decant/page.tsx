/**
 * «Decant nuevo» es ahora «Nueva fragancia», que deja elegir frasco o decant.
 * Los enlaces de antes (marcadores, el service worker de una version
 * anterior, «Compartir» desde el agente de IA) llevan alli con el decant ya
 * elegido.
 */
import { redirect } from 'next/navigation';

export default async function PaginaDecant({
  searchParams,
}: {
  searchParams: Promise<Record<string, string | string[] | undefined>>;
}) {
  const parametros = new URLSearchParams(
    Object.entries(await searchParams).filter(
      (par): par is [string, string] => typeof par[1] === 'string',
    ),
  );
  parametros.set('tipo', 'decant');
  redirect(`/nueva?${parametros}`);
}
