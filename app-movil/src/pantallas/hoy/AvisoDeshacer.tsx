/**
 * El aviso flotante de lo que se acaba de registrar, con «Deshacer» y
 * «Ajustar». Sale ya mientras se guarda (con red lenta la pantalla no se queda
 * muda) y se va solo a los ocho segundos: es una red, no un paso mas. Con un
 * lector de pantalla se anuncia y aguanta un minuto (en ocho segundos no da
 * tiempo a llegar a «Deshacer» recorriendo la pantalla); el gesto de escape
 * de VoiceOver lo quita antes.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { router } from 'expo-router';
import { useEffect, useRef, useState } from 'react';
import { AccessibilityInfo, ActivityIndicator, Animated, Platform, Pressable, StyleSheet, Text, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { haptico } from '~/componentes/hapticos';
import { color, espacio, TACTIL, texto } from '~/tema';
import { borrarUso } from './datos';
import { fechaRelativa, hoyDelMovil, textoMomento } from './fechas';
import { avisarConAlerta } from './acciones';
import { ocultarReciente, useReciente } from './reciente';

const SEGUNDOS = 8;
const SEGUNDOS_CON_LECTOR = 60;

/** Si hay un lector de pantalla (VoiceOver, TalkBack) activo ahora mismo. */
function useLectorDePantalla(): boolean {
  const [activo, setActivo] = useState(false);
  useEffect(() => {
    let vivo = true;
    void AccessibilityInfo.isScreenReaderEnabled().then((v) => vivo && setActivo(v));
    const sub = AccessibilityInfo.addEventListener('screenReaderChanged', setActivo);
    return () => {
      vivo = false;
      sub.remove();
    };
  }, []);
  return activo;
}

export function AvisoDeshacer() {
  const reciente = useReciente();
  const margen = useSafeAreaInsets();
  const entrada = useRef(new Animated.Value(0)).current;
  const [visible, setVisible] = useState<typeof reciente>(null);
  const lector = useLectorDePantalla();

  // Se queda con el ultimo para animar la salida con su texto.
  useEffect(() => {
    if (reciente) setVisible(reciente);
    Animated.spring(entrada, {
      toValue: reciente ? 1 : 0,
      useNativeDriver: Platform.OS !== 'web',
      friction: 9,
      tension: 80,
    }).start(({ finished }) => {
      if (finished && !reciente) setVisible(null);
    });
  }, [reciente, entrada]);

  useEffect(() => {
    if (!reciente || reciente.estado === 'guardando') return;
    const t = setTimeout(() => ocultarReciente(reciente.usoId), (lector ? SEGUNDOS_CON_LECTOR : SEGUNDOS) * 1000);
    return () => clearTimeout(t);
  }, [reciente, lector]);

  // El rol 'alert' no hace que VoiceOver lea nada: se anuncia a mano, una vez
  // por registro (al quedar guardado o en cola). En Android ya lo lee TalkBack
  // por la region viva; anunciarlo tambien lo diria dos veces.
  const anunciado = useRef<string | null>(null);
  useEffect(() => {
    if (Platform.OS !== 'ios' || !reciente || reciente.estado === 'guardando' || anunciado.current === reciente.usoId) return;
    anunciado.current = reciente.usoId;
    AccessibilityInfo.announceForAccessibility(
      `${reciente.nombre} registrado${reciente.estado === 'encolado' ? ', se enviará al tener red' : ''}. Puedes deshacerlo o ajustarlo abajo.`,
    );
  }, [reciente]);

  if (!visible) return null;
  const r = reciente ?? visible;
  const guardando = r.estado === 'guardando';
  const hoy = hoyDelMovil();

  const abajo =
    // En iOS el margen es el de la pestaña (SafeAreaProvider de NativeTabs) y
    // ya incluye la barra de pestañas.
    Platform.OS === 'ios' ? margen.bottom + espacio.s : Platform.OS === 'web' ? espacio.xxl * 2 + espacio.l : espacio.l;

  async function deshacer() {
    haptico.toque();
    const resultado = await borrarUso(r.usoId, r.fecha);
    if (!resultado.ok) avisarConAlerta('No se ha podido deshacer', resultado.mensaje);
  }

  function ajustar() {
    haptico.toque();
    ocultarReciente(r.usoId);
    router.push({
      pathname: '/nuevo-uso',
      params: {
        reemplazar: r.estado === 'guardado' || r.estado === 'encolado' ? r.usoId : undefined,
        perfumeId: r.perfumeId,
        fecha: r.fecha,
        momento: r.momento,
        contextoId: r.contextoId,
        sprays: r.sprays === null ? undefined : String(r.sprays),
        duracion: r.duracionPercibida ?? undefined,
        valoracion: r.valoracionDia == null ? undefined : String(r.valoracionDia),
        comentario: r.comentario ?? undefined,
      },
    });
  }

  return (
    <Animated.View
      pointerEvents="box-none"
      style={[
        estilos.contenedor,
        {
          bottom: abajo,
          opacity: entrada,
          transform: [{ translateY: entrada.interpolate({ inputRange: [0, 1], outputRange: [40, 0] }) }],
        },
      ]}
    >
      <View
        style={estilos.aviso}
        accessibilityRole="alert"
        accessibilityLiveRegion="polite"
        onAccessibilityEscape={() => ocultarReciente(r.usoId)}
      >
        {guardando ? (
          <ActivityIndicator color={color.acento} size="small" />
        ) : (
          <Ionicons
            name={r.estado === 'encolado' ? 'cloud-offline-outline' : 'checkmark-circle'}
            size={22}
            color={r.estado === 'encolado' ? color.textoTenue : color.idTotal}
          />
        )}
        <View style={{ flex: 1, minWidth: 0 }}>
          <Text numberOfLines={1} style={[texto.cuerpo, { fontWeight: '600' }]}>
            {guardando ? 'Guardando… ' : ''}
            {r.nombre}
          </Text>
          <Text numberOfLines={1} style={[texto.tenue, { fontSize: 13 }]}>
            {r.estado === 'encolado' ? 'Se enviará al tener red · ' : ''}
            {r.fecha !== hoy ? `${fechaRelativa(r.fecha, hoy)} · ` : ''}
            {textoMomento(r.momento)} · {r.contexto}
          </Text>
        </View>
        {guardando ? null : (
          <>
            <Pressable accessibilityRole="button" onPress={ajustar} style={estilos.boton} hitSlop={4}>
              <Text style={estilos.textoBoton}>Ajustar</Text>
            </Pressable>
            <Pressable accessibilityRole="button" onPress={() => void deshacer()} style={estilos.boton} hitSlop={4}>
              <Text style={[estilos.textoBoton, { color: color.acento }]}>Deshacer</Text>
            </Pressable>
          </>
        )}
      </View>
    </Animated.View>
  );
}

const estilos = StyleSheet.create({
  contenedor: { position: 'absolute', left: espacio.m, right: espacio.m },
  aviso: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.s,
    paddingLeft: espacio.l,
    paddingRight: espacio.xs,
    minHeight: TACTIL + 12,
    backgroundColor: color.superficieAlta,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.bordeControl,
    shadowColor: '#000',
    shadowOpacity: 0.4,
    shadowRadius: 12,
    shadowOffset: { width: 0, height: 4 },
    elevation: 8,
  },
  boton: { minHeight: TACTIL, minWidth: TACTIL, paddingHorizontal: espacio.s, justifyContent: 'center' },
  textoBoton: { fontSize: 15, fontWeight: '600', color: color.texto },
});
