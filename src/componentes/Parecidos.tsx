/**
 * «Me recuerda a»: perfumes a los que se parece. Los nuevos los propone el
 * agente de IA en el alta, sin votos; los de fichas antiguas traen los votos
 * de Fragrantica, y entonces se enseña el porcentaje a favor.
 *
 * Sin estado ni efectos a proposito: lo usan tanto la ficha, que se pinta en
 * el servidor, como el formulario, que es de cliente.
 */
import { formatearFecha } from '@/componentes/BloquePromedios';
import { porcentajePositivo, type Parecido } from '@/dominio/parecidos-puro';

const cifra = (n: number) => n.toLocaleString('es-ES');

export function Parecidos({
  perfumes,
  guardadosEl,
}: {
  perfumes: Parecido[];
  /** Dia en que se guardaron (AAAA-MM-DD, en la zona del usuario). */
  guardadosEl?: string;
}) {
  const conVotos = perfumes.some((p) => porcentajePositivo(p) !== null);
  return (
    <div className="space-y-2">
      <ol className="divide-y divide-borde/70 rounded-xl bg-superficie px-4">
        {perfumes.map((p, i) => {
          const pct = porcentajePositivo(p);
          return (
            <li key={`${i}-${p.nombre}`} className="space-y-1.5 py-2">
              <div className="flex items-start justify-between gap-3">
                <p className="min-w-0">
                  <span className="nombre-perfume block">{p.nombre}</span>
                  {p.marca ? <span className="block text-sm text-texto-tenue">{p.marca}</span> : null}
                </p>
                {pct !== null ? (
                  <p className="shrink-0 text-right text-sm">
                    <span className="font-semibold">{pct}%</span>
                    <span className="block text-xs text-texto-tenue">a favor</span>
                  </p>
                ) : null}
              </div>
              {pct !== null ? (
                <>
                  <div className="h-1.5 overflow-hidden rounded-full bg-borde" aria-hidden="true">
                    <div className="h-full bg-acento" style={{ width: `${pct}%` }} />
                  </div>
                  <p className="text-xs text-texto-tenue">
                    {cifra(p.positivos ?? 0)} {p.positivos === 1 ? 'voto' : 'votos'} a favor ·{' '}
                    {cifra(p.negativos ?? 0)} en contra
                  </p>
                </>
              ) : null}
            </li>
          );
        })}
      </ol>
      {guardadosEl && conVotos ? (
        <p className="text-xs text-texto-tenue">Votos de Fragrantica a {formatearFecha(guardadosEl)}.</p>
      ) : null}
    </div>
  );
}
