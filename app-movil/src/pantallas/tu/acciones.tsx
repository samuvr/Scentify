/**
 * Confirmaciones y menus con lo nativo de cada sistema: la hoja de acciones
 * de iOS y, en Android y en la vista web de desarrollo, una hoja inferior
 * (el Alert de Android solo admite tres botones). Las confirmaciones usan
 * Alert.alert, y en web `window.confirm`.
 */
import { useSyncExternalStore } from 'react';
import { ActionSheetIOS, Alert, Modal, Platform, Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import Ionicons from '@expo/vector-icons/Ionicons';
import { esSinConexion } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { color, espacio, TACTIL, texto } from '~/tema';

/**
 * El mensaje de una escritura que NO pasa por la cola: sin red no se guarda ni
 * se reintenta, así que no vale el «Se intentará de nuevo» del cliente.
 */
export function mensajeDeEscritura(e: unknown, porDefecto: string): string {
  if (esSinConexion(e)) return 'Sin conexión: no se ha guardado. Inténtalo cuando vuelva la red.';
  return e instanceof Error ? e.message : porDefecto;
}

export interface OpcionMenu {
  texto: string;
  destructiva?: boolean;
  /** Marca la opcion elegida (en iOS, con «✓» delante). */
  elegida?: boolean;
  accion: () => void;
}

interface Menu {
  titulo?: string;
  mensaje?: string;
  opciones: OpcionMenu[];
}

let menuAbierto: Menu | null = null;
const oyentes = new Set<() => void>();
const avisar = () => oyentes.forEach((o) => o());

/** Abre un menu de opciones. En iOS, la hoja del sistema. */
export function abrirMenu(menu: Menu) {
  haptico.toque();
  if (Platform.OS === 'ios') {
    const opciones = [...menu.opciones.map((o) => (o.elegida ? `✓ ${o.texto}` : o.texto)), 'Cancelar'];
    const destructivas = menu.opciones.flatMap((o, i) => (o.destructiva ? [i] : []));
    ActionSheetIOS.showActionSheetWithOptions(
      {
        title: menu.titulo,
        message: menu.mensaje,
        options: opciones,
        cancelButtonIndex: opciones.length - 1,
        destructiveButtonIndex: destructivas,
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

/** Un aviso con un solo boton. */
export function avisarConAlerta(titulo: string, mensaje?: string) {
  if (Platform.OS === 'web') {
    if (typeof window !== 'undefined') window.alert(mensaje ? `${titulo}\n\n${mensaje}` : titulo);
    return;
  }
  Alert.alert(titulo, mensaje, undefined, { userInterfaceStyle: 'dark' });
}

/**
 * La hoja inferior de Android y web. Va montada una vez en la pila de la
 * pestaña (en iOS no pinta nada).
 */
export function HojaMenu() {
  const menu = useSyncExternalStore(
    (o) => {
      oyentes.add(o);
      return () => oyentes.delete(o);
    },
    () => menuAbierto,
    () => menuAbierto,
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
        <ScrollView style={{ maxHeight: 420 }}>
          {menu?.opciones.map((o) => (
            <Pressable
              key={o.texto}
              accessibilityRole="button"
              accessibilityState={{ selected: !!o.elegida }}
              onPress={() => {
                cerrar();
                o.accion();
              }}
              android_ripple={{ color: color.superficieAlta }}
              style={({ pressed }) => [estilos.opcion, pressed && { backgroundColor: color.superficieAlta }]}
            >
              <Text style={[texto.cuerpo, { flex: 1 }, o.destructiva && { color: color.idNula }]}>{o.texto}</Text>
              {o.elegida ? <Ionicons name="checkmark" size={20} color={color.acento} /> : null}
            </Pressable>
          ))}
        </ScrollView>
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
  opcion: {
    minHeight: TACTIL + 8,
    flexDirection: 'row',
    alignItems: 'center',
    paddingHorizontal: espacio.xl,
  },
});
