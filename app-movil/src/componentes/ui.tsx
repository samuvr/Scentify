/**
 * Piezas basicas con la identidad de Scentify: canto vivo, oscuro calido,
 * acento ambar solo en la accion principal y en lo seleccionado. Toda zona
 * tactil mide al menos 48 de alto.
 */
import { Image } from 'expo-image';
import { useEffect, useState, type ComponentRef, type ReactNode, type Ref } from 'react';
import {
  AccessibilityInfo,
  ActivityIndicator,
  Pressable,
  RefreshControl,
  ScrollView,
  StyleSheet,
  Text,
  TextInput,
  View,
  type StyleProp,
  type TextInputProps,
  type TextStyle,
  type ViewStyle,
} from 'react-native';
import { SafeAreaView, type Edge } from 'react-native-safe-area-context';
import { urlAbsoluta } from '~/api/cliente';
import { leerToken, tokenLeido } from '~/sesion/token';
import { color, espacio, TACTIL, texto } from '~/tema';
import { haptico } from './hapticos';

/* ---------------------------------------------------------------- textos */

export function Titulo({ children, style }: { children: ReactNode; style?: StyleProp<TextStyle> }) {
  return (
    <Text accessibilityRole="header" style={[texto.titulo, style]}>
      {children}
    </Text>
  );
}

export function Subtitulo({ children, style }: { children: ReactNode; style?: StyleProp<TextStyle> }) {
  return (
    <Text accessibilityRole="header" style={[texto.subtitulo, style]}>
      {children}
    </Text>
  );
}

export function Etiqueta({ children, style }: { children: ReactNode; style?: StyleProp<TextStyle> }) {
  return <Text style={[texto.etiqueta, style]}>{children}</Text>;
}

export function Parrafo({
  children,
  tenue,
  style,
  lineas,
}: {
  children: ReactNode;
  tenue?: boolean;
  style?: StyleProp<TextStyle>;
  lineas?: number;
}) {
  return (
    <Text numberOfLines={lineas} style={[tenue ? texto.tenue : texto.cuerpo, style]}>
      {children}
    </Text>
  );
}

/* -------------------------------------------------------------- pantalla */

/**
 * Pantalla con scroll, margen seguro y «tirar para refrescar». Sin
 * `alRefrescar` no hay gesto de refresco.
 */
export function Pantalla({
  children,
  alRefrescar,
  refrescando = false,
  bordes = ['top'],
  sinScroll,
  pie,
}: {
  children: ReactNode;
  alRefrescar?: () => void;
  refrescando?: boolean;
  bordes?: Edge[];
  sinScroll?: boolean;
  /** Fijo abajo, fuera del scroll (p. ej. el boton de guardar). */
  pie?: ReactNode;
}) {
  return (
    <SafeAreaView edges={bordes} style={estilos.pantalla}>
      {sinScroll ? (
        <View style={[estilos.contenido, { flex: 1 }]}>{children}</View>
      ) : (
        <ScrollView
          contentContainerStyle={estilos.contenido}
          keyboardShouldPersistTaps="handled"
          keyboardDismissMode="interactive"
          refreshControl={
            alRefrescar ? (
              <RefreshControl
                refreshing={refrescando}
                onRefresh={alRefrescar}
                tintColor={color.acento}
                colors={[color.acento]}
                progressBackgroundColor={color.superficieAlta}
              />
            ) : undefined
          }
        >
          {children}
        </ScrollView>
      )}
      {pie ? <View style={estilos.pie}>{pie}</View> : null}
    </SafeAreaView>
  );
}

export function Seccion({ titulo, children, accion }: { titulo?: string; children: ReactNode; accion?: ReactNode }) {
  return (
    <View style={{ gap: espacio.m }}>
      {titulo || accion ? (
        <View style={estilos.cabeceraSeccion}>
          {titulo ? <Etiqueta>{titulo}</Etiqueta> : <View />}
          {accion}
        </View>
      ) : null}
      {children}
    </View>
  );
}

export function Tarjeta({
  children,
  alPulsar,
  style,
  etiquetaAccesible,
}: {
  children: ReactNode;
  alPulsar?: () => void;
  style?: StyleProp<ViewStyle>;
  etiquetaAccesible?: string;
}) {
  if (!alPulsar) return <View style={[estilos.tarjeta, style]}>{children}</View>;
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={etiquetaAccesible}
      // Sin haptico: abrir una tarjeta es navegar, no confirmar nada.
      onPress={alPulsar}
      style={({ pressed }) => [estilos.tarjeta, pressed && estilos.pulsado, style]}
    >
      {children}
    </Pressable>
  );
}

/* --------------------------------------------------------------- botones */

type Variante = 'primario' | 'secundario' | 'fantasma' | 'peligro';

export function Boton({
  titulo,
  alPulsar,
  variante = 'primario',
  cargando,
  desactivado,
  style,
  icono,
}: {
  titulo: string;
  alPulsar: () => void;
  variante?: Variante;
  cargando?: boolean;
  desactivado?: boolean;
  style?: StyleProp<ViewStyle>;
  icono?: ReactNode;
}) {
  const inactivo = desactivado || cargando;
  return (
    <Pressable
      accessibilityRole="button"
      // Con `cargando` el texto se cambia por el indicador: la etiqueta
      // mantiene el nombre del boton para VoiceOver/TalkBack.
      accessibilityLabel={titulo}
      accessibilityState={{ disabled: !!inactivo, busy: !!cargando }}
      disabled={inactivo}
      // Sin haptico al pulsar: se reserva para confirmar el resultado
      // (haptico.exito/error), y asi no vibra dos veces por accion.
      onPress={alPulsar}
      style={({ pressed }) => [
        estilos.boton,
        estilos[variante],
        pressed && estilos.pulsado,
        inactivo && { opacity: 0.5 },
        style,
      ]}
    >
      {cargando ? (
        <ActivityIndicator color={variante === 'primario' ? color.sobreAcento : color.acento} />
      ) : (
        <View style={estilos.filaBoton}>
          {icono}
          <Text style={[estilos.textoBoton, variante === 'primario' && { color: color.sobreAcento }, variante === 'peligro' && { color: color.idNula }]}>
            {titulo}
          </Text>
        </View>
      )}
    </Pressable>
  );
}

export function Chip({
  titulo,
  activo,
  alPulsar,
}: {
  titulo: string;
  activo?: boolean;
  alPulsar: () => void;
}) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityState={{ selected: !!activo }}
      onPress={() => {
        haptico.seleccion();
        alPulsar();
      }}
      style={({ pressed }) => [estilos.chip, activo && estilos.chipActivo, pressed && estilos.pulsado]}
    >
      <Text style={[estilos.textoChip, activo && { color: color.sobreAcento }]}>{titulo}</Text>
    </Pressable>
  );
}

export function FilaChips({ children }: { children: ReactNode }) {
  return <View style={estilos.filaChips}>{children}</View>;
}

/* ---------------------------------------------------------------- campos */

export function Campo({
  etiqueta,
  error,
  style,
  ref,
  ...props
}: TextInputProps & { etiqueta?: string; error?: string | null; ref?: Ref<ComponentRef<typeof TextInput>> }) {
  return (
    <View style={{ gap: espacio.xs }}>
      {etiqueta ? <Text style={texto.tenue}>{etiqueta}</Text> : null}
      <TextInput
        placeholderTextColor={color.textoTenue}
        selectionColor={color.acento}
        keyboardAppearance="dark"
        accessibilityLabel={etiqueta}
        style={[estilos.campo, error ? { borderColor: color.idNula } : null, style]}
        ref={ref}
        {...props}
      />
      {error ? <Text style={[texto.tenue, { color: color.idNula }]}>{error}</Text> : null}
    </View>
  );
}

/* ---------------------------------------------------------------- estados */

export function Cargando() {
  return (
    <View style={estilos.centro}>
      <ActivityIndicator color={color.acento} />
    </View>
  );
}

export function Aviso({ tipo = 'info', children }: { tipo?: 'info' | 'error' | 'hecho'; children: ReactNode }) {
  const borde = tipo === 'error' ? color.idNula : tipo === 'hecho' ? color.idTotal : color.borde;
  const anunciar = tipo !== 'info';
  // El rol 'alert' no hace que VoiceOver lea nada, ni crea una region viva en
  // Android: los errores y confirmaciones se anuncian a mano al aparecer o
  // cambiar de texto.
  const textoAnuncio = typeof children === 'string' || typeof children === 'number' ? String(children) : null;
  useEffect(() => {
    if (anunciar && textoAnuncio) AccessibilityInfo.announceForAccessibility(textoAnuncio);
  }, [anunciar, textoAnuncio]);
  return (
    <View
      accessibilityRole={tipo === 'error' ? 'alert' : undefined}
      accessibilityLiveRegion={anunciar && !textoAnuncio ? 'assertive' : undefined}
      style={[estilos.aviso, { borderColor: borde }]}
    >
      <Text style={texto.cuerpo}>{children}</Text>
    </View>
  );
}

export function ErrorConReintento({ error, alReintentar }: { error: unknown; alReintentar: () => void }) {
  const mensaje = error instanceof Error ? error.message : 'Algo ha fallado.';
  return (
    <View style={{ gap: espacio.m }}>
      <Aviso tipo="error">{mensaje}</Aviso>
      <Boton titulo="Reintentar" variante="secundario" alPulsar={alReintentar} />
    </View>
  );
}

export function Vacio({ titulo, texto: cuerpo, accion }: { titulo: string; texto?: string; accion?: ReactNode }) {
  return (
    <View style={[estilos.tarjeta, { gap: espacio.s, alignItems: 'flex-start' }]}>
      <Text style={texto.subtitulo}>{titulo}</Text>
      {cuerpo ? <Text style={texto.tenue}>{cuerpo}</Text> : null}
      {accion}
    </View>
  );
}

/* ------------------------------------------------------------------- foto */

/**
 * Foto de un perfume, o un hueco con la inicial si no hay o no carga. La
 * propia del frasco se sirve por /api/v1 y pide el token (la de la ficha del
 * catalogo es publica): a esa se le pone la cabecera.
 */
export function FotoPerfume({
  url,
  nombre,
  tamano = 56,
  alto,
}: {
  url?: string | null;
  nombre: string;
  tamano?: number;
  /** Por defecto, cuadrada. */
  alto?: number;
}) {
  const conToken = Boolean(url?.startsWith('/api/v1/'));
  // Siempre desde memoria: la URL protegida puede llegar despues (otra respuesta).
  const [token, setToken] = useState<string | null | undefined>(() => tokenLeido());
  const [fallo, setFallo] = useState(false);
  useEffect(() => {
    if (!conToken || token !== undefined) return;
    let vivo = true;
    void leerToken().then((t) => vivo && setToken(t));
    return () => {
      vivo = false;
    };
  }, [conToken, token]);
  useEffect(() => setFallo(false), [url]);

  const marco = { width: tamano, height: alto ?? tamano };
  const absoluta = urlAbsoluta(url);
  if (!absoluta || fallo || (conToken && token === undefined)) {
    return (
      <View style={[estilos.hueco, marco]}>
        <Text
          // El tamaño ya depende del hueco (fijo): si escalara con la letra
          // del sistema se saldria de el.
          allowFontScaling={false}
          style={[
            texto.subtitulo,
            { color: color.textoTenue, fontSize: Math.min(tamano, alto ?? tamano) * 0.4, lineHeight: Math.min(tamano, alto ?? tamano) * 0.5 },
          ]}
        >
          {nombre.trim().charAt(0).toUpperCase()}
        </Text>
      </View>
    );
  }
  return (
    <Image
      source={{ uri: absoluta, headers: conToken && token ? { authorization: `Bearer ${token}` } : undefined }}
      style={[marco, { backgroundColor: color.superficieAlta }]}
      contentFit="cover"
      transition={150}
      cachePolicy="disk"
      onError={() => setFallo(true)}
      accessibilityIgnoresInvertColors
    />
  );
}

/* ----------------------------------------------------------------- estilos */

const estilos = StyleSheet.create({
  pantalla: { flex: 1, backgroundColor: color.fondo },
  contenido: { padding: espacio.l, gap: espacio.xl, paddingBottom: espacio.xxl * 2 },
  pie: {
    padding: espacio.l,
    borderTopWidth: StyleSheet.hairlineWidth,
    borderTopColor: color.borde,
    backgroundColor: color.fondo,
  },
  cabeceraSeccion: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' },
  tarjeta: {
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    padding: espacio.l,
    gap: espacio.s,
  },
  pulsado: { opacity: 0.7 },
  boton: {
    minHeight: TACTIL,
    paddingHorizontal: espacio.l,
    alignItems: 'center',
    justifyContent: 'center',
    borderWidth: 1,
  },
  filaBoton: { flexDirection: 'row', alignItems: 'center', gap: espacio.s },
  primario: { backgroundColor: color.acento, borderColor: color.acento },
  secundario: { backgroundColor: 'transparent', borderColor: color.bordeControl },
  fantasma: { backgroundColor: 'transparent', borderColor: 'transparent' },
  peligro: { backgroundColor: 'transparent', borderColor: color.idNula },
  textoBoton: { fontSize: 16, fontWeight: '600', color: color.texto },
  chip: {
    minHeight: TACTIL,
    paddingHorizontal: espacio.m,
    justifyContent: 'center',
    borderWidth: 1,
    borderColor: color.bordeControl,
  },
  chipActivo: { backgroundColor: color.acento, borderColor: color.acento },
  textoChip: { fontSize: 15, color: color.texto },
  filaChips: { flexDirection: 'row', flexWrap: 'wrap', gap: espacio.s },
  campo: {
    minHeight: TACTIL,
    borderWidth: 1,
    borderColor: color.bordeControl,
    backgroundColor: color.superficie,
    color: color.texto,
    paddingHorizontal: espacio.l,
    paddingVertical: espacio.m,
    fontSize: 16,
  },
  centro: { padding: espacio.xxl, alignItems: 'center', justifyContent: 'center' },
  aviso: { borderWidth: 1, padding: espacio.l, backgroundColor: color.superficie },
  hueco: {
    backgroundColor: color.superficieAlta,
    alignItems: 'center',
    justifyContent: 'center',
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
  },
});
