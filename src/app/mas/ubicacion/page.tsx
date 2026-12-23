/** Seccion 7.1 — La ubicacion: de ahi sale el tiempo con el que se deduce la estacion. */
import { redirect } from 'next/navigation';
import { accionGuardarConfiguracion } from '@/app/acciones';
import { Cabecera } from '@/componentes/Cabecera';
import { leerConfiguracion } from '@/servicios/ajustes';
import { usuarioActual } from '@/servicios/auth';
import { CamposUbicacion } from './CamposUbicacion';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Ubicación' };

export const dynamic = 'force-dynamic';

export default async function PaginaUbicacion({
  searchParams,
}: {
  searchParams: Promise<{ guardado?: string }>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');
  const { guardado } = await searchParams;
  const { ubicacion, modoUbicacion } = await leerConfiguracion(userId);

  return (
    <div className="space-y-5">
      <Cabecera
        titulo="Ubicación"
        volver="/mas"
        descripcion="De aquí sale el tiempo con el que se deduce la estación."
      />
      {guardado ? (
        <p className="aviso-hecho" role="status">
          Ubicación guardada.
        </p>
      ) : null}
      <form action={accionGuardarConfiguracion} className="space-y-4">
        <CamposUbicacion modoInicial={modoUbicacion} ubicacion={ubicacion} />
        <button type="submit" className="boton-primario w-full">
          Guardar ubicación
        </button>
      </form>
    </div>
  );
}
