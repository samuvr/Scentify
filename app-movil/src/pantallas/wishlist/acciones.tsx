/**
 * Menus de acciones y confirmaciones con lo nativo de cada sistema: en iOS la
 * hoja de acciones del sistema (UIActionSheet) y el Alert; en Android, una
 * hoja inferior al estilo Material (su Alert solo admite tres botones) y el
 * Alert del sistema para confirmar. En la vista web de desarrollo, la misma
 * hoja inferior y `window.confirm`.
 *
 * `<HojaAcciones />` va una vez en la pila de la pestaña.
 */
import { type ReactNode, useEffect, useRef, useSyncExternalStore } from 'react';
import {
  ActionSheetIOS,
  Alert,
  Animated,
  Easing,
  Modal,
  Platform,
  Pressable,
  StyleSheet,
  Text,
  useWindowDimensions,
  View,
} from 'react-native';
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

/**
 * La hoja inferior de Android y de la web. En iOS no pinta nada.
 *
 * El Modal entra y sale con un fundido (el velo se oscurece en su sitio, como
 * el scrim de Material) y solo la hoja sube desde abajo.
 */
export function HojaAcciones() {
  const menu = useSyncExternalStore(
    (oyente) => {
      oyentes.add(oyente);
      return () => oyentes.delete(oyente);
    },
    () => menuAbierto,
  );
  const margen = useSafeAreaInsets();
  // Mientras se funde al cerrar, la hoja sigue enseñando lo que tenía.
  const ultimo = useRef<Menu | null>(null);
  // Cada apertura vuelve a montar la hoja para que suba otra vez.
  const abiertoAntes = useRef(false);
  const aperturas = useRef(0);
  if (menu && !abiertoAntes.current) aperturas.current += 1;
  abiertoAntes.current = menu !== null;
  if (menu) ultimo.current = menu;
  if (Platform.OS === 'ios') return null;
  const contenido = menu ?? ultimo.current;
  return (
    <Modal
      visible={menu !== null}
      transparent
      animationType="fade"
      statusBarTranslucent
      navigationBarTranslucent
      onRequestClose={cerrar}
    >
      <Pressable style={estilos.velo} onPress={cerrar} accessibilityLabel="Cerrar" />
      <HojaQueSube key={aperturas.current}>
        <View style={[estilos.hoja, { paddingBottom: margen.bottom + espacio.s }]}>
          {contenido?.titulo || contenido?.mensaje ? (
            <View style={estilos.cabecera}>
              {contenido.titulo ? <Text style={estilos.titulo}>{contenido.titulo}</Text> : null}
              {contenido.mensaje ? <Text style={texto.tenue}>{contenido.mensaje}</Text> : null}
            </View>
          ) : null}
          {contenido?.opciones.map((o) => (
            <Pressable
              key={o.texto}
              accessibilityRole="button"
              android_ripple={{ color: color.superficieAlta }}
              style={({ pressed }) => [estilos.opcion, pressed && Platform.OS === 'web' && { opacity: 0.7 }]}
              onPress={() => {
                if (!menu) return;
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
      </HojaQueSube>
    </Modal>
  );
}

/** Sube desde fuera de la pantalla al montarse (se vuelve a montar en cada apertura). */
function HojaQueSube({ children }: { children: ReactNode }) {
  const { height } = useWindowDimensions();
  const desplazamiento = useRef(new Animated.Value(height)).current;
  useEffect(() => {
    Animated.timing(desplazamiento, {
      toValue: 0,
      duration: 250,
      easing: Easing.out(Easing.cubic),
      useNativeDriver: Platform.OS !== 'web',
    }).start();
  }, [desplazamiento]);
  return <Animated.View style={{ transform: [{ translateY: desplazamiento }] }}>{children}</Animated.View>;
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
