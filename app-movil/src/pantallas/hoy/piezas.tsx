/**
 * Piezas propias de Hoy: la idoneidad (siempre con su etiqueta y su color),
 * los selectores de valoracion, duracion y momento, y el boton de cabecera.
 * Toda zona tactil mide al menos 48.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import type { ComponentProps } from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';
import { haptico } from '~/componentes/hapticos';
import { color, espacio, TACTIL, texto } from '~/tema';
import { DURACIONES, textoMomento } from './fechas';
import type { DuracionPercibida, EjesIdoneidad, Momento } from './tipos';

/* -------------------------------------------------------------- idoneidad */

const ESCALA: Record<number, { etiqueta: string; color: string }> = {
  100: { etiqueta: 'Total', color: color.idTotal },
  67: { etiqueta: 'Alta', color: color.idAlta },
  33: { etiqueta: 'Parcial', color: color.idParcial },
  0: { etiqueta: 'Nula', color: color.idNula },
};

export function InsigniaIdoneidad({ pct }: { pct: number }) {
  const { etiqueta, color: tono } = ESCALA[pct] ?? ESCALA[0]!;
  return (
    <View
      accessible
      accessibilityLabel={`Idoneidad ${pct}%, ${etiqueta}`}
      style={[estilos.insignia, { backgroundColor: `${tono}26` }]}
    >
      <Text style={[estilos.textoInsignia, { color: tono }]}>
        {pct}% · {etiqueta}
      </Text>
    </View>
  );
}

const EJES = [
  { eje: 'momento', nombre: 'Momento' },
  { eje: 'contexto', nombre: 'Contexto' },
  { eje: 'estacion', nombre: 'Estación' },
] as const;

/** Los tres ejes con su marca: el que falla, en rojo y en negrita. */
export function DesgloseIdoneidad({ detalle, explicacion }: { detalle: EjesIdoneidad; explicacion?: string }) {
  return (
    <View style={{ gap: espacio.xs }}>
      <View style={estilos.fila}>
        {EJES.map(({ eje, nombre }) => {
          if (detalle.atemporal && eje !== 'contexto') {
            return (
              <Text key={eje} style={texto.tenue} accessibilityLabel={`${nombre}: no cuenta en este contexto`}>
                – {nombre}
              </Text>
            );
          }
          const bien = detalle[eje];
          return (
            <Text
              key={eje}
              accessibilityLabel={`${nombre}: ${bien ? 'encaja' : 'no encaja'}`}
              style={[texto.tenue, !bien && { color: color.idNula, fontWeight: '700' }]}
            >
              <Text style={{ color: bien ? color.idTotal : color.idNula }}>{bien ? '✓' : '✕'}</Text> {nombre}
            </Text>
          );
        })}
      </View>
      {explicacion ? <Text style={texto.tenue}>{explicacion}</Text> : null}
    </View>
  );
}

/* ------------------------------------------------------------- selectores */

/** Valoracion del dia de 1 a 5. Volver a tocar la elegida la quita. */
export function SelectorValoracion({
  valor,
  alCambiar,
}: {
  valor: number | null;
  alCambiar: (v: number | null) => void;
}) {
  return (
    <View style={estilos.fila} accessibilityRole="radiogroup" accessibilityLabel="Valoración del día">
      {[1, 2, 3, 4, 5].map((n) => {
        const lleno = valor !== null && valor >= n;
        return (
          <Pressable
            key={n}
            accessibilityRole="radio"
            accessibilityLabel={`${n} de 5`}
            accessibilityState={{ checked: valor === n }}
            hitSlop={2}
            onPress={() => {
              haptico.seleccion();
              alCambiar(valor === n ? null : n);
            }}
            style={({ pressed }) => [estilos.estrella, pressed && { opacity: 0.6 }]}
          >
            <Ionicons name={lleno ? 'star' : 'star-outline'} size={28} color={lleno ? color.acento : color.bordeControl} />
          </Pressable>
        );
      })}
    </View>
  );
}

export function SelectorDuracion({
  valor,
  alCambiar,
}: {
  valor: DuracionPercibida | null;
  alCambiar: (v: DuracionPercibida | null) => void;
}) {
  return (
    <View style={estilos.filaFija} accessibilityRole="radiogroup" accessibilityLabel="Duración percibida">
      {DURACIONES.map((d) => {
        const activo = valor === d.valor;
        return (
          <Pressable
            key={d.valor}
            accessibilityRole="radio"
            accessibilityLabel={d.largo}
            accessibilityState={{ checked: activo }}
            onPress={() => {
              haptico.seleccion();
              alCambiar(activo ? null : d.valor);
            }}
            style={({ pressed }) => [estilos.opcion, { flex: 1 }, activo && estilos.opcionActiva, pressed && { opacity: 0.7 }]}
          >
            {/* Cinco en una fila fija: con letra muy grande se truncarian («2-…»). */}
            <Text
              numberOfLines={1}
              maxFontSizeMultiplier={1.3}
              adjustsFontSizeToFit
              minimumFontScale={0.7}
              style={[estilos.textoOpcion, activo && { color: color.sobreAcento }]}
            >
              {d.corto}
            </Text>
          </Pressable>
        );
      })}
    </View>
  );
}

/** Control segmentado: dos o mas opciones exclusivas a lo ancho. */
export function Segmentos<T extends string>({
  opciones,
  valor,
  alCambiar,
  etiqueta,
}: {
  opciones: { valor: T; texto: string }[];
  valor: T;
  alCambiar: (v: T) => void;
  etiqueta: string;
}) {
  return (
    <View style={estilos.segmentos} accessibilityRole="radiogroup" accessibilityLabel={etiqueta}>
      {opciones.map((o) => {
        const activo = o.valor === valor;
        return (
          <Pressable
            key={o.valor}
            accessibilityRole="radio"
            accessibilityState={{ checked: activo }}
            onPress={() => {
              if (activo) return;
              haptico.seleccion();
              alCambiar(o.valor);
            }}
            style={[estilos.segmento, activo && estilos.segmentoActivo]}
          >
            <Text style={[estilos.textoOpcion, activo && { color: color.sobreAcento, fontWeight: '600' }]}>
              {o.texto}
            </Text>
          </Pressable>
        );
      })}
    </View>
  );
}

export function SelectorMomento({ valor, alCambiar }: { valor: Momento; alCambiar: (m: Momento) => void }) {
  return (
    <Segmentos
      etiqueta="Momento"
      valor={valor}
      alCambiar={alCambiar}
      opciones={(['DIA', 'NOCHE'] as const).map((m) => ({ valor: m, texto: textoMomento(m) }))}
    />
  );
}

/* --------------------------------------------------------------- cabecera */

/** Boton de icono para la cabecera nativa, con area tactil de 48. */
export function BotonCabecera({
  icono,
  etiqueta,
  alPulsar,
}: {
  icono: ComponentProps<typeof Ionicons>['name'];
  etiqueta: string;
  alPulsar: () => void;
}) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={etiqueta}
      hitSlop={6}
      onPress={() => {
        haptico.toque();
        alPulsar();
      }}
      style={({ pressed }) => [estilos.botonCabecera, pressed && { opacity: 0.5 }]}
    >
      <Ionicons name={icono} size={24} color={color.acento} />
    </Pressable>
  );
}

/** Fila pulsable de una lista, con chevron: el «›» de las listas nativas. */
export function FilaEnlace({
  titulo,
  detalle,
  icono,
  alPulsar,
}: {
  titulo: string;
  detalle?: string;
  icono?: ComponentProps<typeof Ionicons>['name'];
  alPulsar: () => void;
}) {
  return (
    <Pressable
      accessibilityRole="button"
      onPress={() => {
        haptico.seleccion();
        alPulsar();
      }}
      android_ripple={{ color: color.superficieAlta }}
      style={({ pressed }) => [estilos.filaEnlace, pressed && { backgroundColor: color.superficieAlta }]}
    >
      {icono ? <Ionicons name={icono} size={22} color={color.acento} /> : null}
      <View style={{ flex: 1 }}>
        <Text style={texto.cuerpo}>{titulo}</Text>
        {detalle ? <Text style={texto.tenue}>{detalle}</Text> : null}
      </View>
      <Ionicons name="chevron-forward" size={18} color={color.textoTenue} />
    </Pressable>
  );
}

const estilos = StyleSheet.create({
  insignia: { paddingHorizontal: espacio.s + 2, paddingVertical: espacio.xs, alignSelf: 'flex-start' },
  textoInsignia: { fontSize: 14, fontWeight: '700' },
  fila: { flexDirection: 'row', flexWrap: 'wrap', alignItems: 'center', gap: espacio.s },
  filaFija: { flexDirection: 'row', alignItems: 'center', gap: espacio.xs },
  estrella: { width: TACTIL, height: TACTIL, alignItems: 'center', justifyContent: 'center' },
  opcion: {
    minHeight: TACTIL,
    paddingHorizontal: espacio.xs,
    justifyContent: 'center',
    alignItems: 'center',
    borderWidth: 1,
    borderColor: color.bordeControl,
  },
  opcionActiva: { backgroundColor: color.acento, borderColor: color.acento },
  textoOpcion: { fontSize: 15, color: color.texto },
  segmentos: { flexDirection: 'row', borderWidth: 1, borderColor: color.bordeControl },
  segmento: { flex: 1, minHeight: TACTIL, alignItems: 'center', justifyContent: 'center' },
  segmentoActivo: { backgroundColor: color.acento },
  botonCabecera: { width: TACTIL - 4, height: TACTIL - 4, alignItems: 'center', justifyContent: 'center' },
  filaEnlace: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.m,
    minHeight: TACTIL + 8,
    paddingHorizontal: espacio.l,
    paddingVertical: espacio.s,
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
  },
});
