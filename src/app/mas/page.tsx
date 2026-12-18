import Link from 'next/link';
import { redirect } from 'next/navigation';
import { esAdmin } from '@/servicios/admin';
import { usuarioActual } from '@/servicios/auth';
import { accionCerrarSesion } from '../acciones';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Más' };

export const dynamic = 'force-dynamic';

const SECCIONES = [
  { href: '/estadisticas', titulo: 'Estadísticas', descripcion: 'Qué te pones, cuándo y cuánto aciertas' },
  { href: '/mas/calendario', titulo: 'Calendario', descripcion: 'Qué te pusiste cada día y qué días no apuntaste' },
  { href: '/mas/wishlist', titulo: 'Wishlist', descripcion: 'Lo que quiero y a qué precio' },
  { href: '/mas/huecos', titulo: 'Huecos', descripcion: 'Qué combinaciones no cubre tu colección' },
  {
    href: '/mas/reparto',
    titulo: 'Reparto',
    descripcion: 'Cuántos perfumes tienes por contexto, momento y estación',
  },
  { href: '/mas/viaje', titulo: 'Modo viaje', descripcion: 'El set mínimo de frascos para lo que viene' },
  { href: '/mas/configuracion', titulo: 'Configuración', descripcion: 'Ubicación y umbrales de temperatura' },
  { href: '/mas/datos', titulo: 'Datos', descripcion: 'Exportar la colección y los usos, y el JSON para IA' },
  { href: '/mas/cuenta', titulo: 'Tu cuenta', descripcion: 'Privacidad, cerrar sesión y borrar la cuenta' },
];

export default async function PaginaMas() {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');
  const admin = await esAdmin(userId);

  return (
    <div className="space-y-6">
      <h1 className="titulo">Más</h1>
      <ul className="space-y-2">
        {SECCIONES.map((s) => (
          <li key={s.href}>
            <Link href={s.href} className="tarjeta block">
              <p className="font-semibold">{s.titulo}</p>
              <p className="text-sm text-texto-tenue">{s.descripcion}</p>
            </Link>
          </li>
        ))}
        {admin ? (
          <li>
            <Link href="/admin" className="tarjeta block">
              <p className="font-semibold">Administración</p>
              <p className="text-sm text-texto-tenue">Revisar fichas nuevas y ponerles foto</p>
            </Link>
          </li>
        ) : null}
      </ul>
      <form action={accionCerrarSesion}>
        <button type="submit" className="boton-secundario w-full">
          Cerrar sesión
        </button>
      </form>
    </div>
  );
}
