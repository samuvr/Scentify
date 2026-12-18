/**
 * Tu cuenta: con que correo entras, la privacidad, cerrar sesion y borrar la
 * cuenta (Apple y Google exigen poder hacerlo desde dentro).
 */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { datosDeUsuario, usuarioActual } from '@/servicios/auth';
import { accionCerrarSesion } from '../../acciones';
import { FormularioBorrarCuenta } from './FormularioBorrarCuenta';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Tu cuenta' };

export const dynamic = 'force-dynamic';

export default async function PaginaCuenta() {
  const userId = await usuarioActual();
  if (!userId) redirect('/login?siguiente=/mas/cuenta');
  const usuario = await datosDeUsuario(userId);
  if (!usuario) redirect('/login');

  return (
    <div className="space-y-5">
      <h1 className="titulo">Tu cuenta</h1>

      <section className="tarjeta space-y-1">
        <p className="text-sm text-texto-tenue">Entras con</p>
        <p className="break-all font-semibold">{usuario.email}</p>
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

      <form action={accionCerrarSesion}>
        <button type="submit" className="boton-secundario w-full">
          Cerrar sesión
        </button>
      </form>

      <section className="tarjeta space-y-3">
        <h2 className="font-semibold">Borrar la cuenta</h2>
        <p className="text-sm text-texto-tenue">
          Se borra todo lo tuyo: la colección con sus fotos, los registros, la wishlist, los
          ajustes y las sesiones abiertas en la app. Las fichas del catálogo que diste de alta y
          tiene alguien más se quedan, sin tu nombre. Si quieres guardar una copia, descárgala
          antes.
        </p>
        <FormularioBorrarCuenta />
      </section>
    </div>
  );
}
