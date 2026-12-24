/**
 * Lo unico que se pregunta: para cuando (hoy o mañana), momento y contexto.
 * Mas la estacion, que siempre se puede sobrescribir. Con un contexto
 * atemporal (el gimnasio) el momento y la estacion no cuentan, y no se
 * enseñan.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { useState } from 'react';
import { LayoutAnimation, Platform, Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { Chip, Etiqueta, FilaChips } from '~/componentes/ui';
import { haptico } from '~/componentes/hapticos';
import { color, espacio, TACTIL } from '~/tema';
import { admiteMomento, contextosDelMomento } from '@/dominio/contextos';
import { Segmentado } from './Segmentado';
import { ESTACIONES, NOMBRE_ESTACION, type Estacion, type Momento, type PeticionSugerir, type RespuestaRecomendacion } from './tipos';

const PARA = [
  { valor: 'hoy', titulo: 'Hoy' },
  { valor: 'manana', titulo: 'Mañana' },
] as const;

const MOMENTOS = [
  { valor: 'DIA', titulo: 'Día' },
  { valor: 'NOCHE', titulo: 'Noche' },
] as const;

function animar() {
  if (Platform.OS !== 'web') LayoutAnimation.configureNext(LayoutAnimation.Presets.easeInEaseOut);
}

export function SelectorPeticion({
  datos,
  alCambiar,
}: {
  datos: RespuestaRecomendacion;
  alCambiar: (cambios: Partial<PeticionSugerir>) => void;
}) {
  const [abierto, setAbierto] = useState(false);
  const { contextos, momento, contextoElegido, estacionesCompatibles } = datos;
  const atemporal = contextoElegido?.atemporal ?? false;
  const sobrescrita = datos.estacionesForzadas !== null;
  const visibles = contextosDelMomento(contextos, momento);

  function cambiarMomento(m: Momento) {
    // Si el contexto elegido no existe en ese momento (Oficina y pasar a
    // Noche), se suelta y manda el habitual del momento.
    const elegido = contextos.find((c) => c.id === contextoElegido?.id);
    animar();
    alCambiar({ momento: m, ...(elegido && !admiteMomento(elegido, m) ? { contextoId: null } : {}) });
  }

  function alternarEstacion(e: Estacion) {
    const actuales = new Set(estacionesCompatibles);
    if (actuales.has(e)) actuales.delete(e);
    else actuales.add(e);
    alCambiar({ estaciones: actuales.size > 0 ? ESTACIONES.filter((x) => actuales.has(x)) : null });
  }

  return (
    <View style={estilos.bloque}>
      {/* Para cuando y momento, lado a lado: lo que mas se toca, arriba y compacto. */}
      <View style={estilos.fila}>
        <View style={{ flex: 1 }}>
          <Segmentado
            etiquetaAccesible="Para cuándo"
            opciones={PARA}
            // Lo demas (momento, contexto, estacion a mano) se conserva.
            valor={datos.paraManana ? 'manana' : 'hoy'}
            alCambiar={(v) => alCambiar({ manana: v === 'manana' })}
          />
        </View>
        {atemporal ? null : (
          <View style={{ flex: 1 }}>
            <Segmentado etiquetaAccesible="Momento" opciones={MOMENTOS} valor={momento} alCambiar={cambiarMomento} />
          </View>
        )}
      </View>

      <View style={estilos.grupo}>
        <Etiqueta>Contexto</Etiqueta>
        {visibles.length > 0 ? (
          <ScrollView
            horizontal
            showsHorizontalScrollIndicator={false}
            style={estilos.carril}
            contentContainerStyle={estilos.contenidoCarril}
          >
            {visibles.map((c) => (
              <Chip
                key={c.id}
                titulo={c.nombre}
                activo={contextoElegido?.id === c.id}
                alPulsar={() => {
                  if (contextoElegido?.id === c.id) return;
                  animar();
                  alCambiar({ contextoId: c.id });
                }}
              />
            ))}
          </ScrollView>
        ) : (
          <Text style={estilos.tenue}>No hay contextos para este momento.</Text>
        )}
      </View>

      {atemporal ? null : (
        <View>
          <Pressable
            accessibilityRole="button"
            accessibilityState={{ expanded: abierto }}
            accessibilityHint="Cambiar la estación a mano"
            onPress={() => {
              haptico.seleccion();
              animar();
              setAbierto((v) => !v);
            }}
            style={({ pressed }) => [estilos.filaEstacion, pressed && { opacity: 0.7 }]}
          >
            <Text style={estilos.textoEstacion}>
              <Text style={estilos.tenue}>Estación  </Text>
              {estacionesCompatibles.map((e) => NOMBRE_ESTACION[e]).join(' + ') || '—'}
              {sobrescrita ? <Text style={estilos.tenue}>  (a mano)</Text> : null}
            </Text>
            <Ionicons name={abierto ? 'chevron-up' : 'chevron-down'} size={18} color={color.textoTenue} />
          </Pressable>

          {abierto ? (
            <View style={{ gap: espacio.m, paddingTop: espacio.s }}>
              <FilaChips>
                {ESTACIONES.map((e) => (
                  <Chip
                    key={e}
                    titulo={NOMBRE_ESTACION[e]}
                    activo={estacionesCompatibles.includes(e)}
                    alPulsar={() => alternarEstacion(e)}
                  />
                ))}
              </FilaChips>
              {sobrescrita ? (
                <Pressable
                  accessibilityRole="button"
                  onPress={() => {
                    haptico.seleccion();
                    alCambiar({ estaciones: null });
                  }}
                  style={({ pressed }) => [estilos.enlace, pressed && { opacity: 0.7 }]}
                >
                  <Ionicons name="arrow-undo" size={16} color={color.acento} />
                  <Text style={estilos.textoEnlace}>
                    Volver a la propuesta ({datos.estacion.estaciones.map((e) => NOMBRE_ESTACION[e]).join(' + ')})
                  </Text>
                </Pressable>
              ) : null}
            </View>
          ) : null}
        </View>
      )}
    </View>
  );
}

const estilos = StyleSheet.create({
  bloque: { gap: espacio.l },
  grupo: { gap: espacio.s },
  fila: { flexDirection: 'row', gap: espacio.s },
  // El carril llega hasta los bordes de la pantalla, como en las apps del sistema.
  carril: { marginHorizontal: -espacio.l },
  contenidoCarril: { paddingHorizontal: espacio.l, gap: espacio.s },
  tenue: { fontSize: 15, color: color.textoTenue },
  filaEstacion: {
    minHeight: TACTIL,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    borderTopWidth: StyleSheet.hairlineWidth,
    borderBottomWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
  },
  textoEstacion: { fontSize: 16, color: color.texto, flexShrink: 1 },
  enlace: { minHeight: TACTIL, flexDirection: 'row', alignItems: 'center', gap: espacio.s },
  textoEnlace: { fontSize: 15, color: color.acento, fontWeight: '500', flexShrink: 1 },
});
