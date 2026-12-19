/**
 * Elegir un dia: hoja inferior con el calendario del mes (semana en lunes),
 * como el selector en linea de iOS. No hay selector de fecha nativo instalado
 * y este funciona igual en iOS, Android y la vista web.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { useEffect, useState } from 'react';
import { Modal, Pressable, StyleSheet, Text, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { DIAS_SEMANA, desplazarMes, diasDelMes, fechaLarga, nombreMes } from '@/dominio/calendario';
import { haptico } from '~/componentes/hapticos';
import { color, espacio, TACTIL, texto } from '~/tema';
import { hoyMovil } from './fechas';

export function HojaFecha({
  visible,
  titulo,
  valor,
  min,
  max,
  alElegir,
  alCerrar,
}: {
  visible: boolean;
  titulo: string;
  valor: string;
  min?: string;
  max?: string;
  alElegir: (fecha: string) => void;
  alCerrar: () => void;
}) {
  const [mes, setMes] = useState(valor.slice(0, 7));
  useEffect(() => {
    if (visible) setMes(valor.slice(0, 7));
  }, [visible, valor]);

  const hoy = hoyMovil();
  const [a, m] = mes.split('-').map(Number) as [number, number];
  const hueco = (new Date(Date.UTC(a, m - 1, 1)).getUTCDay() + 6) % 7;
  const total = diasDelMes(mes);
  const celdas: (string | null)[] = [
    ...Array.from({ length: hueco }, () => null),
    ...Array.from({ length: total }, (_, i) => `${mes}-${String(i + 1).padStart(2, '0')}`),
  ];
  while (celdas.length % 7 !== 0) celdas.push(null);
  const semanas = Array.from({ length: celdas.length / 7 }, (_, i) => celdas.slice(i * 7, i * 7 + 7));

  const puedeAtras = !min || desplazarMes(mes, -1) >= min.slice(0, 7);
  const puedeAdelante = !max || desplazarMes(mes, 1) <= max.slice(0, 7);

  return (
    <Modal visible={visible} transparent animationType="slide" onRequestClose={alCerrar} statusBarTranslucent>
      <Pressable style={estilos.velo} onPress={alCerrar} accessibilityLabel="Cerrar" accessibilityRole="button" />
      {/* Margen medido en nativo: dentro de una pestaña el del contexto incluye la barra. */}
      <SafeAreaView edges={{ bottom: 'additive' }} style={[estilos.hoja, { paddingBottom: espacio.l }]}>
        <View style={estilos.asa} />
        <View style={estilos.cabecera}>
          <Text style={texto.etiqueta}>{titulo}</Text>
          <Pressable accessibilityRole="button" onPress={alCerrar} hitSlop={12} style={estilos.botonTexto}>
            <Text style={{ color: color.acento, fontSize: 16, fontWeight: '600' }}>Cerrar</Text>
          </Pressable>
        </View>
        <View style={estilos.mes}>
          <Flecha icono="chevron-back" desactivada={!puedeAtras} alPulsar={() => setMes(desplazarMes(mes, -1))} etiqueta="Mes anterior" />
          <Text style={[texto.subtitulo, { flex: 1, textAlign: 'center' }]} accessibilityRole="header">
            {nombreMes(mes)}
          </Text>
          <Flecha icono="chevron-forward" desactivada={!puedeAdelante} alPulsar={() => setMes(desplazarMes(mes, 1))} etiqueta="Mes siguiente" />
        </View>
        <View style={estilos.semana}>
          {DIAS_SEMANA.map((d) => (
            <Text key={d} style={[texto.etiqueta, estilos.celdaTexto]}>
              {d}
            </Text>
          ))}
        </View>
        {semanas.map((semana, i) => (
          <View key={i} style={estilos.semana}>
            {semana.map((fecha, j) => {
              if (!fecha) return <View key={j} style={estilos.celda} />;
              const fuera = (min && fecha < min) || (max && fecha > max);
              const elegida = fecha === valor;
              return (
                <Pressable
                  key={fecha}
                  accessibilityRole="button"
                  // «viernes, 18 de diciembre», no el ISO deletreado con guiones.
                  accessibilityLabel={`${fecha === hoy ? 'Hoy, ' : ''}${fechaLarga(fecha)}`}
                  accessibilityState={{ selected: elegida, disabled: !!fuera }}
                  disabled={!!fuera}
                  onPress={() => {
                    haptico.seleccion();
                    alElegir(fecha);
                  }}
                  style={({ pressed }) => [
                    estilos.celda,
                    elegida && { backgroundColor: color.acento },
                    pressed && !elegida && { backgroundColor: color.superficieAlta },
                  ]}
                >
                  <Text
                    maxFontSizeMultiplier={1.6}
                    style={[
                      texto.cuerpo,
                      fecha === hoy && !elegida && { color: color.acento, fontWeight: '700' },
                      elegida && { color: color.sobreAcento, fontWeight: '700' },
                      fuera && { color: color.borde },
                    ]}
                  >
                    {Number(fecha.slice(8))}
                  </Text>
                </Pressable>
              );
            })}
          </View>
        ))}
      </SafeAreaView>
    </Modal>
  );
}

function Flecha({
  icono,
  desactivada,
  alPulsar,
  etiqueta,
}: {
  icono: 'chevron-back' | 'chevron-forward';
  desactivada: boolean;
  alPulsar: () => void;
  etiqueta: string;
}) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={etiqueta}
      disabled={desactivada}
      onPress={() => {
        haptico.seleccion();
        alPulsar();
      }}
      style={({ pressed }) => [estilos.flecha, pressed && { backgroundColor: color.superficieAlta }, desactivada && { opacity: 0.3 }]}
    >
      <Ionicons name={icono} size={22} color={color.acento} />
    </Pressable>
  );
}

const estilos = StyleSheet.create({
  velo: { flex: 1, backgroundColor: 'rgba(0,0,0,0.55)' },
  hoja: {
    backgroundColor: color.superficie,
    borderTopWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    paddingTop: espacio.s,
    paddingHorizontal: espacio.l,
    gap: espacio.xs,
  },
  asa: {
    alignSelf: 'center',
    width: 36,
    height: 4,
    borderRadius: 2,
    backgroundColor: color.bordeControl,
    marginBottom: espacio.s,
  },
  cabecera: { flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between' },
  botonTexto: { minHeight: TACTIL, justifyContent: 'center' },
  mes: { flexDirection: 'row', alignItems: 'center', marginBottom: espacio.s },
  flecha: { width: TACTIL, height: TACTIL, alignItems: 'center', justifyContent: 'center' },
  semana: { flexDirection: 'row' },
  celda: { flex: 1, minHeight: TACTIL, alignItems: 'center', justifyContent: 'center' },
  celdaTexto: { flex: 1, textAlign: 'center', paddingVertical: espacio.xs },
});
