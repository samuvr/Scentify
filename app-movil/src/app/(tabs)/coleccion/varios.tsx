/**
 * «Varios a la vez»: una tanda de perfumes con un solo prompt de IA.
 *   1. La lista, un perfume por linea, como se tenga apuntada.
 *   2. El prompt, que se envia al agente con la hoja de compartir, y el
 *      cuadro donde pegar su respuesta.
 *   3. La revision: una tarjeta por perfume, donde se elige si va a la
 *      coleccion (frasco o decant), a la wishlist o a ninguna parte.
 * Se guarda todo de una vez y se dice, perfume a perfume, como ha ido.
 */
import { entregarPrompt } from '~/componentes/prompt';
import Ionicons from '@expo/vector-icons/Ionicons';
import { router, Stack, usePreventRemove } from 'expo-router';
import { useMemo, useRef, useState } from 'react';
import { Platform, Pressable, ScrollView, StyleSheet, Text, View, type ScrollViewInstance } from 'react-native';
import {
  leerRespuestaVarias,
  lineasDeLista,
  MAXIMO_LOTE,
  promptVariasFichas,
  type FichaDePrompt,
  type LecturaDelLote,
} from '@/dominio/ficha-por-prompt';
import { esSinConexion } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Campo, Cargando, Chip, ErrorConReintento, FilaChips, Parrafo } from '~/componentes/ui';
import { confirmar } from '~/pantallas/coleccion/acciones';
import { guardarLote, loQueYaTengo, useVocabulario } from '~/pantallas/coleccion/datos';
import { Segmentado, TextoCabecera } from '~/pantallas/coleccion/piezas';
import { esDecant, ESTACIONES, NIVELES, NOMBRE_ESTACION, NOMBRE_MOMENTO } from '~/pantallas/coleccion/textos';
import type { Estacion, EstadoPerfume, Momento, ResultadoDelLote } from '~/pantallas/coleccion/tipos';
import { color, espacio, fuente, TACTIL, texto } from '~/tema';

type Destino = 'FRASCO' | 'DECANT' | 'WISHLIST' | 'NO';
type Paso = 'lista' | 'prompt' | 'revision' | 'hecho';

interface Tarjeta {
  lectura: LecturaDelLote;
  destino: Destino;
  estaciones: Estacion[];
  momentos: Momento[];
  contextoIds: string[];
  /** Lo que ya tengo de este perfume, si lo tengo. */
  yaTengo?: { id: string; estado: EstadoPerfume } | null;
}

const DESTINOS: { valor: Destino; titulo: string }[] = [
  { valor: 'FRASCO', titulo: 'Frasco' },
  { valor: 'DECANT', titulo: 'Decant' },
  { valor: 'WISHLIST', titulo: 'Wishlist' },
  { valor: 'NO', titulo: 'No' },
];

const alternar = <T,>(lista: T[], valor: T): T[] =>
  lista.includes(valor) ? lista.filter((v) => v !== valor) : [...lista, valor];
const aColeccion = (d: Destino) => d === 'FRASCO' || d === 'DECANT';

function faltas(t: Tarjeta): string[] {
  if (!aColeccion(t.destino)) return [];
  return [
    t.estaciones.length === 0 ? 'una estación' : null,
    t.momentos.length === 0 ? 'día o noche' : null,
    t.contextoIds.length === 0 ? 'un contexto' : null,
  ].filter((f): f is string => f !== null);
}

function tarjetaDe(lectura: LecturaDelLote): Tarjeta {
  return lectura.ok
    ? {
        lectura,
        destino: 'FRASCO',
        estaciones: lectura.ficha.estaciones,
        momentos: lectura.ficha.momentos,
        contextoIds: lectura.ficha.contextoIds,
      }
    : { lectura, destino: 'NO', estaciones: [], momentos: [], contextoIds: [] };
}

/** Lo que se manda al servidor por cada tarjeta que se guarda (como la web). */
function envioDe(t: Tarjeta, ficha: FichaDePrompt) {
  const nombre = ficha.nombre ?? '';
  const marca = ficha.marca ?? '';
  if (t.destino === 'WISHLIST') {
    return {
      destino: 'WISHLIST' as const,
      deseo: {
        nombre,
        marca,
        notas: ficha.resumen?.slice(0, 2000) ?? null,
        notasFondo: ficha.notas
          .filter((n) => n.nivel === 'FONDO')
          .map((n) => n.nombre.slice(0, 80))
          .slice(0, 30),
        // La ficha entera, para el catálogo: de ella sale la valoración.
        ficha: {
          nombre,
          marca,
          concentracion: ficha.concentracion,
          anioLanzamiento: ficha.anio,
          notas: ficha.notas.map((n, orden) => ({ ...n, nombre: n.nombre.slice(0, 80), orden })),
          familiaIds: ficha.familiaIds,
          parecidos: ficha.parecidos,
          estaciones: t.estaciones,
          momentos: t.momentos,
        },
        contextoIds: t.contextoIds,
      },
    };
  }
  return {
    destino: 'COLECCION' as const,
    perfume: {
      nombre,
      marca,
      concentracion: ficha.concentracion,
      anioLanzamiento: ficha.anio,
      estado: t.destino === 'DECANT' ? 'DECANT' : 'LO_TENGO',
      notas: ficha.notas.map((n, orden) => ({ ...n, nombre: n.nombre.slice(0, 80), orden })),
      familiaIds: ficha.familiaIds,
      parecidos: ficha.parecidos,
      contextoIds: t.contextoIds,
      estaciones: t.estaciones,
      momentos: t.momentos,
    },
  };
}

export default function Varios() {
  const vocabulario = useVocabulario();
  const [paso, setPaso] = useState<Paso>('lista');
  const [lista, setLista] = useState('');
  const [prompt, setPrompt] = useState('');
  const [respuesta, setRespuesta] = useState('');
  const [error, setError] = useState<string | null>(null);
  const [tarjetas, setTarjetas] = useState<Tarjeta[]>([]);
  const [resultados, setResultados] = useState<(ResultadoDelLote | null)[] | null>(null);
  const [guardando, setGuardando] = useState(false);
  const desplazable = useRef<ScrollViewInstance>(null);
  // La tanda en pantalla y las tarjetas cuyo destino ya ha tocado el usuario:
  // la respuesta de «ya lo tengo» llega tarde y no debe pisar ni otra tanda
  // ni lo que se ha elegido a mano.
  const tandaActual = useRef<Tarjeta[] | null>(null);
  const destinoTocado = useRef(new Set<number>());
  const lineas = useMemo(() => lineasDeLista(lista), [lista]);

  const familias = vocabulario.data?.familias ?? [];
  const contextos = vocabulario.data?.contextos ?? [];
  const nombreFamilia = useMemo(() => new Map(familias.map((f) => [f.id, f.nombre])), [familias]);

  // Con trabajo a medias se pregunta antes de cerrar.
  const aMedias = paso !== 'hecho' && (lista.trim() !== '' || respuesta.trim() !== '' || tarjetas.length > 0);
  usePreventRemove(aMedias, ({ repeat }) => {
    void confirmar('¿Dejar la tanda a medias?', 'Lo que has pegado no se ha guardado.', 'Salir', true).then((si) => {
      if (si) repeat();
    });
  });

  const arriba = () => desplazable.current?.scrollTo({ y: 0, animated: false });

  const prepararPrompt = () => {
    setPrompt(promptVariasFichas(lineas, familias, contextos.map((c) => c.nombre)));
    setPaso('prompt');
    arriba();
  };

  const enviarPrompt = () => entregarPrompt(prompt);

  const leer = () => {
    const lectura = leerRespuestaVarias(respuesta, familias, contextos);
    if (!lectura.ok) {
      haptico.error();
      setError(lectura.mensaje);
      return;
    }
    setError(null);
    const nuevas = lectura.perfumes.map(tarjetaDe);
    tandaActual.current = nuevas;
    destinoTocado.current = new Set();
    setTarjetas(nuevas);
    setPaso('revision');
    haptico.exito();
    arriba();
    void marcarLosQueYaTengo(nuevas);
  };

  /** Los que ya estan en la coleccion se marcan y pasan a «No». */
  const marcarLosQueYaTengo = async (nuevas: Tarjeta[]) => {
    const consultables = nuevas.flatMap((t, i) =>
      t.lectura.ok && t.lectura.ficha.nombre && t.lectura.ficha.marca
        ? [{ i, nombre: t.lectura.ficha.nombre, marca: t.lectura.ficha.marca, concentracion: t.lectura.ficha.concentracion }]
        : [],
    );
    if (consultables.length === 0) return;
    try {
      const tengo = await loQueYaTengo(consultables.map(({ nombre, marca, concentracion }) => ({ nombre, marca, concentracion })));
      if (tandaActual.current !== nuevas) return;
      const porIndice = new Map(consultables.map((c, k) => [c.i, tengo[k] ?? null]));
      setTarjetas((ts) =>
        ts.map((t, i) => {
          const ya = porIndice.get(i);
          if (!ya) return t;
          return destinoTocado.current.has(i) ? { ...t, yaTengo: ya } : { ...t, yaTengo: ya, destino: 'NO' };
        }),
      );
    } catch {
      // Sin el aviso se guarda igual: el servidor no duplica sin preguntar.
    }
  };

  const cambiar = (i: number, cambios: Partial<Tarjeta>) => {
    if (cambios.destino !== undefined) destinoTocado.current.add(i);
    setTarjetas((ts) => ts.map((t, j) => (j === i ? { ...t, ...cambios } : t)));
  };

  const elegidas = tarjetas.filter((t) => t.lectura.ok && t.destino !== 'NO');
  const incompletas = elegidas.filter((t) => faltas(t).length > 0).length;

  const guardar = async () => {
    const envio = tarjetas.map((t) => (t.lectura.ok && t.destino !== 'NO' ? envioDe(t, t.lectura.ficha) : null));
    setGuardando(true);
    setError(null);
    try {
      const guardados = await guardarLote(envio.filter((e) => e !== null));
      let k = 0;
      setResultados(envio.map((e) => (e === null ? null : (guardados[k++] ?? null))));
      setPaso('hecho');
      haptico.exito();
      arriba();
    } catch (e) {
      haptico.error();
      setError(
        esSinConexion(e)
          ? 'Sin conexión: no se ha guardado nada. Vuelve a pulsar cuando tengas cobertura.'
          : e instanceof Error
            ? e.message
            : 'No se ha podido guardar.',
      );
    } finally {
      setGuardando(false);
    }
  };

  const otraTanda = () => {
    setLista('');
    setPrompt('');
    setRespuesta('');
    tandaActual.current = null;
    setTarjetas([]);
    setResultados(null);
    setPaso('lista');
  };

  const cabecera = (
    <Stack.Screen
      options={{
        headerLeft: () =>
          paso === 'hecho' ? null : <TextoCabecera titulo="Cancelar" alPulsar={() => router.back()} />,
        headerRight: () =>
          paso === 'hecho' ? <TextoCabecera titulo="Listo" fuerte alPulsar={() => router.back()} /> : null,
      }}
    />
  );

  if (!vocabulario.data) {
    return (
      <View style={estilos.raiz}>
        {cabecera}
        <View style={{ padding: espacio.l }}>
          {vocabulario.isError ? (
            <ErrorConReintento error={vocabulario.error} alReintentar={() => void vocabulario.refetch()} />
          ) : (
            <Cargando />
          )}
        </View>
      </View>
    );
  }

  return (
    // Sin KeyboardAvoidingView: en la hoja modal no contaba el hueco de arriba
    // ni la cabecera y el final quedaba bajo el teclado. En iOS lo ajusta el
    // ScrollView; en Android, la ventana (adjustResize).
    <View style={estilos.raiz}>
      {cabecera}
      <ScrollView
        ref={desplazable}
        contentInsetAdjustmentBehavior="automatic"
        automaticallyAdjustKeyboardInsets
        keyboardShouldPersistTaps="handled"
        keyboardDismissMode="interactive"
        contentContainerStyle={estilos.contenido}
      >
        <Pasos paso={paso} />

        {paso === 'lista' ? (
          <>
            <Parrafo tenue>
              Un solo prompt para tu agente de IA con toda la lista; revisas lo que encuentre y lo guardas de golpe.
            </Parrafo>
            <Campo
              etiqueta="Tus perfumes, uno por línea"
              accessibilityLabel="Tus perfumes, uno por línea"
              value={lista}
              onChangeText={setLista}
              multiline
              autoCapitalize="words"
              placeholder={'Sauvage, Dior EDT\nAventus, Creed\nLayton, Parfums de Marly'}
              style={estilos.area}
            />
            <Parrafo tenue style={{ fontSize: 14 }}>
              Nombre y marca, como los tengas apuntados. La concentración, si la sabes. Caben {MAXIMO_LOTE} por tanda.
            </Parrafo>
            {lineas.length > MAXIMO_LOTE ? (
              <Aviso>
                Hay {lineas.length}: van los {MAXIMO_LOTE} primeros. Los demás, en otra tanda.
              </Aviso>
            ) : null}
            <Boton
              titulo={lineas.length === 0 ? 'Preparar el prompt' : `Preparar el prompt (${Math.min(lineas.length, MAXIMO_LOTE)})`}
              desactivado={lineas.length === 0}
              alPulsar={prepararPrompt}
            />
            <Boton
              titulo="Ya tengo la respuesta del agente"
              variante="fantasma"
              alPulsar={() => {
                setPaso('prompt');
                arriba();
              }}
            />
          </>
        ) : null}

        {paso === 'prompt' ? (
          <>
            {prompt ? (
              <View style={estilos.tarjeta}>
                <Text style={[texto.cuerpo, { fontWeight: '600' }]}>1. Envía el prompt</Text>
                <Parrafo tenue style={{ fontSize: 14 }}>
                  Ábrelo en una conversación nueva de tu agente de IA (ChatGPT, Claude, Gemini…), con la búsqueda en
                  internet activada. Con muchos perfumes puede tardar un poco.
                </Parrafo>
                <Text style={estilos.prompt} numberOfLines={6} selectable>
                  {prompt}
                </Text>
                <Boton
                  titulo="Copiar el prompt para la IA"
                  icono={<Ionicons name="share-outline" size={18} color={color.sobreAcento} />}
                  alPulsar={() => void enviarPrompt()}
                />
              </View>
            ) : null}
            <View style={estilos.tarjeta}>
              <Text style={[texto.cuerpo, { fontWeight: '600' }]}>
                {prompt ? '2. Pega aquí su respuesta' : 'Pega aquí la respuesta del agente'}
              </Text>
              <Campo
                value={respuesta}
                onChangeText={(t) => {
                  setRespuesta(t);
                  setError(null);
                }}
                multiline
                autoCapitalize="none"
                autoCorrect={false}
                placeholder={'```json { "perfumes": [ … ] } ```'}
                accessibilityLabel="Respuesta del agente de IA"
                style={estilos.area}
                error={error}
              />
              <Boton titulo="Revisar los perfumes" desactivado={!respuesta.trim()} alPulsar={leer} />
            </View>
            <Boton
              titulo="Volver a la lista"
              variante="fantasma"
              alPulsar={() => {
                setPaso('lista');
                arriba();
              }}
            />
          </>
        ) : null}

        {paso === 'revision' ? (
          <>
            <Parrafo tenue>
              Revisa lo que ha encontrado el agente. Elige dónde va cada uno y corrige lo que haga falta; luego podrás
              cambiar lo tuyo en cada uno.
            </Parrafo>
            {tarjetas.map((t, i) => (
              <TarjetaDelLote
                key={i}
                tarjeta={t}
                contextos={contextos}
                nombreFamilia={nombreFamilia}
                cambiar={(c) => cambiar(i, c)}
              />
            ))}
            {incompletas > 0 ? (
              <Aviso>
                {incompletas === 1
                  ? 'A un perfume le falta categorización.'
                  : `A ${incompletas} perfumes les falta categorización.`}
              </Aviso>
            ) : null}
            {error ? <Aviso tipo="error">{error}</Aviso> : null}
            <Boton
              titulo={elegidas.length === 1 ? 'Guardar 1 perfume' : `Guardar ${elegidas.length} perfumes`}
              cargando={guardando}
              desactivado={elegidas.length === 0 || incompletas > 0}
              alPulsar={() => void guardar()}
            />
            <Boton
              titulo="Volver a la respuesta"
              variante="fantasma"
              alPulsar={() => {
                setPaso('prompt');
                arriba();
              }}
            />
          </>
        ) : null}

        {paso === 'hecho' && resultados ? (
          <Resultados
            tarjetas={tarjetas}
            resultados={resultados}
            otraTanda={otraTanda}
          />
        ) : null}
      </ScrollView>
    </View>
  );
}

function Pasos({ paso }: { paso: Paso }) {
  const orden: Paso[] = ['lista', 'prompt', 'revision', 'hecho'];
  const nombres = ['Lista', 'Prompt', 'Revisión', 'Hecho'];
  const actual = orden.indexOf(paso);
  return (
    <View
      accessible
      accessibilityLabel={`Paso ${actual + 1} de 4: ${nombres[actual]}`}
      style={{ flexDirection: 'row', gap: espacio.xs }}
    >
      {orden.map((p, i) => (
        <View key={p} style={{ flex: 1, gap: 4 }}>
          <View style={{ height: 4, backgroundColor: i <= actual ? color.acento : color.borde }} />
          <Text style={[texto.tenue, { fontSize: 12 }, i === actual && { color: color.texto }]}>{nombres[i]}</Text>
        </View>
      ))}
    </View>
  );
}

function TarjetaDelLote({
  tarjeta: t,
  contextos,
  nombreFamilia,
  cambiar,
}: {
  tarjeta: Tarjeta;
  contextos: { id: string; nombre: string }[];
  nombreFamilia: Map<string, string>;
  cambiar: (cambios: Partial<Tarjeta>) => void;
}) {
  const [verResumen, setVerResumen] = useState(false);
  if (!t.lectura.ok) {
    return (
      <View style={[estilos.tarjeta, { opacity: 0.8 }]}>
        <Text style={estilos.nombre}>
          {t.lectura.nombre ?? 'Sin nombre'}
          {t.lectura.marca ? <Text style={texto.tenue}> · {t.lectura.marca}</Text> : null}
        </Text>
        <Parrafo tenue style={{ fontSize: 14 }}>
          {t.lectura.mensaje} Dalo de alta suelto desde «+».
        </Parrafo>
      </View>
    );
  }
  const f = t.lectura.ficha;
  const falta = faltas(t);
  const familias = f.familiaIds.map((id) => nombreFamilia.get(id)).filter(Boolean);
  return (
    <View style={estilos.tarjeta}>
      {t.yaTengo ? (
        <Pressable
          accessibilityRole="link"
          onPress={() => router.push({ pathname: '/coleccion/[id]', params: { id: t.yaTengo!.id, desde: 'modal' } })}
          style={({ pressed }) => [estilos.yaTengo, pressed && { opacity: 0.7 }]}
        >
          <Text style={texto.cuerpo}>
            Ya lo tienes{esDecant(t.yaTengo.estado) ? ' en decant' : ''}. <Text style={{ color: color.acento }}>Ver el que tienes</Text>
          </Text>
        </Pressable>
      ) : null}
      <View>
        <Text style={estilos.nombre}>{f.nombre}</Text>
        <Text style={texto.tenue}>{[f.marca, f.concentracion, f.anio].filter(Boolean).join(' · ')}</Text>
        {familias.length > 0 ? <Text style={[texto.cuerpo, { fontSize: 14, marginTop: 4 }]}>{familias.join(' · ')}</Text> : null}
      </View>
      {NIVELES.map(({ clave, titulo }) => {
        const delNivel = f.notas.filter((n) => n.nivel === clave).map((n) => n.nombre);
        return delNivel.length > 0 ? (
          <Text key={clave} style={{ fontSize: 13, color: color.texto }}>
            <Text style={texto.tenue}>{titulo}: </Text>
            {delNivel.join(', ')}
          </Text>
        ) : null;
      })}
      {f.parecidos.length > 0 ? (
        <Text style={{ fontSize: 13, color: color.texto }}>
          <Text style={texto.tenue}>Me recuerda a: </Text>
          {f.parecidos.map((p) => (p.marca ? `${p.nombre} (${p.marca})` : p.nombre)).join(', ')}
        </Text>
      ) : null}
      {f.resumen ? (
        <Pressable
          accessibilityRole="button"
          accessibilityState={{ expanded: verResumen }}
          accessibilityHint={verResumen ? undefined : 'Muestra el resumen del agente'}
          onPress={() => setVerResumen((v) => !v)}
          style={{ minHeight: TACTIL, justifyContent: 'center' }}
        >
          <Text style={[texto.tenue, { fontSize: 13 }]}>
            {verResumen ? f.resumen : 'Lo que dice el agente ›'}
          </Text>
        </Pressable>
      ) : null}
      <Segmentado opciones={DESTINOS} valor={t.destino} alCambiar={(destino) => cambiar({ destino })} etiquetaAccesible="Dónde va" />
      {aColeccion(t.destino) ? (
        <View style={{ gap: espacio.s }}>
          <FilaChips>
            {ESTACIONES.map((e) => (
              <Chip key={e} titulo={NOMBRE_ESTACION[e]} activo={t.estaciones.includes(e)} alPulsar={() => cambiar({ estaciones: alternar(t.estaciones, e) })} />
            ))}
          </FilaChips>
          <FilaChips>
            {(['DIA', 'NOCHE'] as const).map((m) => (
              <Chip key={m} titulo={NOMBRE_MOMENTO[m]} activo={t.momentos.includes(m)} alPulsar={() => cambiar({ momentos: alternar(t.momentos, m) })} />
            ))}
          </FilaChips>
          <FilaChips>
            {contextos.map((c) => (
              <Chip key={c.id} titulo={c.nombre} activo={t.contextoIds.includes(c.id)} alPulsar={() => cambiar({ contextoIds: alternar(t.contextoIds, c.id) })} />
            ))}
          </FilaChips>
          {falta.length > 0 ? <Text style={{ color: color.idNula, fontSize: 13 }}>Falta {falta.join(', ')}.</Text> : null}
        </View>
      ) : null}
    </View>
  );
}

function Resultados({
  tarjetas,
  resultados,
  otraTanda,
}: {
  tarjetas: Tarjeta[];
  resultados: (ResultadoDelLote | null)[];
  otraTanda: () => void;
}) {
  const bien = resultados.filter((r) => r?.ok).length;
  return (
    <>
      <Aviso tipo={bien > 0 ? 'hecho' : 'info'}>
        {bien === 0 ? 'No se ha guardado ninguno.' : bien === 1 ? 'Guardado 1 perfume.' : `Guardados ${bien} perfumes.`}
      </Aviso>
      {tarjetas.map((t, i) => {
        const r = resultados[i];
        if (!r) return null;
        const nombre = t.lectura.ok ? t.lectura.ficha.nombre : t.lectura.nombre;
        const marca = t.lectura.ok ? t.lectura.ficha.marca : t.lectura.marca;
        return (
          <View key={i} style={estilos.tarjeta}>
            <Text style={estilos.nombre}>
              {nombre} <Text style={texto.tenue}>· {marca}</Text>
            </Text>
            {r.ok ? (
              r.destino === 'WISHLIST' ? (
                <Text style={texto.tenue}>En la wishlist.</Text>
              ) : (
                <Boton titulo="Ver en la colección" variante="secundario" alPulsar={() => router.push({ pathname: '/coleccion/[id]', params: { id: r.id, desde: 'modal' } })} />
              )
            ) : (
              <>
                <Text style={{ color: color.idNula }}>{r.error}</Text>
                {r.duplicado ? (
                  <Boton titulo="Ver el que tienes" variante="secundario" alPulsar={() => router.push({ pathname: '/coleccion/[id]', params: { id: r.duplicado!, desde: 'modal' } })} />
                ) : null}
              </>
            )}
          </View>
        );
      })}
      <Boton titulo="Ir a la colección" alPulsar={() => router.back()} />
      <Boton titulo="Otra tanda" variante="fantasma" alPulsar={otraTanda} />
    </>
  );
}

const estilos = StyleSheet.create({
  raiz: { flex: 1, backgroundColor: color.fondo },
  contenido: { padding: espacio.l, gap: espacio.l, paddingBottom: espacio.xxl * 3 },
  area: { minHeight: 160, textAlignVertical: 'top' },
  tarjeta: {
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    padding: espacio.l,
    gap: espacio.m,
  },
  prompt: {
    fontFamily: Platform.OS === 'ios' ? 'Menlo' : 'monospace',
    fontSize: 12,
    color: color.textoTenue,
    backgroundColor: color.fondo,
    padding: espacio.m,
  },
  nombre: { fontFamily: fuente.display, fontSize: 19, color: color.texto },
  yaTengo: { borderWidth: 1, borderColor: color.idParcial, padding: espacio.m },
});
