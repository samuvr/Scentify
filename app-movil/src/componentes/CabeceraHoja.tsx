/**
 * La cabecera de una hoja (`presentation: 'formSheet'`): el título y los
 * botones de los lados. En iOS es la nativa. Android no pinta la cabecera
 * nativa de una hoja, así que allí es una fila propia: va la primera, encima
 * del contenido y fuera de su scroll.
 *
 * Toda hoja con botones en la cabecera debe usar esta pieza y no
 * `<Stack.Screen options={{ headerLeft, headerRight }}>`.
 */
import { Stack } from 'expo-router';
import type { ReactNode } from 'react';
import { Platform, StyleSheet, Text, View } from 'react-native';
import { color, espacio, fuente, TACTIL } from '~/tema';

export function CabeceraHoja({
  titulo,
  izquierda = null,
  derecha = null,
  sePuedeDeslizar = true,
}: {
  titulo: string;
  izquierda?: ReactNode;
  derecha?: ReactNode;
  /** `false`: no se cierra deslizando (p. ej. con cambios sin guardar). */
  sePuedeDeslizar?: boolean;
}) {
  return (
    <>
      <Stack.Screen
        options={{
          title: titulo,
          gestureEnabled: sePuedeDeslizar,
          headerLeft: () => izquierda,
          headerRight: () => derecha,
        }}
      />
      {Platform.OS === 'android' ? (
        <View style={estilos.fila}>
          <View style={estilos.lado}>{izquierda}</View>
          <Text accessibilityRole="header" style={estilos.titulo} numberOfLines={1}>
            {titulo}
          </Text>
          <View style={[estilos.lado, { alignItems: 'flex-end' }]}>{derecha}</View>
        </View>
      ) : null}
    </>
  );
}

const estilos = StyleSheet.create({
  fila: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.s,
    minHeight: TACTIL + espacio.s,
    paddingHorizontal: espacio.m,
    paddingVertical: espacio.xs,
    backgroundColor: color.fondo,
    borderBottomWidth: StyleSheet.hairlineWidth,
    borderBottomColor: color.borde,
  },
  // El mismo mínimo a los dos lados, para que el título quede centrado.
  lado: { minWidth: 80, alignItems: 'flex-start' },
  titulo: { flex: 1, textAlign: 'center', fontFamily: fuente.display, fontSize: 18, color: color.texto },
});
