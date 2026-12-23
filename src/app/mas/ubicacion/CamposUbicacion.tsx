'use client';

import { useState, useTransition } from 'react';
import { accionBuscarDestino } from '@/app/acciones';
import type { Ubicacion } from '@/dominio/ubicacion';

/**
 * Donde estas: automatica o una ciudad fija. El permiso de geolocalizacion solo
 * se pide al pulsar el boton, nunca al abrir la app.
 */
export function CamposUbicacion({
  modoInicial,
  ubicacion,
}: {
  modoInicial: 'auto' | 'fija';
  ubicacion: Ubicacion;
}) {
  const [modo, setModo] = useState(modoInicial);
  const [lugar, setLugar] = useState(ubicacion);
  const [busqueda, setBusqueda] = useState('');
  const [lugares, setLugares] = useState<Ubicacion[]>([]);
  const [buscando, iniciar] = useTransition();
  const [aviso, setAviso] = useState<string | null>(null);

  function buscar() {
    const texto = busqueda.trim();
    if (texto.length < 2 || buscando) return;
    setAviso(null);
    iniciar(async () => {
      try {
        const encontrados = await accionBuscarDestino(texto);
        setLugares(encontrados ?? []);
        if (encontrados === null) setAviso('No se ha podido buscar ahora. Prueba más tarde o usa tu posición actual.');
        else if (encontrados.length === 0) setAviso('No encuentro ese sitio. Prueba con el nombre de la ciudad.');
      } catch {
        setAviso('Sin conexión: no se puede buscar ahora.');
      }
    });
  }

  function elegir(nuevo: Ubicacion) {
    setLugar(nuevo);
    setLugares([]);
    setBusqueda('');
    setAviso(null);
  }

  function usarPosicionActual() {
    if (!('geolocation' in navigator)) {
      setAviso('Este navegador no da la ubicación.');
      return;
    }
    setAviso('Buscando…');
    navigator.geolocation.getCurrentPosition(
      ({ coords }) => {
        elegir({ lat: Number(coords.latitude.toFixed(2)), lon: Number(coords.longitude.toFixed(2)), etiqueta: 'Mi ubicación' });
        setModo('fija');
        setAviso('Listo. Pulsa «Guardar ubicación».');
      },
      () => setAviso('No se ha podido obtener la ubicación.'),
      { enableHighAccuracy: false, timeout: 10_000, maximumAge: 600_000 },
    );
  }

  return (
    <>
      <input type="hidden" name="modoUbicacion" value={modo} />
      <div className="segmentado" role="group" aria-label="Modo">
        <button
          type="button"
          aria-pressed={modo === 'auto'}
          onClick={() => setModo('auto')}
          className="segmento"
        >
          Automática
        </button>
        <button
          type="button"
          aria-pressed={modo === 'fija'}
          onClick={() => setModo('fija')}
          className="segmento"
        >
          Fija
        </button>
      </div>

      {modo === 'auto' ? (
        <p className="tarjeta text-sm text-texto-tenue">
          Se deduce de tu conexión cada vez que abres la app: ahora mismo,{' '}
          <strong>{ubicacion.etiqueta}</strong>. Es aproximada (a nivel de ciudad), suficiente para
          el tiempo.
        </p>
      ) : (
        <>
          <input type="hidden" name="etiqueta" value={lugar.etiqueta} />
          <input type="hidden" name="lat" value={lugar.lat} />
          <input type="hidden" name="lon" value={lugar.lon} />
          <p className="tarjeta">
            <span className="block text-sm text-texto-tenue">Usando el tiempo de</span>
            <span className="font-semibold">{lugar.etiqueta}</span>
          </p>
          <div className="flex gap-2">
            <input
              type="search"
              aria-label="Buscar otra ciudad"
              placeholder="Buscar otra ciudad…"
              value={busqueda}
              onChange={(e) => setBusqueda(e.target.value)}
              onKeyDown={(e) => {
                // Intro busca; no guarda el formulario a medias.
                if (e.key !== 'Enter') return;
                e.preventDefault();
                buscar();
              }}
            />
            <button type="button" onClick={buscar} disabled={buscando} className="boton-secundario shrink-0 px-4">
              {buscando ? 'Buscando…' : 'Buscar'}
            </button>
          </div>
          {lugares.length > 0 ? (
            <ul className="grupo">
              {lugares.map((l) => (
                <li key={`${l.lat},${l.lon}`}>
                  <button type="button" onClick={() => elegir(l)} className="fila-toque">
                    {l.etiqueta}
                  </button>
                </li>
              ))}
            </ul>
          ) : null}
        </>
      )}

      <button type="button" onClick={usarPosicionActual} className="boton-secundario w-full">
        Usar mi posición actual
      </button>
      {aviso ? <p role="status" className="text-sm text-texto-tenue">{aviso}</p> : null}
    </>
  );
}
