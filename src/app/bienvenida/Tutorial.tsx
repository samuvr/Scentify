'use client';

import { useEffect, useRef, useState } from 'react';
import { accionTutorialVisto } from '../acciones';

interface Paso {
  titulo: string;
  texto: string;
  puntos: string[];
  /** Trazo del icono, en 24 × 24. */
  icono: string;
}

const PASOS: Paso[] = [
  {
    titulo: 'Te damos la bienvenida',
    texto: 'Tu colección de perfumes, y qué ponerte cada día según el tiempo y el plan.',
    puntos: [
      'Guardas los perfumes que tienes.',
      'Apuntas cuál te pones, en un toque.',
      'Te sugiere el que mejor encaja hoy.',
    ],
    icono: 'M9 3h6v4H9zM7 9h10l1 12H6z',
  },
  {
    titulo: 'Llena tu colección',
    texto: 'En «Colección» añades tus frascos y decants.',
    puntos: [
      'Escribe el nombre: si ya está en el catálogo, la ficha se rellena sola.',
      '¿Tienes muchos? Con «Varios» pegas una lista y los das de alta de golpe.',
      'Marca para qué estación, momento y contexto te gusta cada uno: de ahí salen las sugerencias.',
    ],
    icono: 'M4 6h16M4 12h16M4 18h16',
  },
  {
    titulo: 'Apunta lo que llevas',
    texto: 'En «Hoy» registras el perfume que te has puesto.',
    puntos: [
      'Los que más usas salen a mano: un toque y listo.',
      'Por la noche, di qué tal te ha ido y cuánto te ha durado.',
      'Funciona sin conexión: se envía al volver la cobertura.',
    ],
    icono: 'M12 3v18M3 12h18',
  },
  {
    titulo: 'Deja que te sugiera',
    texto: '«Sugerir» elige entre los tuyos según el tiempo, la hora y a dónde vas.',
    puntos: [
      'Da prioridad a los que hace más que no te pones.',
      '¿No te apetece? Pulsa «Otro».',
      'En «Más → Configuración» ajustas la ubicación y tus contextos.',
    ],
    icono: 'M12 2l2.4 7.4H22l-6 4.4 2.3 7.2-6.3-4.6L5.7 21 8 13.8 2 9.4h7.6z',
  },
  {
    titulo: 'Compra con cabeza',
    texto: '«Evaluar» te dice si un perfume nuevo te aporta algo o ya tienes uno parecido.',
    puntos: [
      'En «Más» tienes la wishlist, tus estadísticas y el modo viaje.',
      'También el recordatorio diario, si quieres que te avise.',
      'Este tutorial sigue ahí, en «Cómo funciona».',
    ],
    icono: 'M6 8h12l-1 12H7L6 8zM9 8V7a3 3 0 0 1 6 0v1',
  },
];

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
    else titulo.current?.focus();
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
        <svg
          viewBox="0 0 24 24"
          className="h-16 w-16 text-acento"
          fill="none"
          stroke="currentColor"
          strokeWidth={1.2}
          strokeLinecap="round"
          strokeLinejoin="round"
          aria-hidden="true"
        >
          <path d={paso.icono} />
        </svg>
        <h1 ref={titulo} tabIndex={-1} className="titulo focus:outline-none">
          {paso.titulo}
        </h1>
        <p>{paso.texto}</p>
        <ul className="space-y-3 text-sm text-texto-tenue">
          {paso.puntos.map((punto) => (
            <li key={punto} className="border-l-2 border-acento/60 pl-3">
              {punto}
            </li>
          ))}
        </ul>
      </div>

      <div className="space-y-3">
        <div className="flex gap-1" aria-hidden="true">
          {PASOS.map((p, i) => (
            <span key={p.titulo} className={`h-1 flex-1 ${i <= indice ? 'bg-acento' : 'bg-borde'}`} />
          ))}
        </div>
        {ultimo ? (
          siguiente ? (
            <button key="seguir" type="submit" className="boton-primario w-full">
              Continuar
            </button>
          ) : (
            <>
              <button
                key="anadir"
                type="submit"
                name="siguiente"
                value="/coleccion/nuevo"
                className="boton-primario w-full"
              >
                Añadir un perfume
              </button>
              <button key="entrar" type="submit" className="boton-secundario w-full">
                Entrar en la app
              </button>
            </>
          )
        ) : (
          <button
            key="siguiente"
            type="button"
            onClick={() => setIndice(indice + 1)}
            className="boton-primario w-full"
          >
            Siguiente
          </button>
        )}
        {indice > 0 ? (
          <button
            key="atras"
            type="button"
            onClick={() => setIndice(indice - 1)}
            className="boton-fantasma w-full text-sm"
          >
            Atrás
          </button>
        ) : null}
      </div>
    </form>
  );
}
