/**
 * El tutorial: sale la primera vez que se entra (`destinoTrasEntrar`) y se
 * puede repasar desde Mas → Como funciona.
 */
import { redirect } from 'next/navigation';
import { destinoSeguro, INICIO } from '@/dominio/navegacion';
import { usuarioActual } from '@/servicios/auth';
import { Tutorial } from './Tutorial';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Cómo funciona' };

export const dynamic = 'force-dynamic';

export default async function PaginaBienvenida({
  searchParams,
}: {
  searchParams: Promise<{ siguiente?: string }>;
}) {
  if (!(await usuarioActual())) redirect('/login');
  const destino = destinoSeguro((await searchParams).siguiente);
  return <Tutorial siguiente={destino === INICIO ? undefined : destino} />;
}
