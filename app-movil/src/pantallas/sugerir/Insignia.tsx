/**
 * La idoneidad en una insignia: siempre el porcentaje con su etiqueta en
 * texto (nunca el numero solo), con el color de la escala como tinte.
 */
import { StyleSheet, Text, View } from 'react-native';
import type { Idoneidad } from '@/dominio/idoneidad';
import { color } from '~/tema';

const TONO: Record<number, string> = {
  100: color.idTotal,
  67: color.idAlta,
  33: color.idParcial,
  0: color.idNula,
};

export function InsigniaIdoneidad({ idoneidad }: { idoneidad: Pick<Idoneidad, 'pct' | 'etiqueta'> }) {
  const tono = TONO[idoneidad.pct] ?? color.idNula;
  return (
    <View
      accessible
      accessibilityLabel={`Idoneidad ${idoneidad.pct}%, ${idoneidad.etiqueta}`}
      style={[estilos.insignia, { backgroundColor: `${tono}26` }]}
    >
      <Text style={[estilos.texto, { color: tono }]}>
        {idoneidad.pct}% · {idoneidad.etiqueta}
      </Text>
    </View>
  );
}

const estilos = StyleSheet.create({
  insignia: { paddingHorizontal: 8, paddingVertical: 4, alignSelf: 'flex-start' },
  texto: { fontSize: 13, fontWeight: '600' },
});
