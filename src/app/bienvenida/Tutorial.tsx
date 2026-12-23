'use client';

import { useEffect, useRef, useState } from 'react';
import { DibujoPestana } from '@/componentes/NavegacionInferior';
import { PESTANAS, type Pestana } from '@/dominio/pestanas';
import { accionTutorialVisto } from '../acciones';

interface Captura {
  /** En `public/tutorial`: 780 px de ancho (390 a 2x), con una coleccion de ejemplo. */
  src: string;
  alto: number;
  alt: string;
  /** La pestaña de la barra inferior donde esta la seccion. */
  destino: Pestana;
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
      'Si prefieres descubrirlo por tu cuenta, pulsa «Saltar». Puedes volver a verlo en «Tú → Cómo funciona».',
    ],
  },
  {
    titulo: 'Añade tus perfumes',
    texto: 'En «Colección» están los frascos y los decants que tienes.',
    puntos: [
      'Busca el perfume por su nombre. Si no está en el catálogo, lo añades en un minuto con ayuda de tu IA preferida: ChatGPT, Claude, Gemini…',
      'Si tienes muchos, pulsa «+» y elige «Varios a la vez».',
      'En cada uno marcas en qué estación, momento del día y ocasión te gusta llevarlo. Scentify se basa en eso para recomendarte.',
    ],
    captura: {
      src: '/tutorial/coleccion.webp',
      alto: 860,
      alt: 'La colección: la lista de perfumes, con los filtros y el botón «+» arriba.',
      destino: 'coleccion',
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
      alto: 960,
      alt: 'La pantalla de hoy: el buscador y los perfumes que se apuntan con un toque.',
      destino: 'hoy',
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
      alto: 1248,
      alt: 'La recomendación: se elige la ocasión y sale un perfume de la colección con el motivo.',
      destino: 'sugerir',
    },
  },
  {
    titulo: '¿Merece la pena o es un capricho?',
    texto: 'En «Wishlist» llevas la lista de los perfumes que quieres comprar.',
    puntos: [
      'Ordénalos por prioridad y ponle a cada uno un precio objetivo: lo máximo que pagarías por él.',
      'En cuanto añades uno, Scentify lo compara con tu colección y te dice si te aporta algo o si ya tienes uno parecido.',
      'Si estás en la tienda y te tienta uno que no tenías en la lista, pulsa «¿Merece la pena?» en la misma pantalla.',
    ],
    captura: {
      src: '/tutorial/wishlist.webp',
      alto: 920,
      alt: 'La wishlist: cada perfume con su prioridad, su precio objetivo y si se parece a algo que ya tienes.',
      destino: 'wishlist',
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
    <figure className="mx-auto w-full max-w-[16.5rem] overflow-hidden rounded-3xl border border-borde">
      {/* eslint-disable-next-line @next/next/no-img-element */}
      <img src={captura.src} alt={captura.alt} width={780} height={captura.alto} className="block h-auto w-full" />
      <div className="m-2 flex rounded-full bg-superficie-alta p-0.5" aria-hidden="true">
        {PESTANAS.map(({ clave, etiqueta }) => (
          <span
            key={clave}
            className={`flex flex-1 origin-center flex-col items-center gap-0.5 rounded-full py-1 [&_span]:text-[0.5625rem] [&_svg]:h-5 [&_svg]:w-5 ${
              clave === captura.destino ? 'bg-texto/10 text-acento' : 'text-texto/80'
            }`}
          >
            <DibujoPestana clave={clave} etiqueta={etiqueta} activa={clave === captura.destino} />
          </span>
        ))}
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
    <form action={accionTutorialVisto} className="flex min-h-[calc(100dvh-4rem)] flex-col gap-6">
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
            <li key={punto} className="rounded-lg bg-superficie px-4 py-3">
              {punto}
            </li>
          ))}
        </ul>
      </div>

      {/* Fijos sobre la barra inferior: con la captura, el paso no cabe entero. */}
      <div className="barra-accion space-y-3">
        <div className="flex gap-1" aria-hidden="true">
          {PASOS.map((p, i) => (
            <span key={p.titulo} className={`h-1 flex-1 rounded-full ${i <= indice ? 'bg-acento' : 'bg-borde'}`} />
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
