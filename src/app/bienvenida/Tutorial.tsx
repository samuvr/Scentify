'use client';

import { useEffect, useRef, useState } from 'react';
import { DESTINOS } from '@/componentes/NavegacionInferior';
import { accionTutorialVisto } from '../acciones';

type Destino = (typeof DESTINOS)[number]['href'];

interface Captura {
  /** En `public/tutorial`: 780 px de ancho (390 a 2x), con una coleccion de ejemplo. */
  src: string;
  alto: number;
  alt: string;
  /** La pestaña de la barra inferior donde esta la seccion. */
  destino: Destino;
}

interface Paso {
  titulo: string;
  texto: string;
  puntos: string[];
  captura?: Captura;
}

const PASOS: Paso[] = [
  {
    titulo: 'Te damos la bienvenida',
    texto: 'Scentify guarda los perfumes que tienes y te ayuda a decidir cuál ponerte cada día.',
    puntos: [
      'Ahora te enseñamos las cuatro secciones que más vas a usar y dónde está cada una.',
      'Si prefieres descubrirlo por tu cuenta, pulsa «Saltar». Puedes volver a verlo en «Más → Cómo funciona».',
    ],
  },
  {
    titulo: 'Añade tus perfumes',
    texto: 'En «Colección» están los frascos y los decants que tienes.',
    puntos: [
      'Busca el perfume por su nombre. Si no está en el catálogo, lo añades en un minuto con ayuda de tu IA preferida: ChatGPT, Claude, Gemini…',
      'Si tienes muchos, pulsa «Varios» y añádelos todos a la vez.',
      'En cada uno marcas en qué estación, momento del día y ocasión te gusta llevarlo. Scentify se basa en eso para recomendarte.',
    ],
    captura: {
      src: '/tutorial/coleccion.webp',
      alto: 830,
      alt: 'La colección: la lista de perfumes, con los botones «Varios» y «Añadir» arriba.',
      destino: '/coleccion',
    },
  },
  {
    titulo: 'Apunta el que te pones',
    texto: 'En «Hoy» dices qué perfume llevas. Los que más usas salen a mano y se apuntan con un toque.',
    puntos: [
      'Se guarda en tu historial, así que siempre puedes ver qué día te pusiste cada perfume y para qué ocasión.',
      'Por la noche puedes añadir cuánto te ha durado y qué tal te ha ido.',
      'Al cabo de unas semanas ya se ve cuáles usas de verdad y cuáles tienes olvidados.',
    ],
    captura: {
      src: '/tutorial/hoy.webp',
      alto: 950,
      alt: 'La pantalla de hoy: el buscador y los perfumes que se apuntan con un toque.',
      destino: '/',
    },
  },
  {
    titulo: '¿Qué me pongo hoy?',
    texto:
      'Elige cuándo y para qué necesitas el perfume, y Scentify te recomienda el perfecto de entre los tuyos.',
    puntos: [
      'Tiene en cuenta dónde estás y el tiempo que hace: no te propone lo mismo con 5 grados que con 30.',
      'Vale para la oficina, una cita, el gimnasio o una ocasión elegante, de día o de noche. También puedes dejar elegido el de mañana.',
      'Entre los que encajan, te propone primero el que llevas más tiempo sin ponerte, para que no acabes siempre con los mismos.',
    ],
    captura: {
      src: '/tutorial/sugerir.webp',
      alto: 1216,
      alt: 'La recomendación: se elige la ocasión y sale un perfume de la colección con el motivo.',
      destino: '/recomendacion',
    },
  },
  {
    titulo: '¿Merece la pena o es un capricho?',
    texto: 'En «Más → Wishlist» llevas la lista de los perfumes que quieres comprar.',
    puntos: [
      'Ordénalos por prioridad y ponle a cada uno un precio objetivo: lo máximo que pagarías por él.',
      'Antes de comprarlo, pulsa «¿Merece la pena?». Scentify lo compara con tu colección y te dice si te aporta algo o si ya tienes uno parecido.',
      'Si estás en la tienda y te tienta uno que no tenías en la lista, compáralo en «Evaluar».',
    ],
    captura: {
      src: '/tutorial/wishlist.webp',
      alto: 760,
      alt: 'La wishlist: cada perfume con su prioridad, su precio objetivo y el botón «¿Merece la pena?».',
      destino: '/mas',
    },
  },
];

/**
 * El trozo de pantalla y, debajo, la barra inferior con su pestaña marcada. La
 * barra se pinta con los iconos de verdad: en la captura no se leerian, y asi
 * no se queda vieja si cambian.
 */
function CapturaDeSeccion({ captura }: { captura: Captura }) {
  return (
    <figure className="mx-auto w-full max-w-[16.5rem] border border-borde">
      {/* eslint-disable-next-line @next/next/no-img-element */}
      <img src={captura.src} alt={captura.alt} width={780} height={captura.alto} className="block h-auto w-full" />
      <div className="flex border-t border-borde bg-superficie" aria-hidden="true">
        {DESTINOS.map(({ href, etiqueta, icono }) => {
          const activo = href === captura.destino;
          return (
            <span
              key={href}
              className={`-mt-px flex flex-1 flex-col items-center gap-0.5 border-t-2 py-1.5 text-[0.625rem] ${
                activo ? 'border-acento bg-superficie-alta font-semibold text-acento' : 'border-transparent text-texto-tenue'
              }`}
            >
              <svg
                viewBox="0 0 24 24"
                className="h-5 w-5"
                fill="none"
                stroke="currentColor"
                strokeWidth={activo ? 2.4 : 1.8}
                strokeLinecap="round"
                strokeLinejoin="round"
              >
                <path d={icono} />
              </svg>
              {etiqueta}
            </span>
          );
        })}
      </div>
    </figure>
  );
}

export function Tutorial({ siguiente }: { siguiente?: string }) {
  const [indice, setIndice] = useState(0);
  const titulo = useRef<HTMLHeadingElement>(null);
  const paso = PASOS[indice]!;
  const ultimo = indice === PASOS.length - 1;

  // Al cambiar de paso, el foco al titulo: si no, el lector de pantalla se
  // queda en el boton y no dice que ha cambiado nada.
  const primera = useRef(true);
  useEffect(() => {
    if (primera.current) primera.current = false;
    else {
      titulo.current?.focus({ preventScroll: true });
      window.scrollTo(0, 0);
    }
  }, [indice]);

  return (
    <form action={accionTutorialVisto} className="flex min-h-[calc(100dvh-9rem)] flex-col gap-6">
      {siguiente ? <input type="hidden" name="siguiente" value={siguiente} /> : null}
      <div className="flex items-center justify-between">
        <p className="text-sm text-texto-tenue">
          {indice + 1} de {PASOS.length}
        </p>
        {ultimo ? null : (
          <button type="submit" className="boton-fantasma px-0 text-sm">
            Saltar
          </button>
        )}
      </div>

      <div className="flex-1 space-y-5">
        <h1 ref={titulo} tabIndex={-1} className="titulo focus:outline-none">
          {paso.titulo}
        </h1>
        <p>{paso.texto}</p>
        {paso.captura ? <CapturaDeSeccion key={paso.captura.src} captura={paso.captura} /> : null}
        <ul className="space-y-3 text-sm text-texto-tenue">
          {paso.puntos.map((punto) => (
            <li key={punto} className="border-l-2 border-acento/60 pl-3">
              {punto}
            </li>
          ))}
        </ul>
      </div>

      {/* Fijos sobre la barra inferior: con la captura, el paso no cabe entero. */}
      <div className="sticky bottom-[calc(3.5rem+env(safe-area-inset-bottom))] -mx-4 space-y-3 bg-fondo px-4 py-3">
        <div className="flex gap-1" aria-hidden="true">
          {PASOS.map((p, i) => (
            <span key={p.titulo} className={`h-1 flex-1 ${i <= indice ? 'bg-acento' : 'bg-borde'}`} />
          ))}
        </div>
        {ultimo && !siguiente ? (
          <button
            key="anadir"
            type="submit"
            name="siguiente"
            value="/coleccion/nuevo"
            className="boton-primario w-full"
          >
            Añadir un perfume
          </button>
        ) : null}
        <div className="flex gap-2">
          {indice > 0 ? (
            <button
              key="atras"
              type="button"
              onClick={() => setIndice(indice - 1)}
              className="boton-fantasma px-4 text-sm"
            >
              Atrás
            </button>
          ) : null}
          {!ultimo ? (
            <button
              key="siguiente"
              type="button"
              onClick={() => setIndice(indice + 1)}
              className="boton-primario flex-1"
            >
              Siguiente
            </button>
          ) : siguiente ? (
            <button key="seguir" type="submit" className="boton-primario flex-1">
              Continuar
            </button>
          ) : (
            <button key="entrar" type="submit" className="boton-secundario flex-1">
              Entrar en la app
            </button>
          )}
        </div>
      </div>
    </form>
  );
}
