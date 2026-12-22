/**
 * Lo que la app dice sola del perfume elegido: si se parece a algo que ya
 * tengo y si aporta algo a la coleccion. Los contextos se suponen por mis
 * perfumes mas parecidos; tocandolos se corrigen y se vuelve a valorar.
 */
import Link from 'next/link';
import type { ValoracionFicha } from '@/servicios/valorar-ficha';
import { CLASE_VEREDICTO } from '@/componentes/ResultadoEvaluacion';
import { explicarParecido } from '@/dominio/resumen-evaluacion';

export function ValoracionDeFicha({
  valoracion: v,
  contextos,
  contextoIds,
  ocupada,
  alCambiar,
}: {
  valoracion: ValoracionFicha;
  contextos: { id: string; nombre: string }[];
  /** Los dichos. Vacio: los que ha supuesto el servidor. */
  contextoIds: string[];
  ocupada: boolean;
  alCambiar: (ids: string[]) => void;
}) {
  const { parecidos, veredicto } = v.evaluacion;
  const elegidos = contextoIds.length > 0 ? contextoIds : v.supuesto.contextoIds;

  return (
    <div className="space-y-4">
      <section
        aria-live="polite"
        className={`space-y-2 border-l-4 p-4 ${CLASE_VEREDICTO[veredicto]} ${ocupada ? 'opacity-60' : ''}`}
      >
        <h2 className="font-display text-xl font-semibold">{v.titulo}</h2>
        <p className="text-sm">{v.resumen}</p>
        {parecidos.length > 0 ? (
          <ul className="space-y-1 text-sm">
            {parecidos.map((p) => (
              <li key={p.perfumeId}>
                Se parece a{' '}
                <Link href={`/coleccion/${p.perfumeId}`} className="underline underline-offset-2">
                  {p.nombre}
                </Link>
                , que ya tienes{explicarParecido(p.comunes)}.
              </li>
            ))}
          </ul>
        ) : (
          <p className="text-sm">No se parece a nada de lo que tienes.</p>
        )}
        {v.supuesto.texto ? <p className="text-xs text-texto-tenue">{v.supuesto.texto}</p> : null}
      </section>

      {contextos.length > 0 ? (
        <div role="group" aria-labelledby="d-para-que" className="space-y-2">
          <p id="d-para-que" className="text-sm text-texto-tenue">
            ¿Para qué lo querrías? Cámbialo si no he acertado.
          </p>
          <div className="flex flex-wrap gap-2">
            {contextos.map((c) => {
              const activo = elegidos.includes(c.id);
              return (
                <button
                  key={c.id}
                  type="button"
                  aria-pressed={activo}
                  onClick={() => {
                    const ids = activo ? elegidos.filter((x) => x !== c.id) : [...elegidos, c.id];
                    // El ultimo no se quita: sin ninguno se volverian a suponer.
                    if (ids.length > 0) alCambiar(ids);
                  }}
                  className="chip"
                >
                  {c.nombre}
                </button>
              );
            })}
          </div>
        </div>
      ) : null}
    </div>
  );
}
