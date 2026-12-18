/**
 * Las recomendaciones: la primera en grande, como respuesta directa a «¿qué
 * me pongo?»; las demas, en filas compactas debajo. Cada cosa se dice una
 * vez: el motivo en texto, los promedios en una linea y, solo en las
 * parciales, que eje falla.
 *
 * Tocar el perfume abre su ficha; mantenerlo pulsado, el menu con todas las
 * acciones (registrar con detalles incluido).
 */
import { ActionSheetIOS, Alert, Platform, Pressable, StyleSheet, Text, View } from 'react-native';
import { Boton, Etiqueta } from '~/componentes/ui';
import { haptico } from '~/componentes/hapticos';
import { color, espacio, fuente } from '~/tema';
import type { DuracionPercibida, PromediosPerfume } from '@/dominio/tipos';
import type { EstadoTarjeta } from './acciones';
import { FotoSugerida } from './FotoSugerida';
import { InsigniaIdoneidad } from './Insignia';
import type { Recomendacion } from './tipos';

const NOMBRE_EJE: Record<string, string> = { momento: 'momento', contexto: 'contexto', estacion: 'estación' };

const DURACION_LEGIBLE: Record<DuracionPercibida, string> = {
  MENOS_2H: 'menos de 2h',
  DE_2_4H: '2-4h',
  DE_4_6H: '4-6h',
  DE_6_8H: '6-8h',
  MAS_8H: 'más de 8h',
};

export interface AccionesTarjeta {
  estado: EstadoTarjeta | undefined;
  paraManana: boolean;
  alAbrir: () => void;
  alPonerselo: () => void;
  alDescartar: () => void;
  alRegistrarConDetalles: () => void;
}

function promediosEnLinea(p: PromediosPerfume | undefined): string | null {
  if (!p) return null;
  const partes = [
    p.spraysHabituales !== null ? `${p.spraysHabituales} sprays` : null,
    p.duracionEsperada !== null ? `dura ${DURACION_LEGIBLE[p.duracionEsperada]}` : null,
    p.valoracionMedia !== null ? `${p.valoracionMedia}/5` : null,
  ].filter((x): x is string => x !== null);
  return partes.length > 0 ? partes.join(' · ') : null;
}

/** El menu de mantener pulsado: hoja de acciones en iOS, dialogo en Android. */
function abrirMenu(r: Recomendacion, a: AccionesTarjeta) {
  if (Platform.OS === 'web' || a.estado) return;
  haptico.toque();
  const ponerse = a.paraManana ? 'Me lo pondré' : 'Me lo pongo';
  const opciones = [
    { titulo: ponerse, accion: a.alPonerselo },
    { titulo: 'Registrar con detalles…', accion: a.alRegistrarConDetalles },
    { titulo: 'Ver la ficha', accion: a.alAbrir },
    { titulo: a.paraManana ? 'Otro (para mañana)' : 'Otro (por hoy)', accion: a.alDescartar },
  ];
  if (Platform.OS === 'ios') {
    ActionSheetIOS.showActionSheetWithOptions(
      {
        title: r.perfume.nombre,
        message: r.perfume.marca,
        options: [...opciones.map((o) => o.titulo), 'Cancelar'],
        cancelButtonIndex: opciones.length,
        tintColor: color.acento,
        userInterfaceStyle: 'dark',
      },
      (i) => opciones[i]?.accion(),
    );
    return;
  }
  // Android admite tres botones: la ficha ya se abre con un toque.
  Alert.alert(r.perfume.nombre, r.perfume.marca, [
    { text: 'Cancelar', style: 'cancel' },
    { text: 'Con detalles', onPress: a.alRegistrarConDetalles },
    { text: ponerse, onPress: a.alPonerselo },
  ]);
}

function NombreYMarca({ r, grande }: { r: Recomendacion; grande?: boolean }) {
  return (
    <View style={{ flexShrink: 1, gap: 2 }}>
      <Text style={grande ? estilos.nombreGrande : estilos.nombre} numberOfLines={2}>
        {r.perfume.nombre}
      </Text>
      <View style={estilos.filaMarca}>
        <Text style={estilos.marca} numberOfLines={1}>
          {r.perfume.marca}
        </Text>
        {r.perfume.estado === 'DECANT' ? <Text style={estilos.decant}>decant</Text> : null}
      </View>
    </View>
  );
}

function AvisoParcial({ r }: { r: Recomendacion }) {
  if (!r.parcial) return null;
  return (
    <Text style={estilos.parcial}>Parcial · falla {r.ejesQueFallan.map((e) => NOMBRE_EJE[e]).join(' y ')}</Text>
  );
}

function Botones({ a, compacto }: { a: AccionesTarjeta; compacto?: boolean }) {
  const ocupado = !!a.estado;
  const titulo =
    a.estado === 'guardando' ? 'Guardando…' : a.estado === 'apuntado' ? 'Apuntado' : a.paraManana ? 'Me lo pondré' : 'Me lo pongo';
  return (
    <View style={estilos.botones}>
      <Boton
        titulo={titulo}
        variante={compacto ? 'secundario' : 'primario'}
        cargando={a.estado === 'guardando'}
        desactivado={ocupado}
        alPulsar={a.alPonerselo}
        style={{ flex: 1 }}
      />
      <Boton
        titulo="Otro"
        variante={compacto ? 'fantasma' : 'secundario'}
        cargando={a.estado === 'descartando'}
        desactivado={ocupado}
        alPulsar={a.alDescartar}
        style={{ minWidth: 96 }}
      />
    </View>
  );
}

export function TarjetaPrincipal({ r, foto, a }: { r: Recomendacion; foto: string | null | undefined; a: AccionesTarjeta }) {
  const promedios = promediosEnLinea(r.perfume.promedios);
  return (
    <View style={[estilos.tarjeta, r.parcial ? estilos.tarjetaParcial : estilos.tarjetaPrincipal]}>
      <Pressable
        accessibilityRole="button"
        accessibilityLabel={`${r.perfume.nombre}, de ${r.perfume.marca}. Abrir la ficha`}
        accessibilityHint="Mantén pulsado para más acciones"
        onPress={() => {
          haptico.seleccion();
          a.alAbrir();
        }}
        onLongPress={() => abrirMenu(r, a)}
        delayLongPress={350}
        style={({ pressed }) => [{ gap: espacio.m }, pressed && { opacity: 0.75 }]}
      >
        <View style={estilos.cabecera}>
          <Etiqueta>{a.paraManana ? 'Mañana te pondría' : 'Hoy te pondría'}</Etiqueta>
          <InsigniaIdoneidad idoneidad={r.idoneidad} />
        </View>
        <View style={estilos.filaFoto}>
          <FotoSugerida url={foto} nombre={r.perfume.nombre} tamano={88} />
          <NombreYMarca r={r} grande />
        </View>
        <AvisoParcial r={r} />
        <Text style={estilos.motivo}>{r.motivo}</Text>
        {promedios ? <Text style={estilos.promedios}>{promedios}</Text> : null}
      </Pressable>
      <Botones a={a} />
    </View>
  );
}

export function FilaRecomendacion({ r, foto, a }: { r: Recomendacion; foto: string | null | undefined; a: AccionesTarjeta }) {
  const promedios = promediosEnLinea(r.perfume.promedios);
  return (
    <View style={estilos.fila}>
      <Pressable
        accessibilityRole="button"
        accessibilityLabel={`${r.perfume.nombre}, de ${r.perfume.marca}. Abrir la ficha`}
        accessibilityHint="Mantén pulsado para más acciones"
        onPress={() => {
          haptico.seleccion();
          a.alAbrir();
        }}
        onLongPress={() => abrirMenu(r, a)}
        delayLongPress={350}
        style={({ pressed }) => [{ gap: espacio.s }, pressed && { opacity: 0.75 }]}
      >
        <View style={estilos.filaFoto}>
          <FotoSugerida url={foto} nombre={r.perfume.nombre} tamano={56} />
          <View style={{ flex: 1, gap: espacio.xs }}>
            <NombreYMarca r={r} />
            <InsigniaIdoneidad idoneidad={r.idoneidad} />
          </View>
        </View>
        <AvisoParcial r={r} />
        <Text style={estilos.motivoTenue}>{r.motivo}</Text>
        {promedios ? <Text style={estilos.promedios}>{promedios}</Text> : null}
      </Pressable>
      <Botones a={a} compacto />
    </View>
  );
}

const estilos = StyleSheet.create({
  tarjeta: {
    backgroundColor: color.superficie,
    borderWidth: 1,
    padding: espacio.l,
    gap: espacio.l,
  },
  tarjetaPrincipal: { borderColor: `${color.acento}80` },
  tarjetaParcial: { borderColor: `${color.idParcial}99`, borderStyle: 'dashed' },
  cabecera: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', gap: espacio.m },
  filaFoto: { flexDirection: 'row', alignItems: 'center', gap: espacio.m },
  nombreGrande: { fontFamily: fuente.display, fontSize: 28, lineHeight: 34, color: color.texto },
  nombre: { fontFamily: fuente.display, fontSize: 19, lineHeight: 24, color: color.texto },
  filaMarca: { flexDirection: 'row', alignItems: 'center', gap: espacio.s },
  marca: { fontSize: 15, color: color.textoTenue, flexShrink: 1 },
  decant: {
    fontSize: 11,
    color: color.textoTenue,
    borderWidth: 1,
    borderColor: color.borde,
    paddingHorizontal: 6,
    paddingVertical: 1,
    textTransform: 'uppercase',
    letterSpacing: 0.6,
  },
  parcial: { fontSize: 14, fontWeight: '600', color: color.idParcial },
  motivo: { fontSize: 16, lineHeight: 23, color: color.texto },
  motivoTenue: { fontSize: 14, lineHeight: 20, color: color.textoTenue },
  promedios: { fontSize: 14, color: color.textoTenue },
  botones: { flexDirection: 'row', gap: espacio.s },
  fila: {
    paddingVertical: espacio.l,
    gap: espacio.m,
    borderTopWidth: StyleSheet.hairlineWidth,
    borderTopColor: color.borde,
  },
});
