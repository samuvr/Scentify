/**
 * Calendario: el mes de un vistazo, con cada dia marcado segun si tiene algun
 * perfume registrado. Lo que se busca aqui son los huecos —los dias que se
 * olvido apuntar— para entrar y registrarlos.
 */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { Cabecera } from '@/componentes/Cabecera';
import { Icono } from '@/componentes/Icono';
import { usuarioActual } from '@/servicios/auth';
import { zonaDelUsuario } from '@/servicios/zona';
import { hoyIso } from '@/servicios/usos';
import { mesDelCalendario } from '@/servicios/pantalla-calendario';
import { DIAS_SEMANA, desplazarMes, mesOVacio, nombreMes, type DiaCalendario } from '@/dominio/calendario';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Calendario' };

export const dynamic = 'force-dynamic';

const ESTILO_DIA: Record<DiaCalendario['estado'], string> = {
  REGISTRADO: 'border-acento/60 bg-acento/15 text-texto',
  SIN_REGISTRO: 'border-dashed border-id-nula/70 text-texto',
  FUTURO: 'border-borde/40 text-texto-tenue/60',
};

export default async function PaginaCalendario({
  searchParams,
}: {
  searchParams: Promise<{ mes?: string }>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  const hoy = hoyIso(await zonaDelUsuario());
  const { mes, mesActual, semanas, registrados, sinRegistro } = await mesDelCalendario(
    userId,
    hoy,
    mesOVacio((await searchParams).mes),
  );

  const enlaceMes = (m: string) => `/mas/calendario?mes=${m}`;
  const [anio] = mes.split('-');

  return (
    <div className="space-y-5">
      <Cabecera
        titulo="Calendario"
        volver="/"
        descripcion={
          <>Pulsa un día para ver qué te pusiste o registrar lo que se te olvidó.</>
        }
      />

      <nav aria-label="Cambiar de mes" className="space-y-2">
        <div className="flex items-center justify-between gap-2">
          <Link replace href={enlaceMes(desplazarMes(mes, -1))} className="boton-fantasma px-3" aria-label="Mes anterior">
            <Icono nombre="atras" grosor={2.2} className="h-5 w-5" />
          </Link>
          <h2 className="font-display text-2xl font-semibold">{nombreMes(mes)}</h2>
          <Link replace href={enlaceMes(desplazarMes(mes, 1))} className="boton-fantasma px-3" aria-label="Mes siguiente">
            <Icono nombre="adelante" grosor={2.2} className="h-5 w-5" />
          </Link>
        </div>
        <div className="flex items-center justify-between gap-2 text-sm">
          <Link replace href={enlaceMes(desplazarMes(mes, -12))} className="boton-fantasma px-2">
            « {Number(anio) - 1}
          </Link>
          {mes !== mesActual ? (
            <Link replace href={enlaceMes(mesActual)} className="chip">
              Volver a hoy
            </Link>
          ) : null}
          <Link replace href={enlaceMes(desplazarMes(mes, 12))} className="boton-fantasma px-2">
            {Number(anio) + 1} »
          </Link>
        </div>
      </nav>

      <section className="tarjeta space-y-2 p-2">
        <div className="grid grid-cols-7 gap-1 text-center text-xs font-medium text-texto-tenue">
          {DIAS_SEMANA.map((d) => (
            <span key={d}>{d}</span>
          ))}
        </div>
        <div className="grid grid-cols-7 gap-1">
          {semanas.flat().map((dia, i) =>
            dia ? (
              <Link
                key={dia.fecha}
                href={`/mas/calendario/${dia.fecha}`}
                aria-label={`${dia.dia}: ${
                  dia.usos > 0
                    ? `${dia.usos} ${dia.usos === 1 ? 'perfume' : 'perfumes'}`
                    : dia.estado === 'FUTURO'
                      ? 'todavía no ha llegado'
                      : 'sin registrar'
                }`}
                className={`flex aspect-square flex-col items-center justify-center rounded-lg border text-sm ${
                  ESTILO_DIA[dia.estado]
                } ${dia.esHoy ? 'outline outline-2 outline-offset-1 outline-acento' : ''}`}
              >
                <span className={dia.esHoy ? 'font-bold text-acento' : 'font-medium'}>{dia.dia}</span>
                <span aria-hidden="true" className="text-[10px] leading-none">
                  {dia.estado === 'REGISTRADO' ? (
                    <span className="text-acento">{dia.usos > 1 ? `●${dia.usos}` : '●'}</span>
                  ) : dia.estado === 'SIN_REGISTRO' ? (
                    <span className="text-id-nula">○</span>
                  ) : (
                    ' '
                  )}
                </span>
              </Link>
            ) : (
              <span key={`hueco-${i}`} aria-hidden="true" />
            ),
          )}
        </div>
      </section>

      <section className="flex flex-wrap gap-x-4 gap-y-1 text-sm text-texto-tenue">
        <span>
          <span className="text-acento" aria-hidden="true">● </span>
          {registrados} {registrados === 1 ? 'día registrado' : 'días registrados'}
        </span>
        <span>
          <span className="text-id-nula" aria-hidden="true">○ </span>
          {sinRegistro} {sinRegistro === 1 ? 'día sin registrar' : 'días sin registrar'}
        </span>
      </section>
    </div>
  );
}
