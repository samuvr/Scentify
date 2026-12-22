'use client';

/**
 * «Varios a la vez»: dar de alta una tanda de perfumes con un solo prompt.
 *
 * Tres pasos en la misma pantalla:
 *   1. La lista, un perfume por linea, como se tenga apuntada.
 *   2. El prompt para el agente de IA y el cuadro donde pegar su respuesta.
 *   3. La revision: una tarjeta por perfume, con lo que ha encontrado el
 *      agente, donde se elige si va a la coleccion (frasco o decant), a la
 *      wishlist o a ninguna parte, y se retoca la categorizacion.
 * Se guarda todo de una vez y se dice, perfume a perfume, como ha ido.
 */
import Link from 'next/link';
import { useEffect, useMemo, useState, useTransition } from 'react';
import { accionGuardarLote, accionYaTengo } from '@/app/acciones';
import type { ResultadoDelLote } from '@/servicios/lote';
import {
  leerRespuestaVarias,
  lineasDeLista,
  MAXIMO_LOTE,
  promptVariasFichas,
  type FichaDePrompt,
  type LecturaDelLote,
} from '@/dominio/ficha-por-prompt';
import { CLAVE_RESPUESTA_VARIOS } from '@/dominio/navegacion';
import { esDecant, type Estacion, type EstadoPerfume, type Momento } from '@/dominio/tipos';

type Destino = 'FRASCO' | 'DECANT' | 'WISHLIST' | 'NO';

interface Tarjeta {
  lectura: LecturaDelLote;
  destino: Destino;
  estaciones: Estacion[];
  momentos: Momento[];
  contextoIds: string[];
  /** Lo que ya tengo de este perfume, si lo tengo. */
  yaTengo?: { id: string; estado: EstadoPerfume } | null;
}

const DESTINOS: { valor: Destino; texto: string }[] = [
  { valor: 'FRASCO', texto: 'Frasco' },
  { valor: 'DECANT', texto: 'Decant' },
  { valor: 'WISHLIST', texto: 'Wishlist' },
  { valor: 'NO', texto: 'No añadir' },
];

const ESTACIONES: { clave: Estacion; nombre: string }[] = [
  { clave: 'PRIMAVERA', nombre: 'Primavera' },
  { clave: 'VERANO', nombre: 'Verano' },
  { clave: 'OTONO', nombre: 'Otoño' },
  { clave: 'INVIERNO', nombre: 'Invierno' },
];

const alternar = <T,>(lista: T[], valor: T): T[] =>
  lista.includes(valor) ? lista.filter((v) => v !== valor) : [...lista, valor];

const aColeccion = (d: Destino) => d === 'FRASCO' || d === 'DECANT';

/** Lo que le falta a una tarjeta para poder ir a la coleccion. */
function faltas(t: Tarjeta): string[] {
  if (!aColeccion(t.destino)) return [];
  return [
    t.estaciones.length === 0 ? 'una estación' : null,
    t.momentos.length === 0 ? 'día o noche' : null,
    t.contextoIds.length === 0 ? 'un contexto' : null,
  ].filter((f): f is string => f !== null);
}

function tarjetaDe(lectura: LecturaDelLote): Tarjeta {
  return lectura.ok
    ? {
        lectura,
        destino: 'FRASCO',
        estaciones: lectura.ficha.estaciones,
        momentos: lectura.ficha.momentos,
        contextoIds: lectura.ficha.contextoIds,
      }
    : { lectura, destino: 'NO', estaciones: [], momentos: [], contextoIds: [] };
}

/** Lo que se manda al servidor por cada tarjeta que se guarda. */
function envioDe(t: Tarjeta, ficha: FichaDePrompt) {
  const nombre = ficha.nombre ?? '';
  const marca = ficha.marca ?? '';
  if (t.destino === 'WISHLIST') {
    return {
      destino: 'WISHLIST' as const,
      deseo: {
        nombre,
        marca,
        notas: ficha.resumen?.slice(0, 2000) ?? null,
        notasFondo: ficha.notas
          .filter((n) => n.nivel === 'FONDO')
          .map((n) => n.nombre.slice(0, 80))
          .slice(0, 30),
        // La ficha entera, para el catalogo: de ella sale la valoracion.
        ficha: {
          nombre,
          marca,
          concentracion: ficha.concentracion,
          anioLanzamiento: ficha.anio,
          notas: ficha.notas.map((n, orden) => ({ ...n, nombre: n.nombre.slice(0, 80), orden })),
          familiaIds: ficha.familiaIds,
          parecidos: ficha.parecidos,
          estaciones: t.estaciones,
          momentos: t.momentos,
        },
        contextoIds: t.contextoIds,
      },
    };
  }
  return {
    destino: 'COLECCION' as const,
    perfume: {
      nombre,
      marca,
      concentracion: ficha.concentracion,
      anioLanzamiento: ficha.anio,
      estado: t.destino === 'DECANT' ? 'DECANT' : 'LO_TENGO',
      notas: ficha.notas.map((n, orden) => ({ ...n, nombre: n.nombre.slice(0, 80), orden })),
      familiaIds: ficha.familiaIds,
      parecidos: ficha.parecidos,
      contextoIds: t.contextoIds,
      estaciones: t.estaciones,
      momentos: t.momentos,
    },
  };
}

export function AltaVarios({
  familias,
  contextos,
  compartido = false,
}: {
  familias: { id: string; slug: string; nombre: string }[];
  contextos: { id: string; nombre: string }[];
  /** Llega de «Compartir → Scentify»: la respuesta espera en sessionStorage. */
  compartido?: boolean;
}) {
  const [paso, setPaso] = useState<'lista' | 'prompt' | 'revision' | 'hecho'>('lista');
  const [lista, setLista] = useState('');
  const [prompt, setPrompt] = useState('');
  const [copiado, setCopiado] = useState<'no' | 'si' | 'error'>('no');
  const [respuesta, setRespuesta] = useState('');
  const [error, setError] = useState<string | null>(null);
  const [tarjetas, setTarjetas] = useState<Tarjeta[]>([]);
  const [resultados, setResultados] = useState<ResultadoDelLote[] | null>(null);
  const [guardando, empezar] = useTransition();
  const [puedeCompartir, setPuedeCompartir] = useState(false);

  const lineas = useMemo(() => lineasDeLista(lista), [lista]);
  const nombreFamilia = useMemo(() => new Map(familias.map((f) => [f.id, f.nombre])), [familias]);

  function leer(texto: string): boolean {
    const lectura = leerRespuestaVarias(texto, familias, contextos);
    if (!lectura.ok) {
      setError(lectura.mensaje);
      return false;
    }
    setError(null);
    const nuevas = lectura.perfumes.map(tarjetaDe);
    setTarjetas(nuevas);
    setPaso('revision');
    window.scrollTo({ top: 0 });
    void marcarLosQueYaTengo(nuevas);
    return true;
  }

  /**
   * Los que ya estan en la coleccion se marcan y pasan a «No añadir»: un
   * segundo frasco del mismo perfume casi nunca es lo que se quiere.
   */
  async function marcarLosQueYaTengo(nuevas: Tarjeta[]) {
    const consultables = nuevas.flatMap((t, i) =>
      t.lectura.ok && t.lectura.ficha.nombre && t.lectura.ficha.marca
        ? [
            {
              i,
              nombre: t.lectura.ficha.nombre,
              marca: t.lectura.ficha.marca,
              concentracion: t.lectura.ficha.concentracion,
            },
          ]
        : [],
    );
    if (consultables.length === 0) return;
    try {
      const tengo = await accionYaTengo(
        consultables.map(({ nombre, marca, concentracion }) => ({ nombre, marca, concentracion })),
      );
      const porIndice = new Map(consultables.map((c, k) => [c.i, tengo[k] ?? null]));
      setTarjetas((ts) =>
        ts.map((t, i) => {
          const ya = porIndice.get(i);
          return ya ? { ...t, yaTengo: ya, destino: 'NO' } : t;
        }),
      );
    } catch {
      // Sin el aviso se guarda igual: el servidor no duplica sin preguntar.
    }
  }

  useEffect(() => {
    setPuedeCompartir(typeof navigator.share === 'function');
    if (!compartido) return;
    let guardada: string | null = null;
    try {
      guardada = sessionStorage.getItem(CLAVE_RESPUESTA_VARIOS);
      sessionStorage.removeItem(CLAVE_RESPUESTA_VARIOS);
    } catch {
      // Sin sessionStorage se pega a mano.
    }
    if (guardada) {
      setRespuesta(guardada);
      if (!leer(guardada)) setPaso('prompt');
    }
    // Solo al abrir: lo compartido se lee una vez.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  function prepararPrompt() {
    setPrompt(
      promptVariasFichas(
        lineas,
        familias,
        contextos.map((c) => c.nombre),
      ),
    );
    setCopiado('no');
    setPaso('prompt');
  }

  async function copiar() {
    try {
      await navigator.clipboard.writeText(prompt);
      setCopiado('si');
    } catch {
      setCopiado('error');
    }
  }

  async function compartir() {
    try {
      await navigator.share({ text: prompt });
    } catch {
      // Cancelado: no pasa nada.
    }
  }

  const cambiar = (i: number, cambios: Partial<Tarjeta>) =>
    setTarjetas((ts) => ts.map((t, j) => (j === i ? { ...t, ...cambios } : t)));

  const elegidas = tarjetas.filter((t) => t.lectura.ok && t.destino !== 'NO');
  const incompletas = elegidas.filter((t) => faltas(t).length > 0).length;

  function guardar() {
    const envio = tarjetas.map((t) =>
      t.lectura.ok && t.destino !== 'NO' ? envioDe(t, t.lectura.ficha) : null,
    );
    empezar(async () => {
      const guardados = await accionGuardarLote(envio.filter((e) => e !== null));
      // Se recoloca cada resultado en su tarjeta; las no enviadas, sin nada.
      let k = 0;
      setResultados(
        envio.map((e) => (e === null ? null : (guardados[k++] ?? null))) as ResultadoDelLote[],
      );
      setPaso('hecho');
      window.scrollTo({ top: 0 });
    });
  }

  /* ------------------------------------------------------------- pasos */

  if (paso === 'lista') {
    return (
      <div className="space-y-4">
        <div className="tarjeta space-y-3">
          <label htmlFor="lista-varios" className="font-medium">
            Tus perfumes, uno por línea
          </label>
          <p className="text-sm text-texto-tenue">
            Nombre y marca, como los tengas apuntados. La concentración, si la sabes. Caben{' '}
            {MAXIMO_LOTE} por tanda.
          </p>
          <textarea
            id="lista-varios"
            rows={8}
            value={lista}
            onChange={(e) => setLista(e.target.value)}
            placeholder={'Sauvage, Dior EDT\nAventus, Creed\nLayton, Parfums de Marly'}
          />
          {lineas.length > MAXIMO_LOTE ? (
            <p className="aviso-atencion">
              Hay {lineas.length}: van los {MAXIMO_LOTE} primeros. Los demás, en otra tanda.
            </p>
          ) : null}
          <button
            type="button"
            disabled={lineas.length === 0}
            onClick={prepararPrompt}
            className="boton-primario w-full"
          >
            {lineas.length === 0
              ? 'Preparar el prompt'
              : `Preparar el prompt (${Math.min(lineas.length, MAXIMO_LOTE)})`}
          </button>
        </div>
        <button
          type="button"
          onClick={() => setPaso('prompt')}
          className="w-full text-center text-sm underline"
        >
          Ya tengo la respuesta del agente
        </button>
      </div>
    );
  }

  if (paso === 'prompt') {
    return (
      <div className="tarjeta space-y-4 text-sm">
        {prompt ? (
          <div className="space-y-2">
            <p className="font-medium">1. Copia el prompt</p>
            <p className="text-texto-tenue">
              Pégalo en una conversación nueva de tu agente de IA (ChatGPT, Claude, Gemini…), con
              la búsqueda en internet activada. Con muchos perfumes puede tardar un poco.
            </p>
            <textarea
              readOnly
              rows={6}
              value={prompt}
              onFocus={(e) => e.currentTarget.select()}
              aria-label="Prompt para el agente de IA"
              className="font-mono text-xs"
            />
            <div className="flex gap-2">
              <button type="button" onClick={copiar} className="boton-primario flex-1 text-sm">
                {copiado === 'si' ? 'Copiado' : 'Copiar prompt'}
              </button>
              {puedeCompartir ? (
                <button type="button" onClick={compartir} className="boton-secundario flex-1 text-sm">
                  Enviar a la app
                </button>
              ) : null}
            </div>
            {copiado === 'error' ? (
              <p className="aviso-atencion">
                No se ha podido copiar: selecciona el texto y cópialo a mano.
              </p>
            ) : null}
          </div>
        ) : null}
        <div className="space-y-2">
          <label htmlFor="respuesta-varios" className="font-medium">
            {prompt ? '2. Pega aquí su respuesta' : 'Pega aquí la respuesta del agente'}
          </label>
          <p className="text-texto-tenue">
            En el móvil también puedes compartirla desde la app del agente hacia Scentify.
          </p>
          <textarea
            id="respuesta-varios"
            rows={6}
            value={respuesta}
            onChange={(e) => {
              setRespuesta(e.target.value);
              setError(null);
            }}
            placeholder='```json { "perfumes": [ … ] } ```'
            className="font-mono text-xs"
          />
          {error ? (
            <p className="aviso-error" role="alert">
              {error}
            </p>
          ) : null}
          <button
            type="button"
            disabled={!respuesta.trim()}
            onClick={() => leer(respuesta)}
            className="boton-primario w-full text-sm"
          >
            Revisar los perfumes
          </button>
        </div>
        <button
          type="button"
          onClick={() => setPaso('lista')}
          className="w-full text-center text-sm underline"
        >
          Volver a la lista
        </button>
      </div>
    );
  }

  if (paso === 'hecho' && resultados) {
    const bien = resultados.filter((r) => r?.ok).length;
    return (
      <div className="space-y-4">
        <p className={bien > 0 ? 'aviso-hecho' : 'aviso-atencion'}>
          {bien === 0
            ? 'No se ha guardado ninguno.'
            : bien === 1
              ? 'Guardado 1 perfume.'
              : `Guardados ${bien} perfumes.`}
        </p>
        <ul className="space-y-2">
          {tarjetas.map((t, i) => {
            const r = resultados[i];
            if (!r) return null;
            const nombre = t.lectura.ok ? t.lectura.ficha.nombre : t.lectura.nombre;
            const marca = t.lectura.ok ? t.lectura.ficha.marca : t.lectura.marca;
            return (
              <li key={i} className="tarjeta space-y-1 text-sm">
                <p className="font-semibold">
                  {nombre} <span className="font-normal text-texto-tenue">· {marca}</span>
                </p>
                {r.ok ? (
                  <Link
                    href={r.destino === 'WISHLIST' ? '/mas/wishlist' : `/coleccion/${r.id}`}
                    className="underline"
                  >
                    {r.destino === 'WISHLIST' ? 'En la wishlist' : 'Ver en la colección'}
                  </Link>
                ) : (
                  <p className="text-id-nula">
                    {r.error}{' '}
                    {r.duplicado ? (
                      <Link href={`/coleccion/${r.duplicado}`} className="underline">
                        Ver el que tienes
                      </Link>
                    ) : null}
                  </p>
                )}
              </li>
            );
          })}
        </ul>
        <Link href="/coleccion" className="boton-primario w-full">
          Ir a la colección
        </Link>
        <button
          type="button"
          onClick={() => {
            setLista('');
            setPrompt('');
            setRespuesta('');
            setTarjetas([]);
            setResultados(null);
            setPaso('lista');
          }}
          className="w-full text-center text-sm underline"
        >
          Otra tanda
        </button>
      </div>
    );
  }

  return (
    <div className="space-y-4 pb-4">
      <p className="text-sm text-texto-tenue">
        Revisa lo que ha encontrado el agente. Elige dónde va cada uno y corrige lo que haga falta;
        luego podrás cambiar lo tuyo en cada uno.
      </p>
      <ul className="space-y-3">
        {tarjetas.map((t, i) => (
          <li key={i}>
            <TarjetaDelLote
              tarjeta={t}
              contextos={contextos}
              nombreFamilia={nombreFamilia}
              cambiar={(c) => cambiar(i, c)}
            />
          </li>
        ))}
      </ul>
      <div className="sticky bottom-[calc(4.5rem+env(safe-area-inset-bottom))] space-y-2">
        {incompletas > 0 ? (
          <p className="aviso-atencion">
            {incompletas === 1
              ? 'A un perfume le falta categorización.'
              : `A ${incompletas} perfumes les falta categorización.`}
          </p>
        ) : null}
        <button
          type="button"
          disabled={elegidas.length === 0 || incompletas > 0 || guardando}
          onClick={guardar}
          className="boton-primario w-full shadow-lg"
        >
          {guardando
            ? 'Guardando…'
            : elegidas.length === 1
              ? 'Guardar 1 perfume'
              : `Guardar ${elegidas.length} perfumes`}
        </button>
      </div>
      <button
        type="button"
        onClick={() => setPaso('prompt')}
        className="w-full text-center text-sm underline"
      >
        Volver a la respuesta
      </button>
    </div>
  );
}

function TarjetaDelLote({
  tarjeta: t,
  contextos,
  nombreFamilia,
  cambiar,
}: {
  tarjeta: Tarjeta;
  contextos: { id: string; nombre: string }[];
  nombreFamilia: Map<string, string>;
  cambiar: (cambios: Partial<Tarjeta>) => void;
}) {
  if (!t.lectura.ok) {
    return (
      <div className="tarjeta space-y-1 text-sm opacity-80">
        <p className="font-semibold">
          {t.lectura.nombre ?? 'Sin nombre'}
          {t.lectura.marca ? (
            <span className="font-normal text-texto-tenue"> · {t.lectura.marca}</span>
          ) : null}
        </p>
        <p className="text-texto-tenue">
          {t.lectura.mensaje} Dalo de alta suelto desde «Añadir».
        </p>
      </div>
    );
  }

  const f = t.lectura.ficha;
  const notasDe = (nivel: 'SALIDA' | 'CORAZON' | 'FONDO') =>
    f.notas.filter((n) => n.nivel === nivel).map((n) => n.nombre);
  const piramide = (
    [
      ['Salida', notasDe('SALIDA')],
      ['Corazón', notasDe('CORAZON')],
      ['Fondo', notasDe('FONDO')],
    ] as const
  ).filter(([, l]) => l.length > 0);
  const falta = faltas(t);
  const familias = f.familiaIds.map((id) => nombreFamilia.get(id)).filter(Boolean);

  return (
    <div className="tarjeta space-y-3 text-sm">
      {t.yaTengo ? (
        <p className="aviso-atencion">
          Ya lo tienes{esDecant(t.yaTengo.estado) ? ' en decant' : ''}.{' '}
          <Link href={`/coleccion/${t.yaTengo.id}`} className="underline">
            Ver el que tienes
          </Link>
        </p>
      ) : null}
      <div>
        <p className="font-semibold">{f.nombre}</p>
        <p className="text-texto-tenue">
          {[f.marca, f.concentracion, f.anio].filter(Boolean).join(' · ')}
        </p>
        {familias.length > 0 ? <p className="mt-1">{familias.join(' · ')}</p> : null}
      </div>
      {piramide.length > 0 ? (
        <dl className="space-y-0.5 text-xs">
          {piramide.map(([nivel, lista]) => (
            <div key={nivel} className="flex gap-1">
              <dt className="shrink-0 text-texto-tenue">{nivel}:</dt>
              <dd>{lista.join(', ')}</dd>
            </div>
          ))}
        </dl>
      ) : null}
      {f.parecidos.length > 0 ? (
        <p className="text-xs">
          <span className="text-texto-tenue">Me recuerda a: </span>
          {f.parecidos.map((p) => (p.marca ? `${p.nombre} (${p.marca})` : p.nombre)).join(', ')}
        </p>
      ) : null}
      {f.resumen ? (
        <details className="text-xs">
          <summary className="cursor-pointer text-texto-tenue">Lo que dice el agente</summary>
          <p className="mt-1">{f.resumen}</p>
        </details>
      ) : null}

      <div className="flex flex-wrap gap-2" role="group" aria-label="Dónde va">
        {DESTINOS.map((d) => (
          <button
            key={d.valor}
            type="button"
            aria-pressed={t.destino === d.valor}
            onClick={() => cambiar({ destino: d.valor })}
            className="chip"
          >
            {d.texto}
          </button>
        ))}
      </div>

      {aColeccion(t.destino) ? (
        <div className="space-y-2 border-t border-borde pt-3">
          <div className="flex flex-wrap gap-2" role="group" aria-label="Estaciones">
            {ESTACIONES.map((e) => (
              <button
                key={e.clave}
                type="button"
                aria-pressed={t.estaciones.includes(e.clave)}
                onClick={() => cambiar({ estaciones: alternar(t.estaciones, e.clave) })}
                className="chip"
              >
                {e.nombre}
              </button>
            ))}
          </div>
          <div className="flex flex-wrap gap-2" role="group" aria-label="Momento">
            {(['DIA', 'NOCHE'] as const).map((m) => (
              <button
                key={m}
                type="button"
                aria-pressed={t.momentos.includes(m)}
                onClick={() => cambiar({ momentos: alternar(t.momentos, m) })}
                className="chip"
              >
                {m === 'DIA' ? 'Día' : 'Noche'}
              </button>
            ))}
          </div>
          <div className="flex flex-wrap gap-2" role="group" aria-label="Contextos">
            {contextos.map((c) => (
              <button
                key={c.id}
                type="button"
                aria-pressed={t.contextoIds.includes(c.id)}
                onClick={() => cambiar({ contextoIds: alternar(t.contextoIds, c.id) })}
                className="chip"
              >
                {c.nombre}
              </button>
            ))}
          </div>
          {falta.length > 0 ? (
            <p className="text-xs text-id-nula">Falta {falta.join(', ')}.</p>
          ) : null}
        </div>
      ) : null}
    </div>
  );
}
