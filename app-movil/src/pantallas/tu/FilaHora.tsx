/**
 * Una fila con una hora (y sus minutos) que se cambia con el selector del
 * sistema: el reloj de Material en Android y la rueda en iOS.
 */
import DateTimePicker, { DateTimePickerAndroid } from '@react-native-community/datetimepicker';
import { useState } from 'react';
import { Modal, Platform, Pressable, StyleSheet } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { haptico } from '~/componentes/hapticos';
import { Boton } from '~/componentes/ui';
import { color, espacio } from '~/tema';
import { Fila } from './piezas';

export const horaYMinuto = (hora: number, minuto: number) => `${hora}:${String(minuto).padStart(2, '0')}`;

const comoFecha = (hora: number, minuto: number) => new Date(2000, 0, 1, hora, minuto);

export function FilaHora({
  titulo,
  hora,
  minuto,
  desactivada,
  alCambiar,
}: {
  titulo: string;
  hora: number;
  minuto: number;
  desactivada?: boolean;
  alCambiar: (hora: number, minuto: number) => void;
}) {
  const [abierto, setAbierto] = useState(false);
  const [provisional, setProvisional] = useState(() => comoFecha(hora, minuto));

  function abrir() {
    haptico.seleccion();
    const valor = comoFecha(hora, minuto);
    if (Platform.OS === 'android') {
      DateTimePickerAndroid.open({
        value: valor,
        mode: 'time',
        is24Hour: true,
        onChange: (evento, fecha) => {
          if (evento.type === 'set' && fecha) alCambiar(fecha.getHours(), fecha.getMinutes());
        },
      });
      return;
    }
    setProvisional(valor);
    setAbierto(true);
  }

  return (
    <>
      <Fila titulo={titulo} valor={horaYMinuto(hora, minuto)} desactivada={desactivada} alPulsar={abrir} />
      {Platform.OS === 'ios' ? (
        <Modal visible={abierto} transparent animationType="slide" onRequestClose={() => setAbierto(false)}>
          <Pressable style={estilos.velo} onPress={() => setAbierto(false)} accessibilityRole="button" accessibilityLabel="Cerrar" />
          <SafeAreaView edges={{ bottom: 'additive' }} style={estilos.hoja}>
            <DateTimePicker
              value={provisional}
              mode="time"
              display="spinner"
              locale="es-ES"
              themeVariant="dark"
              onChange={(_, fecha) => fecha && setProvisional(fecha)}
            />
            <Boton
              titulo="Listo"
              alPulsar={() => {
                alCambiar(provisional.getHours(), provisional.getMinutes());
                setAbierto(false);
              }}
            />
          </SafeAreaView>
        </Modal>
      ) : null}
    </>
  );
}

const estilos = StyleSheet.create({
  velo: { flex: 1, backgroundColor: 'rgba(0,0,0,0.5)' },
  hoja: { backgroundColor: color.superficie, padding: espacio.l, gap: espacio.m },
});
