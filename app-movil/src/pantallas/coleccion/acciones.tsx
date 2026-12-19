/**
 * Menus y confirmaciones con lo nativo de cada sistema: la hoja de acciones de
 * iOS y, en Android, una hoja inferior al estilo Material (su Alert solo
 * admite tres botones). En la vista web de desarrollo, la misma hoja inferior
 * y `window.confirm`.
 */
import { useSyncExternalStore } from 'react';
import { ActionSheetIOS, Alert, Modal, Platform, Pressable, StyleSheet, Text, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { color, espacio, TACTIL, texto } from '~/tema';

export interface Opcion {
  texto: string;
  destructiva?: boolean;
  accion: () => void;
}

interface Menu {
  titulo?: string;
  mensaje?: string;
  opciones: Opcion[];
}

let abierto: Menu | null = null;
const oyentes = new Set<() => void>();
const avisar = () => oyentes.forEach((o) => o());

/**
 * Sin haptico propio: quien abre el menu (BotonCabecera, FilaPulsable o el
 * boton que sea) ya vibra al pulsar, y dos impactos seguidos parecen un fallo.
 */
export function abrirMenu(menu: Menu) {
  if (Platform.OS === 'ios') {
    const textos = [...menu.opciones.map((o) => o.texto), 'Cancelar'];
    ActionSheetIOS.showActionSheetWithOptions(
      {
        title: menu.titulo,
        message: menu.mensaje,
        options: textos,
        cancelButtonIndex: textos.length - 1,
        destructiveButtonIndex: menu.opciones.flatMap((o, i) => (o.destructiva ? [i] : [])),
        userInterfaceStyle: 'dark',
      },
      (i) => menu.opciones[i]?.accion(),
    );
    return;
  }
  abierto = menu;
  avisar();
}

function cerrar() {
  abierto = null;
  avisar();
}

/** Pregunta antes de algo que cambia mucho. Resuelve true si se confirma. */
export function confirmar(titulo: string, mensaje: string, boton: string, destructivo = false): Promise<boolean> {
  if (Platform.OS === 'web') {
    return Promise.resolve(typeof window !== 'undefined' && window.confirm(`${titulo}\n\n${mensaje}`));
  }
  return new Promise((resolver) => {
    Alert.alert(
      titulo,
      mensaje,
      [
        { text: 'Cancelar', style: 'cancel', onPress: () => resolver(false) },
        { text: boton, style: destructivo ? 'destructive' : 'default', onPress: () => resolver(true) },
      ],
      { cancelable: true, onDismiss: () => resolver(false), userInterfaceStyle: 'dark' },
    );
  });
}

/** Un aviso con un solo boton (errores que no caben en la pantalla). */
export function alerta(titulo: string, mensaje?: string) {
  if (Platform.OS === 'web') {
    if (typeof window !== 'undefined') window.alert(mensaje ? `${titulo}\n\n${mensaje}` : titulo);
    return;
  }
  Alert.alert(titulo, mensaje, undefined, { userInterfaceStyle: 'dark' });
}

/** La hoja inferior fuera de iOS. Va montada una vez en cada pantalla que abre menus. */
export function HojaMenu() {
  const menu = useSyncExternalStore(
    (o) => {
      oyentes.add(o);
      return () => oyentes.delete(o);
    },
    () => abierto,
    () => abierto,
  );
  const margen = useSafeAreaInsets();
  if (Platform.OS === 'ios') return null;
  return (
    <Modal visible={menu !== null} transparent animationType="slide" onRequestClose={cerrar} statusBarTranslucent>
      <Pressable style={estilos.velo} onPress={cerrar} accessibilityLabel="Cerrar" accessibilityRole="button" />
      <View style={[estilos.hoja, { paddingBottom: margen.bottom + espacio.s }]}>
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
      </View>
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
