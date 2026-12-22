import type { Semana } from '@/dominio/semanas';

const corta = (iso: string) => `${Number(iso.slice(8, 10))}/${Number(iso.slice(5, 7))}`;

/**
 * Una cuenta por semana, en columnas. La semana en curso va en acento y las
 * demas en neutro: aun no ha terminado y no se compara igual. El valor de cada
 * una sale al pasar por encima o enfocarla, y todos en la tabla de debajo.
 */
export function ColumnasPorSemana({
  titulo,
  unidad,
  semanas,
}: {
  titulo: string;
  /** Singular y plural: «cuenta nueva», «cuentas nuevas». */
  unidad: [string, string];
  semanas: Semana[];
}) {
  const maximo = Math.max(1, ...semanas.map((s) => s.total));
  const texto = (s: Semana) =>
    `Semana del ${corta(s.desde)}: ${s.total} ${s.total === 1 ? unidad[0] : unidad[1]}`;
  const ultima = semanas.length - 1;

  return (
    <section className="tarjeta space-y-3">
      <div className="flex items-baseline justify-between gap-3">
        <h2 className="font-semibold">{titulo}</h2>
        <p className="text-xs text-texto-tenue">máx. {maximo}</p>
      </div>
      <ul className="flex h-28 items-end gap-0.5 border-b border-borde">
        {semanas.map((s, i) => (
          <li
            key={s.desde}
            tabIndex={0}
            aria-label={texto(s)}
            className="group relative flex h-full flex-1 items-end justify-center focus:outline-none"
          >
            <span
              className={`w-full max-w-[1.5rem] group-hover:bg-acento-tenue group-focus:bg-acento-tenue ${
                i === ultima ? 'bg-acento' : 'bg-texto-tenue/60'
              }`}
              style={{ height: `${(100 * s.total) / maximo}%` }}
            />
            <span
              aria-hidden="true"
              className={`pointer-events-none absolute bottom-full z-10 mb-1 hidden whitespace-nowrap border border-borde bg-superficie-alta px-2 py-1 text-xs group-hover:block group-focus:block ${
                i > ultima / 2 ? 'right-0' : 'left-0'
              }`}
            >
              {texto(s)}
            </span>
          </li>
        ))}
      </ul>
      <div className="flex justify-between text-xs text-texto-tenue">
        <span>{corta(semanas[0]!.desde)}</span>
        <span>Esta semana: {semanas[ultima]!.total}</span>
      </div>
      <details className="text-sm">
        <summary className="cursor-pointer text-texto-tenue">Ver en tabla</summary>
        <table className="mt-2 w-full tabular-nums">
          <thead className="text-left text-xs text-texto-tenue">
            <tr>
              <th className="font-normal">Semana del</th>
              <th className="text-right font-normal">Total</th>
            </tr>
          </thead>
          <tbody>
            {[...semanas].reverse().map((s) => (
              <tr key={s.desde}>
                <td>{corta(s.desde)}</td>
                <td className="text-right">{s.total}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </details>
    </section>
  );
}
