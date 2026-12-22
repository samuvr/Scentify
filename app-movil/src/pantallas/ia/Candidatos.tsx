/** Fichas del catálogo que podrían ser el perfume. Ninguna viene elegida. */
import { useState } from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';
import { haptico } from '~/componentes/hapticos';
import { Boton } from '~/componentes/ui';
import { FotoFrasco } from '~/pantallas/coleccion/piezas';
import { color, espacio, TACTIL, texto } from '~/tema';
import type { Candidato } from './datos';

/** Los más probables; el resto son otras versiones de la línea. */
const A_LA_VISTA = 3;

export function Candidatos({
  candidatos,
  ocupado,
  elegir,
  verMio,
}: {
  candidatos: Candidato[];
  ocupado: boolean;
  elegir: (c: Candidato) => void;
  /** Al tocar uno que ya tengo. Sin él, se elige como los demás. */
  verMio?: (perfumeId: string) => void;
}) {
  const [todos, setTodos] = useState(false);
  const visibles = todos ? candidatos : candidatos.slice(0, A_LA_VISTA);
  return (
    <View>
      {visibles.map((c) => {
        const mio = verMio ? c.miPerfumeId : null;
        const detalle = [c.marca, c.concentracion, c.anioLanzamiento].filter(Boolean).join(' · ');
        const aviso = c.porColor ? 'Por el color del frasco.' : !c.igual ? 'Parecido: puede ser otra versión.' : null;
        const accion = mio ? 'Ya lo tienes' : 'Es este';
        return (
          <Pressable
            key={c.id}
            accessibilityRole="button"
            accessibilityLabel={[c.nombre, detalle, aviso, accion].filter(Boolean).join('. ')}
            disabled={ocupado}
            onPress={() => {
              haptico.seleccion();
              if (mio && verMio) verMio(mio);
              else elegir(c);
            }}
            style={({ pressed }) => [estilos.fila, (pressed || ocupado) && { opacity: 0.6 }]}
          >
            <FotoFrasco url={c.fotoUrl} nombre={c.nombre} ancho={48} alto={64} />
            <View style={{ flex: 1, gap: 2 }}>
              <Text style={texto.cuerpo} numberOfLines={2}>
                {c.nombre}
              </Text>
              <Text style={texto.tenue} numberOfLines={1}>
                {detalle}
              </Text>
              {aviso ? <Text style={[texto.tenue, { fontSize: 13 }]}>{aviso}</Text> : null}
            </View>
            <Text style={{ color: color.acento, fontSize: 15 }}>{accion}</Text>
          </Pressable>
        );
      })}
      {!todos && candidatos.length > A_LA_VISTA ? (
        <Boton
          titulo={`Ver más versiones (${candidatos.length - A_LA_VISTA})`}
          variante="fantasma"
          alPulsar={() => setTodos(true)}
        />
      ) : null}
    </View>
  );
}

const estilos = StyleSheet.create({
  fila: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.m,
    minHeight: TACTIL,
    paddingVertical: espacio.s,
  },
});
