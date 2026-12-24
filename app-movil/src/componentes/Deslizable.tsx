/**
 * Una fila que se desliza hacia la izquierda y descubre sus acciones. Con
 * PanResponder y Animated, que ya trae React Native: hacerlo con Gesture
 * Handler y Reanimated costaba una cuarta parte del JavaScript de la app.
 */
import { useMemo, useRef, useState, type ReactNode } from 'react';
import { Animated, PanResponder, Pressable, StyleSheet, View } from 'react-native';
import { empiezaADeslizar, posicion, quedaAbierta } from './deslizar';

export function Deslizable({
  acciones,
  children,
}: {
  /** Lo que queda debajo, a la derecha. `cerrar` devuelve la fila a su sitio. */
  acciones: (cerrar: () => void) => ReactNode;
  children: ReactNode;
}) {
  const [x] = useState(() => new Animated.Value(0));
  const [abierta, setAbierta] = useState(false);
  /** Lo mismo que `abierta`, pero al dia para el gesto, que no se vuelve a crear. */
  const estaAbierta = useRef(false);
  const ancho = useRef(0);

  const { gesto, cerrar } = useMemo(() => {
    const mover = (abrir: boolean, velocidad = 0) => {
      estaAbierta.current = abrir;
      setAbierta(abrir);
      Animated.spring(x, {
        toValue: abrir ? -ancho.current : 0,
        velocity: velocidad,
        bounciness: 0,
        overshootClamping: true,
        useNativeDriver: true,
      }).start();
    };
    return {
      cerrar: () => mover(false),
      gesto: PanResponder.create({
        onMoveShouldSetPanResponder: (_, g) => empiezaADeslizar(g.dx, g.dy, estaAbierta.current),
        // Una vez que se desliza, la lista no se lleva el gesto.
        onPanResponderTerminationRequest: () => false,
        onPanResponderMove: (_, g) => x.setValue(posicion(g.dx, estaAbierta.current, ancho.current)),
        onPanResponderRelease: (_, g) => mover(quedaAbierta(g.dx, g.vx, estaAbierta.current), g.vx),
        onPanResponderTerminate: () => mover(estaAbierta.current),
      }),
    };
  }, [x]);

  return (
    <View style={estilos.fila} {...gesto.panHandlers}>
      <View
        style={estilos.acciones}
        // Cerrada no se ven: que el lector de pantalla tampoco las lea.
        accessibilityElementsHidden={!abierta}
        importantForAccessibility={abierta ? 'auto' : 'no-hide-descendants'}
        onLayout={(e) => {
          ancho.current = e.nativeEvent.layout.width;
          // Si crecen con la fila abierta (otro tamaño de letra), se recoloca.
          if (estaAbierta.current) x.setValue(-ancho.current);
        }}
      >
        {acciones(cerrar)}
      </View>
      <Animated.View style={{ transform: [{ translateX: x }] }}>
        {children}
        {/* Abierta, tocar la fila solo la cierra. */}
        {abierta ? (
          <Pressable
            accessibilityRole="button"
            accessibilityLabel="Cerrar las acciones"
            onPress={cerrar}
            style={StyleSheet.absoluteFill}
          />
        ) : null}
      </Animated.View>
    </View>
  );
}

const estilos = StyleSheet.create({
  fila: { overflow: 'hidden' },
  acciones: { position: 'absolute', top: 0, bottom: 0, right: 0, flexDirection: 'row' },
});
