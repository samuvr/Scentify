/**
 * Sugerir: «¿qué me pongo?». Pregunta solo para cuándo, momento y contexto;
 * la estacion la deduce el servidor del tiempo real, la enseña con su
 * explicacion y deja sobrescribirla.
 *
 * Abre al instante con la ultima respuesta guardada (cache persistida) y
 * refresca detras; sin red sigue enseñando lo de la ultima vez y lo dice.
 */
import { router, useLocalSearchParams } from 'expo-router';
import { useCallback, useEffect, useRef, useState, type ReactElement } from 'react';
import { ActivityIndicator, FlatList, RefreshControl, StyleSheet, Text, View } from 'react-native';
import { ErrorApi, esSinConexion } from '~/api/cliente';
import { Aviso, Boton, Cargando, ErrorConReintento, Etiqueta, Vacio } from '~/componentes/ui';
import { color, espacio } from '~/tema';
import { useAccionesSugerir } from './acciones';
import { useRecomendacion } from './datos';
import { EstadoVacio } from './EstadoVacio';
import { SelectorPeticion } from './SelectorPeticion';
import { FilaRecomendacion, TarjetaPrincipal, type AccionesTarjeta } from './Tarjetas';
import type { PeticionSugerir, Recomendacion, RespuestaRecomendacion } from './tipos';

const INICIAL: PeticionSugerir = { manana: false, momento: null, contextoId: null, estaciones: null };

/** La linea bajo el selector: de donde sale la estacion (o por que no cuenta). */
function explicacionEstacion(d: RespuestaRecomendacion): string {
  const c = d.contextoElegido;
  if (c?.atemporal) {
    return `En ${c.nombre} da igual la hora y la estación: solo cuenta que lo tengas marcado para ${c.nombre}.`;
  }
  if (d.estacionesForzadas) return 'Estación elegida a mano.';
  return d.estacion.explicacion + (d.estacion.origen === 'CALENDARIO' ? ' Sin conexión con Open-Meteo.' : '');
}

export function PantallaSugerir() {
  // Desde el aviso «Qué me pongo a continuación»: para hoy o para mañana.
  const { dia, en } = useLocalSearchParams<{ dia?: string; en?: string }>();
  const [peticion, setPeticion] = useState<PeticionSugerir>(() => ({ ...INICIAL, manana: dia === 'manana' }));
  const [atendido, setAtendido] = useState(en);
  if (en !== atendido) {
    setAtendido(en);
    if (dia) setPeticion({ ...INICIAL, manana: dia === 'manana' });
  }
  const consulta = useRecomendacion(peticion);
  const datos = consulta.data;
  const acciones = useAccionesSugerir(peticion, datos);
  const [refrescando, setRefrescando] = useState(false);
  const { setAviso } = acciones;

  // La ultima peticion que llego a pintarse con datos del servidor. Si sin red
  // se cambia a una que nunca se ha pedido (otro contexto, otro momento), no
  // hay nada que enseñar: en vez de tapar la pantalla con «Sin conexion» y
  // dejar sin selector para volver, se vuelve a la de antes y se avisa.
  const ultimaBuena = useRef<PeticionSugerir | null>(null);
  useEffect(() => {
    if (consulta.isSuccess && !consulta.isPlaceholderData) ultimaBuena.current = peticion;
  }, [consulta.isSuccess, consulta.isPlaceholderData, peticion]);
  useEffect(() => {
    const anterior = ultimaBuena.current;
    if (!consulta.isError || consulta.data) return;
    if (!anterior || anterior === peticion) return;
    setPeticion(anterior);
    setAviso({
      tipo: 'error',
      texto: esSinConexion(consulta.error)
        ? 'Sin conexión: no se puede pedir otra sugerencia hasta que vuelva la cobertura.'
        : consulta.error instanceof ErrorApi
          ? consulta.error.message
          : 'No se ha podido cambiar la sugerencia. Inténtalo otra vez.',
    });
  }, [consulta.isError, consulta.data, consulta.error, peticion, setAviso]);

  const cambiar = useCallback(
    (cambios: Partial<PeticionSugerir>) => {
      setAviso(null);
      setPeticion((p) => ({ ...p, ...cambios }));
    },
    [setAviso],
  );

  const refrescar = useCallback(async () => {
    setRefrescando(true);
    try {
      await consulta.refetch();
    } finally {
      setRefrescando(false);
    }
  }, [consulta]);

  const accionesDe = (r: Recomendacion): AccionesTarjeta => ({
    estado: acciones.estadoDe(r.perfume.id),
    paraManana: datos?.paraManana ?? false,
    alAbrir: () => router.push(`/coleccion/${r.perfume.id}`, { withAnchor: true }),
    alPonerselo: () => void acciones.meLoPongo(r),
    alDescartar: () => void acciones.otro(r),
    alRegistrarConDetalles: () => acciones.conDetalles(r),
  });

  // Sin red y con algo guardado se sigue enseñando lo guardado, con aviso.
  const sinRed = consulta.isError && esSinConexion(consulta.error);
  const cambiando = consulta.isFetching && consulta.isPlaceholderData;

  const cabecera = datos ? (
    <View style={estilos.cabecera}>
      <SelectorPeticion datos={datos} alCambiar={cambiar} />
      <View style={estilos.filaExplicacion}>
        <Text style={estilos.explicacion}>{explicacionEstacion(datos)}</Text>
        {cambiando ? <ActivityIndicator size="small" color={color.acento} /> : null}
      </View>
      {sinRed ? <Aviso>Sin conexión: esto es lo de la última vez que se actualizó.</Aviso> : null}
      {consulta.isError && !sinRed ? (
        <ErrorConReintento error={consulta.error} alReintentar={() => void consulta.refetch()} />
      ) : null}
      {acciones.aviso ? <Aviso tipo={acciones.aviso.tipo}>{acciones.aviso.texto}</Aviso> : null}
    </View>
  ) : undefined;

  let vacio: ReactElement | undefined;
  if (!datos) {
    if (consulta.isError) {
      vacio = esSinConexion(consulta.error) ? (
        <Vacio
          titulo="Sin conexión"
          texto="Para sugerirte algo hace falta conectar con el servidor una vez. Puedes registrar igual desde Hoy."
          accion={<Boton titulo="Reintentar" variante="secundario" alPulsar={() => void consulta.refetch()} />}
        />
      ) : (
        <ErrorConReintento error={consulta.error} alReintentar={() => void consulta.refetch()} />
      );
    } else {
      vacio = <Cargando />;
    }
  } else if (datos.recomendaciones.length === 0) {
    vacio = <EstadoVacio datos={datos} alUsarEstacionCalculada={() => cambiar({ estaciones: null })} />;
  }

  return (
    <FlatList
      style={estilos.lista}
      contentContainerStyle={estilos.contenido}
      contentInsetAdjustmentBehavior="automatic"
      data={datos?.recomendaciones ?? []}
      keyExtractor={(r) => r.perfume.id}
      ListHeaderComponent={cabecera}
      ListEmptyComponent={vacio}
      renderItem={({ item, index }) =>
        index === 0 ? (
          <TarjetaPrincipal r={item} a={accionesDe(item)} />
        ) : (
          <View>
            {index === 1 ? <Etiqueta style={estilos.siNo}>Si no, también encajan</Etiqueta> : null}
            <FilaRecomendacion r={item} a={accionesDe(item)} />
          </View>
        )
      }
      refreshControl={
        <RefreshControl
          refreshing={refrescando}
          onRefresh={() => void refrescar()}
          tintColor={color.acento}
          colors={[color.acento]}
          progressBackgroundColor={color.superficieAlta}
        />
      }
    />
  );
}

const estilos = StyleSheet.create({
  lista: { flex: 1, backgroundColor: color.fondo },
  contenido: { padding: espacio.l, paddingBottom: espacio.xxl * 2, gap: espacio.s },
  cabecera: { gap: espacio.l, marginBottom: espacio.m },
  filaExplicacion: { flexDirection: 'row', alignItems: 'center', gap: espacio.s },
  explicacion: { flex: 1, fontSize: 14, lineHeight: 20, color: color.textoTenue },
  siNo: { marginTop: espacio.xl, marginBottom: espacio.xs },
});
