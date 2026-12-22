/** Alta de cuentas nuevas, libre: con correo y contraseña o con Google. */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { INICIO } from '@/dominio/navegacion';
import { BotonGoogle } from '@/componentes/BotonGoogle';
import { usuarioConCuenta } from '@/servicios/auth';
import { googleDisponible } from '@/servicios/google';
import { FormularioRegistro } from './FormularioRegistro';
import type { Metadata } from 'next';
import { Logo } from '@/componentes/Logo';

export const metadata: Metadata = { title: 'Crear cuenta' };

export const dynamic = 'force-dynamic';

export default async function PaginaRegistro({
  searchParams,
}: {
  searchParams: Promise<{ siguiente?: string }>;
}) {
  if (await usuarioConCuenta()) redirect(INICIO);
  const { siguiente } = await searchParams;

  return (
    <div className="space-y-6 pt-10">
      <header className="space-y-1 text-center">
        <h1>
          <Logo className="mx-auto h-16 w-auto" />
        </h1>
        <p className="text-sm text-texto-tenue">Crea tu cuenta</p>
      </header>
      {googleDisponible() ? <BotonGoogle siguiente={siguiente} /> : null}
      <FormularioRegistro siguiente={siguiente} />
      <p className="text-center text-xs text-texto-tenue">
        Al crear la cuenta aceptas la{' '}
        <Link href="/privacidad" className="underline">
          política de privacidad
        </Link>
        .
      </p>
      <p className="text-center text-sm text-texto-tenue">
        ¿Ya tienes cuenta?{' '}
        <Link
          href={siguiente ? `/login?siguiente=${encodeURIComponent(siguiente)}` : '/login'}
          className="text-acento underline"
        >
          Entra
        </Link>
      </p>
    </div>
  );
}
