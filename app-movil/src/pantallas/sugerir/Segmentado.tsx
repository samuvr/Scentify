/**
 * Control segmentado (como el de iOS): opciones excluyentes en una barra.
 * Cada segmento mide al menos el area tactil minima.
 */
import { Pressable, StyleSheet, Text, View } from 'react-native';
import { haptico } from '~/componentes/hapticos';
import { color, TACTIL } from '~/tema';

export function Segmentado<T extends string>({
  opciones,
  valor,
  alCambiar,
  etiquetaAccesible,
}: {
  opciones: readonly { valor: T; titulo: string }[];
  valor: T;
  alCambiar: (v: T) => void;
  etiquetaAccesible: string;
}) {
  return (
    <View accessibilityRole="tablist" accessibilityLabel={etiquetaAccesible} style={estilos.barra}>
      {opciones.map((o) => {
        const activo = o.valor === valor;
        return (
          <Pressable
            key={o.valor}
            accessibilityRole="tab"
            accessibilityState={{ selected: activo }}
            // El toque llega hasta el borde de la barra: 48 de alto en total.
            hitSlop={{ top: 3, bottom: 3 }}
            onPress={() => {
              if (activo) return;
              haptico.seleccion();
              alCambiar(o.valor);
            }}
            style={({ pressed }) => [estilos.segmento, activo && estilos.activo, pressed && !activo && estilos.pulsado]}
          >
            <Text style={[estilos.texto, activo && estilos.textoActivo]}>{o.titulo}</Text>
          </Pressable>
        );
      })}
    </View>
  );
}

const estilos = StyleSheet.create({
  barra: {
    flexDirection: 'row',
    borderWidth: 1,
    borderColor: color.bordeControl,
    backgroundColor: color.superficie,
    padding: 2,
    gap: 2,
  },
  segmento: { flex: 1, minHeight: TACTIL - 4, alignItems: 'center', justifyContent: 'center' },
  activo: { backgroundColor: color.acento },
  pulsado: { backgroundColor: color.superficieAlta },
  texto: { fontSize: 15, fontWeight: '500', color: color.texto },
  textoActivo: { color: color.sobreAcento, fontWeight: '600' },
});
