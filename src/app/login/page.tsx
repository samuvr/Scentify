/** Autenticacion simple. Las cuentas nuevas se crean en /registro. */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { INICIO } from '@/dominio/navegacion';
import { BotonGoogle } from '@/componentes/BotonGoogle';
import { usuarioConCuenta } from '@/servicios/auth';
import { googleDisponible } from '@/servicios/google';
import { FormularioLogin } from './FormularioLogin';
import type { Metadata } from 'next';
import { Logo } from '@/componentes/Logo';

export const metadata: Metadata = { title: 'Entrar' };

export const dynamic = 'force-dynamic';

/** Por que no se ha entrado con Google (`/api/auth/google/callback`). */
const FALLOS_GOOGLE: Record<string, string> = {
  cancelado: 'No has terminado de entrar con Google.',
  correo: 'Ya hay una cuenta con ese correo. Entra con tu contraseña.',
  error: 'No se ha podido entrar con Google. Prueba otra vez.',
};

export default async function PaginaLogin({
  searchParams,
}: {
  searchParams: Promise<{
    siguiente?: string;
    borrada?: string;
    restablecida?: string;
    google?: string;
  }>;
}) {
  if (await usuarioConCuenta()) redirect(INICIO);
  const { siguiente, borrada, restablecida, google } = await searchParams;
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
      {google ? (
        <p className="aviso-error" role="alert">
          {FALLOS_GOOGLE[google] ?? FALLOS_GOOGLE.error}
        </p>
      ) : null}
      {googleDisponible() ? <BotonGoogle siguiente={siguiente} /> : null}
      <FormularioLogin siguiente={siguiente} />
      <p className="text-center text-sm">
        <Link href="/recuperar" className="text-acento underline">
          ¿Has olvidado la contraseña?
        </Link>
      </p>
      <p className="text-center text-sm text-texto-tenue">
        ¿Aún no tienes cuenta?{' '}
        <Link
          href={siguiente ? `/registro?siguiente=${encodeURIComponent(siguiente)}` : '/registro'}
          className="text-acento underline"
        >
          Créala
        </Link>
      </p>
    </div>
  );
}
