/**
 * Piezas de la pestaña Tú con el aspecto de los Ajustes del sistema: grupos
 * de filas con separadores finos, chevron en lo que navega, interruptores y
 * pasos (+/−) nativos. Canto vivo y los colores del tema, como el resto.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { Children, Fragment, isValidElement, type ComponentProps, type ReactNode } from 'react';
import { Platform, Pressable, RefreshControl, ScrollView, StyleSheet, Switch, Text, View } from 'react-native';
import { haptico } from '~/componentes/hapticos';
import { color, espacio, TACTIL, texto } from '~/tema';

export type NombreIcono = ComponentProps<typeof Ionicons>['name'];

/* ---------------------------------------------------------------- lienzo */

/**
 * El scroll de cada pantalla de la pila: deja que el titulo grande se
 * recoja al bajar (iOS) y, con `alRefrescar`, tira para refrescar.
 */
export function Lienzo({
  children,
  alRefrescar,
  refrescando = false,
}: {
  children: ReactNode;
  alRefrescar?: () => void;
  refrescando?: boolean;
}) {
  return (
    <ScrollView
      style={{ flex: 1, backgroundColor: color.fondo }}
      contentContainerStyle={estilos.lienzo}
      contentInsetAdjustmentBehavior="automatic"
      keyboardShouldPersistTaps="handled"
      keyboardDismissMode="interactive"
      // iOS no deja sitio al teclado por su cuenta: sin esto tapa los campos
      // del final (buscador de ciudad, borrar la cuenta) y sus resultados.
      automaticallyAdjustKeyboardInsets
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
  );
}

/* ----------------------------------------------------------------- grupo */

/** Un grupo de filas con su cabecera y su nota al pie, como en Ajustes. */
export function Grupo({ titulo, pie, children }: { titulo?: string; pie?: ReactNode; children: ReactNode }) {
  const filas = Children.toArray(children).filter(isValidElement);
  return (
    <View style={{ gap: espacio.s }}>
      {titulo ? (
        // Cabecera de seccion: el rotor de VoiceOver y TalkBack salta de una a otra.
        <Text accessibilityRole="header" style={[texto.etiqueta, { paddingHorizontal: espacio.xs }]}>
          {titulo}
        </Text>
      ) : null}
      <View style={estilos.grupo}>
        {filas.map((fila, i) => (
          <Fragment key={fila.key ?? i}>
            {i > 0 ? <View style={estilos.separador} /> : null}
            {fila}
          </Fragment>
        ))}
      </View>
      {pie ? (
        typeof pie === 'string' ? (
          <Text style={[texto.tenue, { fontSize: 13, lineHeight: 18, paddingHorizontal: espacio.xs }]}>{pie}</Text>
        ) : (
          pie
        )
      ) : null}
    </View>
  );
}

/* ----------------------------------------------------------------- filas */

function Icono({ nombre, tono = color.acento }: { nombre: NombreIcono; tono?: string }) {
  return (
    <View style={estilos.icono}>
      <Ionicons name={nombre} size={20} color={tono} />
    </View>
  );
}

/**
 * Una fila: navega (chevron), abre algo fuera (flecha) o solo enseña un valor.
 * Mide al menos 48 de alto.
 */
export function Fila({
  titulo,
  subtitulo,
  valor,
  icono,
  alPulsar,
  accesorio = alPulsar ? 'chevron' : 'nada',
  destructiva,
  tonoTitulo,
  etiquetaAccesible,
  desactivada,
}: {
  titulo: string;
  subtitulo?: string | null;
  valor?: string | null;
  icono?: NombreIcono;
  alPulsar?: () => void;
  accesorio?: 'chevron' | 'externo' | 'check' | 'nada';
  destructiva?: boolean;
  tonoTitulo?: string;
  etiquetaAccesible?: string;
  desactivada?: boolean;
}) {
  const contenido = (
    <>
      {icono ? <Icono nombre={icono} tono={destructiva ? color.idNula : color.acento} /> : null}
      <View style={{ flex: 1, gap: 2 }}>
        <Text
          style={[
            texto.cuerpo,
            destructiva && { color: color.idNula },
            tonoTitulo ? { color: tonoTitulo } : null,
          ]}
        >
          {titulo}
        </Text>
        {subtitulo ? <Text style={[texto.tenue, { fontSize: 13, lineHeight: 18 }]}>{subtitulo}</Text> : null}
      </View>
      {valor ? (
        <Text style={[texto.tenue, { fontSize: 15, maxWidth: '50%', textAlign: 'right' }]} numberOfLines={2}>
          {valor}
        </Text>
      ) : null}
      {accesorio === 'chevron' ? (
        <Ionicons name="chevron-forward" size={18} color={color.textoTenue} />
      ) : accesorio === 'externo' ? (
        <Ionicons name="open-outline" size={18} color={color.textoTenue} />
      ) : accesorio === 'check' ? (
        <Ionicons name="checkmark" size={20} color={color.acento} />
      ) : null}
    </>
  );
  if (!alPulsar) {
    return (
      <View style={estilos.fila} accessible accessibilityLabel={etiquetaAccesible}>
        {contenido}
      </View>
    );
  }
  return (
    <Pressable
      accessibilityRole={accesorio === 'externo' ? 'link' : 'button'}
      // El subtitulo es contenido (marca, «Real: 2/semana»…), no una pista:
      // va en la etiqueta para que se lea aunque las pistas esten apagadas.
      accessibilityLabel={etiquetaAccesible ?? [titulo, subtitulo, valor].filter(Boolean).join(', ')}
      accessibilityState={{ disabled: !!desactivada, selected: accesorio === 'check' }}
      disabled={desactivada}
      onPress={() => {
        // Como en Ajustes: navegar no vibra; elegir una opcion, si.
        if (accesorio === 'check') haptico.seleccion();
        alPulsar();
      }}
      android_ripple={{ color: color.superficieAlta }}
      style={({ pressed }) => [estilos.fila, pressed && { backgroundColor: color.superficieAlta }, desactivada && { opacity: 0.5 }]}
    >
      {contenido}
    </Pressable>
  );
}

/** Interruptor nativo (UISwitch / Material). */
export function FilaSwitch({
  titulo,
  subtitulo,
  valor,
  alCambiar,
  desactivado,
  icono,
}: {
  titulo: string;
  subtitulo?: string | null;
  valor: boolean;
  alCambiar: (v: boolean) => void;
  desactivado?: boolean;
  icono?: NombreIcono;
}) {
  const cambiar = (v: boolean) => {
    haptico.seleccion();
    alCambiar(v);
  };
  // Toda la fila cambia el interruptor (como en Android) y el lector de
  // pantalla la lee como un solo control.
  return (
    <Pressable
      style={estilos.fila}
      onPress={() => !desactivado && cambiar(!valor)}
      disabled={desactivado}
      accessibilityRole="switch"
      accessibilityLabel={[titulo, subtitulo].filter(Boolean).join(', ')}
      accessibilityState={{ checked: valor, disabled: !!desactivado }}
    >
      {icono ? <Icono nombre={icono} /> : null}
      <View style={{ flex: 1, gap: 2 }}>
        <Text style={texto.cuerpo}>{titulo}</Text>
        {subtitulo ? <Text style={[texto.tenue, { fontSize: 13, lineHeight: 18 }]}>{subtitulo}</Text> : null}
      </View>
      <Switch
        accessible={false}
        importantForAccessibility="no-hide-descendants"
        value={valor}
        disabled={desactivado}
        onValueChange={cambiar}
        trackColor={{ false: color.superficieAlta, true: color.acento }}
        thumbColor={color.texto}
        ios_backgroundColor={color.superficieAlta}
        // En la vista web, el pulgar encendido es verde azulado si no se dice.
        {...(Platform.OS === 'web' ? ({ activeThumbColor: color.texto } as object) : {})}
      />
    </Pressable>
  );
}

/** Paso a paso (como UIStepper): para numeros pequeños, sin teclado. */
export function FilaPasos({
  titulo,
  subtitulo,
  valor,
  mostrar,
  alCambiar,
  min,
  max,
  paso = 1,
  nulable = false,
}: {
  titulo: string;
  subtitulo?: string | null;
  valor: number | null;
  /** Como se lee el valor («24 °C», «Sin decir»). */
  mostrar: string;
  alCambiar: (v: number | null) => void;
  min: number;
  max: number;
  paso?: number;
  /** Bajar del minimo deja el valor vacio (null: «sin decir», «sin tope»). */
  nulable?: boolean;
}) {
  const actual = valor ?? min - paso;
  const redondear = (n: number) => Math.round(n * 10) / 10;
  const bajar = () =>
    nulable && valor !== null && valor - paso < min ? alCambiar(null) : alCambiar(redondear(Math.max(min, actual - paso)));
  const subir = () => alCambiar(redondear(Math.min(max, valor === null ? min : actual + paso)));
  return (
    <View
      style={estilos.fila}
      accessible
      accessibilityRole="adjustable"
      accessibilityLabel={[titulo, subtitulo].filter(Boolean).join(', ')}
      accessibilityValue={{ text: mostrar }}
      accessibilityActions={[{ name: 'increment' }, { name: 'decrement' }]}
      onAccessibilityAction={(e) => (e.nativeEvent.actionName === 'increment' ? subir() : bajar())}
    >
      <View style={{ flex: 1, gap: 2 }}>
        <Text style={texto.cuerpo}>{titulo}</Text>
        {subtitulo ? <Text style={[texto.tenue, { fontSize: 13, lineHeight: 18 }]}>{subtitulo}</Text> : null}
      </View>
      <Text style={[texto.cuerpo, { fontVariant: ['tabular-nums'], minWidth: 64, textAlign: 'right' }]}>{mostrar}</Text>
      <View style={estilos.pasos}>
        <BotonPaso icono="remove" desactivado={valor === null || (!nulable && actual <= min)} alPulsar={bajar} etiqueta={`Bajar ${titulo}`} />
        <View style={estilos.separadorPasos} />
        <BotonPaso icono="add" desactivado={valor !== null && actual >= max} alPulsar={subir} etiqueta={`Subir ${titulo}`} />
      </View>
    </View>
  );
}

function BotonPaso({
  icono,
  desactivado,
  alPulsar,
  etiqueta,
}: {
  icono: NombreIcono;
  desactivado: boolean;
  alPulsar: () => void;
  etiqueta: string;
}) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={etiqueta}
      disabled={desactivado}
      hitSlop={4}
      onPress={() => {
        haptico.seleccion();
        alPulsar();
      }}
      style={({ pressed }) => [estilos.paso, pressed && { backgroundColor: color.borde }, desactivado && { opacity: 0.35 }]}
    >
      <Ionicons name={icono} size={20} color={color.texto} />
    </Pressable>
  );
}

/* --------------------------------------------------------------- graficos */

/** Barras horizontales: en acento lo que domina; el resto, neutro. */
export function Barras({ datos }: { datos: { nombre: string; usos: number }[] }) {
  const maximo = Math.max(1, ...datos.map((d) => d.usos));
  return (
    <View style={{ gap: espacio.m }}>
      {datos.map((d) => (
        <View
          key={d.nombre}
          style={{ gap: espacio.xs }}
          accessible
          accessibilityLabel={`${d.nombre}: ${d.usos} ${d.usos === 1 ? 'uso' : 'usos'}`}
        >
          <View style={{ flexDirection: 'row', justifyContent: 'space-between', gap: espacio.s }}>
            <Text style={[texto.cuerpo, { flex: 1, fontSize: 15 }]} numberOfLines={1}>
              {d.nombre}
            </Text>
            <Text style={[texto.tenue, { fontVariant: ['tabular-nums'] }]}>{d.usos}</Text>
          </View>
          <View style={estilos.pista}>
            <View
              style={{
                width: `${Math.max(2, Math.round((100 * d.usos) / maximo))}%`,
                height: '100%',
                backgroundColor: d.usos === maximo ? color.acento : color.bordeControl,
              }}
            />
          </View>
        </View>
      ))}
    </View>
  );
}

/** Barra de progreso fina (cobertura). */
export function Progreso({ pct }: { pct: number }) {
  return (
    <View style={estilos.pista} accessibilityRole="progressbar" accessibilityValue={{ min: 0, max: 100, now: pct }}>
      <View style={{ width: `${Math.min(100, Math.max(0, pct))}%`, height: '100%', backgroundColor: color.acento }} />
    </View>
  );
}

const estilos = StyleSheet.create({
  lienzo: { padding: espacio.l, gap: espacio.xl, paddingBottom: espacio.xxl * 3 },
  grupo: {
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
  },
  separador: { height: StyleSheet.hairlineWidth, backgroundColor: color.borde, marginLeft: espacio.l },
  fila: {
    minHeight: TACTIL + 4,
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.m,
    paddingHorizontal: espacio.l,
    paddingVertical: espacio.m,
  },
  icono: {
    width: 30,
    height: 30,
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: color.superficieAlta,
  },
  pasos: {
    flexDirection: 'row',
    borderWidth: 1,
    borderColor: color.bordeControl,
    backgroundColor: color.superficieAlta,
  },
  separadorPasos: { width: StyleSheet.hairlineWidth, backgroundColor: color.bordeControl },
  paso: { width: 48, height: 40, alignItems: 'center', justifyContent: 'center' },
  pista: { height: 8, backgroundColor: color.superficieAlta, overflow: 'hidden' },
});

/* ------------------------------------------------------------ segmentado */

/** Control segmentado (como el de iOS) para vistas excluyentes de una pantalla. */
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
    <View accessibilityRole="tablist" accessibilityLabel={etiquetaAccesible} style={estilosSegmentado.barra}>
      {opciones.map((o) => {
        const activo = o.valor === valor;
        return (
          <Pressable
            key={o.valor}
            accessibilityRole="tab"
            accessibilityState={{ selected: activo }}
            onPress={() => {
              if (activo) return;
              haptico.seleccion();
              alCambiar(o.valor);
            }}
            style={({ pressed }) => [
              estilosSegmentado.segmento,
              activo && { backgroundColor: color.acento },
              pressed && !activo && { backgroundColor: color.superficieAlta },
            ]}
          >
            <Text style={[estilosSegmentado.texto, activo && { color: color.sobreAcento, fontWeight: '600' }]}>{o.titulo}</Text>
          </Pressable>
        );
      })}
    </View>
  );
}

const estilosSegmentado = StyleSheet.create({
  barra: {
    flexDirection: 'row',
    borderWidth: 1,
    borderColor: color.bordeControl,
    backgroundColor: color.superficie,
    padding: 2,
    gap: 2,
  },
  segmento: { flex: 1, minHeight: TACTIL - 4, alignItems: 'center', justifyContent: 'center' },
  texto: { fontSize: 15, fontWeight: '500', color: color.texto },
});

/* ------------------------------------------------------------- cabecera */

/** «Cancelar» / «Guardar» en la cabecera de una hoja. */
export function TextoCabecera({
  titulo,
  alPulsar,
  principal,
  desactivado,
}: {
  titulo: string;
  alPulsar: () => void;
  principal?: boolean;
  desactivado?: boolean;
}) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityState={{ disabled: !!desactivado }}
      disabled={desactivado}
      hitSlop={8}
      onPress={alPulsar}
      style={({ pressed }) => [
        { minHeight: TACTIL - 4, minWidth: TACTIL, justifyContent: 'center', paddingHorizontal: espacio.xs },
        (pressed || desactivado) && { opacity: 0.45 },
      ]}
    >
      <Text style={{ color: color.acento, fontSize: 17, fontWeight: principal ? '700' : '400' }}>{titulo}</Text>
    </Pressable>
  );
}
