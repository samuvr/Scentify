/**
 * Confirmaciones y menus de acciones con lo nativo de cada sistema: la hoja
 * de acciones de iOS (UIActionSheet) y, en Android, una hoja inferior al estilo
 * Material (el Alert de Android solo admite tres botones). En la vista web de
 * desarrollo, la misma hoja inferior y `window.confirm`.
 */
import { useIsFocused } from 'expo-router';
import { useEffect, useRef, useSyncExternalStore } from 'react';
import { ActionSheetIOS, Alert, Animated, Easing, Modal, Platform, Pressable, StyleSheet, Text, View } from 'react-native';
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

/** Abre un menu de acciones. En iOS, la hoja del sistema. */
export function abrirAcciones(menu: Menu) {
  haptico.toque();
  if (Platform.OS === 'ios') {
    const opciones = [...menu.opciones.map((o) => o.texto), 'Cancelar'];
    const destructivas = menu.opciones.flatMap((o, i) => (o.destructiva ? [i] : []));
    ActionSheetIOS.showActionSheetWithOptions(
      {
        title: menu.titulo,
        message: menu.mensaje,
        options: opciones,
        cancelButtonIndex: opciones.length - 1,
        destructiveButtonIndex: destructivas,
        userInterfaceStyle: 'dark',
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
export function confirmar(titulo: string, mensaje: string, boton: string): Promise<boolean> {
  if (Platform.OS === 'web') {
    return Promise.resolve(typeof window !== 'undefined' && window.confirm(`${titulo}\n\n${mensaje}`));
  }
  return new Promise((resolver) => {
    Alert.alert(
      titulo,
      mensaje,
      [
        { text: 'Cancelar', style: 'cancel', onPress: () => resolver(false) },
        { text: boton, style: 'destructive', onPress: () => resolver(true) },
      ],
      { cancelable: true, onDismiss: () => resolver(false), userInterfaceStyle: 'dark' },
    );
  });
}

/** Un aviso con un solo boton. */
export function avisarConAlerta(titulo: string, mensaje?: string) {
  if (Platform.OS === 'web') {
    if (typeof window !== 'undefined') window.alert(mensaje ? `${titulo}\n\n${mensaje}` : titulo);
    return;
  }
  Alert.alert(titulo, mensaje, undefined, { userInterfaceStyle: 'dark' });
}

/**
 * La hoja inferior de Android y web. Va montada una vez en cada pantalla que
 * abre menus (fuera de iOS no hace nada mientras no haya uno abierto), y solo
 * se ve la de la pantalla que tiene el foco.
 */
export function HojaAcciones() {
  const menu = useSyncExternalStore(
    (o) => {
      oyentes.add(o);
      return () => oyentes.delete(o);
    },
    () => menuAbierto,
    () => menuAbierto,
  );
  const margen = useSafeAreaInsets();
  // Cada pantalla de la pila monta la suya y las de debajo siguen montadas:
  // solo la que esta delante la enseña, o saldrian varias hojas a la vez.
  const enFoco = useIsFocused();
  const visible = menu !== null && enFoco;
  // Como una hoja Material: el velo aparece con un fundido (el del Modal) y
  // solo la hoja sube desde abajo.
  const subida = useRef(new Animated.Value(0)).current;
  useEffect(() => {
    if (!visible) return;
    subida.setValue(0);
    Animated.timing(subida, {
      toValue: 1,
      duration: 250,
      easing: Easing.out(Easing.cubic),
      useNativeDriver: Platform.OS !== 'web',
    }).start();
  }, [visible, subida]);
  if (Platform.OS === 'ios') return null;
  return (
    <Modal visible={visible} transparent animationType="fade" onRequestClose={cerrar} statusBarTranslucent>
      <Pressable style={estilos.velo} onPress={cerrar} accessibilityLabel="Cerrar" accessibilityRole="button" />
      <Animated.View
        style={[
          estilos.hoja,
          { paddingBottom: margen.bottom + espacio.s },
          { transform: [{ translateY: subida.interpolate({ inputRange: [0, 1], outputRange: [400, 0] }) }] },
        ]}
      >
        <View style={estilos.asa} />
        {menu?.titulo ? <Text style={[texto.etiqueta, estilos.titulo]}>{menu.titulo}</Text> : null}
        {menu?.mensaje ? <Text style={[texto.tenue, estilos.titulo]}>{menu.mensaje}</Text> : null}
        {menu?.opciones.map((o) => (
          <Pressable
            key={o.texto}
            accessibilityRole="button"
            onPress={() => {
              cerrar();
              o.accion();
            }}
            android_ripple={{ color: color.superficieAlta }}
            style={({ pressed }) => [estilos.opcion, pressed && { backgroundColor: color.superficieAlta }]}
          >
            <Text style={[texto.cuerpo, o.destructiva && { color: color.idNula }]}>{o.texto}</Text>
          </Pressable>
        ))}
        <Pressable
          accessibilityRole="button"
          onPress={cerrar}
          style={({ pressed }) => [estilos.opcion, pressed && { backgroundColor: color.superficieAlta }]}
        >
          <Text style={[texto.cuerpo, { color: color.textoTenue }]}>Cancelar</Text>
        </Pressable>
      </Animated.View>
    </Modal>
  );
}

const estilos = StyleSheet.create({
  velo: { flex: 1, backgroundColor: 'rgba(0,0,0,0.55)' },
  hoja: {
    backgroundColor: color.superficie,
    borderTopWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    paddingTop: espacio.s,
  },
  asa: {
    alignSelf: 'center',
    width: 36,
    height: 4,
    borderRadius: 2,
    backgroundColor: color.bordeControl,
    marginBottom: espacio.s,
  },
  titulo: { paddingHorizontal: espacio.xl, paddingVertical: espacio.xs },
  opcion: { minHeight: TACTIL + 8, justifyContent: 'center', paddingHorizontal: espacio.xl },
});
