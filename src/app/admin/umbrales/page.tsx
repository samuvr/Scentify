/**
 * Umbrales de temperatura (seccion 7.1): a partir de cuantos grados se
 * recomienda cada estacion. Valen para todas las cuentas, y en la app no se
 * ven: se cambian solo desde aqui.
 */
import Link from 'next/link';
import { accionGuardarUmbrales } from '@/app/admin/acciones';
import { MENSAJE_UMBRALES, type ErrorUmbrales, type UmbralesEstacion } from '@/dominio/estacion';
import { exigirAdmin } from '@/servicios/admin';
import { umbralesParaAdministrar } from '@/servicios/ajustes';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Umbrales de temperatura', robots: { index: false } };

export const dynamic = 'force-dynamic';

const CAMPOS: { clave: keyof UmbralesEstacion; etiqueta: string }[] = [
  { clave: 'umbralVerano', etiqueta: 'Solo verano a partir de (grados)' },
  { clave: 'umbralVeranoEntretiempo', etiqueta: 'Verano + entretiempo desde (grados)' },
  { clave: 'umbralEntretiempo', etiqueta: 'Solo entretiempo desde (grados)' },
  { clave: 'umbralEntretiempoInvierno', etiqueta: 'Entretiempo + invierno desde (grados)' },
  { clave: 'bochornoHumedadPct', etiqueta: 'Bochorno: humedad por encima de (%)' },
  { clave: 'bochornoTemperaturaMin', etiqueta: 'Bochorno: solo a partir de (grados)' },
  { clave: 'bochornoIncremento', etiqueta: 'Bochorno: suma (grados)' },
];

export default async function PaginaUmbrales({
  searchParams,
}: {
  searchParams: Promise<{ guardado?: string; error?: string }>;
}) {
  const userId = await exigirAdmin();
  const [{ guardado, error }, { umbrales, propuestos }] = await Promise.all([
    searchParams,
    umbralesParaAdministrar(userId),
  ]);
  const valores = propuestos ?? umbrales;

  return (
    <div className="space-y-5">
      <header className="space-y-1">
        <Link href="/admin" className="text-sm underline">
          Administración
        </Link>
        <h1 className="titulo">Umbrales de temperatura</h1>
        <p className="text-sm text-texto-tenue">
          Con qué temperatura se recomienda cada estación. Valen para todas las cuentas, y en la app
          no se ven.
        </p>
      </header>
      {error && Object.hasOwn(MENSAJE_UMBRALES, error) ? (
        <p className="aviso-error" role="alert">
          No se han guardado. {MENSAJE_UMBRALES[error as ErrorUmbrales]}
        </p>
      ) : guardado ? (
        <p className="aviso-hecho" role="status">
          Umbrales guardados para todas las cuentas.
        </p>
      ) : null}
      {propuestos ? (
        <p className="aviso-atencion">
          Estos son los que tenías en tu cuenta. Todavía no se aplican: guárdalos para que valgan
          para todos. Hasta entonces se usan los de fábrica.
        </p>
      ) : null}
      <form action={accionGuardarUmbrales} className="tarjeta space-y-3">
        {CAMPOS.map(({ clave, etiqueta }) => (
          <div key={clave}>
            <label htmlFor={clave}>{etiqueta}</label>
            <input
              id={clave}
              name={clave}
              type="number"
              step="0.5"
              required
              defaultValue={valores[clave]}
              className="mt-1"
            />
          </div>
        ))}
        <button type="submit" className="boton-primario w-full">
          Guardar para todos
        </button>
      </form>
    </div>
  );
}
