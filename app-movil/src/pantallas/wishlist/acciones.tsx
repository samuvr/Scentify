/**
 * Menus de acciones y confirmaciones con lo nativo de cada sistema: en iOS la
 * hoja de acciones del sistema (UIActionSheet) y el Alert; en Android, una
 * hoja inferior al estilo Material (su Alert solo admite tres botones) y el
 * Alert del sistema para confirmar. En la vista web de desarrollo, la misma
 * hoja inferior y `window.confirm`.
 *
 * `<HojaAcciones />` va una vez en la pila de la pestaña.
 */
import { useSyncExternalStore } from 'react';
import { ActionSheetIOS, Alert, Modal, Platform, Pressable, StyleSheet, Text, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { haptico } from '~/componentes/hapticos';
import { color, espacio, TACTIL, texto } from '~/tema';

export interface OpcionAccion {
  texto: string;
  destructiva?: boolean;
  accion: () => void;
}

interface Menu {
  titulo?: string;
  mensaje?: string;
  opciones: OpcionAccion[];
}

let menuAbierto: Menu | null = null;
const oyentes = new Set<() => void>();
const avisar = () => oyentes.forEach((o) => o());

export function abrirAcciones(menu: Menu) {
  haptico.toque();
  if (Platform.OS === 'ios') {
    const opciones = [...menu.opciones.map((o) => o.texto), 'Cancelar'];
    ActionSheetIOS.showActionSheetWithOptions(
      {
        title: menu.titulo,
        message: menu.mensaje,
        options: opciones,
        cancelButtonIndex: opciones.length - 1,
        destructiveButtonIndex: menu.opciones.flatMap((o, i) => (o.destructiva ? [i] : [])),
        userInterfaceStyle: 'dark',
        tintColor: color.acento,
      },
      (i) => menu.opciones[i]?.accion(),
    );
    return;
  }
  menuAbierto = menu;
  avisar();
}

function cerrar() {
  menuAbierto = null;
  avisar();
}

/** Pregunta antes de algo que no se puede deshacer. */
export function confirmar(titulo: string, mensaje: string, boton: string, destructiva = true): Promise<boolean> {
  if (Platform.OS === 'web') {
    return Promise.resolve(typeof window !== 'undefined' && window.confirm(`${titulo}\n\n${mensaje}`));
  }
  return new Promise((resolver) => {
    Alert.alert(
      titulo,
      mensaje,
      [
        { text: 'Cancelar', style: 'cancel', onPress: () => resolver(false) },
        { text: boton, style: destructiva ? 'destructive' : 'default', onPress: () => resolver(true) },
      ],
      { cancelable: true, onDismiss: () => resolver(false), userInterfaceStyle: 'dark' },
    );
  });
}

/** Un aviso con un solo boton; resuelve al cerrarlo. */
export function avisarConAlerta(titulo: string, mensaje?: string): Promise<void> {
  if (Platform.OS === 'web') {
    if (typeof window !== 'undefined') window.alert(mensaje ? `${titulo}\n\n${mensaje}` : titulo);
    return Promise.resolve();
  }
  return new Promise((resolver) => {
    Alert.alert(titulo, mensaje, [{ text: 'Vale', onPress: () => resolver() }], {
      cancelable: true,
      onDismiss: () => resolver(),
      userInterfaceStyle: 'dark',
    });
  });
}

/** Tres salidas (p. ej. un duplicado: verlo, añadirlo igual o cancelar). */
export function elegir(
  titulo: string,
  mensaje: string,
  opciones: { texto: string; accion: () => void }[],
) {
  if (Platform.OS === 'web') {
    // Sin Alert de varios botones en la web: la hoja inferior.
    abrirAcciones({ titulo, mensaje, opciones });
    return;
  }
  Alert.alert(
    titulo,
    mensaje,
    [...opciones.map((o) => ({ text: o.texto, onPress: o.accion })), { text: 'Cancelar', style: 'cancel' as const }],
    { cancelable: true, userInterfaceStyle: 'dark' },
  );
}

/** La hoja inferior de Android y de la web. En iOS no pinta nada. */
export function HojaAcciones() {
  const menu = useSyncExternalStore(
    (oyente) => {
      oyentes.add(oyente);
      return () => oyentes.delete(oyente);
    },
    () => menuAbierto,
  );
  const margen = useSafeAreaInsets();
  if (Platform.OS === 'ios') return null;
  return (
    <Modal
      visible={menu !== null}
      transparent
      animationType="slide"
      statusBarTranslucent
      navigationBarTranslucent
      onRequestClose={cerrar}
    >
      <Pressable style={estilos.velo} onPress={cerrar} accessibilityLabel="Cerrar" />
      <View style={[estilos.hoja, { paddingBottom: margen.bottom + espacio.s }]}>
        {menu?.titulo || menu?.mensaje ? (
          <View style={estilos.cabecera}>
            {menu.titulo ? <Text style={estilos.titulo}>{menu.titulo}</Text> : null}
            {menu.mensaje ? <Text style={texto.tenue}>{menu.mensaje}</Text> : null}
          </View>
        ) : null}
        {menu?.opciones.map((o) => (
          <Pressable
            key={o.texto}
            accessibilityRole="button"
            android_ripple={{ color: color.superficieAlta }}
            style={({ pressed }) => [estilos.opcion, pressed && Platform.OS === 'web' && { opacity: 0.7 }]}
            onPress={() => {
              cerrar();
              haptico.seleccion();
              o.accion();
            }}
          >
            <Text style={[texto.cuerpo, o.destructiva && { color: color.idNula }]}>{o.texto}</Text>
          </Pressable>
        ))}
        <Pressable accessibilityRole="button" style={estilos.opcion} onPress={cerrar}>
          <Text style={[texto.cuerpo, { color: color.textoTenue }]}>Cancelar</Text>
        </Pressable>
      </View>
    </Modal>
  );
}

const estilos = StyleSheet.create({
  velo: { flex: 1, backgroundColor: 'rgba(0,0,0,0.5)' },
  hoja: {
    backgroundColor: color.superficie,
    borderTopWidth: StyleSheet.hairlineWidth,
    borderTopColor: color.borde,
    paddingTop: espacio.s,
  },
  cabecera: {
    paddingHorizontal: espacio.xl,
    paddingVertical: espacio.m,
    gap: espacio.xs,
    borderBottomWidth: StyleSheet.hairlineWidth,
    borderBottomColor: color.borde,
  },
  titulo: { ...texto.cuerpo, fontWeight: '600' },
  opcion: { minHeight: TACTIL + 4, paddingHorizontal: espacio.xl, justifyContent: 'center' },
});
