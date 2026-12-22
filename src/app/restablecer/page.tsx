/**
 * Elegir una contraseña nueva con el enlace del correo (/restablecer?token=…).
 * El token se comprueba al enviar, no al abrir: asi no se gasta ni se delata
 * nada solo por abrir la pagina (los antivirus del correo abren los enlaces).
 */
import Link from 'next/link';
import { FormularioRestablecer } from './FormularioRestablecer';
import type { Metadata } from 'next';
import { Logo } from '@/componentes/Logo';

export const metadata: Metadata = { title: 'Nueva contraseña', referrer: 'no-referrer' };

export const dynamic = 'force-dynamic';

export default async function PaginaRestablecer({
  searchParams,
}: {
  searchParams: Promise<{ token?: string }>;
}) {
  const { token } = await searchParams;
  return (
    <div className="space-y-6 pt-10">
      <header className="space-y-1 text-center">
        <h1>
          <Logo className="mx-auto h-16 w-auto" />
        </h1>
        <p className="text-sm text-texto-tenue">Elige una contraseña nueva</p>
      </header>
      {token ? (
        <FormularioRestablecer token={token} />
      ) : (
        <p className="tarjeta text-sm text-texto-tenue">
          Falta el enlace. Ábrelo tal cual desde el correo o pide otro.
        </p>
      )}
      <p className="text-center text-sm text-texto-tenue">
        <Link href="/recuperar" className="text-acento underline">
          Pedir otro enlace
        </Link>
        {' · '}
        <Link href="/login" className="text-acento underline">
          Entrar
        </Link>
      </p>
    </div>
  );
}
