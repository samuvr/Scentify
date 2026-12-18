/**
 * Las muestras ahora son decants, y el decant nuevo es «Nueva fragancia»: los
 * enlaces de antes (marcadores, el service worker de una version anterior)
 * siguen llevando al mismo sitio.
 */
import { redirect } from 'next/navigation';

export default async function PaginaMuestra({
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
