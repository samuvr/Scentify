/**
 * Pantalla de inicio: el registro del dia y nada mas por encima.
 *
 * Es la pantalla del caso de uso principal —de pie, por la mañana, en menos de
 * diez segundos— asi que el buscador es lo primero que se ve y los accesos
 * rapidos estan a un toque.
 */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { AccionCabecera } from '@/componentes/AccionCabecera';
import { Cabecera } from '@/componentes/Cabecera';
import { FormularioRegistro } from '@/componentes/FormularioRegistro';
import { InstalarEnIphone } from '@/componentes/InstalarEnIphone';
import { TarjetaUso } from '@/componentes/TarjetaUso';
import { usuarioActual } from '@/servicios/auth';
import { datosDeHoy } from '@/servicios/pantallas';
import { zonaDelUsuario } from '@/servicios/zona';
import { fechaLarga } from '@/dominio/calendario';
import { esUuid } from '@/dominio/navegacion';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Hoy' };

export const dynamic = 'force-dynamic';

export default async function PaginaHoy({
  searchParams,
}: {
  searchParams: Promise<{ registrado?: string; toque?: string; cierre?: string; elegir?: string }>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  const { registrado, toque, cierre, elegir } = await searchParams;
  const {
    hoy,
    momento,
    estacion,
    contextos,
    coleccion,
    recientes,
    ayer,
    registrados,
    yaHoy,
    contextoPorMomento,
    sugerencias,
    habitual,
  } = await datosDeHoy(userId, await zonaDelUsuario());

  // Por la noche, o llegando desde el aviso, la tarjeta pregunta «¿Qué tal?».
  const preguntar = momento === 'NOCHE' || cierre === '1';
  const primeroSinCerrar = registrados.find(
    (u) => u.valoracionDia === null || u.duracionPercibida === null,
  );

  const seccionRegistrados =
    registrados.length > 0 ? (
      <section className="space-y-3">
        <h2 className="subtitulo">Registrado hoy · {registrados.length}</h2>
        <ul className="space-y-2">
          {registrados.map((uso) => (
            <TarjetaUso
              key={uso.id}
              uso={uso}
              preguntar={preguntar}
              enfocar={cierre === '1' && uso.id === primeroSinCerrar?.id}
            />
          ))}
        </ul>
      </section>
    ) : null;

  return (
    <div className="space-y-6">
      <Cabecera
        titulo="Hoy"
        descripcion={
          <>
            <p className="text-base text-texto first-letter:uppercase">{fechaLarga(hoy)}</p>
            <p>
              {estacion.explicacion}{' '}
              <Link href="/mas/ubicacion" className="underline underline-offset-2">
                Cambiar ubicación
              </Link>
            </p>
          </>
        }
        acciones={
          <>
            <AccionCabecera href="/mas/calendario" icono="calendario" etiqueta="Calendario" />
            <AccionCabecera href="/nueva" icono="mas" etiqueta="Nueva fragancia" />
          </>
        }
      />
      <InstalarEnIphone />

      {registrado === 'manana' ? (
        <p className="aviso-hecho" role="status">
          Apuntado para mañana.
        </p>
      ) : registrado ? (
        <p className="aviso-hecho" role="status">
          Apuntado. Lo tienes en «Registrado hoy».
        </p>
      ) : null}

      {/* Con algo ya puesto, lo de hoy va primero: es lo que queda por cerrar. */}
      {seccionRegistrados}

      {contextos.length === 0 ? (
        <p className="tarjeta text-sm text-texto-tenue">
          No hay contextos configurados. Ejecuta las semillas con <code>npm run db:seed</code>.
        </p>
      ) : (
        <section className="space-y-3">
          {registrados.length > 0 ? <h2 className="subtitulo">¿Te pones otro?</h2> : null}
          <FormularioRegistro
            usuarioId={userId}
            contextos={contextos}
            coleccion={coleccion}
            recientes={recientes}
            ayer={ayer}
            hoy={hoy}
            momentoInicial={momento}
            contextoPorMomento={contextoPorMomento}
            registrados={yaHoy}
            sugerencias={sugerencias}
            habitual={habitual}
            toque={toque}
            elegir={esUuid(elegir) ? elegir : undefined}
          />
        </section>
      )}
    </div>
  );
}
