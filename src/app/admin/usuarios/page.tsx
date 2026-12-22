/** Las cuentas y cuanto usan la app. Solo para administradores. */
import Link from 'next/link';
import { fechaEnZona, ZONA_POR_DEFECTO } from '@/dominio/zona';
import { formatearFecha } from '@/componentes/BloquePromedios';
import { exigirAdmin } from '@/servicios/admin';
import { LIMITE_USUARIOS, listarUsuarios, type OrdenUsuarios } from '@/servicios/analitica';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Usuarios', robots: { index: false } };

export const dynamic = 'force-dynamic';

const ORDENES: { valor: OrdenUsuarios; nombre: string; href: string }[] = [
  { valor: 'recientes', nombre: 'Últimas altas', href: '/admin/usuarios' },
  { valor: 'activos', nombre: 'Última actividad', href: '/admin/usuarios?orden=activos' },
];

const dia = (fecha: Date) => formatearFecha(fechaEnZona(ZONA_POR_DEFECTO, fecha));

export default async function PaginaUsuarios({
  searchParams,
}: {
  searchParams: Promise<{ orden?: string }>;
}) {
  await exigirAdmin();
  const orden: OrdenUsuarios = (await searchParams).orden === 'activos' ? 'activos' : 'recientes';
  const usuarios = await listarUsuarios(orden);

  return (
    <div className="space-y-5">
      <header className="space-y-1">
        <Link href="/admin" className="text-sm underline">
          Administración
        </Link>
        <h1 className="titulo">Usuarios</h1>
      </header>

      <nav className="flex gap-2" aria-label="Orden">
        {ORDENES.map((o) => (
          <Link
            key={o.valor}
            href={o.href}
            className="opcion flex-1 text-center text-sm"
            data-activo={o.valor === orden ? 'true' : undefined}
            aria-current={o.valor === orden ? 'page' : undefined}
          >
            {o.nombre}
          </Link>
        ))}
      </nav>

      <ul className="space-y-2">
        {usuarios.map((u) => (
          <li key={u.id} className="tarjeta space-y-1">
            <p className="break-all font-semibold">{u.email}</p>
            <p className="text-sm text-texto-tenue">
              {u.perfumes} {u.perfumes === 1 ? 'perfume' : 'perfumes'} · {u.usos}{' '}
              {u.usos === 1 ? 'uso' : 'usos'}
              {u.conGoogle ? ' · Google' : ''}
            </p>
            <p className="text-xs text-texto-tenue">
              Alta el {dia(u.creadoEn)} ·{' '}
              {u.ultimaActividadEn ? `activo el ${dia(u.ultimaActividadEn)}` : 'sin actividad'}
            </p>
          </li>
        ))}
      </ul>
      {usuarios.length === LIMITE_USUARIOS ? (
        <p className="text-xs text-texto-tenue">Se enseñan los {LIMITE_USUARIOS} primeros.</p>
      ) : null}
    </div>
  );
}
