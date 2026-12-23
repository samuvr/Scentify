'use client';

/**
 * Filtros combinables. Van en la URL para que una busqueda se pueda compartir,
 * recargar y volver atras sin perderla.
 */
import { useRouter, useSearchParams } from 'next/navigation';
import { useEffect, useRef, useState } from 'react';
import { MINIMO_CARACTERES_BUSQUEDA } from '@/dominio/texto';
import { Hoja } from '@/componentes/Hoja';
import { Icono } from '@/componentes/Icono';
import { abrirMenu } from '@/componentes/Menu';
import { admiteMomento, momentosDe } from '@/dominio/contextos';
import type { Momento } from '@/dominio/tipos';
import { sentidoPorDefecto, type OrdenColeccion } from '@/dominio/orden-coleccion';

/** Lo justo para no lanzar una consulta por cada tecla al escribir seguido. */
const ESPERA_MS = 250;

export interface Vocabulario {
  /** La pestaña de decants: sus estados son otros. */
  decants: boolean;
  marcas: string[];
  familias: { id: string; nombre: string }[];
  /** Con sus momentos: la oficina de noche no se ofrece. */
  contextos: { id: string; nombre: string; atemporal: boolean; momentos: Momento[] }[];
  /** Solo las notas que hay en la coleccion: las demas darian siempre 0. */
  notas: { id: string; nombre: string }[];
}

/** Lo que no es un filtro: la busqueda, el orden y la pestaña. */
const NO_FILTRAN = ['q', 'orden', 'dir', 'tipo'];

const NOMBRE_ESTACION: Record<string, string> = {
  PRIMAVERA: 'Primavera',
  VERANO: 'Verano',
  OTONO: 'Otoño',
  INVIERNO: 'Invierno',
};
const NOMBRE_MOMENTO: Record<string, string> = { DIA: 'Día', NOCHE: 'Noche' };
const NOMBRE_ESTADO: Record<string, string> = {
  LO_TENGO: 'Lo tengo',
  LO_TUVE: 'Lo tuve',
  DECANT: 'En uso',
  DECANT_GASTADO: 'Gastados',
};
const NOMBRE_ORDEN: Record<OrdenColeccion, string> = {
  nombre: 'Nombre',
  marca: 'Marca',
  'ultimo-uso': 'Último uso',
  'mas-usado': 'Más usado',
};
const NOMBRE_SENTIDO: Record<OrdenColeccion, { asc: string; desc: string }> = {
  nombre: { asc: 'De la A a la Z', desc: 'De la Z a la A' },
  marca: { asc: 'De la A a la Z', desc: 'De la Z a la A' },
  'ultimo-uso': { asc: 'Lo más antiguo primero', desc: 'Lo más reciente primero' },
  'mas-usado': { asc: 'Menos usados primero', desc: 'Más usados primero' },
};

/**
 * Los filtros de la URL y como cambiarlos. Se reemplaza la entrada del
 * historial: filtrar es la misma pantalla, y «atrás» no los deshace uno a uno.
 */
function useFiltros(contextos: Vocabulario['contextos'] = []) {
  const router = useRouter();
  const parametros = useSearchParams();

  function ir(nuevos: URLSearchParams) {
    router.replace(nuevos.size > 0 ? `/coleccion?${nuevos}` : '/coleccion', { scroll: false });
  }

  function poner(clave: string, valor: string) {
    const nuevos = new URLSearchParams(parametros.toString());
    if (valor) nuevos.set(clave, valor);
    else nuevos.delete(clave);
    // Contexto y momento solo se combinan si el contexto existe en ese
    // momento: elegir Oficina quita «Noche», y al reves.
    const contexto = contextos.find((c) => c.id === nuevos.get('contexto'));
    const momento = nuevos.get('momento');
    if (contexto && (momento === 'DIA' || momento === 'NOCHE') && !admiteMomento(contexto, momento)) {
      nuevos.delete(clave === 'contexto' ? 'momento' : 'contexto');
    }
    ir(nuevos);
  }

  const activos = [...parametros.keys()].filter((k) => !NO_FILTRAN.includes(k));
  /** Limpiar no cambia de pestaña, ni el orden, ni lo que se esta buscando. */
  const limpiar = () =>
    ir(new URLSearchParams([...parametros].filter(([k]) => NO_FILTRAN.includes(k))));

  return { parametros, poner, ir, limpiar, activos };
}

/** El campo de busqueda y, debajo, los filtros puestos: cada uno se quita con un toque. */
export function Buscador(v: Vocabulario) {
  const { parametros, poner, activos } = useFiltros(v.contextos);
  const [texto, setTexto] = useState(parametros.get('q') ?? '');

  // Busqueda al vuelo: filtra a partir de la tercera letra y se refina con cada
  // una que se escribe o se borra. Por debajo de tres, sin filtro de texto.
  const ultimaBuscada = useRef(parametros.get('q') ?? '');

  // Si la URL cambia por otro camino (un enlace a una nota, «atrás»), el campo
  // de texto la sigue: antes mostraba un texto que ya no filtraba.
  const qDeLaUrl = parametros.get('q') ?? '';
  useEffect(() => {
    if (qDeLaUrl === ultimaBuscada.current) return;
    ultimaBuscada.current = qDeLaUrl;
    setTexto(qDeLaUrl);
  }, [qDeLaUrl]);

  useEffect(() => {
    const limpio = texto.trim();
    const consulta = limpio.length >= MINIMO_CARACTERES_BUSQUEDA ? limpio : '';
    if (consulta === ultimaBuscada.current) return;
    const espera = setTimeout(() => {
      ultimaBuscada.current = consulta;
      poner('q', consulta);
    }, ESPERA_MS);
    return () => clearTimeout(espera);
    // `poner` cambia en cada render; lo que dispara la busqueda es el texto.
  }, [texto]);

  const nombrar = (clave: string): string => {
    const valor = parametros.get(clave) ?? '';
    const de = (lista: { id: string; nombre: string }[]) => lista.find((x) => x.id === valor)?.nombre ?? '…';
    switch (clave) {
      case 'estado':
        return NOMBRE_ESTADO[valor] ?? valor;
      case 'familia':
        return de(v.familias);
      case 'nota':
        return de(v.notas);
      case 'contexto':
        return de(v.contextos);
      case 'estacion':
        return NOMBRE_ESTACION[valor] ?? valor;
      case 'momento':
        return NOMBRE_MOMENTO[valor] ?? valor;
      case 'valoracion':
        return `★ ${valor} o más`;
      case 'archivados':
        return 'Con archivados';
      default:
        return valor;
    }
  };

  return (
    <div className="space-y-3">
      <form
        role="search"
        onSubmit={(e) => {
          e.preventDefault();
          // Intro busca ya, aunque sean menos de tres letras, y recoge el teclado.
          ultimaBuscada.current = texto.trim();
          poner('q', texto.trim());
          if (document.activeElement instanceof HTMLElement) document.activeElement.blur();
        }}
      >
        <input
          type="search"
          enterKeyHint="search"
          autoComplete="off"
          autoCorrect="off"
          placeholder="Buscar por nombre o marca"
          value={texto}
          onChange={(e) => setTexto(e.target.value)}
          aria-label="Buscar en la colección"
        />
      </form>
      {activos.length > 0 ? (
        <ul className="flex flex-wrap gap-2">
          {activos.map((clave) => (
            <li key={clave}>
              <button
                type="button"
                data-activo="true"
                aria-label={`Quitar el filtro ${nombrar(clave)}`}
                onClick={() => poner(clave, '')}
                className="chip"
              >
                {nombrar(clave)}
                <Icono nombre="cerrar" grosor={2.4} className="h-3.5 w-3.5" />
              </button>
            </li>
          ))}
        </ul>
      ) : null}
    </div>
  );
}

/** El orden y su sentido, en un menu, como en la app. */
export function BotonOrden() {
  const { parametros, poner, ir } = useFiltros();
  const orden: OrdenColeccion =
    (Object.keys(NOMBRE_ORDEN) as OrdenColeccion[]).find((o) => o === parametros.get('orden')) ?? 'nombre';
  const natural = sentidoPorDefecto(orden);
  const sentido = (['asc', 'desc'] as const).find((d) => d === parametros.get('dir')) ?? natural;

  function elegir(nuevo: OrdenColeccion) {
    // Cada orden arranca en su sentido natural: al pasar a «Más usado» se
    // quieren ver primero los mas usados.
    const nuevos = new URLSearchParams(parametros.toString());
    nuevos.set('orden', nuevo);
    nuevos.delete('dir');
    ir(nuevos);
  }

  return (
    <button
      type="button"
      aria-haspopup="dialog"
      aria-label={`Ordenar: ${NOMBRE_ORDEN[orden]}, ${NOMBRE_SENTIDO[orden][sentido]}`}
      onClick={() =>
        abrirMenu({
          titulo: 'Ordenar por',
          mensaje: NOMBRE_SENTIDO[orden][sentido],
          opciones: [
            ...(Object.keys(NOMBRE_ORDEN) as OrdenColeccion[]).map((o) => ({
              texto: NOMBRE_ORDEN[o],
              elegida: o === orden,
              accion: () => elegir(o),
            })),
            {
              texto: 'Invertir el orden',
              accion: () => {
                const contrario = sentido === 'asc' ? 'desc' : 'asc';
                // El sentido natural no se escribe en la URL: asi queda limpia.
                poner('dir', contrario === natural ? '' : contrario);
              },
            },
          ],
        })
      }
      className="flex items-center gap-1 text-[0.9375rem] text-acento active:opacity-60"
    >
      {NOMBRE_ORDEN[orden]}
      <Icono nombre={sentido === 'asc' ? 'subir' : 'bajar'} className="h-4 w-4" grosor={2.2} />
    </button>
  );
}

/** El icono de filtros de la cabecera, con cuantos hay puestos, y su hoja. */
export function HojaFiltros({ decants, marcas, familias, contextos, notas }: Vocabulario) {
  const { parametros, poner, limpiar, activos } = useFiltros(contextos);
  const [abierta, setAbierta] = useState(false);

  const contextoElegido = contextos.find((c) => c.id === parametros.get('contexto'));
  const momentoElegido = (['DIA', 'NOCHE'] as const).find((m) => m === parametros.get('momento'));

  const selector = (clave: string, etiqueta: string, opciones: { valor: string; texto: string }[]) => (
    <div>
      <label htmlFor={`f-${clave}`}>{etiqueta}</label>
      <select
        id={`f-${clave}`}
        value={parametros.get(clave) ?? ''}
        onChange={(e) => poner(clave, e.target.value)}
        className="mt-1"
      >
        <option value="">Todos</option>
        {opciones.map((o) => (
          <option key={o.valor} value={o.valor}>
            {o.texto}
          </option>
        ))}
      </select>
    </div>
  );

  return (
    <>
      <button
        type="button"
        aria-label={activos.length > 0 ? `Filtros, ${activos.length} puestos` : 'Filtros'}
        aria-haspopup="dialog"
        onClick={() => setAbierta(true)}
        className="accion-cabecera"
      >
        <Icono nombre="filtros" grosor={2} />
        {activos.length > 0 ? (
          <span
            aria-hidden="true"
            className="absolute right-0.5 top-0.5 flex h-[1.125rem] min-w-[1.125rem] items-center justify-center rounded-full bg-acento px-1 text-[0.6875rem] font-bold text-fondo"
          >
            {activos.length}
          </span>
        ) : null}
      </button>
      <Hoja
        abierta={abierta}
        alCerrar={() => setAbierta(false)}
        titulo="Filtros"
        accion={
          activos.length > 0 ? (
            <button type="button" onClick={limpiar} className="text-acento active:opacity-60">
              Limpiar
            </button>
          ) : null
        }
      >
        <div className="grid grid-cols-2 gap-3">
          {selector(
            'estado',
            'Estado',
            decants
              ? [
                  { valor: 'DECANT', texto: 'En uso' },
                  { valor: 'DECANT_GASTADO', texto: 'Gastados' },
                ]
              : [
                  { valor: 'LO_TENGO', texto: 'Lo tengo' },
                  { valor: 'LO_TUVE', texto: 'Lo tuve' },
                ],
          )}
          {selector(
            'marca',
            'Marca',
            marcas.map((m) => ({ valor: m, texto: m })),
          )}
          {selector(
            'familia',
            'Familia',
            familias.map((f) => ({ valor: f.id, texto: f.nombre })),
          )}
          {selector(
            'nota',
            'Nota',
            notas.map((n) => ({ valor: n.id, texto: n.nombre })),
          )}
          {selector(
            'contexto',
            'Contexto',
            contextos
              .filter((c) => !momentoElegido || admiteMomento(c, momentoElegido))
              .map((c) => ({ valor: c.id, texto: c.nombre })),
          )}
          {selector('estacion', 'Estación', [
            { valor: 'PRIMAVERA', texto: 'Primavera' },
            { valor: 'VERANO', texto: 'Verano' },
            { valor: 'OTONO', texto: 'Otoño' },
            { valor: 'INVIERNO', texto: 'Invierno' },
          ])}
          {selector(
            'momento',
            'Momento',
            (contextoElegido ? momentosDe(contextoElegido) : (['DIA', 'NOCHE'] as const)).map(
              (m) => ({ valor: m, texto: m === 'DIA' ? 'Día' : 'Noche' }),
            ),
          )}
          {selector(
            'valoracion',
            'Valoración mínima',
            [1, 2, 3, 4, 5].map((n) => ({ valor: String(n), texto: `${n} o más` })),
          )}
          <label className="fila-interruptor col-span-2">
            Incluir archivados
            <input
              type="checkbox"
              checked={parametros.get('archivados') === '1'}
              onChange={(e) => poner('archivados', e.target.checked ? '1' : '')}
            />
          </label>
        </div>
        <div className="barra-accion">
          <button type="button" onClick={() => setAbierta(false)} className="boton-primario w-full">
            Ver resultados
          </button>
        </div>
      </Hoja>
    </>
  );
}
