/**
 * El cuerpo de las pantallas de la pila de Hoy: un ScrollView que colapsa el
 * titulo grande de iOS (va primero y ajusta su margen a la cabecera), con
 * «tirar para refrescar» y lo que flota encima (el aviso de «Deshacer», la
 * hoja de acciones).
 */
import type { ReactNode } from 'react';
import { RefreshControl, ScrollView, StyleSheet, View } from 'react-native';
import { color, espacio } from '~/tema';
import { HojaAcciones } from './acciones';
import { AvisoDeshacer } from './AvisoDeshacer';

export function Desplazable({
  children,
  alRefrescar,
  refrescando = false,
  conAviso = true,
}: {
  children: ReactNode;
  alRefrescar?: () => void;
  refrescando?: boolean;
  conAviso?: boolean;
}) {
  return (
    <View style={estilos.raiz}>
      <ScrollView
        contentInsetAdjustmentBehavior="automatic"
        contentContainerStyle={estilos.contenido}
        keyboardShouldPersistTaps="handled"
        keyboardDismissMode="on-drag"
        refreshControl={
          alRefrescar ? (
            <RefreshControl
              refreshing={refrescando}
              onRefresh={alRefrescar}
              tintColor={color.acento}
              colors={[color.acento]}
              progressBackgroundColor={color.superficieAlta}
            />
          ) : undefined
        }
      >
        {children}
      </ScrollView>
      {conAviso ? <AvisoDeshacer /> : null}
      <HojaAcciones />
    </View>
  );
}

const estilos = StyleSheet.create({
  raiz: { flex: 1, backgroundColor: color.fondo },
  // Abajo deja sitio al aviso flotante para que no tape lo ultimo.
  contenido: { padding: espacio.l, gap: espacio.xl, paddingBottom: 140 },
});
