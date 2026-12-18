/**
 * ¿Merece la pena comprarlo? (feature #18). Se marca el perfume igual que en
 * el alta (ficha con IA, notas, estaciones, momento y contextos) y, en vez de
 * guardarlo, se ve que aportaría a la colección: si llena casillas flojas o
 * cae donde ya vas servido, y si se parece a algo que ya tienes. No se guarda
 * nada salvo que se pulse «Lo he comprado» o «Guardar en la wishlist».
 *
 * `?deseoId=` llega desde un deseo; `?url&nombre&marca`, con lo que se sepa.
 * Sin nada, se escribe a mano (y con un enlace de Fragrantica se busca la
 * ficha en el catálogo).
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { router, Stack, useLocalSearchParams } from 'expo-router';
import { useEffect, useRef, useState } from 'react';
import { ScrollView, StyleSheet, Text, View, type HostInstance, type ScrollViewInstance } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Campo, Cargando, ErrorConReintento, FotoPerfume } from '~/componentes/ui';
import { avisarConAlerta } from '~/pantallas/wishlist/acciones';
import {
  evaluar,
  guardarBorrador,
  guardarDeseo,
  marcasDeLlegada,
  useLlegada,
  useVocabulario,
  type EntradaLlegada,
} from '~/pantallas/wishlist/datos';
import { EvitarTeclado, mostrarCampoEnfocado } from '~/pantallas/wishlist/EvitarTeclado';
import { conPendientes, FormularioMarcas, queFalta } from '~/pantallas/wishlist/FormularioMarcas';
import { InsigniaPrioridad } from '~/pantallas/wishlist/piezas';
import { ResultadoEvaluacion } from '~/pantallas/wishlist/ResultadoEvaluacion';
import type { Marcas, NivelNota, RespuestaEvaluar } from '~/pantallas/wishlist/tipos';
import { color, espacio, fuente, texto } from '~/tema';

const VACIAS: Marcas = {
  nombre: '',
  marca: '',
  fichaId: null,
  fragranticaUrl: '',
  concentracion: null,
  anioLanzamiento: null,
  notas: [],
  familiaIds: [],
  estaciones: [],
  momentos: [],
  contextoIds: [],
  parecidos: [],
};

export default function Evaluar() {
  const params = useLocalSearchParams<{ deseoId?: string; url?: string; nombre?: string; marca?: string }>();
  const margen = useSafeAreaInsets();
  const scroll = useRef<ScrollViewInstance>(null);
  const pie = useRef<HostInstance>(null);
  const vocabulario = useVocabulario();

  // Lo que se pide al servidor: lo de la URL de entrada o el enlace buscado a mano.
  const [entrada, setEntrada] = useState<EntradaLlegada>({
    deseoId: params.deseoId,
    url: params.url,
    nombre: params.nombre,
    marca: params.marca,
  });
  const conLlegada = Boolean(entrada.deseoId || entrada.url || entrada.nombre || entrada.marca);
  const llegada = useLlegada(entrada, conLlegada);
  // Buscando un enlace escrito a mano, la espera y el error van junto al campo,
  // sin tapar lo ya marcado.
  const [busquedaManual, setBusquedaManual] = useState(false);

  const [marcas, setMarcas] = useState<Marcas>(VACIAS);
  const pendientes = useRef<Partial<Record<NivelNota, string>>>({}).current;
  const iniciadas = useRef<string | null>(null);
  useEffect(() => {
    if (!llegada.data) return;
    const clave = JSON.stringify(entrada);
    if (iniciadas.current === clave) return;
    iniciadas.current = clave;
    const desdeServidor = marcasDeLlegada(llegada.data);
    // Lo ya marcado a mano se respeta; la ficha rellena lo que falte.
    setMarcas((m) =>
      m === VACIAS
        ? desdeServidor
        : {
            ...desdeServidor,
            contextoIds: m.contextoIds,
            estaciones: desdeServidor.estaciones.length > 0 ? desdeServidor.estaciones : m.estaciones,
            momentos: desdeServidor.momentos.length > 0 ? desdeServidor.momentos : m.momentos,
            notas: desdeServidor.notas.length > 0 ? desdeServidor.notas : m.notas,
          },
    );
  }, [llegada.data, entrada]);

  const [enlace, setEnlace] = useState('');
  const [errorEnlace, setErrorEnlace] = useState<string | null>(null);
  const [resultado, setResultado] = useState<RespuestaEvaluar | null>(null);
  const [valorando, setValorando] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [enWishlist, setEnWishlist] = useState<'no' | 'guardando' | 'si'>('no');
  // El deseo recién guardado desde el veredicto: si luego se compra, pasa a «Conseguidos».
  const [deseoNuevoId, setDeseoNuevoId] = useState<string | null>(null);

  const deseo = llegada.data?.deseo ?? null;
  const ficha = llegada.data?.ficha ?? null;

  async function valorar() {
    const completas = conPendientes(marcas, pendientes);
    const falta = queFalta(completas);
    if (falta) {
      haptico.error();
      setError(falta);
      return;
    }
    setMarcas(completas);
    setValorando(true);
    setError(null);
    try {
      const r = await evaluar(completas);
      haptico.exito();
      // La ScrollView se vuelve a montar (su `key`) y empieza arriba del todo:
      // un scrollTo({ y: 0 }) dejaría el principio bajo la cabecera translúcida.
      setResultado(r);
    } catch (e) {
      haptico.error();
      setError(e instanceof Error ? e.message : 'No se ha podido valorar. Inténtalo otra vez.');
    } finally {
      setValorando(false);
    }
  }

  function loHeComprado() {
    const borrador = guardarBorrador(marcas);
    const deseoId = deseo?.id ?? deseoNuevoId;
    router.push({ pathname: '/wishlist/comprado', params: { borrador, ...(deseoId ? { deseoId } : {}) } });
  }

  async function aLaWishlist() {
    if (!resultado) return;
    setEnWishlist('guardando');
    setError(null);
    try {
      const r = await guardarDeseo(null, {
        nombre: marcas.nombre.trim(),
        marca: marcas.marca.trim(),
        // Lo que merece la pena entra más arriba en la lista.
        prioridad: resultado.evaluacion.veredicto === 'merece' ? 'LO_QUIERO' : 'EN_EL_RADAR',
        fragranticaUrl: marcas.fragranticaUrl.trim() || null,
        notasFondo: marcas.notas.filter((n) => n.nivel === 'FONDO').map((n) => n.nombre).slice(0, 30),
      });
      haptico.exito();
      setEnWishlist('si');
      setDeseoNuevoId(r.id);
      if (r.aviso) void avisarConAlerta('Se parece a algo que ya tienes', r.aviso);
    } catch (e) {
      haptico.error();
      setEnWishlist('no');
      setError(e instanceof Error ? e.message : 'No se ha podido guardar en la wishlist.');
    }
  }

  function buscarEnlace() {
    const url = enlace.trim();
    if (!url) return;
    if (!/^https?:\/\/\S+\.\S+/i.test(url)) {
      haptico.error();
      setErrorEnlace('Eso no parece un enlace. Cópialo entero desde Fragrantica, con https://.');
      return;
    }
    setErrorEnlace(null);
    setBusquedaManual(true);
    setEntrada({ url, nombre: marcas.nombre.trim() || undefined, marca: marcas.marca.trim() || undefined });
  }

  /* ---------------------------------------------------------- estados */

  if (conLlegada && !llegada.data && !busquedaManual) {
    return (
      <View style={estilos.pantalla}>
        <ScrollView contentInsetAdjustmentBehavior="automatic" contentContainerStyle={estilos.contenido}>
          {llegada.isError ? (
            <ErrorConReintento error={llegada.error} alReintentar={() => void llegada.refetch()} />
          ) : (
            <Cargando />
          )}
        </ScrollView>
      </View>
    );
  }

  const nombreFijo = Boolean(deseo || ficha);

  return (
    <EvitarTeclado
      style={estilos.pantalla}
      alAjustar={(arriba) => mostrarCampoEnfocado(scroll.current, pie.current, arriba)}
    >
      {(tecladoArriba) => (
        <>
          <Stack.Screen options={{ title: resultado ? 'El veredicto' : '¿Merece la pena?' }} />
          <ScrollView
            key={resultado ? 'veredicto' : 'formulario'}
            ref={scroll}
            contentInsetAdjustmentBehavior="automatic"
            contentContainerStyle={estilos.contenido}
            keyboardShouldPersistTaps="handled"
            keyboardDismissMode="interactive"
          >
            {nombreFijo ? (
              <View style={estilos.perfume}>
                <FotoPerfume url={ficha?.fotoUrl} nombre={marcas.nombre || '?'} tamano={64} />
                <View style={{ flex: 1, gap: 2 }}>
                  <Text style={estilos.nombre} numberOfLines={2}>
                    {marcas.nombre}
                  </Text>
                  <Text style={texto.tenue}>{marcas.marca}</Text>
                </View>
                {deseo ? <InsigniaPrioridad prioridad={deseo.prioridad} /> : null}
              </View>
            ) : null}
            {ficha && !deseo && !resultado ? (
              <Boton
                titulo="No es este perfume"
                variante="fantasma"
                style={{ alignSelf: 'flex-start', marginTop: -espacio.m }}
                alPulsar={() => {
                  setEntrada({});
                  setBusquedaManual(false);
                  setEnlace('');
                  // Todo lo que rellenó la ficha equivocada (notas, familias,
                  // concentración, año…) se va con ella; solo queda lo marcado a mano.
                  for (const nivel of Object.keys(pendientes) as NivelNota[]) delete pendientes[nivel];
                  setMarcas((m) => ({ ...VACIAS, contextoIds: m.contextoIds }));
                }}
              />
            ) : null}

            {resultado ? (
              <ResultadoEvaluacion resultado={resultado}>
                <View style={{ gap: espacio.m }}>
                  {error ? <Aviso tipo="error">{error}</Aviso> : null}
                  <Boton
                    titulo="Lo he comprado"
                    icono={<Ionicons name="bag-check-outline" size={18} color={color.sobreAcento} />}
                    alPulsar={loHeComprado}
                  />
                  {deseo ? null : enWishlist === 'si' ? (
                    <Aviso tipo="hecho">Guardado en la wishlist.</Aviso>
                  ) : (
                    <Boton
                      titulo="Guardar en la wishlist"
                      variante="secundario"
                      cargando={enWishlist === 'guardando'}
                      alPulsar={() => void aLaWishlist()}
                    />
                  )}
                  <Boton titulo="Cambiar lo marcado" variante="fantasma" alPulsar={() => setResultado(null)} />
                </View>
              </ResultadoEvaluacion>
            ) : (
              <>
                <Text style={texto.tenue}>
                  Marca para qué lo usarías y te digo si llena huecos de tu colección o cae donde ya vas servido. No se
                  guarda nada hasta que lo compres.
                </Text>
                {llegada.data?.miFrascoId ? (
                  <View style={{ gap: espacio.s }}>
                    <Aviso>Este perfume ya está en tu colección.</Aviso>
                    <Boton
                      titulo="Ver el que tienes"
                      variante="secundario"
                      alPulsar={() => router.push(`/coleccion/${llegada.data?.miFrascoId}`, { withAnchor: true })}
                    />
                  </View>
                ) : null}
                {llegada.data?.sinFrecuencia ? (
                  <Aviso>
                    Ninguno de tus contextos tiene dicho cuántas veces lo usas a la semana, y sin eso no se puede valorar.
                    Ponlo en Tú › Ajustes.
                  </Aviso>
                ) : null}
                {llegada.data?.sinFrecuencia ? (
                  <Boton titulo="Ir a Ajustes" variante="secundario" alPulsar={() => router.navigate('/tu/ajustes', { withAnchor: true })} />
                ) : null}

                {nombreFijo ? null : (
                  <View style={{ gap: espacio.s }}>
                    <Campo
                      etiqueta="Enlace de Fragrantica (opcional)"
                      value={enlace}
                      onChangeText={(t) => {
                        setEnlace(t);
                        setErrorEnlace(null);
                      }}
                      error={errorEnlace}
                      placeholder="https://www.fragrantica.es/perfume/…"
                      autoCapitalize="none"
                      autoCorrect={false}
                      keyboardType="url"
                      returnKeyType="search"
                      onSubmitEditing={buscarEnlace}
                      accessibilityLabel="Enlace de Fragrantica"
                    />
                    {enlace.trim() ? (
                      <Boton
                        titulo="Buscar su ficha en el catálogo"
                        variante="secundario"
                        cargando={llegada.isFetching}
                        alPulsar={buscarEnlace}
                      />
                    ) : null}
                    {busquedaManual && llegada.isError && !llegada.isFetching ? (
                      <Aviso tipo="error">{llegada.error instanceof Error ? llegada.error.message : 'No se ha podido buscar.'}</Aviso>
                    ) : null}
                    {llegada.data && entrada.url && !ficha && !llegada.data.miFrascoId ? (
                      <Text style={[texto.tenue, { fontSize: 13 }]}>
                        No está en el catálogo: rellénalo a mano o con IA.
                      </Text>
                    ) : null}
                  </View>
                )}

                <FormularioMarcas
                  marcas={marcas}
                  alCambiar={setMarcas}
                  vocabulario={vocabulario.data}
                  nombreFijo={nombreFijo}
                  pendientes={pendientes}
                />
              </>
            )}
          </ScrollView>
          {resultado ? null : (
            <View
              ref={pie}
              style={[estilos.pie, { paddingBottom: tecladoArriba ? espacio.m : Math.max(margen.bottom, espacio.l) }]}
            >
              {error ? <Aviso tipo="error">{error}</Aviso> : null}
              <Boton titulo={valorando ? 'Valorando…' : '¿Merece la pena?'} cargando={valorando} alPulsar={() => void valorar()} />
            </View>
          )}
        </>
      )}
    </EvitarTeclado>
  );
}

const estilos = StyleSheet.create({
  pantalla: { flex: 1, backgroundColor: color.fondo },
  contenido: { padding: espacio.l, gap: espacio.xl, paddingBottom: espacio.xxl * 2 },
  perfume: { flexDirection: 'row', alignItems: 'center', gap: espacio.m },
  nombre: { fontFamily: fuente.display, fontSize: 21, lineHeight: 27, color: color.texto },
  pie: {
    gap: espacio.m,
    paddingHorizontal: espacio.l,
    paddingTop: espacio.m,
    borderTopWidth: StyleSheet.hairlineWidth,
    borderTopColor: color.borde,
    backgroundColor: color.fondo,
  },
});
