/**
 * «He olvidado la contraseña»: pide el correo y manda un enlace a
 * /restablecer. Contesta lo mismo haya o no cuenta con ese correo.
 */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { INICIO } from '@/dominio/navegacion';
import { usuarioConCuenta } from '@/servicios/auth';
import { FormularioRecuperar } from './FormularioRecuperar';
import type { Metadata } from 'next';
import { Logo } from '@/componentes/Logo';

export const metadata: Metadata = { title: 'Recuperar la contraseña' };

export const dynamic = 'force-dynamic';

export default async function PaginaRecuperar() {
  if (await usuarioConCuenta()) redirect(INICIO);
  return (
    <div className="space-y-6 pt-10">
      <header className="space-y-1 text-center">
        <h1>
          <Logo className="mx-auto h-16 w-auto" />
        </h1>
        <p className="text-sm text-texto-tenue">Recupera tu contraseña</p>
      </header>
      <FormularioRecuperar />
      <p className="text-center text-sm text-texto-tenue">
        ¿Ya te acuerdas?{' '}
        <Link href="/login" className="text-acento underline">
          Entra
        </Link>
      </p>
    </div>
  );
}
