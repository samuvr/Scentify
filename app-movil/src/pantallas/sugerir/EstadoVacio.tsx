/**
 * Por que no sale nada. Cada causa con su texto y su salida: un mismo consejo
 * no sirve para todas (los mismos textos que la web).
 */
import { router } from 'expo-router';
import { View } from 'react-native';
import { Boton, Vacio } from '~/componentes/ui';
import { espacio } from '~/tema';
import { ESTACION_LEGIBLE, type RespuestaRecomendacion } from './tipos';

export function EstadoVacio({
  datos,
  alUsarEstacionCalculada,
}: {
  datos: RespuestaRecomendacion;
  alUsarEstacionCalculada: () => void;
}) {
  const causa = datos.sinRecomendacion;
  const nombreContexto = datos.contextoElegido?.nombre ?? null;
  const irAColeccion = (
    <Boton titulo="Ir a la colección" variante="secundario" alPulsar={() => router.navigate('/coleccion')} />
  );

  const verHuecos = (
    <Boton titulo="Ver huecos" variante="secundario" alPulsar={() => router.navigate('/tu/analisis', { withAnchor: true })} />
  );

  if (!causa || !nombreContexto) {
    return (
      <Vacio
        titulo="Sin contextos"
        texto="No hay contextos activos para elegir. Sin contexto no se puede recomendar nada."
      />
    );
  }

  if (causa.causa === 'SIN_PERFUMES') {
    return (
      <Vacio
        titulo="Nada que recomendar"
        texto="No te queda ningún perfume disponible: los archivados, los que marcaste como «lo tuve» y los decants que se han acabado no se recomiendan."
        accion={irAColeccion}
      />
    );
  }

  if (causa.causa === 'TODOS_DESCARTADOS') {
    return (
      <Vacio
        titulo="Ya los has pasado todos"
        texto={`Has pasado con «Otro» los ${causa.descartados} perfumes que tienes. Los descartes valen solo para este día: ${datos.paraManana ? 'pasado mañana' : 'mañana'} vuelven a salir todos.`}
      />
    );
  }

  if (causa.atemporal) {
    return (
      <Vacio
        titulo={`Nada para ${nombreContexto}`}
        texto={`Ninguno de tus ${causa.disponibles} perfumes está marcado para ${nombreContexto}. Aquí da igual la hora y la estación: basta con marcarlo para ${nombreContexto} en su ficha.`}
        accion={
          <View style={{ gap: espacio.s, alignSelf: 'stretch' }}>
            {irAColeccion}
            {verHuecos}
          </View>
        }
      />
    );
  }

  const momentoTexto = datos.momento === 'DIA' ? 'día' : 'noche';
  const estacionTexto = datos.estacionesCompatibles.map((e) => ESTACION_LEGIBLE[e]).join(' o ');
  const { marcados } = causa;
  return (
    <Vacio
      titulo="Ninguno encaja"
      texto={
        `Ninguno de tus ${causa.disponibles} perfumes coincide en al menos dos de tres: ${nombreContexto}, ${momentoTexto} y ${estacionTexto}.\n\n` +
        `Tienes ${marcados.contexto} marcados para ${nombreContexto}, ${marcados.momento} para ${momentoTexto} y ${marcados.estacion} para ${estacionTexto}.` +
        (marcados.contexto === 0 ? ` Si alguno te sirve para ${nombreContexto}, márcalo en su ficha.` : '')
      }
      accion={
        <View style={{ gap: espacio.s, alignSelf: 'stretch' }}>
          {datos.estacionesForzadas ? (
            <Boton titulo="Usar la estación calculada" variante="secundario" alPulsar={alUsarEstacionCalculada} />
          ) : null}
          {irAColeccion}
          {verHuecos}
        </View>
      }
    />
  );
}
