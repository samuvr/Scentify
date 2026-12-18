/**
 * Un registro guardado sin red que sigue en el movil: se enviara solo en
 * cuanto haya conexion (la cola lo reintenta al volver a la app y cada minuto).
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { StyleSheet, Text, View } from 'react-native';
import { color, espacio, fuente, texto } from '~/tema';
import type { UsoPendiente } from './datos';

export function UsoEnCola({ uso }: { uso: UsoPendiente }) {
  const [nombre, ...resto] = uso.descripcion.split(' · ');
  return (
    <View style={estilos.tarjeta} accessible accessibilityLabel={`${uso.descripcion}. Pendiente de enviar.`}>
      <Text style={estilos.nombre}>{nombre}</Text>
      {resto.length > 0 ? <Text style={texto.tenue}>{resto.join(' · ')}</Text> : null}
      <View style={estilos.fila}>
        <Ionicons name="cloud-offline-outline" size={16} color={color.textoTenue} />
        <Text style={texto.tenue}>En el móvil: se enviará al tener conexión.</Text>
      </View>
    </View>
  );
}

const estilos = StyleSheet.create({
  tarjeta: {
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderStyle: 'dashed',
    borderColor: color.bordeControl,
    padding: espacio.l,
    gap: espacio.xs,
  },
  nombre: { fontFamily: fuente.display, fontSize: 19, lineHeight: 24, color: color.texto },
  fila: { flexDirection: 'row', alignItems: 'center', gap: espacio.s, marginTop: espacio.xs },
});
