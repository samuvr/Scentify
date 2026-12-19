/**
 * Buscar en el catalogo comun de Scentify antes de dar de alta: si alguien ya
 * metio la ficha, elegirla rellena el alta entera y solo queda lo personal.
 * Dice ademas si ya lo tengo (el aviso de duplicado).
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { router, Stack, useLocalSearchParams } from 'expo-router';
import { useEffect, useMemo, useRef, useState } from 'react';
import { FlatList, Platform, Pressable, StyleSheet, Text, View } from 'react-native';
import type { SearchBarCommands } from 'react-native-screens';
import { haptico } from '~/componentes/hapticos';
import { Boton, Campo, Cargando, ErrorConReintento, Parrafo } from '~/componentes/ui';
import { useCatalogo } from '~/pantallas/coleccion/datos';
import { Etiquetilla, FotoFrasco } from '~/pantallas/coleccion/piezas';
import type { ResultadoCatalogo } from '~/pantallas/coleccion/tipos';
import { color, espacio, fuente, TACTIL, texto } from '~/tema';

export default function Catalogo() {
  const p = useLocalSearchParams<{ q?: string; tipo?: string }>();
  const decant = p.tipo === 'decant';
  const [busqueda, setBusqueda] = useState(p.q ?? '');
  const [buscada, setBuscada] = useState(p.q ?? '');
  const barra = useRef<SearchBarCommands>(null);

  useEffect(() => {
    const espera = setTimeout(() => setBuscada(busqueda), 250);
    return () => clearTimeout(espera);
  }, [busqueda]);

  // Llegando con una busqueda (desde la lista), la barra la enseña.
  useEffect(() => {
    if (p.q) setTimeout(() => barra.current?.setText(p.q ?? ''), 50);
  }, [p.q]);

  const catalogo = useCatalogo(buscada);
  const q = buscada.trim();
  const resultados = q.length >= 3 ? (catalogo.data?.resultados ?? []) : [];

  const cabecera = useMemo(
    () => ({
      title: decant ? 'Decant del catálogo' : 'Catálogo',
      headerSearchBarOptions:
        Platform.OS === 'web'
          ? undefined
          : {
              ref: barra,
              placeholder: 'Nombre o marca',
              autoCapitalize: 'none' as const,
              autoFocus: !p.q,
              hideWhenScrolling: false,
              onChangeText: (e: { nativeEvent: { text: string } }) => setBusqueda(e.nativeEvent.text),
              cancelButtonText: 'Cancelar',
              barTintColor: color.superficie,
              tintColor: color.acento,
              textColor: color.texto,
              hintTextColor: color.textoTenue,
              headerIconColor: color.acento,
            },
    }),
    [decant, p.q],
  );

  const aMano = () =>
    router.push({
      pathname: '/coleccion/nuevo',
      params: { ...(q ? { nombre: q } : {}), ...(decant ? { tipo: 'decant' } : {}) },
    });

  const elegir = (r: ResultadoCatalogo) => {
    if (r.miPerfumeId) router.push(`/coleccion/${r.miPerfumeId}`);
    else router.push({ pathname: '/coleccion/nuevo', params: { fichaId: r.id, ...(decant ? { tipo: 'decant' } : {}) } });
  };

  return (
    <View style={{ flex: 1, backgroundColor: color.fondo }}>
      <Stack.Screen options={cabecera} />
      <FlatList
        data={resultados}
        keyExtractor={(r) => r.id}
        contentInsetAdjustmentBehavior="automatic"
        keyboardDismissMode="on-drag"
        keyboardShouldPersistTaps="handled"
        ItemSeparatorComponent={() => <View style={estilos.separador} />}
        ListHeaderComponent={
          <View style={{ padding: espacio.l, gap: espacio.m }}>
            {Platform.OS === 'web' ? (
              <Campo
                value={busqueda}
                onChangeText={setBusqueda}
                placeholder="Nombre o marca…"
                accessibilityLabel="Buscar en el catálogo"
                autoFocus
                autoCapitalize="none"
              />
            ) : null}
            <Parrafo tenue style={{ fontSize: 14 }}>
              {q.length < 3
                ? 'Escribe al menos tres letras del nombre o de la marca. Si alguien ya lo tiene en Scentify, su ficha rellena el alta.'
                : 'Elige su ficha y solo te quedará lo tuyo: estaciones, momentos, contextos e inventario.'}
            </Parrafo>
          </View>
        }
        renderItem={({ item }) => (
          <Pressable
            accessibilityRole="button"
            accessibilityLabel={`${item.nombre}, ${item.marca}${item.miPerfumeId ? '. Ya lo tienes' : ''}`}
            onPress={() => {
              haptico.seleccion();
              elegir(item);
            }}
            android_ripple={{ color: color.superficieAlta }}
            style={({ pressed }) => [estilos.fila, pressed && Platform.OS !== 'android' && { backgroundColor: color.superficie }]}
          >
            <FotoFrasco url={item.fotoUrl} nombre={item.nombre} ancho={42} alto={56} />
            <View style={{ flex: 1, gap: 2 }}>
              <Text style={estilos.nombre} numberOfLines={1}>
                {item.nombre}
              </Text>
              <Text style={texto.tenue} numberOfLines={1}>
                {[item.marca, item.concentracion, item.anioLanzamiento].filter(Boolean).join(' · ')}
              </Text>
              {item.personas > 0 ? (
                <Text style={[texto.tenue, { fontSize: 13 }]}>
                  {item.personas === 1 ? '1 persona lo tiene' : `${item.personas} personas lo tienen`}
                </Text>
              ) : null}
            </View>
            {item.miPerfumeId ? <Etiquetilla>Ya lo tienes</Etiquetilla> : null}
            <Ionicons name="chevron-forward" size={18} color={color.borde} />
          </Pressable>
        )}
        ListEmptyComponent={
          q.length < 3 ? undefined : catalogo.isPending || (catalogo.isFetching && !catalogo.data) ? (
            <Cargando />
          ) : catalogo.isError ? (
            <View style={{ paddingHorizontal: espacio.l }}>
              <ErrorConReintento error={catalogo.error} alReintentar={() => void catalogo.refetch()} />
            </View>
          ) : (
            <View style={{ paddingHorizontal: espacio.l }}>
              <Parrafo>No hay nada en el catálogo que se llame «{q}».</Parrafo>
            </View>
          )
        }
        ListFooterComponent={
          <View style={{ padding: espacio.l, gap: espacio.s }}>
            <Boton
              titulo={q.length >= 3 ? `Añadir «${q}» a mano` : 'Añadir a mano'}
              variante={q.length >= 3 && resultados.length === 0 ? 'primario' : 'secundario'}
              alPulsar={aMano}
            />
            <Parrafo tenue style={{ fontSize: 13, textAlign: 'center' }}>
              ¿No es ninguno? Se creará una ficha nueva.
            </Parrafo>
          </View>
        }
      />
    </View>
  );
}

const estilos = StyleSheet.create({
  fila: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.m,
    minHeight: TACTIL + 24,
    paddingHorizontal: espacio.l,
    paddingVertical: espacio.s,
  },
  separador: { height: StyleSheet.hairlineWidth, backgroundColor: color.borde, marginLeft: espacio.l + 42 + espacio.m },
  nombre: { fontFamily: fuente.display, fontSize: 17, color: color.texto },
});
