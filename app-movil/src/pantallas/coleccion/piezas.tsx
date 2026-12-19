/**
 * Piezas propias de Colección: la foto del frasco (la propia va con token),
 * el control segmentado, las filas de ajuste con interruptor o con menu, los
 * botones de cabecera y la fila de la lista. Toda zona tactil mide al menos 48.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { Image } from 'expo-image';
import { memo, useEffect, useState, type ComponentProps, type ReactNode } from 'react';
import { Platform, Pressable, StyleSheet, Switch, Text, View } from 'react-native';
import { urlAbsoluta } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { FotoPerfume } from '~/componentes/ui';
import { leerToken, tokenLeido } from '~/sesion/token';
import { color, espacio, fuente, TACTIL, texto } from '~/tema';
import { formatearFecha, haceCuanto, tonoDePerfume } from './textos';
import type { PerfumeDeLista } from './tipos';

/* ----------------------------------------------------------------- foto */

/**
 * La foto propia de un frasco se sirve por `/api/v1/perfumes/:id/foto`, que
 * pide el token: sin la cabecera, expo-image recibe un 401 y no pinta nada.
 * Las demas (la de la ficha, publica, y la de Fragrantica) van tal cual.
 */
export function FotoFrasco({
  url,
  nombre,
  ancho = 48,
  alto = 64,
}: {
  url: string | null | undefined;
  nombre: string;
  ancho?: number;
  alto?: number;
}) {
  const conToken = Boolean(url?.startsWith('/api/v1/'));
  // El token vive en ~/sesion/token (cambia al salir y volver a entrar).
  const [token, setToken] = useState<string | null | undefined>(tokenLeido);
  const [fallida, setFallida] = useState(false);
  useEffect(() => {
    if (!conToken) return;
    let vivo = true;
    void leerToken().then((t) => {
      if (vivo) setToken(t);
    });
    return () => {
      vivo = false;
    };
  }, [conToken, url]);
  useEffect(() => setFallida(false), [url]);

  const absoluta = urlAbsoluta(url);
  if (!absoluta || fallida || (conToken && token === undefined)) {
    return (
      <View style={[estilos.hueco, { width: ancho, height: alto }]}>
        {/* Decorativa (el nombre va al lado) y en una caja fija: no escala con la letra del sistema. */}
        <Text allowFontScaling={false} style={[estilos.inicial, { fontSize: Math.min(ancho, alto) * 0.42 }]}>
          {nombre.trim().charAt(0).toUpperCase()}
        </Text>
      </View>
    );
  }
  if (!conToken && ancho === alto) return <FotoPerfume url={url} nombre={nombre} tamano={ancho} />;
  return (
    <Image
      source={{ uri: absoluta, headers: conToken && token ? { authorization: `Bearer ${token}` } : undefined }}
      style={{ width: ancho, height: alto, backgroundColor: color.superficieAlta }}
      contentFit="cover"
      transition={150}
      cachePolicy="disk"
      // La URL lleva `?v=` con la fecha: una foto nueva es otra clave.
      recyclingKey={absoluta}
      onError={() => setFallida(true)}
      accessibilityIgnoresInvertColors
      accessibilityLabel={`Foto de ${nombre}`}
    />
  );
}

/* ------------------------------------------------------------ segmentado */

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
            onPress={() => {
              if (activo) return;
              haptico.seleccion();
              alCambiar(o.valor);
            }}
            style={({ pressed }) => [estilos.segmento, activo && estilos.segmentoActivo, pressed && !activo && estilos.pulsado]}
          >
            <Text style={[estilos.textoSegmento, activo && estilos.textoSegmentoActivo]}>{o.titulo}</Text>
          </Pressable>
        );
      })}
    </View>
  );
}

/* --------------------------------------------------------- de cabecera */

export function BotonCabecera({
  icono,
  etiqueta,
  alPulsar,
  insignia,
}: {
  icono: ComponentProps<typeof Ionicons>['name'];
  etiqueta: string;
  alPulsar: () => void;
  /** Un numero pequeño encima (filtros activos). */
  insignia?: number;
}) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={insignia ? `${etiqueta} (${insignia})` : etiqueta}
      hitSlop={8}
      onPress={() => {
        haptico.toque();
        alPulsar();
      }}
      style={({ pressed }) => [estilos.botonCabecera, pressed && estilos.pulsado]}
    >
      <Ionicons name={icono} size={24} color={color.acento} />
      {insignia ? (
        <View style={estilos.insigniaNumero}>
          {/* El numero ya va en la etiqueta accesible; el circulo es fijo. */}
          <Text allowFontScaling={false} style={estilos.textoInsigniaNumero}>
            {insignia}
          </Text>
        </View>
      ) : null}
    </Pressable>
  );
}

/** Texto en la cabecera («Guardar», «Cancelar»), con su area tactil. */
export function TextoCabecera({
  titulo,
  alPulsar,
  fuerte,
  desactivado,
}: {
  titulo: string;
  alPulsar: () => void;
  fuerte?: boolean;
  desactivado?: boolean;
}) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityState={{ disabled: !!desactivado }}
      disabled={desactivado}
      hitSlop={8}
      onPress={alPulsar}
      style={({ pressed }) => [estilos.textoCabecera, pressed && estilos.pulsado, desactivado && { opacity: 0.4 }]}
    >
      <Text style={{ color: color.acento, fontSize: 17, fontWeight: fuerte ? '600' : '400' }}>{titulo}</Text>
    </Pressable>
  );
}

/* ----------------------------------------------------- grupos de filas */

/** Un grupo de filas, como los de Ajustes: con titulo y pie opcionales. */
export function Grupo({ titulo, pie, children }: { titulo?: string; pie?: string; children: ReactNode }) {
  return (
    <View style={{ gap: espacio.s }}>
      {titulo ? <Text style={[texto.etiqueta, { paddingHorizontal: espacio.xs }]}>{titulo}</Text> : null}
      <View style={estilos.grupo}>{children}</View>
      {pie ? <Text style={[texto.tenue, { fontSize: 13, paddingHorizontal: espacio.xs }]}>{pie}</Text> : null}
    </View>
  );
}

/** Fila con un interruptor nativo. */
export function FilaInterruptor({
  titulo,
  detalle,
  valor,
  alCambiar,
  desactivado,
  ultima,
}: {
  titulo: string;
  detalle?: string;
  valor: boolean;
  alCambiar: (v: boolean) => void;
  desactivado?: boolean;
  ultima?: boolean;
}) {
  return (
    <View style={[estilos.fila, !ultima && estilos.filaConLinea]}>
      <View style={{ flex: 1, gap: 2 }}>
        <Text style={texto.cuerpo}>{titulo}</Text>
        {detalle ? <Text style={[texto.tenue, { fontSize: 13 }]}>{detalle}</Text> : null}
      </View>
      <Switch
        value={valor}
        disabled={desactivado}
        accessibilityLabel={titulo}
        onValueChange={(v) => {
          haptico.seleccion();
          alCambiar(v);
        }}
        trackColor={{ false: color.borde, true: color.acento }}
        thumbColor={Platform.OS === 'android' ? (valor ? color.acentoTenue : color.textoTenue) : undefined}
        ios_backgroundColor={color.borde}
      />
    </View>
  );
}

/** Fila que se pulsa: con valor a la derecha y flecha (abre algo). */
export function FilaPulsable({
  titulo,
  valor,
  icono,
  alPulsar,
  destructiva,
  ultima,
  flecha = true,
}: {
  titulo: string;
  valor?: string;
  icono?: ComponentProps<typeof Ionicons>['name'];
  alPulsar: () => void;
  destructiva?: boolean;
  ultima?: boolean;
  flecha?: boolean;
}) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={valor ? `${titulo}: ${valor}` : titulo}
      onPress={() => {
        haptico.seleccion();
        alPulsar();
      }}
      android_ripple={{ color: color.superficieAlta }}
      style={({ pressed }) => [estilos.fila, !ultima && estilos.filaConLinea, pressed && { backgroundColor: color.superficieAlta }]}
    >
      {icono ? <Ionicons name={icono} size={20} color={destructiva ? color.idNula : color.acento} /> : null}
      <Text style={[texto.cuerpo, { flex: 1 }, destructiva && { color: color.idNula }]}>{titulo}</Text>
      {valor ? (
        <Text style={[texto.tenue, { maxWidth: '55%' }]} numberOfLines={1}>
          {valor}
        </Text>
      ) : null}
      {flecha ? <Ionicons name="chevron-forward" size={18} color={color.textoTenue} /> : null}
    </Pressable>
  );
}

/* ------------------------------------------------------------- etiquetas */

export function Etiquetilla({ children, tenue }: { children: ReactNode; tenue?: boolean }) {
  return (
    <View style={[estilos.etiquetilla, tenue && { borderColor: color.borde }]}>
      <Text style={[estilos.textoEtiquetilla, tenue && { color: color.textoTenue }]}>{children}</Text>
    </View>
  );
}

/* -------------------------------------------------------- fila de lista */

export const FilaPerfume = memo(function FilaPerfume({
  perfume,
  hoy,
  alPulsar,
}: {
  perfume: PerfumeDeLista;
  hoy: string;
  alPulsar: (id: string) => void;
}) {
  const tono = tonoDePerfume(perfume.familias);
  const usos = perfume.vecesUsado ?? 0;
  const lineaUso = [
    usos ? `${usos} ${usos === 1 ? 'uso' : 'usos'}` : 'Sin estrenar',
    perfume.ultimoUso ? `último ${haceCuanto(perfume.ultimoUso, hoy)}` : null,
  ]
    .filter(Boolean)
    .join(' · ');
  const marcas = [
    perfume.estado === 'LO_TUVE' ? 'lo tuve' : null,
    perfume.estado === 'DECANT_GASTADO' ? 'gastado' : null,
    perfume.archivado ? 'archivado' : null,
  ].filter((m): m is string => m !== null);
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={`${perfume.nombre}, ${perfume.marca}. ${lineaUso}${perfume.valoracion ? `. ${perfume.valoracion} de 5` : ''}${marcas.length ? `. ${marcas.join(', ')}` : ''}`}
      onPress={() => {
        haptico.seleccion();
        alPulsar(perfume.id);
      }}
      android_ripple={{ color: color.superficieAlta }}
      style={({ pressed }) => [estilos.filaPerfume, pressed && Platform.OS !== 'android' && { backgroundColor: color.superficie }]}
    >
      <View style={[estilos.filete, { backgroundColor: tono ?? 'transparent' }]} />
      <FotoFrasco url={perfume.fotoUrl} nombre={perfume.nombre} ancho={48} alto={64} />
      <View style={{ flex: 1, minWidth: 0, gap: 2 }}>
        <Text style={estilos.nombre} numberOfLines={1}>
          {perfume.nombre}
        </Text>
        <Text style={texto.tenue} numberOfLines={1}>
          {perfume.marca}
          {perfume.concentracion ? ` · ${perfume.concentracion}` : ''}
        </Text>
        <Text style={[texto.tenue, { fontSize: 13 }]} numberOfLines={1}>
          {lineaUso}
        </Text>
      </View>
      <View style={{ alignItems: 'flex-end', gap: espacio.xs }}>
        {perfume.valoracion ? <Text style={texto.tenue}>★ {perfume.valoracion}</Text> : null}
        {marcas.map((m) => (
          <Etiquetilla key={m} tenue>
            {m}
          </Etiquetilla>
        ))}
      </View>
      <Ionicons name="chevron-forward" size={18} color={color.borde} />
    </Pressable>
  );
});

/** Rejilla de datos (los promedios de la ficha). */
export function Rejilla({ datos }: { datos: { etiqueta: string; valor: string }[] }) {
  return (
    <View style={estilos.rejilla}>
      {datos.map((d) => (
        <View key={d.etiqueta} style={estilos.celda} accessible accessibilityLabel={`${d.etiqueta}: ${d.valor}`}>
          <Text style={[texto.etiqueta, { fontSize: 11 }]}>{d.etiqueta}</Text>
          <Text style={[texto.cuerpo, { fontWeight: '600' }]}>{d.valor}</Text>
        </View>
      ))}
    </View>
  );
}

export { formatearFecha };

const estilos = StyleSheet.create({
  hueco: {
    backgroundColor: color.superficieAlta,
    alignItems: 'center',
    justifyContent: 'center',
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
  },
  inicial: { fontFamily: fuente.display, color: color.textoTenue },
  barra: {
    flexDirection: 'row',
    borderWidth: 1,
    borderColor: color.bordeControl,
    backgroundColor: color.superficie,
    padding: 2,
    gap: 2,
  },
  segmento: { flex: 1, minHeight: TACTIL - 6, alignItems: 'center', justifyContent: 'center' },
  segmentoActivo: { backgroundColor: color.acento },
  textoSegmento: { fontSize: 15, fontWeight: '500', color: color.texto },
  textoSegmentoActivo: { color: color.sobreAcento, fontWeight: '600' },
  pulsado: { opacity: 0.6 },
  botonCabecera: { minWidth: 44, minHeight: 44, alignItems: 'center', justifyContent: 'center' },
  textoCabecera: { minHeight: 44, minWidth: 44, paddingHorizontal: espacio.xs, alignItems: 'center', justifyContent: 'center' },
  insigniaNumero: {
    position: 'absolute',
    top: 4,
    right: 2,
    minWidth: 16,
    height: 16,
    borderRadius: 8,
    backgroundColor: color.acento,
    alignItems: 'center',
    justifyContent: 'center',
    paddingHorizontal: 3,
  },
  textoInsigniaNumero: { color: color.sobreAcento, fontSize: 11, fontWeight: '700' },
  grupo: {
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
  },
  fila: {
    minHeight: TACTIL + 4,
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.m,
    paddingHorizontal: espacio.l,
    paddingVertical: espacio.s,
  },
  filaConLinea: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: color.borde },
  etiquetilla: { borderWidth: 1, borderColor: color.bordeControl, paddingHorizontal: 6, paddingVertical: 1 },
  textoEtiquetilla: { fontSize: 11, letterSpacing: 0.5, textTransform: 'uppercase', color: color.texto, fontWeight: '600' },
  filaPerfume: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.m,
    paddingVertical: espacio.m,
    paddingRight: espacio.l,
    minHeight: 88,
  },
  filete: { width: 4, alignSelf: 'stretch' },
  nombre: { fontFamily: fuente.display, fontSize: 18, lineHeight: 23, color: color.texto },
  rejilla: { flexDirection: 'row', flexWrap: 'wrap', gap: espacio.s },
  celda: {
    flexBasis: '47%',
    flexGrow: 1,
    backgroundColor: color.superficieAlta,
    paddingHorizontal: espacio.m,
    paddingVertical: espacio.s,
    gap: 2,
  },
});
