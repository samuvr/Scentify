/**
 * Piezas propias de Wishlist: botones de cabecera, control segmentado,
 * insignia de prioridad, selector de chips, estrellas, el editor de notas
 * (con sugerencias de las notas conocidas) y la fila de un deseo, que se
 * desliza para editar o quitar. Toda zona tactil mide al menos 48.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { memo, useMemo, useRef, useState, type ComponentProps } from 'react';
import { Platform, Pressable, StyleSheet, Text, TextInput, View, type TextInputInstance } from 'react-native';
import ReanimatedSwipeable, { type SwipeableMethods } from 'react-native-gesture-handler/ReanimatedSwipeable';
import { normalizar } from '@/dominio/texto';
import { enumerar } from '@/dominio/resumen-evaluacion';
import { haptico } from '~/componentes/hapticos';
import { FotoPerfume } from '~/componentes/ui';
import { color, espacio, fuente, TACTIL, texto } from '~/tema';
import {
  COLOR_PRIORIDAD,
  COLOR_VEREDICTO,
  formatearFecha,
  formatearPrecio,
  mesesDesde,
  NIVELES_NOTA,
  TEXTO_NIVEL_NOTA,
  TEXTO_PRIORIDAD,
} from './textos';
import type { Deseo, NivelNota, NotaConNivel, Prioridad } from './tipos';

type NombreIcono = ComponentProps<typeof Ionicons>['name'];

/* ------------------------------------------------------------- cabecera */

export function BotonCabecera({
  icono,
  etiqueta,
  alPulsar,
}: {
  icono: NombreIcono;
  etiqueta: string;
  alPulsar: () => void;
}) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={etiqueta}
      hitSlop={8}
      onPress={() => {
        haptico.toque();
        alPulsar();
      }}
      style={({ pressed }) => [estilos.botonCabecera, pressed && estilos.pulsado]}
    >
      <Ionicons name={icono} size={26} color={color.acento} />
    </Pressable>
  );
}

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
      style={({ pressed }) => [estilos.textoCabecera, (pressed || desactivado) && { opacity: 0.45 }]}
    >
      <Text style={[estilos.textoBotonCabecera, principal && { fontWeight: '700' }]}>{titulo}</Text>
    </Pressable>
  );
}

/* ----------------------------------------------------------- segmentado */

export function Segmentado<T extends string>({
  opciones,
  valor,
  alCambiar,
  etiqueta,
}: {
  opciones: readonly { valor: T; titulo: string }[];
  valor: T;
  alCambiar: (v: T) => void;
  etiqueta: string;
}) {
  return (
    <View accessibilityRole="tablist" accessibilityLabel={etiqueta} style={estilos.segmentado}>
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
            style={[estilos.segmento, activo && estilos.segmentoActivo]}
          >
            <Text style={[estilos.textoSegmento, activo && { color: color.sobreAcento }]}>{o.titulo}</Text>
          </Pressable>
        );
      })}
    </View>
  );
}

/* ------------------------------------------------------------ insignias */

export function InsigniaPrioridad({ prioridad }: { prioridad: Prioridad }) {
  const tono = COLOR_PRIORIDAD[prioridad];
  return (
    <View style={[estilos.insignia, { borderColor: tono }]}>
      <Text style={[estilos.textoInsignia, { color: tono }]}>{TEXTO_PRIORIDAD[prioridad]}</Text>
    </View>
  );
}

/* ---------------------------------------------------------------- chips */

/** Chips de seleccion multiple (estaciones, momentos, contextos). */
export function SelectorChips<T extends string>({
  opciones,
  elegidos,
  alCambiar,
}: {
  opciones: readonly { valor: T; titulo: string }[];
  elegidos: readonly T[];
  alCambiar: (nuevos: T[]) => void;
}) {
  return (
    <View style={estilos.filaChips}>
      {opciones.map((o) => {
        const activo = elegidos.includes(o.valor);
        return (
          <Pressable
            key={o.valor}
            accessibilityRole="checkbox"
            accessibilityState={{ checked: activo }}
            onPress={() => {
              haptico.seleccion();
              alCambiar(activo ? elegidos.filter((v) => v !== o.valor) : [...elegidos, o.valor]);
            }}
            style={({ pressed }) => [estilos.chip, activo && estilos.chipActivo, pressed && estilos.pulsado]}
          >
            {activo ? <Ionicons name="checkmark" size={16} color={color.sobreAcento} /> : null}
            <Text style={[estilos.textoChip, activo && { color: color.sobreAcento }]}>{o.titulo}</Text>
          </Pressable>
        );
      })}
    </View>
  );
}

/** Un chip que se quita al tocarlo (las notas ya escritas). */
function ChipQuitable({ titulo, alQuitar }: { titulo: string; alQuitar: () => void }) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={`Quitar ${titulo}`}
      onPress={() => {
        haptico.seleccion();
        alQuitar();
      }}
      style={({ pressed }) => [estilos.chip, estilos.chipActivo, pressed && estilos.pulsado]}
    >
      <Text style={[estilos.textoChip, { color: color.sobreAcento }]}>{titulo}</Text>
      <Ionicons name="close" size={16} color={color.sobreAcento} />
    </Pressable>
  );
}

/* ------------------------------------------------------------ estrellas */

export function Estrellas({ valor, alCambiar }: { valor: number | null; alCambiar: (v: number | null) => void }) {
  return (
    <View accessibilityRole="adjustable" accessibilityLabel="Valoración" style={{ flexDirection: 'row' }}>
      {[1, 2, 3, 4, 5].map((n) => {
        const llena = valor !== null && n <= valor;
        return (
          <Pressable
            key={n}
            accessibilityRole="button"
            accessibilityLabel={`${n} de 5`}
            accessibilityState={{ selected: valor === n }}
            onPress={() => {
              haptico.seleccion();
              alCambiar(valor === n ? null : n);
            }}
            style={estilos.estrella}
          >
            <Ionicons name={llena ? 'star' : 'star-outline'} size={28} color={llena ? color.acento : color.bordeControl} />
          </Pressable>
        );
      })}
    </View>
  );
}

/* --------------------------------------------------------------- notas */

/** Las notas conocidas que empiezan (o contienen) lo escrito. */
function sugerencias(escrito: string, conocidas: string[], ya: string[]): string[] {
  const q = normalizar(escrito);
  if (q.length < 2) return [];
  const usadas = new Set(ya.map(normalizar));
  const empiezan: string[] = [];
  const contienen: string[] = [];
  for (const n of conocidas) {
    const k = normalizar(n);
    if (usadas.has(k)) continue;
    if (k.startsWith(q)) empiezan.push(n);
    else if (k.includes(q)) contienen.push(n);
    if (empiezan.length >= 6) break;
  }
  return [...empiezan, ...contienen].slice(0, 6);
}

/**
 * Una lista de notas como chips, con un campo para añadir (Intro o una
 * sugerencia). Lo escrito sin confirmar se entrega con `alPendiente`, para
 * que cuente al guardar, como en la web.
 */
export function EditorListaNotas({
  notas,
  alCambiar,
  conocidas,
  marcador = 'Añadir nota…',
  etiqueta,
  alPendiente,
}: {
  notas: string[];
  alCambiar: (n: string[]) => void;
  conocidas: string[];
  marcador?: string;
  /** Lo que lee el lector de pantalla (el placeholder deja de leerse en cuanto hay texto). */
  etiqueta: string;
  alPendiente?: (texto: string) => void;
}) {
  const [escrito, setEscrito] = useState('');
  const campo = useRef<TextInputInstance>(null);
  const propuestas = useMemo(() => sugerencias(escrito, conocidas, notas), [escrito, conocidas, notas]);

  const añadir = (nombre: string) => {
    const limpio = nombre.trim();
    setEscrito('');
    alPendiente?.('');
    if (!limpio || notas.some((n) => normalizar(n) === normalizar(limpio))) return;
    haptico.seleccion();
    alCambiar([...notas, limpio]);
  };

  return (
    <View style={{ gap: espacio.s }}>
      {notas.length > 0 ? (
        <View style={estilos.filaChips}>
          {notas.map((n) => (
            <ChipQuitable key={n} titulo={n} alQuitar={() => alCambiar(notas.filter((o) => o !== n))} />
          ))}
        </View>
      ) : null}
      <TextInput
        ref={campo}
        value={escrito}
        onChangeText={(t) => {
          setEscrito(t);
          alPendiente?.(t);
        }}
        onSubmitEditing={() => {
          añadir(escrito);
          campo.current?.focus();
        }}
        submitBehavior="submit"
        // Intro añade la nota y el teclado sigue abierto: ni «Hecho» ni «Siguiente» en iOS.
        returnKeyType={Platform.OS === 'ios' ? 'default' : 'next'}
        accessibilityLabel={etiqueta}
        accessibilityHint="Escribe una nota y pulsa Intro para añadirla"
        autoCapitalize="none"
        autoCorrect={false}
        placeholder={marcador}
        placeholderTextColor={color.textoTenue}
        selectionColor={color.acento}
        keyboardAppearance="dark"
        style={estilos.campo}
      />
      {propuestas.length > 0 ? (
        <View style={estilos.filaChips}>
          {propuestas.map((p) => (
            <Pressable
              key={p}
              accessibilityRole="button"
              accessibilityLabel={`Añadir ${p}`}
              onPress={() => añadir(p)}
              style={({ pressed }) => [estilos.chip, pressed && estilos.pulsado]}
            >
              <Ionicons name="add" size={16} color={color.acento} />
              <Text style={estilos.textoChip}>{p}</Text>
            </Pressable>
          ))}
        </View>
      ) : null}
    </View>
  );
}

/** La piramide: salida, corazon y fondo, cada una con su lista. */
export function EditorPiramide({
  notas,
  alCambiar,
  conocidas,
  alPendiente,
}: {
  notas: NotaConNivel[];
  alCambiar: (n: NotaConNivel[]) => void;
  conocidas: string[];
  /** Lo escrito sin confirmar en cada nivel. */
  alPendiente?: (nivel: NivelNota, texto: string) => void;
}) {
  return (
    <View style={{ gap: espacio.l }}>
      {NIVELES_NOTA.map((nivel) => (
        <View key={nivel} style={{ gap: espacio.xs }}>
          <Text style={texto.tenue}>{TEXTO_NIVEL_NOTA[nivel]}</Text>
          <EditorListaNotas
            notas={notas.filter((n) => n.nivel === nivel).map((n) => n.nombre)}
            conocidas={conocidas}
            marcador={`Nota de ${TEXTO_NIVEL_NOTA[nivel].toLowerCase()}…`}
            etiqueta={`Notas de ${TEXTO_NIVEL_NOTA[nivel].toLowerCase()}`}
            alPendiente={alPendiente ? (t) => alPendiente(nivel, t) : undefined}
            alCambiar={(lista) =>
              alCambiar([
                ...notas.filter((n) => n.nivel !== nivel),
                ...lista.map((nombre) => ({ nombre, nivel })),
              ].sort((a, b) => NIVELES_NOTA.indexOf(a.nivel) - NIVELES_NOTA.indexOf(b.nivel)))
            }
          />
        </View>
      ))}
    </View>
  );
}

/* ---------------------------------------------------------- fila deseo */

function AccionDeslizable({
  icono,
  titulo,
  fondo,
  alPulsar,
}: {
  icono: NombreIcono;
  titulo: string;
  fondo: string;
  alPulsar: () => void;
}) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={titulo}
      onPress={alPulsar}
      style={[estilos.accionDeslizable, { backgroundColor: fondo }]}
    >
      <Ionicons name={icono} size={22} color={color.texto} />
      <Text style={estilos.textoAccionDeslizable} numberOfLines={1} maxFontSizeMultiplier={1.6}>
        {titulo}
      </Text>
    </Pressable>
  );
}

export const FilaDeseo = memo(function FilaDeseo({
  deseo,
  alPulsar,
  alEditar,
  alQuitar,
  alEvaluar,
}: {
  deseo: Deseo;
  alPulsar: (d: Deseo) => void;
  alEditar: (d: Deseo) => void;
  alQuitar: (d: Deseo) => void;
  alEvaluar: (d: Deseo) => void;
}) {
  const deslizable = useRef<SwipeableMethods>(null);
  const meses = mesesDesde(deseo.creadoEn);
  const detalle = [
    deseo.precioObjetivo ? `Hasta ${formatearPrecio(deseo.precioObjetivo)}` : null,
    `desde ${formatearFecha(deseo.creadoEn)}`,
    meses >= 3 ? `lleva ${meses} meses ahí` : null,
  ]
    .filter(Boolean)
    .join(' · ');

  const contenido = (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={`${deseo.nombre}, ${deseo.marca}. ${TEXTO_PRIORIDAD[deseo.prioridad]}`}
      accessibilityHint="Abre las acciones"
      onPress={() => alPulsar(deseo)}
      onLongPress={() => alPulsar(deseo)}
      android_ripple={{ color: color.superficieAlta }}
      style={({ pressed }) => [estilos.fila, pressed && Platform.OS === 'ios' && { backgroundColor: color.superficieAlta }]}
    >
      <View style={estilos.filaCabecera}>
        <FotoPerfume url={deseo.fotoUrl} nombre={deseo.nombre} tamano={52} />
        <View style={{ flex: 1, gap: 2 }}>
          <Text style={estilos.nombre} numberOfLines={2}>
            {deseo.nombre}
          </Text>
          <Text style={texto.tenue} numberOfLines={1}>
            {deseo.marca}
          </Text>
        </View>
        <InsigniaPrioridad prioridad={deseo.prioridad} />
      </View>
      <Text style={texto.tenue}>{detalle}</Text>
      {deseo.notas ? (
        <Text style={texto.cuerpo} numberOfLines={3}>
          {deseo.notas}
        </Text>
      ) : null}
      {deseo.valoracion ? (
        <View style={[estilos.valoracion, { borderLeftColor: COLOR_VEREDICTO[deseo.valoracion.veredicto] }]}>
          <Text style={[texto.cuerpo, { fontWeight: '600' }]}>{deseo.valoracion.titulo}</Text>
          <Text style={[texto.tenue, { fontSize: 14 }]} numberOfLines={3}>
            {deseo.valoracion.parecidos.length > 0
              ? `Se parece a ${enumerar(deseo.valoracion.parecidos.map((p) => p.nombre))}, que ya tienes.`
              : deseo.valoracion.resumen}
          </Text>
        </View>
      ) : deseo.fichaId ? null : (
        <Text style={[texto.tenue, { fontSize: 14 }]}>
          Edítalo y elígelo del catálogo para saber si merece la pena.
        </Text>
      )}
      <Pressable
        accessibilityRole="button"
        onPress={() => {
          haptico.toque();
          alEvaluar(deseo);
        }}
        hitSlop={4}
        style={({ pressed }) => [estilos.enlaceEvaluar, pressed && estilos.pulsado]}
      >
        <Ionicons name="scale-outline" size={18} color={color.acento} />
        <Text style={estilos.textoEnlace}>¿Merece la pena?</Text>
      </Pressable>
    </Pressable>
  );

  return (
    <ReanimatedSwipeable
      ref={deslizable}
      friction={2}
      rightThreshold={40}
      overshootRight={false}
      renderRightActions={() => (
        <View style={{ flexDirection: 'row' }}>
          <AccionDeslizable
            icono="create-outline"
            titulo="Editar"
            fondo={color.superficieAlta}
            alPulsar={() => {
              deslizable.current?.close();
              alEditar(deseo);
            }}
          />
          <AccionDeslizable
            icono="trash-outline"
            titulo="Quitar"
            fondo="#8a3a2e"
            alPulsar={() => {
              deslizable.current?.close();
              alQuitar(deseo);
            }}
          />
        </View>
      )}
    >
      {contenido}
    </ReanimatedSwipeable>
  );
});

/* -------------------------------------------------------------- estilos */

const estilos = StyleSheet.create({
  pulsado: { opacity: 0.7 },
  botonCabecera: { minWidth: TACTIL - 8, minHeight: TACTIL - 8, alignItems: 'center', justifyContent: 'center' },
  textoCabecera: { minHeight: TACTIL - 8, justifyContent: 'center', paddingHorizontal: espacio.xs },
  textoBotonCabecera: { fontSize: 17, color: color.acento },
  segmentado: {
    flexDirection: 'row',
    borderWidth: 1,
    borderColor: color.bordeControl,
  },
  segmento: { flex: 1, minHeight: TACTIL, alignItems: 'center', justifyContent: 'center', paddingHorizontal: espacio.s },
  segmentoActivo: { backgroundColor: color.acento },
  textoSegmento: { fontSize: 15, fontWeight: '600', color: color.texto },
  insignia: { borderWidth: 1, paddingHorizontal: espacio.s, paddingVertical: 3 },
  textoInsignia: { fontSize: 11, fontWeight: '700', letterSpacing: 0.6, textTransform: 'uppercase' },
  filaChips: { flexDirection: 'row', flexWrap: 'wrap', gap: espacio.s },
  chip: {
    minHeight: TACTIL,
    paddingHorizontal: espacio.m,
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.xs,
    borderWidth: 1,
    borderColor: color.bordeControl,
  },
  chipActivo: { backgroundColor: color.acento, borderColor: color.acento },
  textoChip: { fontSize: 15, color: color.texto },
  estrella: { width: TACTIL, height: TACTIL, alignItems: 'center', justifyContent: 'center' },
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
  valoracion: { borderLeftWidth: 3, paddingLeft: espacio.m, paddingVertical: 2, gap: 2 },
  fila: {
    backgroundColor: color.superficie,
    paddingHorizontal: espacio.l,
    paddingTop: espacio.l,
    paddingBottom: espacio.xs,
    gap: espacio.s,
  },
  filaCabecera: { flexDirection: 'row', alignItems: 'flex-start', gap: espacio.m },
  nombre: { fontFamily: fuente.display, fontSize: 19, lineHeight: 24, color: color.texto },
  enlaceEvaluar: {
    minHeight: TACTIL,
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.s,
    alignSelf: 'flex-start',
  },
  textoEnlace: { fontSize: 15, fontWeight: '600', color: color.acento },
  accionDeslizable: { minWidth: 84, paddingHorizontal: espacio.s, alignItems: 'center', justifyContent: 'center', gap: espacio.xs },
  textoAccionDeslizable: { fontSize: 13, fontWeight: '600', color: color.texto },
});
