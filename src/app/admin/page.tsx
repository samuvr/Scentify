/**
 * Panel de administracion: cuanta gente hay, cuanta la usa y que hay por
 * despachar. Solo para los ids de `SCENTIFY_ADMINS`; para el resto, 404.
 */
import Link from 'next/link';
import { exigirAdmin, resumenDelPortal } from '@/servicios/admin';
import {
  perfumesPopulares,
  porSemanas,
  resumenDeContenido,
  resumenDeUsuarios,
} from '@/servicios/analitica';
import { ColumnasPorSemana } from './ColumnasPorSemana';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Administración', robots: { index: false } };

export const dynamic = 'force-dynamic';

export default async function PaginaAdmin() {
  await exigirAdmin();
  const [fichas, usuarios, contenido, semanas, populares] = await Promise.all([
    resumenDelPortal(),
    resumenDeUsuarios(),
    resumenDeContenido(),
    porSemanas(),
    perfumesPopulares(),
  ]);

  return (
    <div className="space-y-6">
      <h1 className="titulo">Administración</h1>

      <section className="space-y-2">
        <h2 className="subtitulo">Pendiente</h2>
        <div className="grid grid-cols-2 gap-2">
          <Pendiente href="/admin/fichas" titulo="Fichas por revisar" cuantas={fichas.nuevas} />
          <Pendiente
            href="/admin/fichas?lista=sin-foto"
            titulo="Fichas sin foto"
            cuantas={fichas.sinFoto}
          />
        </div>
      </section>

      <section className="space-y-2">
        <h2 className="subtitulo">Usuarios</h2>
        <div className="grid grid-cols-2 gap-2">
          <Dato titulo="Registrados" valor={usuarios.total} nota={`+${usuarios.nuevos30} en 30 días`} />
          <Dato
            titulo="Activos en 7 días"
            valor={usuarios.activos7}
            nota={`${usuarios.activos1} en 24 h · ${usuarios.activos30} en 30 días`}
          />
        </div>
        <Link href="/admin/usuarios" className="boton-secundario w-full text-sm">
          Ver usuarios
        </Link>
      </section>

      <section className="space-y-2">
        <h2 className="subtitulo">Ajustes de la app</h2>
        <Link href="/admin/umbrales" className="boton-secundario w-full text-sm">
          Umbrales de temperatura
        </Link>
        <Link href="/admin/prueba-ia" className="boton-secundario w-full text-sm">
          Prueba de IA
        </Link>
      </section>

      <ColumnasPorSemana
        titulo="Altas por semana"
        unidad={['cuenta nueva', 'cuentas nuevas']}
        semanas={semanas.altas}
      />

      <section className="tarjeta space-y-3">
        <h2 className="font-semibold">Hasta dónde llegan</h2>
        <ul className="space-y-2">
          <Tramo nombre="Registrados" valor={usuarios.total} total={usuarios.total} />
          <Tramo nombre="Con algún perfume" valor={usuarios.conPerfume} total={usuarios.total} />
          <Tramo nombre="Con algún uso apuntado" valor={usuarios.conUso} total={usuarios.total} />
          <Tramo nombre="Activos en 7 días" valor={usuarios.activos7} total={usuarios.total} />
        </ul>
        <p className="text-xs text-texto-tenue">Entran con Google: {usuarios.conGoogle}</p>
      </section>

      <section className="space-y-2">
        <h2 className="subtitulo">Uso</h2>
        <div className="grid grid-cols-2 gap-2">
          <Dato
            titulo="Perfumes en colecciones"
            valor={contenido.perfumes.total}
            nota={`+${contenido.perfumes.nuevos7} en 7 días`}
          />
          <Dato
            titulo="Usos apuntados"
            valor={contenido.usos.total}
            nota={`+${contenido.usos.nuevos7} en 7 días`}
          />
        </div>
      </section>

      <ColumnasPorSemana
        titulo="Usos apuntados por semana"
        unidad={['uso', 'usos']}
        semanas={semanas.usos}
      />

      {populares.length > 0 ? (
        <section className="tarjeta space-y-2">
          <h2 className="font-semibold">Los que más gente tiene</h2>
          <ol className="space-y-1 text-sm">
            {populares.map((p) => (
              <li key={p.id} className="flex justify-between gap-3">
                <Link href={`/admin/fichas/${p.id}`} className="min-w-0 truncate">
                  {p.nombre} <span className="text-texto-tenue">· {p.marca}</span>
                </Link>
                <span className="shrink-0 tabular-nums text-texto-tenue">
                  {p.gente} {p.gente === 1 ? 'persona' : 'personas'}
                </span>
              </li>
            ))}
          </ol>
        </section>
      ) : null}
    </div>
  );
}

function Pendiente({ href, titulo, cuantas }: { href: string; titulo: string; cuantas: number }) {
  return (
    <Link href={href} className="tarjeta block space-y-1">
      <span className="block text-sm text-texto-tenue">{titulo}</span>
      <span className={`block text-3xl font-semibold ${cuantas > 0 ? 'text-acento' : ''}`}>
        {cuantas.toLocaleString('es-ES')}
      </span>
      <span className="block text-xs text-texto-tenue">{cuantas > 0 ? 'Ver la lista →' : 'Al día'}</span>
    </Link>
  );
}

function Dato({ titulo, valor, nota }: { titulo: string; valor: number; nota: string }) {
  return (
    <div className="tarjeta space-y-1">
      <p className="text-sm text-texto-tenue">{titulo}</p>
      <p className="text-3xl font-semibold">{valor.toLocaleString('es-ES')}</p>
      <p className="text-xs text-texto-tenue">{nota}</p>
    </div>
  );
}

function Tramo({ nombre, valor, total }: { nombre: string; valor: number; total: number }) {
  const pct = total > 0 ? Math.round((100 * valor) / total) : 0;
  return (
    <li className="space-y-1">
      <div className="flex justify-between text-sm">
        <span>{nombre}</span>
        <span className="tabular-nums text-texto-tenue">
          {valor} ({pct}%)
        </span>
      </div>
      <div className="h-2 bg-superficie-alta">
        <div className="h-full bg-acento" style={{ width: `${pct}%` }} />
      </div>
    </li>
  );
}
