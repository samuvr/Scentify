/**
 * Un dia del calendario: lo que se registro y, si ya ha llegado, el mismo
 * formulario de la pantalla de inicio apuntando a esa fecha para completar lo
 * que falte.
 */
import { notFound, redirect } from 'next/navigation';
import { AccionCabecera } from '@/componentes/AccionCabecera';
import { Cabecera } from '@/componentes/Cabecera';
import { FormularioRegistro } from '@/componentes/FormularioRegistro';
import { TarjetaUso } from '@/componentes/TarjetaUso';
import { usuarioActual } from '@/servicios/auth';
import { zonaDelUsuario } from '@/servicios/zona';
import {
  coleccionParaRegistro,
  contextoHabitual,
  listarContextos,
  usadosRecientemente,
} from '@/servicios/consultas';
import { esFinDeSemana, hoyIso, momentoDeAhora, usosDelDia } from '@/servicios/usos';
import { diaDelCalendario } from '@/servicios/pantalla-calendario';
import { esFechaIso, esUuid } from '@/dominio/navegacion';
import { fechaLarga, mesDe } from '@/dominio/calendario';
import type { Metadata } from 'next';

export async function generateMetadata({
  params,
}: {
  params: Promise<{ fecha: string }>;
}): Promise<Metadata> {
  const { fecha } = await params;
  return { title: esFechaIso(fecha) ? fechaLarga(fecha) : 'Calendario' };
}

const mayuscula = (t: string) => t.charAt(0).toUpperCase() + t.slice(1);

export const dynamic = 'force-dynamic';

export default async function PaginaDiaCalendario({
  params,
  searchParams,
}: {
  params: Promise<{ fecha: string }>;
  searchParams: Promise<{ elegir?: string }>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  const { fecha } = await params;
  if (!esFechaIso(fecha)) notFound();
  const { elegir } = await searchParams;

  const zona = await zonaDelUsuario();
  const hoy = hoyIso(zona);
  const { esHoy, pasado, anterior, siguiente } = diaDelCalendario(fecha, hoy);
  // Para hoy, el momento que toca por la hora; para otro dia, el de dia.
  const momento = esHoy ? momentoDeAhora(zona) : 'DIA';
  const finde = esFinDeSemana(fecha);

  const [registrados, contextos, coleccion, recientes, habitualDia, habitualNoche] = await Promise.all([
    usosDelDia(userId, fecha),
    pasado ? listarContextos(userId) : Promise.resolve([]),
    pasado ? coleccionParaRegistro(userId) : Promise.resolve([]),
    pasado ? usadosRecientemente(userId) : Promise.resolve([]),
    pasado ? contextoHabitual(userId, 'DIA', finde) : Promise.resolve(null),
    pasado ? contextoHabitual(userId, 'NOCHE', finde) : Promise.resolve(null),
  ]);

  return (
    <div className="space-y-6">
      <Cabecera
        titulo={esHoy ? 'Hoy' : mayuscula(fechaLarga(fecha))}
        volver={`/mas/calendario?mes=${mesDe(fecha)}`}
        descripcion={esHoy ? <p className="first-letter:uppercase">{fechaLarga(fecha)}</p> : undefined}
        acciones={
          <>
            <AccionCabecera href={`/mas/calendario/${anterior}`} icono="atras" etiqueta="Día anterior" />
            <AccionCabecera href={`/mas/calendario/${siguiente}`} icono="adelante" etiqueta="Día siguiente" />
          </>
        }
      />

      <section className="space-y-3">
        <h2 className="subtitulo">
          {registrados.length > 0 ? `Registrado · ${registrados.length}` : 'Registrado'}
        </h2>
        {registrados.length === 0 ? (
          <p className="tarjeta text-sm text-texto-tenue">
            {pasado
              ? 'Este día no registraste ningún perfume.'
              : 'Este día todavía no ha llegado y no tiene nada apuntado.'}
          </p>
        ) : (
          // Aqui tambien se completa, corrige o borra lo de ese dia: antes solo
          // se veia, y para arreglarlo habia que ir a la ficha de cada perfume.
          <ul className="space-y-2">
            {registrados.map((uso) => (
              <TarjetaUso key={uso.id} uso={uso} preguntar={!esHoy} />
            ))}
          </ul>
        )}
      </section>

      {pasado && contextos.length > 0 ? (
        <section className="space-y-3">
          <h2 className="subtitulo">
            {registrados.length > 0 ? 'Añadir otro' : 'Registrar este día'}
          </h2>
          <FormularioRegistro
            usuarioId={userId}
            // Una instancia por fecha: al cambiar de dia no se arrastra lo a medias.
            key={fecha}
            contextos={contextos.map((c) => ({
              id: c.id,
              nombre: c.nombre,
              atemporal: c.atemporal,
              momentos: c.momentos,
            }))}
            recientes={recientes.map((p) => ({
              id: p.id,
              nombre: p.nombre,
              marca: p.marca,
              spraysHabituales: p.spraysHabituales,
            }))}
            coleccion={coleccion}
            ayer={null}
            hoy={hoy}
            registrados={registrados.map((u) => u.perfumeId)}
            momentoInicial={momento}
            contextoPorMomento={{ DIA: habitualDia, NOCHE: habitualNoche }}
            fechaFija={fecha}
            elegir={esUuid(elegir) ? elegir : undefined}
          />
        </section>
      ) : null}
    </div>
  );
}
