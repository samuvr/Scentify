'use client';

/** Genera la ficha de un perfume del catalogo, sin guardarla, y la enseña junto a la que hay. */
import { useState, type FormEvent } from 'react';
import { MarcarFicha } from '@/componentes/ia/MarcasIa';
import { pedirIa } from '@/componentes/ia/pedir';
import { compararListas } from '@/dominio/estadisticas-ia';
import type { CampoDeIa } from '@/dominio/esquemas';
import type { Comparacion } from '@/servicios/ia/ficha';
import { accionUsarIa } from './acciones';

interface Resultado {
  id: string;
  nombre: string;
  marca: string;
  concentracion: string | null;
}

const NIVELES = [
  { clave: 'SALIDA', titulo: 'Salida' },
  { clave: 'CORAZON', titulo: 'Corazón' },
  { clave: 'FONDO', titulo: 'Fondo' },
] as const;

export function Comparador() {
  const [texto, setTexto] = useState('');
  const [resultados, setResultados] = useState<Resultado[] | null>(null);
  const [generando, setGenerando] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [comparacion, setComparacion] = useState<Comparacion | null>(null);

  async function buscar(e: FormEvent) {
    e.preventDefault();
    setError(null);
    try {
      const r = await fetch(`/api/catalogo?q=${encodeURIComponent(texto)}`);
      if (!r.ok) throw new Error();
      setResultados((await r.json()).resultados);
    } catch {
      setError('No se ha podido buscar en el catálogo.');
    }
  }

  async function comparar(fichaId: string) {
    setError(null);
    setComparacion(null);
    setGenerando(fichaId);
    try {
      setComparacion(await pedirIa<Comparacion>('comparar', { fichaId }));
    } catch (e) {
      setError((e as Error).message);
    } finally {
      setGenerando(null);
    }
  }

  return (
    <section className="tarjeta space-y-3">
      <h2 className="font-semibold">Comparar con el catálogo</h2>
      <p className="text-sm text-texto-tenue">
        Genera la ficha de un perfume que ya está y la enseña junto a la que hay. No cambia el
        catálogo salvo que luego lo elijas, y cuenta para el tope y el coste.
      </p>
      <form onSubmit={buscar} className="flex gap-2">
        <input
          type="search"
          value={texto}
          onChange={(e) => setTexto(e.target.value)}
          aria-label="Perfume del catálogo"
          placeholder="Nombre o marca…"
        />
        <button type="submit" disabled={texto.trim().length < 3} className="boton-secundario shrink-0 px-4">
          Buscar
        </button>
      </form>
      {resultados?.length === 0 ? <p className="text-sm">No hay ninguno así.</p> : null}
      {resultados && resultados.length > 0 ? (
        <ul className="space-y-2">
          {resultados.map((r) => (
            <li key={r.id} className="flex items-center justify-between gap-3">
              <span className="min-w-0">
                <span className="block truncate">{r.nombre}</span>
                <span className="block truncate text-sm text-texto-tenue">
                  {[r.marca, r.concentracion].filter(Boolean).join(' · ')}
                </span>
              </span>
              <button
                type="button"
                disabled={generando !== null}
                onClick={() => void comparar(r.id)}
                className="boton-secundario shrink-0 px-3 text-sm"
              >
                {generando === r.id ? 'Buscando…' : 'Generar'}
              </button>
            </li>
          ))}
        </ul>
      ) : null}
      {generando ? (
        <p className="text-sm text-texto-tenue" role="status">
          Buscando en internet. Puede tardar uno o dos minutos.
        </p>
      ) : null}
      {error ? (
        <p className="aviso-error" role="alert">
          {error}
        </p>
      ) : null}
      {comparacion ? (
        <>
          <Tabla c={comparacion} />
          <UsarIa
            key={comparacion.llamadaId}
            c={comparacion}
            guardado={(existente) => setComparacion({ ...comparacion, existente })}
          />
        </>
      ) : null}
    </section>
  );
}

function Tabla({ c }: { c: Comparacion }) {
  const { existente: a, generada: b } = c;
  const filas = [
    { titulo: 'Nombre', a: a.nombre, b: b.nombre },
    { titulo: 'Marca', a: a.marca, b: b.marca },
    { titulo: 'Concentración', a: a.concentracion, b: b.concentracion },
    { titulo: 'Año', a: a.anio, b: b.anio },
  ];
  const listas = [
    ...NIVELES.map(({ clave, titulo }) => ({
      titulo,
      a: a.notas.filter((n) => n.nivel === clave).map((n) => n.nombre),
      b: b.notas.filter((n) => n.nivel === clave).map((n) => n.nombre),
    })),
    { titulo: 'Familias', a: a.familias, b: b.familias },
  ];
  const todas = compararListas(
    a.notas.map((n) => n.nombre),
    b.notas.map((n) => n.nombre),
  );
  return (
    <div className="space-y-4 border-t border-borde pt-3">
      <p className="text-sm">
        Notas en común, en cualquier nivel: <strong>{new Set(todas.comunes).size}</strong>. Lo que
        solo está en una de las dos va en negrita.
      </p>
      <div className="tabla-scroll">
        <table className="w-full text-left text-sm">
          <thead>
            <tr>
              <th className="py-1 pr-3" />
              <th className="py-1 pr-3 font-medium">Catálogo</th>
              <th className="py-1 font-medium">IA</th>
            </tr>
          </thead>
          <tbody>
            {filas.map((f) => (
              <tr key={f.titulo} className="border-t border-borde align-top">
                <th className="py-2 pr-3 font-normal text-texto-tenue">{f.titulo}</th>
                <td className={`py-2 pr-3 ${f.a !== f.b ? 'font-semibold' : ''}`}>{f.a ?? '—'}</td>
                <td className={`py-2 ${f.a !== f.b ? 'font-semibold' : ''}`}>{f.b ?? '—'}</td>
              </tr>
            ))}
            {listas.map((l) => {
              const { soloExistente, soloGenerada } = compararListas(l.a, l.b);
              return (
                <tr key={l.titulo} className="border-t border-borde align-top">
                  <th className="py-2 pr-3 font-normal text-texto-tenue">{l.titulo}</th>
                  <Celda lista={l.a} distintas={soloExistente} />
                  <Celda lista={l.b} distintas={soloGenerada} />
                </tr>
              );
            })}
          </tbody>
        </table>
      </div>
      {a.resumen ? (
        <p className="text-sm">
          <span className="text-texto-tenue">Resumen del catálogo: </span>
          {a.resumen}
        </p>
      ) : null}
      {b.resumen ? (
        <p className="text-sm">
          <span className="text-texto-tenue">Resumen de la IA: </span>
          {b.resumen}
        </p>
      ) : null}
      {b.fuentes.length > 0 ? (
        <p className="break-words text-xs text-texto-tenue">
          Fuentes de la IA:{' '}
          {b.fuentes.map((url, i) => (
            <span key={url}>
              {i > 0 ? ' · ' : ''}
              <a href={url} target="_blank" rel="noopener noreferrer" className="underline">
                {new URL(url).hostname.replace(/^www\./, '')}
              </a>
            </span>
          ))}
        </p>
      ) : null}
      <MarcarFicha key={c.llamadaId} id={c.llamadaId} />
    </div>
  );
}

const CAMPOS: { clave: CampoDeIa; texto: string }[] = [
  { clave: 'notas', texto: 'Notas' },
  { clave: 'anio', texto: 'Año' },
  { clave: 'familias', texto: 'Familias' },
  { clave: 'resumen', texto: 'Resumen y fuentes' },
];

/** Los campos que la IA trae y que no son ya iguales a los del catalogo. */
function camposDistintos({ existente: a, generada: b }: Comparacion): CampoDeIa[] {
  const notas = (f: Comparacion['generada']) => f.notas.map((n) => `${n.nivel}|${n.nombre}`).join();
  return CAMPOS.map((c) => c.clave).filter((clave) => {
    if (clave === 'notas') return b.notas.length > 0 && notas(a) !== notas(b);
    if (clave === 'anio') return b.anio !== null && a.anio !== b.anio;
    if (clave === 'familias') return b.familias.length > 0 && a.familias.join() !== b.familias.join();
    return Boolean(b.resumen) && a.resumen !== b.resumen;
  });
}

/** Pasar al catalogo lo que la IA haya sacado mejor. Nada viene elegido. */
function UsarIa({
  c,
  guardado,
}: {
  c: Comparacion;
  guardado: (existente: Comparacion['existente']) => void;
}) {
  const [abierto, setAbierto] = useState(false);
  const [elegidos, setElegidos] = useState<CampoDeIa[]>([]);
  const [guardando, setGuardando] = useState(false);
  const [hecho, setHecho] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const distintos = camposDistintos(c);

  async function guardar() {
    setGuardando(true);
    setError(null);
    const r = await accionUsarIa({ fichaId: c.fichaId, llamadaId: c.llamadaId, campos: elegidos }).catch(
      () => ({ ok: false as const, error: 'No se ha podido guardar. Inténtalo otra vez.' }),
    );
    setGuardando(false);
    if (!r.ok) return setError(r.error);
    const { existente: a, generada: b } = c;
    const usa = (campo: CampoDeIa) => elegidos.includes(campo);
    guardado({
      ...a,
      notas: usa('notas') ? b.notas : a.notas,
      anio: usa('anio') ? b.anio : a.anio,
      familias: usa('familias') ? b.familias : a.familias,
      resumen: usa('resumen') ? b.resumen : a.resumen,
      fuentes: usa('resumen') && b.fuentes.length > 0 ? b.fuentes : a.fuentes,
    });
    setHecho(true);
    setAbierto(false);
    setElegidos([]);
  }

  return (
    <div className="space-y-3 border-t border-borde pt-3">
      {hecho ? (
        <p className="aviso-hecho" role="status">
          Guardado en el catálogo.
        </p>
      ) : null}
      {distintos.length === 0 ? null : !abierto ? (
        <button
          type="button"
          onClick={() => {
            setAbierto(true);
            setHecho(false);
          }}
          className="boton-secundario w-full"
        >
          Usar lo de la IA
        </button>
      ) : (
        <>
          <p className="text-sm">
            ¿Qué cambio en la ficha de {c.existente.nombre}? Sustituye a lo que hay y lo ve todo el
            que tenga el perfume.
          </p>
          <div className="flex flex-wrap gap-2">
            {CAMPOS.filter((x) => distintos.includes(x.clave)).map(({ clave, texto }) => (
              <button
                key={clave}
                type="button"
                aria-pressed={elegidos.includes(clave)}
                onClick={() =>
                  setElegidos((e) => (e.includes(clave) ? e.filter((x) => x !== clave) : [...e, clave]))
                }
                className="chip"
              >
                {texto}
              </button>
            ))}
          </div>
          <button
            type="button"
            disabled={elegidos.length === 0 || guardando}
            onClick={() => void guardar()}
            className="boton-primario w-full"
          >
            {guardando ? 'Guardando…' : 'Guardar en el catálogo'}
          </button>
          <button type="button" onClick={() => setAbierto(false)} className="boton-fantasma w-full text-sm">
            Cancelar
          </button>
        </>
      )}
      {error ? (
        <p className="aviso-error" role="alert">
          {error}
        </p>
      ) : null}
    </div>
  );
}

function Celda({ lista, distintas }: { lista: string[]; distintas: string[] }) {
  return (
    <td className="py-2 pr-3">
      {lista.length === 0
        ? '—'
        : lista.map((n, i) => (
            <span key={n}>
              {i > 0 ? ', ' : ''}
              <span className={distintas.includes(n) ? 'font-semibold' : ''}>{n}</span>
            </span>
          ))}
    </td>
  );
}
