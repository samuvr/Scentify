/**
 * Lo que hace el KeyboardAvoidingView con `behavior="padding"`, pero midiendo
 * en la ventana: en una hoja (pageSheet o formSheet) la pantalla no empieza en
 * y=0 (hueco de la hoja y cabecera) y el de React Native se quedaba corto, y
 * el pie fijo con el botón de enviar acababa debajo del teclado. Se mide con
 * `measureInWindow` cuando el teclado sale o cambia, y otra vez al acabar su
 * animación.
 *
 * Solo en iOS: en Android la ventana ya se ajusta al teclado. `children` puede
 * ser una función que recibe si el teclado está arriba (para quitar el margen
 * inferior de la zona segura mientras tanto).
 */
import { type ReactNode, useEffect, useRef, useState } from 'react';
import {
  type HostInstance,
  Keyboard,
  type KeyboardEvent,
  LayoutAnimation,
  Platform,
  type ScrollViewInstance,
  type StyleProp,
  TextInput,
  View,
  type ViewStyle,
} from 'react-native';

export function EvitarTeclado({
  children,
  style,
  alAjustar,
}: {
  children: ReactNode | ((tecladoArriba: boolean) => ReactNode);
  style?: StyleProp<ViewStyle>;
  /** Tras abrir el hueco, con la `y` de arriba del teclado (p. ej. para `mostrarCampoEnfocado`). */
  alAjustar?: (arribaTeclado: number) => void;
}) {
  const ajustar = useRef(alAjustar);
  ajustar.current = alAjustar;
  const ref = useRef<HostInstance>(null);
  const [hueco, setHueco] = useState(0);

  useEffect(() => {
    if (Platform.OS !== 'ios') return;
    let vivo = true;
    let espera: ReturnType<typeof setTimeout> | undefined;

    const animar = (e: KeyboardEvent) => {
      if (e.duration > 0) {
        LayoutAnimation.configureNext({
          duration: Math.max(e.duration, 10),
          update: { duration: Math.max(e.duration, 10), type: LayoutAnimation.Types.keyboard },
        });
      }
    };
    const medir = (e: KeyboardEvent, conAnimacion: boolean) => {
      ref.current?.measureInWindow((_x, y, _ancho, alto) => {
        if (!vivo) return;
        const solape = Math.max(0, Math.round(y + alto - e.endCoordinates.screenY));
        setHueco((antes) => {
          if (antes === solape) return antes;
          if (conAnimacion) animar(e);
          return solape;
        });
      });
    };
    const alSalir = (e: KeyboardEvent) => {
      medir(e, true);
      clearTimeout(espera);
      espera = setTimeout(() => {
        medir(e, false);
        // Ya con la pantalla encogida, que el campo enfocado no quede tapado.
        setTimeout(() => vivo && ajustar.current?.(e.endCoordinates.screenY), 50);
      }, (e.duration || 250) + 80);
    };
    const alEsconder = (e: KeyboardEvent) => {
      clearTimeout(espera);
      animar(e);
      setHueco(0);
    };

    const subs = [
      Keyboard.addListener('keyboardWillShow', alSalir),
      Keyboard.addListener('keyboardWillChangeFrame', alSalir),
      Keyboard.addListener('keyboardWillHide', alEsconder),
    ];
    return () => {
      vivo = false;
      clearTimeout(espera);
      subs.forEach((s) => s.remove());
    };
  }, []);

  return (
    // Se mide la vista de fuera, cuyo borde inferior no cambia al abrir el hueco.
    <View ref={ref} collapsable={false} style={[{ flex: 1 }, style]}>
      <View style={{ flex: 1, paddingBottom: hueco }}>
        {typeof children === 'function' ? children(hueco > 0) : children}
      </View>
    </View>
  );
}

/**
 * Si el campo enfocado ha quedado debajo del pie fijo (o del teclado), desplaza
 * la ScrollView lo justo para dejarlo encima, con un margen.
 */
export function mostrarCampoEnfocado(
  scroll: ScrollViewInstance | null,
  pie: HostInstance | null,
  arribaTeclado: number,
  margen = 16,
) {
  const campo = TextInput.State.currentlyFocusedInput();
  if (!scroll || !campo) return;
  scroll.measureInWindow((_sx, yScroll) => {
    const conLimite = (limite: number) =>
      campo.measureInWindow((_cx, yCampo, _ancho, altoCampo) => {
        if (yCampo + altoCampo + margen <= limite) return;
        // scrollResponderScrollNativeHandleToKeyboard deja el campo encima de
        // `arribaTeclado - extra` contando desde la parte de arriba de la ScrollView.
        scroll.scrollResponderScrollNativeHandleToKeyboard(campo, yScroll + arribaTeclado - limite + margen, true);
      });
    if (pie) pie.measureInWindow((_px, yPie) => conLimite(Math.min(yPie, arribaTeclado)));
    else conLimite(arribaTeclado);
  });
}
