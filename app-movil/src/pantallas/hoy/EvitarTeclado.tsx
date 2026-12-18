/**
 * Lo que hace el KeyboardAvoidingView con `behavior="padding"`, pero midiendo
 * en la ventana. Dentro de una hoja (pageSheet o formSheet) la pantalla no
 * empieza en y=0 de la ventana (hay el hueco de la hoja y, antes de iOS 26, la
 * cabecera nativa) y el de React Native se quedaba corto: el boton del pie
 * acababa debajo del teclado. Aqui se mide con `measureInWindow` cada vez que
 * el teclado sale o cambia, y otra vez al acabar su animacion (con autoFocus
 * el teclado sube mientras la hoja aun se esta presentando).
 *
 * Solo en iOS: en Android la ventana ya se ajusta al teclado (adjustResize).
 * `children` puede ser una funcion que recibe si el teclado esta arriba (para
 * quitar el margen inferior de la zona segura mientras tanto).
 */
import { type ComponentRef, type ReactNode, useEffect, useRef, useState } from 'react';
import {
  Keyboard,
  type KeyboardEvent,
  LayoutAnimation,
  Platform,
  type StyleProp,
  View,
  type ViewStyle,
} from 'react-native';

export function EvitarTeclado({
  children,
  style,
}: {
  children: ReactNode | ((tecladoArriba: boolean) => ReactNode);
  style?: StyleProp<ViewStyle>;
}) {
  const ref = useRef<ComponentRef<typeof View>>(null);
  const [hueco, setHueco] = useState(0);

  useEffect(() => {
    if (Platform.OS !== 'ios') return;
    let vivo = true;
    let espera: ReturnType<typeof setTimeout> | undefined;

    const medir = (e: KeyboardEvent, animar: boolean) => {
      ref.current?.measureInWindow((_x, y, _ancho, alto) => {
        if (!vivo) return;
        const solape = Math.max(0, Math.round(y + alto - e.endCoordinates.screenY));
        setHueco((antes) => {
          if (antes === solape) return antes;
          if (animar && e.duration > 0) {
            LayoutAnimation.configureNext({
              duration: Math.max(e.duration, 10),
              update: { duration: Math.max(e.duration, 10), type: LayoutAnimation.Types.keyboard },
            });
          }
          return solape;
        });
      });
    };

    const alSalir = (e: KeyboardEvent) => {
      medir(e, true);
      // Al terminar la animacion (la del teclado o la de la hoja), otra vez.
      clearTimeout(espera);
      espera = setTimeout(() => medir(e, false), (e.duration || 250) + 80);
    };
    const alEsconder = (e: KeyboardEvent) => {
      clearTimeout(espera);
      if (e.duration > 0) {
        LayoutAnimation.configureNext({
          duration: Math.max(e.duration, 10),
          update: { duration: Math.max(e.duration, 10), type: LayoutAnimation.Types.keyboard },
        });
      }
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
    <View style={[{ flex: 1 }, style]}>
      {/* La medida va en una vista sin padding: su borde inferior no cambia al abrir hueco. */}
      <View ref={ref} collapsable={false} style={{ flex: 1, paddingBottom: hueco }}>
        {typeof children === 'function' ? children(hueco > 0) : children}
      </View>
    </View>
  );
}
