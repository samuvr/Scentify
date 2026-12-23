/** Seccion 8 — Estadisticas. */
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { Cabecera } from '@/componentes/Cabecera';
import { usuarioActual } from '@/servicios/auth';
import { listarContextos } from '@/servicios/consultas';
import { calcularEstadisticas } from '@/servicios/estadisticas';
import { hoyIso } from '@/servicios/usos';
import { zonaDelUsuario } from '@/servicios/zona';
import {
  explicarIndicador,
  explicarTasaAcierto,
  type ClaveIndicador,
  rangoDePeriodo,
  rejillaHeatmap,
  type Periodo,
} from '@/dominio/estadisticas';
import { DURACION_LEGIBLE, formatearFecha } from '@/componentes/BloquePromedios';
import { SelectorPeriodo } from './SelectorPeriodo';
import { Barras, Comparativa, Heatmap } from './Graficos';
import type { Estacion, Momento } from '@/dominio/tipos';
import { fechaOVacia, uuidOVacio } from '@/dominio/navegacion';
import { PropuestasMarcas } from '@/componentes/PropuestasMarcas';
import { propuestasDeLaColeccion } from '@/servicios/recategorizacion';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Estadísticas' };

export const dynamic = 'force-dynamic';

const PERIODOS: Periodo[] = ['30d', '90d', 'anio-en-curso', '365d', 'personalizado'];

const NOMBRE_ESTACION: Record<Estacion, string> = {
  PRIMAVERA: 'Primavera',
  VERANO: 'Verano',
  OTONO: 'Otoño',
  INVIERNO: 'Invierno',
};

export default async function PaginaEstadisticas({
  searchParams,
}: {
  searchParams: Promise<Record<string, string | undefined>>;
}) {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  const p = await searchParams;
  const periodo: Periodo = PERIODOS.includes(p.periodo as Periodo)
    ? (p.periodo as Periodo)
    : '30d';
  const hoy = hoyIso(await zonaDelUsuario());
  const rango = rangoDePeriodo(periodo, hoy, {
    desde: fechaOVacia(p.desde),
    hasta: fechaOVacia(p.hasta),
  });

  const momento = p.momento === 'DIA' || p.momento === 'NOCHE' ? (p.momento as Momento) : undefined;

  const contextoId = uuidOVacio(p.contexto);
  const [contextos, datos, propuestas] = await Promise.all([
    listarContextos(userId),
    calcularEstadisticas(userId, rango, { momento, contextoId }),
    propuestasDeLaColeccion(userId, hoy),
  ]);
  const filtroLegible = [
    momento ? (momento === 'DIA' ? 'de día' : 'de noche') : null,
    contextoId ? `para ${contextos.find((c) => c.id === contextoId)?.nombre ?? 'ese contexto'}` : null,
  ]
    .filter(Boolean)
    .join(' ');

  const { indicadores, comparativa } = datos;
  const ayuda = (clave: ClaveIndicador) =>
    explicarIndicador(clave, {
      usos: indicadores.usos,
      perfumesDistintos: indicadores.perfumesDistintos,
      totalColeccion: datos.totalColeccion,
      desglose: datos.desgloseAcierto,
    });

  return (
    <div className="space-y-6">
      <Cabecera titulo="Estadísticas" volver="/mas" />

      <SelectorPeriodo
        periodo={periodo}
        rango={rango}
        contextos={contextos.map((c) => ({
          id: c.id,
          nombre: c.nombre,
          atemporal: c.atemporal,
          momentos: c.momentos,
        }))}
      />

      <section className="grid grid-cols-3 gap-2">
        <Comparativa
          titulo="Tasa de acierto"
          comparacion={comparativa.tasaAcierto}
          formato="pct"
          destacada
          explicacion={ayuda('tasaAcierto')}
        />
        <Comparativa titulo="Usos" comparacion={comparativa.usos} explicacion={ayuda('usos')} />
        <Comparativa titulo="Perfumes distintos" comparacion={comparativa.perfumesDistintos} explicacion={ayuda('perfumesDistintos')} />
        <Comparativa titulo="Rotación" comparacion={comparativa.rotacion} formato="ratio" explicacion={ayuda('rotacion')} />
      </section>
      <p className="text-xs text-texto-tenue">
        Rotación: {indicadores.perfumesDistintos} perfumes distintos sobre {datos.totalColeccion} en
        colección. Comparado con los {rango.desde} a {rango.hasta} del periodo anterior equivalente.
      </p>

      {/* El KPI destacado, explicado: que mide, de donde sale y que lo baja. */}
      <details className="tarjeta text-sm">
        <summary className="cursor-pointer font-medium">
          Tasa de acierto: {indicadores.tasaAcierto} %. ¿Qué mide?
        </summary>
        <div className="mt-3 space-y-2">
          {explicarTasaAcierto(datos.desgloseAcierto).map((frase) => (
            <p key={frase} className="text-texto-tenue">
              {frase}
            </p>
          ))}
          {datos.masFallados.length > 0 ? (
            <>
              <h3 className="subtitulo pt-1">Los que más la bajan</h3>
              <ul className="grupo">
                {datos.masFallados.map((fila) => (
                  <li key={fila.id}>
                    <Link href={`/coleccion/${fila.id}`} className="fila-toque justify-between">
                      <span className="min-w-0 flex-1 truncate">
                        {fila.nombre}
                        <span className="text-sm text-texto-tenue"> · {fila.marca}</span>
                      </span>
                      <span className="text-xs text-texto-tenue">
                        {fila.fallos} {fila.fallos === 1 ? 'uso' : 'usos'} sin encajar
                      </span>
                    </Link>
                  </li>
                ))}
              </ul>
              <p className="text-xs text-texto-tenue">
                Si de verdad te los pones así, márcalos en su ficha para ese uso: subirá la tasa y
                la recomendación te los ofrecerá.
              </p>
            </>
          ) : null}
        </div>
      </details>

      {propuestas.length > 0 ? (
        <section className="space-y-2">
          <h2 className="subtitulo">Lo que haces y no tienes marcado</h2>
          <p className="text-sm text-texto-tenue">
            La tasa de acierto mide si cada uso encajaba con lo marcado. Estos desajustes la bajan
            y confunden a la recomendación.
          </p>
          <PropuestasMarcas propuestas={propuestas.slice(0, 3)} contextos={contextos} conPerfume />
        </section>
      ) : null}

      <section className="space-y-3">
        <h2 className="subtitulo">Más usados</h2>
        {datos.ranking.length === 0 ? (
          <p className="text-sm text-texto-tenue">Sin registros en el periodo.</p>
        ) : (
          <ul className="grupo">
            {datos.ranking.slice(0, 15).map((fila, i) => (
              <li key={fila.id}>
                <Link href={`/coleccion/${fila.id}`} className="fila-toque justify-between">
                  <span className="min-w-0 flex-1 truncate">
                    <span className="mr-2 text-texto-tenue">{i + 1}.</span>
                    {fila.nombre}
                    <span className="text-sm text-texto-tenue"> · {fila.marca}</span>
                  </span>
                  <span className="etiqueta text-xs">{fila.usos}</span>
                </Link>
              </li>
            ))}
          </ul>
        )}
      </section>

      <section className="space-y-3">
        <h2 className="subtitulo">
          Sin usar {filtroLegible ? `${filtroLegible} ` : ''}en el periodo ({datos.sinUsar.length})
        </h2>
        <ul className="grupo">
          {datos.sinUsar.slice(0, 20).map((fila) => (
            <li key={fila.id}>
              <Link href={`/coleccion/${fila.id}`} className="fila-toque justify-between">
                <span className="min-w-0 flex-1 truncate">{fila.nombre}</span>
                <span className="text-xs text-texto-tenue">
                  {fila.ultimoUso ? formatearFecha(fila.ultimoUso) : 'nunca'}
                </span>
              </Link>
            </li>
          ))}
        </ul>
      </section>

      <Barras titulo="Por familia olfativa" datos={datos.porFamilia} />
      <Barras titulo="Notas más frecuentes" datos={datos.porNota} />
      <Barras titulo="Por contexto" datos={datos.porContexto} />
      <Barras
        titulo="Por momento"
        datos={datos.porMomento.map((f) => ({
          nombre: f.momento === 'DIA' ? 'Día' : 'Noche',
          usos: f.usos,
        }))}
      />
      <Barras
        titulo="Por estación efectiva"
        datos={datos.porEstacion.map((f) => ({
          nombre: NOMBRE_ESTACION[f.estacion],
          usos: f.usos,
        }))}
      />

      <section className="space-y-3">
        <h2 className="subtitulo">Promedios de aplicación</h2>
        <dl className="grid grid-cols-3 gap-2 text-sm">
          <div className="rounded-lg bg-superficie px-3 py-2">
            <dt className="text-xs text-texto-tenue">Sprays</dt>
            <dd className="font-semibold">{datos.promedios.spraysMedios ?? '—'}</dd>
          </div>
          <div className="rounded-lg bg-superficie px-3 py-2">
            <dt className="text-xs text-texto-tenue">Duración</dt>
            <dd className="font-semibold">
              {datos.promedios.duracionMasFrecuente
                ? DURACION_LEGIBLE[datos.promedios.duracionMasFrecuente]
                : '—'}
            </dd>
          </div>
          <div className="rounded-lg bg-superficie px-3 py-2">
            <dt className="text-xs text-texto-tenue">Valoración</dt>
            <dd className="font-semibold">{datos.promedios.valoracionMedia ?? '—'}</dd>
          </div>
        </dl>
      </section>

      <section className="space-y-3">
        <h2 className="subtitulo">Días con registro</h2>
        <Heatmap semanas={rejillaHeatmap(rango, datos.heatmap)} hasta={rango.hasta} />
      </section>
    </div>
  );
}
