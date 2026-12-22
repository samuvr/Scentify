/**
 * El alta con IA: acierto, coste y tiempo de cada llamada (de todos, sin decir
 * de quien) y lo que costaria a escala. Se puede mirar aunque la IA este apagada.
 */
import Link from 'next/link';
import { MarcarFicha, MarcarFoto } from '@/componentes/ia/MarcasIa';
import { proyectar, resumirLlamadas, type Acierto, type LlamadaIa } from '@/dominio/estadisticas-ia';
import { exigirAdmin } from '@/servicios/admin';
import { configIa, opcionesIa } from '@/servicios/ia/config';
import { gastadoHoy, listarLlamadas, topesDe, usadasHoy } from '@/servicios/ia/registro';
import { Comparador } from './Comparador';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Prueba de IA', robots: { index: false } };

export const dynamic = 'force-dynamic';

/** Las que se enseñan para marcar; el resto, en el CSV. */
const RECIENTES = 40;

const dolares = (v: number | null, decimales = 4) =>
  v === null
    ? '—'
    : `${v.toLocaleString('es-ES', { minimumFractionDigits: 2, maximumFractionDigits: decimales })} $`;
const segundos = (ms: number | null) =>
  ms === null ? '—' : `${(ms / 1000).toLocaleString('es-ES', { maximumFractionDigits: 1 })} s`;
const acierto = ({ si, de }: Acierto) =>
  de === 0 ? 'sin marcar' : `${Math.round((100 * si) / de)} % (${si} de ${de})`;

export default async function PaginaPruebaIa() {
  const userId = await exigirAdmin();
  const c = configIa();
  const [opciones, llamadas, fotosHoy, fichasHoy, topes, gastado] = await Promise.all([
    opcionesIa(userId),
    listarLlamadas(),
    usadasHoy(userId, 'FOTO'),
    usadasHoy(userId, 'FICHA'),
    topesDe(userId),
    gastadoHoy(),
  ]);
  const resumen = resumirLlamadas(llamadas);
  const falta = [
    c.encendida ? null : 'SCENTIFY_IA=1',
    c.claveClaude ? null : 'ANTHROPIC_API_KEY',
    c.claveSerper ? null : 'SERPER_API_KEY',
  ].filter((x) => x !== null);

  return (
    <div className="space-y-5">
      <header className="space-y-1">
        <Link href="/admin" className="text-sm underline">
          Administración
        </Link>
        <h1 className="titulo">Prueba de IA</h1>
        <p className="text-sm text-texto-tenue">
          {!c.encendida
            ? 'Apagada'
            : c.paraTodos
              ? 'Abierta a todas las cuentas'
              : 'Abierta solo a quien administra'}
          . Hoy, entre todos:{' '}
          {dolares(gastado, 2)} de {dolares(c.topeGasto, 2)}. Tú: {fotosHoy} de {topes.FOTO} fotos y{' '}
          {fichasHoy} de {topes.FICHA} fichas; los demás, {c.topes.FOTO} y {c.topes.FICHA} al día.
        </p>
      </header>

      {falta.length > 0 ? (
        <p className="aviso-atencion">
          {opciones ? 'Solo funciona la foto' : 'La IA está apagada'}. Falta configurar en el
          servidor: {falta.join(', ')}.
        </p>
      ) : null}

      {resumen.map((r) => (
        <section key={`${r.tipo}${r.modelo}`} className="tarjeta space-y-2 text-sm">
          <h2 className="text-base font-semibold">
            {r.tipo === 'FOTO' ? 'Fotos' : 'Fichas'}{' '}
            <span className="font-normal text-texto-tenue">· {r.modelo}</span>
          </h2>
          <dl className="grid grid-cols-2 gap-x-3 gap-y-1">
            <Dato t="Llamadas" v={`${r.llamadas}${r.errores ? ` (${r.errores} con error)` : ''}`} />
            <Dato t="Coste medio" v={dolares(r.costeMedio, 5)} />
            <Dato t="Coste total" v={dolares(r.costeTotal)} />
            <Dato t="Tiempo medio" v={segundos(r.msMedio)} />
            {r.tipo === 'FOTO' ? (
              <>
                <Dato t="Acierta la marca" v={acierto(r.marca)} />
                <Dato t="Acierta el nombre" v={acierto(r.nombre)} />
                <Dato t="Acierta la concentración" v={acierto(r.concentracion)} />
                <Dato t="Estaba en los candidatos" v={acierto(r.enCandidatos)} />
              </>
            ) : (
              <>
                <Dato t="Buenas" v={String(r.valoraciones.BUENA)} />
                <Dato t="Con fallos" v={String(r.valoraciones.CON_FALLOS)} />
                <Dato t="Malas" v={String(r.valoraciones.MALA)} />
              </>
            )}
          </dl>
        </section>
      ))}

      {resumen.length > 0 ? (
        <section className="tarjeta space-y-2 text-sm">
          <h2 className="text-base font-semibold">Lo que costaría</h2>
          <div className="tabla-scroll">
            <table className="w-full text-left">
              <thead className="text-texto-tenue">
                <tr>
                  <th className="py-1 pr-3 font-normal">Altas</th>
                  <th className="py-1 pr-3 font-normal">Solo foto</th>
                  <th className="py-1 pr-3 font-normal">Solo ficha</th>
                  <th className="py-1 font-normal">Foto y ficha</th>
                </tr>
              </thead>
              <tbody>
                {proyectar(llamadas).map((p) => (
                  <tr key={p.altas} className="border-t border-borde">
                    <td className="py-2 pr-3">{p.altas.toLocaleString('es-ES', { useGrouping: true })}</td>
                    <td className="py-2 pr-3">{dolares(p.soloFoto, 2)}</td>
                    <td className="py-2 pr-3">{dolares(p.soloFicha, 2)}</td>
                    <td className="py-2">{dolares(p.conFoto, 2)}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
          <p className="text-xs text-texto-tenue">
            Con el coste medio de arriba, que reparte también lo gastado en fallos. Un perfume que ya está en el catálogo no
            gasta ficha. Es una estimación: Serper se cuenta a 1 $ por 1.000 búsquedas aunque las
            2.500 primeras sean gratis.
          </p>
        </section>
      ) : null}

      {opciones?.ficha ? <Comparador /> : null}

      <section className="space-y-3">
        <div className="flex items-center justify-between gap-3">
          <h2 className="subtitulo">Últimas llamadas</h2>
          {llamadas.length > 0 ? (
            <a href="/api/ia/csv" className="shrink-0 text-sm underline">
              Exportar a CSV
            </a>
          ) : null}
        </div>
        {llamadas.length === 0 ? (
          <p className="text-sm text-texto-tenue">
            Aún no hay ninguna. Empieza en{' '}
            <Link href="/coleccion/nuevo" className="underline">
              Añadir perfume
            </Link>
            .
          </p>
        ) : null}
        <ul className="space-y-3">
          {llamadas.slice(0, RECIENTES).map((l) => (
            <Llamada key={l.id} l={l} />
          ))}
        </ul>
      </section>
    </div>
  );
}

function Dato({ t, v }: { t: string; v: string }) {
  return (
    <>
      <dt className="text-texto-tenue">{t}</dt>
      <dd className="text-right tabular-nums">{v}</dd>
    </>
  );
}

const ORIGEN = { FOTO: 'desde foto', FORMULARIO: 'desde el formulario', COMPARACION: 'comparación' };

function Llamada({ l }: { l: LlamadaIa }) {
  const marcada =
    l.tipo === 'FOTO'
      ? [l.aciertoMarca, l.aciertoNombre, l.aciertoConcentracion, l.enCandidatos].every((m) => m !== null)
      : l.valoracion !== null;
  return (
    <li className="tarjeta space-y-2 text-sm">
      <div>
        <p className="font-medium">
          {l.tipo === 'FOTO' ? 'Foto' : 'Ficha'}:{' '}
          {[l.nombre, l.marca, l.concentracion].filter(Boolean).join(' · ') || 'sin leer'}
        </p>
        <p className="text-xs text-texto-tenue">
          {l.creadoEn.toLocaleString('es-ES', {
            timeZone: 'Europe/Madrid',
            dateStyle: 'short',
            timeStyle: 'short',
          })}
          {l.tipo === 'FICHA'
            ? ` · ${ORIGEN[l.origen]} · ${l.busquedas} búsquedas · ${l.paginas} páginas`
            : ''}{' '}
          · {segundos(l.ms)} · {dolares(l.coste, 5)}
        </p>
        {l.tipo === 'FOTO' && l.estado === 'OK' ? (
          <p className="text-xs text-texto-tenue">
            Candidatos: {l.candidatos.join('; ') || 'ninguno'}
          </p>
        ) : null}
      </div>
      {l.estado === 'ERROR' ? <p className="aviso-error">{l.error}</p> : null}
      {l.estado === 'EN_CURSO' ? <p className="text-texto-tenue">Sin terminar.</p> : null}
      {l.estado === 'OK' ? (
        <details>
          <summary className="cursor-pointer py-1 underline">
            {marcada ? 'Cambiar lo marcado' : 'Marcar si ha acertado'}
          </summary>
          <div className="pt-2">
            {l.tipo === 'FOTO' ? (
              <MarcarFoto
                id={l.id}
                iniciales={{
                  aciertoMarca: l.aciertoMarca,
                  aciertoNombre: l.aciertoNombre,
                  aciertoConcentracion: l.aciertoConcentracion,
                  enCandidatos: l.enCandidatos,
                }}
              />
            ) : (
              <MarcarFicha id={l.id} iniciales={{ valoracion: l.valoracion, nota: l.nota }} />
            )}
          </div>
        </details>
      ) : null}
    </li>
  );
}
