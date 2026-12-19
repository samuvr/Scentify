/**
 * Wishlist (4.5): lo que quiero, por prioridad o por antigüedad, y abajo lo
 * ya conseguido. Cada deseo se toca para ver sus acciones (¿merece la pena?,
 * lo he comprado, editar, quitar) o se desliza para editar o quitar. El alta
 * y la edicion suben como hoja.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { router, Stack } from 'expo-router';
import { useCallback, useMemo, useState } from 'react';
import { Pressable, RefreshControl, ScrollView, SectionList, StyleSheet, Text, View } from 'react-native';
import { esSinConexion } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Cargando, ErrorConReintento, Vacio } from '~/componentes/ui';
import { abrirAcciones, avisarConAlerta, confirmar } from '~/pantallas/wishlist/acciones';
import { borrarDeseo, useWishlist } from '~/pantallas/wishlist/datos';
import { BotonCabecera, FilaDeseo, Segmentado } from '~/pantallas/wishlist/piezas';
import type { Conseguido, Deseo, OrdenWishlist } from '~/pantallas/wishlist/tipos';
import { color, espacio, fuente, TACTIL, texto } from '~/tema';

const ORDENES = [
  { valor: 'prioridad', titulo: 'Prioridad' },
  { valor: 'antiguedad', titulo: 'Antigüedad' },
] as const;

/** El orden elegido se recuerda mientras la app sigue abierta. */
let ordenRecordado: OrdenWishlist = 'prioridad';

type Fila = { tipo: 'deseo'; deseo: Deseo } | { tipo: 'conseguido'; conseguido: Conseguido };

const abrirAlta = () => router.push('/wishlist/deseo');
const abrirEdicion = (d: Deseo) => router.push({ pathname: '/wishlist/deseo', params: { id: d.id } });
const abrirEvaluar = (d: Deseo) => router.push({ pathname: '/wishlist/evaluar', params: { deseoId: d.id } });
const abrirComprado = (d: Deseo) => router.push({ pathname: '/wishlist/comprado', params: { deseoId: d.id } });

async function quitar(d: Deseo) {
  const si = await confirmar(`¿Quitar ${d.nombre} de la wishlist?`, 'No se puede deshacer.', 'Quitar');
  if (!si) return;
  try {
    await borrarDeseo(d.id);
    haptico.exito();
  } catch (e) {
    haptico.error();
    void avisarConAlerta('No se ha podido quitar', e instanceof Error ? e.message : undefined);
  }
}

function acciones(d: Deseo) {
  abrirAcciones({
    titulo: d.nombre,
    mensaje: d.marca,
    opciones: [
      { texto: '¿Merece la pena?', accion: () => abrirEvaluar(d) },
      { texto: 'Lo he comprado', accion: () => abrirComprado(d) },
      { texto: 'Editar', accion: () => abrirEdicion(d) },
      { texto: 'Quitar de la wishlist', destructiva: true, accion: () => void quitar(d) },
    ],
  });
}

function menuAñadir() {
  abrirAcciones({
    opciones: [
      { texto: 'Añadir deseo', accion: abrirAlta },
      { texto: '¿Merece la pena? Uno que no está en la lista', accion: () => router.push('/wishlist/evaluar') },
    ],
  });
}

export default function Wishlist() {
  const [orden, setOrden] = useState<OrdenWishlist>(ordenRecordado);
  const [verConseguidos, setVerConseguidos] = useState(false);
  const lista = useWishlist(orden);
  const [refrescando, setRefrescando] = useState(false);

  const refrescar = useCallback(async () => {
    setRefrescando(true);
    try {
      await lista.refetch();
    } finally {
      setRefrescando(false);
    }
  }, [lista]);

  const datos = lista.data;
  const secciones = useMemo(() => {
    if (!datos) return [];
    const s: { clave: string; titulo: string; data: Fila[] }[] = [];
    if (datos.deseos.length > 0) {
      s.push({
        clave: 'deseos',
        titulo: `${datos.deseos.length} ${datos.deseos.length === 1 ? 'deseo' : 'deseos'}`,
        data: datos.deseos.map((deseo) => ({ tipo: 'deseo' as const, deseo })),
      });
    }
    if (datos.conseguidos.length > 0) {
      s.push({
        clave: 'conseguidos',
        titulo: `Conseguidos (${datos.conseguidos.length})`,
        data: verConseguidos
          ? datos.conseguidos.map((conseguido) => ({ tipo: 'conseguido' as const, conseguido }))
          : [],
      });
    }
    return s;
  }, [datos, verConseguidos]);

  const cabecera = (
    <Stack.Screen
      options={{
        headerRight: () => <BotonCabecera icono="add" etiqueta="Añadir" alPulsar={menuAñadir} />,
      }}
    />
  );

  if (!datos) {
    return (
      <View style={estilos.pantalla}>
        {cabecera}
        {/* Con el título grande la cabecera es translúcida: sin el ajuste de la
            ScrollView, la espera y el error quedarían debajo de ella. */}
        <ScrollView contentInsetAdjustmentBehavior="automatic" contentContainerStyle={{ padding: espacio.l }}>
          {lista.isError ? (
            <ErrorConReintento error={lista.error} alReintentar={() => void lista.refetch()} />
          ) : (
            <Cargando />
          )}
        </ScrollView>
      </View>
    );
  }

  const vacia = datos.deseos.length === 0;
  const sinRed = lista.isError && esSinConexion(lista.error);

  return (
    <View style={estilos.pantalla}>
      {cabecera}
      <SectionList
        sections={secciones}
        keyExtractor={(f) => (f.tipo === 'deseo' ? f.deseo.id : `c-${f.conseguido.id}`)}
        contentInsetAdjustmentBehavior="automatic"
        stickySectionHeadersEnabled={false}
        contentContainerStyle={estilos.contenido}
        refreshControl={
          <RefreshControl
            refreshing={refrescando}
            onRefresh={() => void refrescar()}
            tintColor={color.acento}
            colors={[color.acento]}
            progressBackgroundColor={color.superficieAlta}
          />
        }
        ListHeaderComponent={
          <View style={{ gap: espacio.m, marginBottom: espacio.l }}>
            {sinRed ? <Aviso>Sin conexión: ves lo último que se cargó.</Aviso> : null}
            {lista.isError && !sinRed ? (
              <ErrorConReintento error={lista.error} alReintentar={() => void lista.refetch()} />
            ) : null}
            {vacia ? (
              <Vacio
                titulo="La lista está vacía"
                texto="Apunta lo que te gustaría tener. Con las notas de fondo te aviso si se parece a algo de tu colección, y antes de comprar puedes ver si merece la pena."
                accion={<Boton titulo="Añadir deseo" alPulsar={abrirAlta} style={{ alignSelf: 'stretch' }} />}
              />
            ) : (
              <Segmentado
                etiqueta="Orden"
                opciones={ORDENES}
                valor={orden}
                alCambiar={(o) => {
                  ordenRecordado = o;
                  setOrden(o);
                }}
              />
            )}
          </View>
        }
        renderSectionHeader={({ section }) =>
          section.clave === 'conseguidos' ? (
            <Pressable
              accessibilityRole="button"
              accessibilityState={{ expanded: verConseguidos }}
              onPress={() => {
                haptico.seleccion();
                setVerConseguidos((v) => !v);
              }}
              style={[estilos.cabeceraSeccion, estilos.cabeceraPulsable]}
            >
              <Text style={texto.etiqueta}>{section.titulo}</Text>
              <Ionicons name={verConseguidos ? 'chevron-up' : 'chevron-down'} size={18} color={color.textoTenue} />
            </Pressable>
          ) : (
            <View style={estilos.cabeceraSeccion}>
              <Text style={texto.etiqueta}>{section.titulo}</Text>
            </View>
          )
        }
        renderSectionFooter={({ section }) => <View style={{ height: section.clave === 'deseos' ? espacio.xl : 0 }} />}
        ItemSeparatorComponent={Separador}
        renderItem={({ item }) =>
          item.tipo === 'deseo' ? (
            <FilaDeseo
              deseo={item.deseo}
              alPulsar={acciones}
              alEditar={abrirEdicion}
              alQuitar={(d) => void quitar(d)}
              alEvaluar={abrirEvaluar}
            />
          ) : (
            <FilaConseguido conseguido={item.conseguido} />
          )
        }
      />
    </View>
  );
}

function Separador() {
  return <View style={estilos.separador} />;
}

function FilaConseguido({ conseguido }: { conseguido: Conseguido }) {
  return (
    <Pressable
      accessibilityRole="link"
      accessibilityLabel={`${conseguido.nombre}, ${conseguido.marca}. Ver en la colección`}
      onPress={() => {
        haptico.seleccion();
        router.push(`/coleccion/${conseguido.convertidoAPerfumeId}`, { withAnchor: true });
      }}
      android_ripple={{ color: color.superficieAlta }}
      style={({ pressed }) => [estilos.filaConseguido, pressed && { opacity: 0.7 }]}
    >
      <Ionicons name="checkmark-circle" size={22} color={color.idTotal} />
      <View style={{ flex: 1 }}>
        <Text style={estilos.nombreConseguido} numberOfLines={1}>
          {conseguido.nombre}
        </Text>
        <Text style={texto.tenue} numberOfLines={1}>
          {conseguido.marca}
        </Text>
      </View>
      <Ionicons name="chevron-forward" size={18} color={color.textoTenue} />
    </Pressable>
  );
}

const estilos = StyleSheet.create({
  pantalla: { flex: 1, backgroundColor: color.fondo },
  contenido: { padding: espacio.l, paddingBottom: espacio.xxl * 3 },
  cabeceraSeccion: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingBottom: espacio.s,
  },
  cabeceraPulsable: { minHeight: TACTIL },
  separador: { height: StyleSheet.hairlineWidth, backgroundColor: color.borde },
  filaConseguido: {
    minHeight: TACTIL + 12,
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.m,
    paddingHorizontal: espacio.l,
    paddingVertical: espacio.s,
    backgroundColor: color.superficie,
  },
  nombreConseguido: { fontFamily: fuente.display, fontSize: 17, color: color.texto },
});
