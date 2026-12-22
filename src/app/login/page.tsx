/** Autenticacion simple. Las cuentas nuevas se crean en /registro. */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { INICIO } from '@/dominio/navegacion';
import { registroAbierto, usuarioConCuenta } from '@/servicios/auth';
import { FormularioLogin } from './FormularioLogin';
import type { Metadata } from 'next';
import { Logo } from '@/componentes/Logo';

export const metadata: Metadata = { title: 'Entrar' };

export const dynamic = 'force-dynamic';

export default async function PaginaLogin({
  searchParams,
}: {
  searchParams: Promise<{ siguiente?: string; borrada?: string; restablecida?: string }>;
}) {
  if (await usuarioConCuenta()) redirect(INICIO);
  const { siguiente, borrada, restablecida } = await searchParams;
  return (
    <div className="space-y-6 pt-10">
      <header className="space-y-1 text-center">
        <h1>
          <Logo className="mx-auto h-16 w-auto" />
        </h1>
        <p className="text-sm text-texto-tenue">Mi colección de perfumes</p>
      </header>
      {borrada ? (
        <p className="aviso-hecho" role="status">
          Tu cuenta y todos tus datos se han borrado.
        </p>
      ) : null}
      {restablecida ? (
        <p className="aviso-hecho" role="status">
          Contraseña cambiada. Entra con la nueva: las demás sesiones se han cerrado.
        </p>
      ) : null}
      <FormularioLogin siguiente={siguiente} />
      <p className="text-center text-sm">
        <Link href="/recuperar" className="text-acento underline">
          ¿Has olvidado la contraseña?
        </Link>
      </p>
      {registroAbierto() ? (
        <p className="text-center text-sm text-texto-tenue">
          ¿Te han invitado?{' '}
          <Link
            href={siguiente ? `/registro?siguiente=${encodeURIComponent(siguiente)}` : '/registro'}
            className="text-acento underline"
          >
            Crea tu cuenta
          </Link>
        </p>
      ) : null}
    </div>
  );
}
