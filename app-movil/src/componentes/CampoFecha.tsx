/**
 * Campo de fecha con el selector del sistema: en Android el dialogo de
 * Material, en iOS el calendario en una hoja con «Listo». En la vista web
 * (solo desarrollo) el `<input type="date">` del navegador.
 *
 * El valor va y viene como 'AAAA-MM-DD' (o null), como en la API.
 */
import DateTimePicker, { DateTimePickerAndroid } from '@react-native-community/datetimepicker';
import { createElement, useState } from 'react';
import { Modal, Platform, Pressable, StyleSheet, Text, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { color, espacio, TACTIL, texto } from '~/tema';
import { haptico } from './hapticos';
import { Boton } from './ui';

const MESES = ['enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio', 'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre'];

/** 'AAAA-MM-DD' → Date a mediodia local (asi ningun cambio de hora la mueve de dia). */
export function aFecha(iso: string): Date {
  const [a, m, d] = iso.split('-').map(Number);
  return new Date(a!, (m ?? 1) - 1, d ?? 1, 12);
}

export function aIso(fecha: Date): string {
  const dos = (n: number) => String(n).padStart(2, '0');
  return `${fecha.getFullYear()}-${dos(fecha.getMonth() + 1)}-${dos(fecha.getDate())}`;
}

export function fechaLegible(iso: string): string {
  const [a, m, d] = iso.split('-').map(Number);
  return `${d} de ${MESES[(m ?? 1) - 1]} de ${a}`;
}

export function CampoFecha({
  etiqueta,
  valor,
  alCambiar,
  minimo,
  maximo,
  vacio = 'Sin fecha',
  borrable = false,
  error,
  corta = false,
}: {
  etiqueta?: string;
  valor: string | null;
  alCambiar: (iso: string | null) => void;
  minimo?: string;
  maximo?: string;
  vacio?: string;
  /** Ofrece «Quitar» para dejarla sin fecha. */
  borrable?: boolean;
  error?: string | null;
  /** «18/12/2026» en vez de «18 de diciembre de 2026», para media fila. */
  corta?: boolean;
}) {
  const [abierto, setAbierto] = useState(false);
  const [provisional, setProvisional] = useState<Date>(() => aFecha(valor ?? maximo ?? aIso(new Date())));

  const limites = {
    minimumDate: minimo ? aFecha(minimo) : undefined,
    maximumDate: maximo ? aFecha(maximo) : undefined,
  };

  const abrir = () => {
    haptico.seleccion();
    const inicial = aFecha(valor ?? maximo ?? aIso(new Date()));
    if (Platform.OS === 'android') {
      DateTimePickerAndroid.open({
        value: inicial,
        mode: 'date',
        ...limites,
        onChange: (evento, fecha) => {
          if (evento.type === 'set' && fecha) alCambiar(aIso(fecha));
        },
      });
      return;
    }
    setProvisional(inicial);
    setAbierto(true);
  };

  if (Platform.OS === 'web') {
    return (
      <View style={{ gap: espacio.xs }}>
        {etiqueta ? <Text style={texto.tenue}>{etiqueta}</Text> : null}
        {createElement('input', {
          type: 'date',
          value: valor ?? '',
          min: minimo,
          max: maximo,
          'aria-label': etiqueta,
          onChange: (e: { target: { value: string } }) => alCambiar(e.target.value || null),
          style: {
            minHeight: TACTIL,
            background: color.superficie,
            color: color.texto,
            border: `1px solid ${error ? color.idNula : color.bordeControl}`,
            padding: '0 16px',
            fontSize: 16,
            colorScheme: 'dark',
          },
        })}
        {error ? <Text style={[texto.tenue, { color: color.idNula }]}>{error}</Text> : null}
      </View>
    );
  }

  return (
    <View style={{ gap: espacio.xs }}>
      {etiqueta ? <Text style={texto.tenue}>{etiqueta}</Text> : null}
      <View style={estilos.fila}>
        <Pressable
          onPress={abrir}
          accessibilityRole="button"
          accessibilityLabel={`${etiqueta ?? 'Fecha'}: ${valor ? fechaLegible(valor) : vacio}`}
          accessibilityHint="Abre el calendario"
          style={({ pressed }) => [estilos.campo, error ? { borderColor: color.idNula } : null, pressed && { opacity: 0.7 }]}
        >
          <Text style={[texto.cuerpo, !valor && { color: color.textoTenue }]} numberOfLines={1}>
            {valor ? (corta ? valor.split('-').reverse().join('/') : fechaLegible(valor)) : vacio}
          </Text>
        </Pressable>
        {borrable && valor ? (
          <Pressable
            onPress={() => alCambiar(null)}
            accessibilityRole="button"
            accessibilityLabel="Quitar la fecha"
            style={estilos.quitar}
            hitSlop={8}
          >
            <Text style={[texto.tenue, { color: color.acento }]}>Quitar</Text>
          </Pressable>
        ) : null}
      </View>
      {error ? <Text style={[texto.tenue, { color: color.idNula }]}>{error}</Text> : null}

      {Platform.OS === 'ios' ? (
        <Modal visible={abierto} transparent animationType="slide" onRequestClose={() => setAbierto(false)}>
          <Pressable style={estilos.velo} onPress={() => setAbierto(false)} accessibilityRole="button" accessibilityLabel="Cerrar" />
          {/* Margen medido en nativo: en las hojas de las pestañas el del contexto
              incluye la barra de pestañas, y el Modal ocupa toda la pantalla. */}
          <SafeAreaView edges={{ bottom: 'additive' }} style={[estilos.hoja, { paddingBottom: espacio.l }]}>
            <DateTimePicker
              value={provisional}
              mode="date"
              display="inline"
              locale="es-ES"
              themeVariant="dark"
              accentColor={color.acento}
              {...limites}
              onChange={(_, fecha) => fecha && setProvisional(fecha)}
            />
            <Boton
              titulo="Listo"
              alPulsar={() => {
                alCambiar(aIso(provisional));
                setAbierto(false);
              }}
            />
          </SafeAreaView>
        </Modal>
      ) : null}
    </View>
  );
}

const estilos = StyleSheet.create({
  fila: { flexDirection: 'row', alignItems: 'center', gap: espacio.m },
  campo: {
    flex: 1,
    minHeight: TACTIL,
    justifyContent: 'center',
    borderWidth: 1,
    borderColor: color.bordeControl,
    backgroundColor: color.superficie,
    paddingHorizontal: espacio.l,
  },
  quitar: { minHeight: TACTIL, justifyContent: 'center' },
  velo: { flex: 1, backgroundColor: 'rgba(0,0,0,0.5)' },
  hoja: {
    backgroundColor: color.superficie,
    padding: espacio.l,
    gap: espacio.m,
  },
});
