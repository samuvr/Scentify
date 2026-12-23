/**
 * Tu cuenta: con que correo entras, la privacidad, cerrar sesion y borrar la
 * cuenta (Apple y Google exigen poder hacerlo desde dentro).
 */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { datosDeUsuario, usuarioActual } from '@/servicios/auth';
import { Cabecera } from '@/componentes/Cabecera';
import { BotonCerrarSesion } from '@/componentes/BotonCerrarSesion';
import { FormularioBorrarCuenta } from './FormularioBorrarCuenta';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Tu cuenta' };

export const dynamic = 'force-dynamic';

export default async function PaginaCuenta({
  searchParams,
}: {
  searchParams: Promise<{ google?: string }>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login?siguiente=/mas/cuenta');
  const usuario = await datosDeUsuario(userId);
  if (!usuario) redirect('/login');
  const { google } = await searchParams;

  return (
    <div className="space-y-5">
      <Cabecera titulo="Tu cuenta" volver="/mas" />

      {google === 'vinculada' ? (
        <p className="aviso-hecho" role="status">
          Ya entras con Google en la cuenta que tenías con este correo. Como nunca se había
          comprobado que fuera tuyo, por seguridad hemos quitado la contraseña anterior y cerrado
          las demás sesiones. Si quieres volver a tener una, cierra la sesión y pulsa «¿Has
          olvidado la contraseña?».
        </p>
      ) : null}

      <section className="tarjeta space-y-1">
        <p className="text-sm text-texto-tenue">Entras con</p>
        <p className="break-all font-semibold">{usuario.email}</p>
        <p className="text-sm text-texto-tenue">
          {[usuario.conGoogle ? 'Google' : null, usuario.tieneContrasena ? 'Contraseña' : null]
            .filter(Boolean)
            .join(' y ')}
        </p>
      </section>

      <section className="tarjeta space-y-2">
        <h2 className="font-semibold">Privacidad</h2>
        <p className="text-sm text-texto-tenue">
          Qué datos guarda Scentify, para qué y con quién se comparten.
        </p>
        <Link href="/privacidad" className="boton-secundario w-full text-sm">
          Política de privacidad
        </Link>
        <Link href="/mas/datos" className="boton-secundario w-full text-sm">
          Descargar tus datos
        </Link>
      </section>

      <BotonCerrarSesion />

      <section className="tarjeta space-y-3">
        <h2 className="font-semibold">Borrar la cuenta</h2>
        <p className="text-sm text-texto-tenue">
          Se borra todo lo tuyo: la colección con sus fotos, los registros, la wishlist, los
          ajustes y las sesiones abiertas en la app. Las fichas del catálogo que diste de alta y
          tiene alguien más se quedan, sin tu nombre. Si quieres guardar una copia, descárgala
          antes.
        </p>
        <FormularioBorrarCuenta conContrasena={usuario.tieneContrasena} />
      </section>
    </div>
  );
}
