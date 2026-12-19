/**
 * Ubicación: de dónde sale el tiempo con el que se deduce la estación. Con
 * permiso, la del móvil (aproximada, ~1 km, solo la última); sin él, la
 * ciudad que elijas; si no, la de la conexión.
 */
import { View } from 'react-native';
import { useState } from 'react';
import { clienteConsultas } from '~/datos/consultas';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Parrafo } from '~/componentes/ui';
import { guardarCiudad, olvidarUbicacion, pedirPermiso } from '~/ubicacion/ubicacion';
import { BuscadorLugar } from '~/pantallas/tu/BuscadorLugar';
import { abrirMenu, avisarConAlerta } from '~/pantallas/tu/acciones';
import { useAjustes } from '~/pantallas/tu/datos';
import { abrirAjustesDelSistema, useUbicacionLocal } from '~/pantallas/tu/local';
import { Fila, Grupo, Lienzo } from '~/pantallas/tu/piezas';
import { espacio } from '~/tema';

const TEXTO_PERMISO = {
  concedido: 'Permitido',
  denegado: 'Denegado',
  'sin-preguntar': 'Sin decidir',
  'no-disponible': 'No disponible',
} as const;

/** Lo que depende del tiempo de donde estás se vuelve a pedir. */
function refrescarLoQueDependeDelTiempo() {
  for (const k of ['ajustes', 'hoy', 'recomendacion', 'viaje']) {
    void clienteConsultas.invalidateQueries({ queryKey: [k] });
  }
}

export default function Ubicacion() {
  const { estado, releer } = useUbicacionLocal();
  const ajustes = useAjustes();
  const [pidiendo, setPidiendo] = useState(false);
  const guardada = estado?.guardada ?? null;
  const ciudad = guardada?.origen === 'ciudad' ? guardada : null;

  async function usarLaDelMovil() {
    setPidiendo(true);
    try {
      // Una ciudad elegida manda sobre el GPS: se olvida antes (si no, no se
      // toma la del móvil), y vuelve si al final no hay permiso.
      if (ciudad) await olvidarUbicacion();
      const r = await pedirPermiso();
      if (r === 'concedido') haptico.exito();
      else {
        haptico.error();
        if (ciudad) await guardarCiudad(ciudad.lat, ciudad.lon, ciudad.etiqueta ?? 'Ciudad elegida');
      }
      refrescarLoQueDependeDelTiempo();
    } catch {
      if (ciudad) await guardarCiudad(ciudad.lat, ciudad.lon, ciudad.etiqueta ?? 'Ciudad elegida').catch(() => undefined);
      avisarConAlerta('No se ha podido obtener la ubicación');
    } finally {
      setPidiendo(false);
      releer();
    }
  }

  function quitarCiudad() {
    abrirMenu({
      titulo: `¿Dejar de usar ${ciudad?.etiqueta ?? 'esa ciudad'}?`,
      mensaje: 'Se usará la ubicación del móvil si tiene permiso o, si no, la de tu conexión.',
      opciones: [
        {
          texto: 'Quitar la ciudad',
          destructiva: true,
          accion: () =>
            void olvidarUbicacion().then(() => {
              haptico.exito();
              releer();
              refrescarLoQueDependeDelTiempo();
            }),
        },
      ],
    });
  }

  const permiso = estado?.permiso ?? null;
  const resuelta = ajustes.data?.ubicacion.etiqueta;
  // Fijada en la configuración de la web: el servidor la usa siempre, mande
  // lo que mande el móvil.
  const fija = ajustes.data?.modoUbicacion === 'fija';
  const seUsa = fija
    ? `La fija de tu configuración${resuelta ? ` (${resuelta})` : ''}`
    : ciudad
      ? (ciudad.etiqueta ?? 'La ciudad elegida')
      : guardada?.origen === 'movil'
        ? 'La del móvil'
        : ajustes.data && !ajustes.data.ubicacionDetectada
          ? `La de por defecto${resuelta ? ` (${resuelta})` : ''}`
          : resuelta
            ? `La de tu conexión (${resuelta})`
            : 'La de tu conexión';

  return (
    <Lienzo>
      <Parrafo tenue>
        De aquí sale el tiempo con el que se deduce la estación. Es aproximada a propósito: se redondea a unos 1 km y
        solo se guarda la última, nunca un historial.
      </Parrafo>

      <Grupo titulo="Ahora">
        <Fila
          icono="location-outline"
          titulo="Se usa"
          valor={seUsa}
        />
        <Fila icono="shield-outline" titulo="Permiso de ubicación" valor={permiso ? TEXTO_PERMISO[permiso] : '…'} />
      </Grupo>

      {fija ? (
        <Aviso>
          Tienes la ubicación fijada en la configuración de la web: se usa esa siempre. Para que cuente la del móvil o la
          ciudad de aquí, ponla en automática desde la web.
        </Aviso>
      ) : null}

      {permiso === 'sin-preguntar' || (permiso === 'concedido' && ciudad) ? (
        <View style={{ gap: espacio.s }}>
          <Boton
            titulo="Usar la ubicación del móvil"
            cargando={pidiendo}
            alPulsar={() => void usarLaDelMovil()}
          />
          <Parrafo tenue style={{ fontSize: 13, lineHeight: 18 }}>
            Se pide permiso «mientras se usa la app» y solo la ubicación aproximada.
          </Parrafo>
        </View>
      ) : null}

      {permiso === 'denegado' ? (
        <View style={{ gap: espacio.m }}>
          <Aviso>
            Sin permiso de ubicación. Puedes dárselo en los ajustes del móvil o elegir tu ciudad aquí abajo.
          </Aviso>
          <Boton titulo="Abrir los ajustes del móvil" variante="secundario" alPulsar={abrirAjustesDelSistema} />
        </View>
      ) : null}

      {ciudad ? (
        <Grupo titulo="Ciudad elegida">
          <Fila titulo={ciudad.etiqueta ?? 'Ciudad'} valor={`${ciudad.lat}, ${ciudad.lon}`} />
          <Fila titulo="Quitar la ciudad" destructiva accesorio="nada" alPulsar={quitarCiudad} />
        </Grupo>
      ) : null}

      <View style={{ gap: espacio.s }}>
        <BuscadorLugar
          etiqueta={ciudad ? 'Cambiar de ciudad' : 'O elige tu ciudad'}
          placeholder="Madrid, Valencia, Bilbao…"
          alElegir={(l) =>
            void guardarCiudad(l.lat, l.lon, l.etiqueta).then(() => {
              releer();
              refrescarLoQueDependeDelTiempo();
            })
          }
        />
        <Parrafo tenue style={{ fontSize: 13, lineHeight: 18 }}>
          Una ciudad elegida manda sobre la ubicación del móvil hasta que la quites.
        </Parrafo>
      </View>
    </Lienzo>
  );
}
