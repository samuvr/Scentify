/**
 * Lo que la app dice sola del perfume elegido: si se parece a algo mío y si
 * aporta algo a la colección. Los contextos se suponen por los perfumes más
 * parecidos; tocándolos se corrigen y se vuelve a valorar.
 */
import { StyleSheet, Text, View } from 'react-native';
import { explicarParecido } from '@/dominio/resumen-evaluacion';
import { Cargando, ErrorConReintento } from '~/componentes/ui';
import { color, espacio, fuente, texto } from '~/tema';
import { useValoracionDeFicha, useVocabulario } from './datos';
import { SelectorChips } from './piezas';
import { COLOR_VEREDICTO } from './textos';

export function ValoracionDeFicha({
  fichaId,
  contextoIds,
  alCambiar,
}: {
  fichaId: string;
  /** Los dichos. Vacío: los que suponga el servidor. */
  contextoIds: string[];
  alCambiar: (ids: string[]) => void;
}) {
  const consulta = useValoracionDeFicha(fichaId, contextoIds);
  const vocabulario = useVocabulario();
  const v = consulta.data?.valoracion;
  const contextos = vocabulario.data?.contextos.filter((c) => !c.archivado) ?? [];

  if (!v) {
    return consulta.isError ? (
      <ErrorConReintento error={consulta.error} alReintentar={() => void consulta.refetch()} />
    ) : (
      <Cargando />
    );
  }
  const { parecidos, veredicto } = v.evaluacion;
  const elegidos = contextoIds.length > 0 ? contextoIds : v.supuesto.contextoIds;

  return (
    <View style={{ gap: espacio.l }}>
      <View
        accessibilityLiveRegion="polite"
        style={[
          estilos.veredicto,
          { borderLeftColor: COLOR_VEREDICTO[veredicto], opacity: consulta.isPlaceholderData ? 0.6 : 1 },
        ]}
      >
        <Text accessibilityRole="header" style={estilos.titulo}>
          {v.titulo}
        </Text>
        <Text style={texto.cuerpo}>{v.resumen}</Text>
        {parecidos.length > 0 ? (
          parecidos.map((p) => (
            <Text key={p.perfumeId} style={texto.cuerpo}>
              Se parece a <Text style={{ fontWeight: '700' }}>{p.nombre}</Text>, que ya tienes
              {explicarParecido(p.comunes)}.
            </Text>
          ))
        ) : (
          <Text style={texto.cuerpo}>No se parece a nada de lo que tienes.</Text>
        )}
        {v.supuesto.texto ? <Text style={[texto.tenue, { fontSize: 13 }]}>{v.supuesto.texto}</Text> : null}
      </View>

      {contextos.length > 0 ? (
        <View style={{ gap: espacio.s }}>
          <Text style={texto.tenue}>¿Para qué lo querrías? Cámbialo si no he acertado.</Text>
          <SelectorChips
            opciones={contextos.map((c) => ({ valor: c.id, titulo: c.nombre }))}
            elegidos={elegidos}
            // El último no se quita: sin ninguno se volverían a suponer.
            alCambiar={(ids) => ids.length > 0 && alCambiar(ids)}
          />
        </View>
      ) : null}
    </View>
  );
}

const estilos = StyleSheet.create({
  veredicto: { backgroundColor: color.superficie, borderLeftWidth: 4, padding: espacio.l, gap: espacio.s },
  titulo: { fontFamily: fuente.display, fontSize: 22, lineHeight: 28, color: color.texto },
});
