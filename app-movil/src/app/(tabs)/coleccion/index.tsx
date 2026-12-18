/**
 * Colección: dos pestañas que nunca se mezclan (los frascos y los decants),
 * busqueda en la cabecera, filtros en una hoja y el alta en el «+».
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { router, Stack } from 'expo-router';
import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { FlatList, Platform, Pressable, RefreshControl, StyleSheet, Text, View } from 'react-native';
import type { SearchBarCommands } from 'react-native-screens';
import { esSinConexion } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Campo, Cargando, ErrorConReintento, Vacio } from '~/componentes/ui';
import { abrirMenu } from '~/pantallas/coleccion/acciones';
import { abrirMenuAlta } from '~/pantallas/coleccion/menuAlta';
import { useColeccion, useVocabulario } from '~/pantallas/coleccion/datos';
import {
  cambiarFiltros,
  cuantosFiltros,
  limpiarFiltros,
  MINIMO_BUSQUEDA,
  TEXTO_ORDEN,
  TEXTO_SENTIDO,
  useFiltros,
  type Filtros,
} from '~/pantallas/coleccion/filtros';
import { BotonCabecera, FilaPerfume, Segmentado } from '~/pantallas/coleccion/piezas';
import { hoyIso, NOMBRE_ESTACION, NOMBRE_MOMENTO } from '~/pantallas/coleccion/textos';
import type { PerfumeDeLista, Vocabulario } from '~/pantallas/coleccion/tipos';
import { sentidoPorDefecto, type OrdenColeccion } from '@/dominio/orden-coleccion';
import { color, espacio, TACTIL, texto } from '~/tema';

/** Lo justo para no lanzar una consulta por cada tecla. */
const ESPERA_MS = 250;

const PESTANAS = [
  { valor: 'frascos', titulo: 'Frascos' },
  { valor: 'decants', titulo: 'Decants' },
] as const;

export default function Coleccion() {
  const filtros = useFiltros();
  const lista = useColeccion(filtros);
  const vocabulario = useVocabulario();
  const decants = filtros.tipo === 'decants';
  const hoy = hoyIso();
  const activos = cuantosFiltros(filtros);

  // La busqueda escribe aqui y filtra tras una pausa corta.
  const [busqueda, setBusqueda] = useState(filtros.q);
  const ultima = useRef(filtros.q);
  const barra = useRef<SearchBarCommands>(null);
  // Si la busqueda cambia desde fuera (tocar una nota en la ficha la limpia),
  // el campo lo refleja: si no, enseñaria un texto que ya no filtra.
  useEffect(() => {
    if (filtros.q === ultima.current) return;
    ultima.current = filtros.q;
    setBusqueda(filtros.q);
    barra.current?.setText(filtros.q);
  }, [filtros.q]);
  useEffect(() => {
    if (busqueda === ultima.current) return;
    const espera = setTimeout(() => {
      ultima.current = busqueda;
      cambiarFiltros({ q: busqueda });
    }, ESPERA_MS);
    return () => clearTimeout(espera);
  }, [busqueda]);

  const [refrescando, setRefrescando] = useState(false);
  const refrescar = useCallback(async () => {
    setRefrescando(true);
    try {
      await Promise.all([lista.refetch(), vocabulario.refetch()]);
    } finally {
      setRefrescando(false);
    }
  }, [lista, vocabulario]);

  const abrir = useCallback((id: string) => router.push(`/coleccion/${id}`), []);
  const hoyRef = hoy;
  const pintarFila = useCallback(
    ({ item }: { item: PerfumeDeLista }) => <FilaPerfume perfume={item} hoy={hoyRef} alPulsar={abrir} />,
    [abrir, hoyRef],
  );

  const cabecera = useMemo(
    () => ({
      headerRight: () => (
        <View style={{ flexDirection: 'row' }}>
          <BotonCabecera
            icono="options-outline"
            etiqueta="Filtros y orden"
            insignia={activos}
            alPulsar={() => router.push('/coleccion/filtros')}
          />
          <BotonCabecera icono="add" etiqueta="Añadir" alPulsar={() => abrirMenuAlta(decants)} />
        </View>
      ),
      headerSearchBarOptions:
        Platform.OS === 'web'
          ? undefined
          : {
              ref: barra,
              placeholder: 'Buscar por nombre o marca',
              autoCapitalize: 'none' as const,
              hideWhenScrolling: false,
              onChangeText: (e: { nativeEvent: { text: string } }) => setBusqueda(e.nativeEvent.text),
              onCancelButtonPress: () => setBusqueda(''),
              cancelButtonText: 'Cancelar',
              barTintColor: color.superficie,
              tintColor: color.acento,
              textColor: color.texto,
              hintTextColor: color.textoTenue,
              headerIconColor: color.acento,
            },
    }),
    [activos, decants],
  );

  const datos = lista.data;
  const perfumes = datos?.perfumes ?? [];
  const cuantos = perfumes.length;
  const sinRed = lista.isError && esSinConexion(lista.error) && datos !== undefined;

  return (
    <View style={estilos.raiz}>
      <Stack.Screen options={cabecera} />
      <FlatList
        data={perfumes}
        keyExtractor={(p) => p.id}
        renderItem={pintarFila}
        contentInsetAdjustmentBehavior="automatic"
        keyboardDismissMode="on-drag"
        keyboardShouldPersistTaps="handled"
        ItemSeparatorComponent={Separador}
        initialNumToRender={14}
        windowSize={11}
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
          <View style={estilos.cabeceraLista}>
            <Segmentado
              opciones={PESTANAS}
              valor={filtros.tipo}
              alCambiar={(tipo) => cambiarFiltros({ tipo })}
              etiquetaAccesible="Frascos o decants"
            />
            {Platform.OS === 'web' ? (
              <Campo
                value={busqueda}
                onChangeText={setBusqueda}
                placeholder="Buscar por nombre o marca…"
                accessibilityLabel="Buscar en la colección"
                autoCapitalize="none"
                returnKeyType="search"
              />
            ) : null}
            <FiltrosActivos filtros={filtros} vocabulario={vocabulario.data} />
            <View style={estilos.resumen}>
              <Text style={texto.tenue} accessibilityLiveRegion="polite">
                {lista.isPending && !datos
                  ? ' '
                  : `${cuantos} ${decants ? (cuantos === 1 ? 'decant' : 'decants') : cuantos === 1 ? 'perfume' : 'perfumes'}${
                      filtros.nota ? ` con ${filtros.nota.nombre}` : ''
                    }`}
              </Text>
              <BotonOrden filtros={filtros} />
            </View>
            {decants ? (
              <Text style={[texto.tenue, { fontSize: 13 }]}>
                Decants, muestras y probadores. Entran en las sugerencias hasta que se acaban; si compras el
                frasco de uno, ábrelo y pulsa «Lo he comprado».
              </Text>
            ) : null}
            {sinRed ? <Aviso>Sin conexión: ves lo último guardado.</Aviso> : null}
          </View>
        }
        ListEmptyComponent={
          lista.isPending ? (
            <Cargando />
          ) : lista.isError && !datos ? (
            <View style={estilos.relleno}>
              <ErrorConReintento error={lista.error} alReintentar={() => void lista.refetch()} />
            </View>
          ) : (
            <ListaVacia filtros={filtros} archivados={datos?.archivadosQueCoinciden ?? 0} />
          )
        }
        contentContainerStyle={{ paddingBottom: espacio.xxl * 2 }}
      />
    </View>
  );
}

function Separador() {
  return <View style={estilos.separador} />;
}

/** El orden y su sentido: un menu con los cuatro y «Invertir». */
function BotonOrden({ filtros }: { filtros: Filtros }) {
  const sentido = filtros.dir ?? sentidoPorDefecto(filtros.orden);
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={`Ordenar: ${TEXTO_ORDEN[filtros.orden]}, ${TEXTO_SENTIDO[filtros.orden][sentido]}`}
      hitSlop={6}
      onPress={() => {
        haptico.toque();
        abrirMenu({
          titulo: 'Ordenar por',
          mensaje: TEXTO_SENTIDO[filtros.orden][sentido],
          opciones: [
            ...(Object.keys(TEXTO_ORDEN) as OrdenColeccion[]).map((o) => ({
              texto: `${TEXTO_ORDEN[o]}${o === filtros.orden ? ' ✓' : ''}`,
              // Cada orden arranca en su sentido natural.
              accion: () => cambiarFiltros({ orden: o, dir: undefined }),
            })),
            { texto: 'Invertir el orden', accion: () => cambiarFiltros({ dir: sentido === 'asc' ? 'desc' : 'asc' }) },
          ],
        });
      }}
      style={({ pressed }) => [estilos.orden, pressed && { opacity: 0.6 }]}
    >
      <Text style={{ color: color.acento, fontSize: 15 }}>{TEXTO_ORDEN[filtros.orden]}</Text>
      <Ionicons name={sentido === 'asc' ? 'arrow-up' : 'arrow-down'} size={16} color={color.acento} />
    </Pressable>
  );
}

/** Los filtros puestos, como chips que se quitan con un toque. */
function FiltrosActivos({ filtros, vocabulario }: { filtros: Filtros; vocabulario?: Vocabulario }) {
  const chips: { clave: string; texto: string; quitar: () => void }[] = [];
  const nombre = (lista: { id: string; nombre: string }[] | undefined, id: string) =>
    lista?.find((x) => x.id === id)?.nombre ?? '…';
  if (filtros.estado) {
    const t = { LO_TENGO: 'Lo tengo', LO_TUVE: 'Lo tuve', DECANT: 'En uso', DECANT_GASTADO: 'Gastados' }[filtros.estado];
    chips.push({ clave: 'estado', texto: t, quitar: () => cambiarFiltros({ estado: undefined }) });
  }
  if (filtros.marca) chips.push({ clave: 'marca', texto: filtros.marca, quitar: () => cambiarFiltros({ marca: undefined }) });
  if (filtros.familia)
    chips.push({ clave: 'familia', texto: nombre(vocabulario?.familias, filtros.familia), quitar: () => cambiarFiltros({ familia: undefined }) });
  if (filtros.nota) chips.push({ clave: 'nota', texto: filtros.nota.nombre, quitar: () => cambiarFiltros({ nota: undefined }) });
  if (filtros.contexto)
    chips.push({ clave: 'contexto', texto: nombre(vocabulario?.contextos, filtros.contexto), quitar: () => cambiarFiltros({ contexto: undefined }) });
  if (filtros.estacion)
    chips.push({ clave: 'estacion', texto: NOMBRE_ESTACION[filtros.estacion], quitar: () => cambiarFiltros({ estacion: undefined }) });
  if (filtros.momento)
    chips.push({ clave: 'momento', texto: NOMBRE_MOMENTO[filtros.momento], quitar: () => cambiarFiltros({ momento: undefined }) });
  if (filtros.valoracion)
    chips.push({ clave: 'valoracion', texto: `★ ${filtros.valoracion} o más`, quitar: () => cambiarFiltros({ valoracion: undefined }) });
  if (filtros.archivados) chips.push({ clave: 'archivados', texto: 'Con archivados', quitar: () => cambiarFiltros({ archivados: false }) });
  if (chips.length === 0) return null;
  return (
    <View style={estilos.chips}>
      {chips.map((c) => (
        <Pressable
          key={c.clave}
          accessibilityRole="button"
          accessibilityLabel={`Quitar el filtro ${c.texto}`}
          hitSlop={6}
          onPress={() => {
            haptico.seleccion();
            c.quitar();
          }}
          style={({ pressed }) => [estilos.chip, pressed && { opacity: 0.6 }]}
        >
          <Text style={estilos.textoChip}>{c.texto}</Text>
          <Ionicons name="close" size={16} color={color.sobreAcento} />
        </Pressable>
      ))}
    </View>
  );
}

function ListaVacia({ filtros, archivados }: { filtros: Filtros; archivados: number }) {
  const decants = filtros.tipo === 'decants';
  const hayFiltros = cuantosFiltros({ ...filtros, archivados: false }) > 0;
  const q = filtros.q.trim();
  const buscando = q.length >= MINIMO_BUSQUEDA;
  const titulo =
    buscando && !hayFiltros
      ? `No tienes nada que se llame «${q}»`
      : hayFiltros
        ? 'Ningún perfume cumple todos estos filtros'
        : decants
          ? 'Todavía no tienes decants'
          : 'Todavía no hay perfumes';
  const extra =
    archivados > 0
      ? archivados === 1
        ? 'Hay 1 archivado que coincide.'
        : `Hay ${archivados} archivados que coinciden.`
      : !hayFiltros && !buscando
        ? decants
          ? undefined
          : 'Búscalo en el catálogo de Scentify o añádelo a mano. ¿Tienes varios? Añádelos de golpe con un prompt.'
        : undefined;
  return (
    <View style={estilos.relleno}>
      <Vacio
        titulo={titulo}
        texto={extra}
        accion={
          <View style={{ gap: espacio.s, alignSelf: 'stretch', marginTop: espacio.s }}>
            {archivados > 0 ? (
              <Boton titulo="Ver archivados" variante="secundario" alPulsar={() => cambiarFiltros({ archivados: true })} />
            ) : null}
            {hayFiltros ? (
              <Boton titulo="Quitar filtros" variante="secundario" alPulsar={limpiarFiltros} />
            ) : buscando ? (
              <Boton
                titulo="Añadirlo"
                alPulsar={() =>
                  router.push({ pathname: '/coleccion/catalogo', params: { q, ...(decants ? { tipo: 'decant' } : {}) } })
                }
              />
            ) : (
              <Boton titulo={decants ? 'Añadir un decant' : 'Añadir un perfume'} alPulsar={() => abrirMenuAlta(decants)} />
            )}
          </View>
        }
      />
    </View>
  );
}

const estilos = StyleSheet.create({
  raiz: { flex: 1, backgroundColor: color.fondo },
  cabeceraLista: { paddingHorizontal: espacio.l, paddingTop: espacio.m, paddingBottom: espacio.s, gap: espacio.m },
  resumen: { flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between' },
  orden: { flexDirection: 'row', alignItems: 'center', gap: 4, minHeight: TACTIL, paddingLeft: espacio.m },
  separador: { height: StyleSheet.hairlineWidth, backgroundColor: color.borde, marginLeft: 4 + espacio.m + 48 + espacio.m },
  relleno: { padding: espacio.l },
  chips: { flexDirection: 'row', flexWrap: 'wrap', gap: espacio.s },
  chip: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    minHeight: 36,
    paddingHorizontal: espacio.m,
    backgroundColor: color.acento,
  },
  textoChip: { color: color.sobreAcento, fontSize: 14, fontWeight: '600' },
});
