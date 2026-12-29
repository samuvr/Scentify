/**
 * Hoja de registrar un uso: buscar en la coleccion (en el propio movil, sin
 * esperar a la red) y, con el perfume elegido, el momento, el contexto, los
 * sprays y la fecha, con la idoneidad en vivo. Duracion, valoracion y
 * comentario van plegados: se rellenan por la noche.
 *
 * Parametros (todos opcionales): `perfumeId` (lo deja elegido), `fecha`,
 * `momento`, `contextoId` (o `contextoNombre`), `sprays`, `nombre` (lo trae
 * escrito en el buscador) y `reemplazar` (el id de un uso: «Ajustar», que lo
 * sustituye al guardar y no antes), con `duracion`, `valoracion` y
 * `comentario` del registro que se sustituye para no perderlos.
 */
import { CampoFecha } from '~/componentes/CampoFecha';
import Ionicons from '@expo/vector-icons/Ionicons';
import { useQuery } from '@tanstack/react-query';
import { router, useLocalSearchParams } from 'expo-router';
import { useEffect, useMemo, useRef, useState } from 'react';
import {
  FlatList,
  Platform,
  Pressable,
  ScrollView,
  StyleSheet,
  Text,
  TextInput,
  View,
} from 'react-native';
import { admiteMomento, contextoParaMomento, contextosDelMomento } from '@/dominio/contextos';
import { esFechaIso, esUuid } from '@/dominio/navegacion';
import { coincideBusqueda } from '@/dominio/texto';
import { consulta as conConsulta, get } from '~/api/cliente';
import { claves } from '~/datos/consultas';
import { Aviso, Boton, Cargando, Chip, ErrorConReintento, Etiqueta, FilaChips, Vacio } from '~/componentes/ui';
import { CabeceraHoja } from '~/componentes/CabeceraHoja';
import { haptico } from '~/componentes/hapticos';
import { color, espacio, fuente, TACTIL, texto } from '~/tema';
import { cerrarHoja } from '~/pantallas/hoy/cerrar';
import { EvitarTeclado } from '~/componentes/EvitarTeclado';
import { registrarUso, reemplazarUso, useDia, useHoy } from '~/pantallas/hoy/datos';
import {
  DURACION_LEGIBLE,
  desplazarDias,
  fechaRelativa,
  hoyDelMovil,
  momentoDelMovil,
} from '~/pantallas/hoy/fechas';
import { DesgloseIdoneidad, InsigniaIdoneidad, SelectorDuracion, SelectorMomento, SelectorValoracion } from '~/pantallas/hoy/piezas';
import type {
  DatosHoy,
  DuracionPercibida,
  Momento,
  PerfumeRegistrable,
  Previsualizacion,
  ResumenPerfume,
} from '~/pantallas/hoy/tipos';

type Parametros = {
  perfumeId?: string;
  fecha?: string;
  momento?: string;
  contextoId?: string;
  contextoNombre?: string;
  sprays?: string;
  nombre?: string;
  reemplazar?: string;
  /** Al «Ajustar» un registro ya completado: lo que tenia, para no perderlo. */
  duracion?: string;
  valoracion?: string;
  comentario?: string;
};

const DURACIONES_VALIDAS: DuracionPercibida[] = ['MENOS_2H', 'DE_2_4H', 'DE_4_6H', 'DE_6_8H', 'MAS_8H'];

export default function NuevoUso() {
  const p = useLocalSearchParams<Parametros>();
  const consulta = useHoy();
  const datos = consulta.data;
  const [elegido, setElegido] = useState<PerfumeRegistrable | null>(null);
  const pedido = esUuid(p.perfumeId) ? p.perfumeId : null;
  const reemplazar = esUuid(p.reemplazar) ? p.reemplazar : null;

  // El perfume pedido por parametro. Si acaba de darse de alta puede no estar
  // aun en la coleccion de la cache: se espera a que llegue la nueva.
  const delParametro = pedido ? (datos?.coleccion.find((x) => x.id === pedido) ?? null) : null;
  const esperandoPerfume = Boolean(pedido) && !delParametro && consulta.isFetching;
  const usado = useRef(false);
  useEffect(() => {
    if (usado.current || !delParametro) return;
    usado.current = true;
    setElegido(delParametro);
  }, [delParametro]);

  const titulo = reemplazar ? 'Ajustar registro' : 'Registrar';
  const cabecera = (
    <CabeceraHoja
      titulo={titulo}
      izquierda={
        <Pressable accessibilityRole="button" onPress={() => cerrarHoja()} style={estilos.botonCabecera} hitSlop={6}>
          <Text style={{ color: color.acento, fontSize: 17 }}>Cancelar</Text>
        </Pressable>
      }
    />
  );

  if (!datos || esperandoPerfume) {
    return (
      <View style={estilos.raiz}>
        {cabecera}
        {consulta.isError && !datos ? (
          <View style={{ padding: espacio.l }}>
            <ErrorConReintento error={consulta.error} alReintentar={() => void consulta.refetch()} />
          </View>
        ) : (
          <Cargando />
        )}
      </View>
    );
  }

  if (datos.contextos.length === 0) {
    return (
      <View style={estilos.raiz}>
        {cabecera}
        <View style={{ padding: espacio.l }}>
          <Vacio titulo="No hay contextos" texto="Sin contextos no se puede registrar. Créalos en Tú › Contextos." />
        </View>
      </View>
    );
  }

  return (
    <View style={estilos.raiz}>
      {cabecera}
      {elegido ? (
        <Formulario
          datos={datos}
          perfume={elegido}
          p={p}
          reemplazar={reemplazar}
          alCambiarPerfume={reemplazar ? undefined : () => setElegido(null)}
        />
      ) : (
        <Buscador
          datos={datos}
          inicial={p.nombre ?? ''}
          fecha={esFechaIso(p.fecha) ? p.fecha : undefined}
          avisoNoEncontrado={pedido && !delParametro ? 'Ese perfume no está disponible para registrar.' : null}
          alElegir={(x) => {
            haptico.seleccion();
            setElegido(x);
          }}
        />
      )}
    </View>
  );
}

/* --------------------------------------------------------------- buscador */

function Buscador({
  datos,
  inicial,
  fecha,
  avisoNoEncontrado,
  alElegir,
}: {
  datos: DatosHoy;
  inicial: string;
  fecha?: string;
  avisoNoEncontrado: string | null;
  alElegir: (p: PerfumeRegistrable) => void;
}) {
  const [busqueda, setBusqueda] = useState(inicial);
  const yaHoy = useMemo(() => new Set(datos.hoy === hoyDelMovil() ? datos.yaHoy : []), [datos]);
  const recientes = useMemo(() => new Set(datos.recientes.map((r) => r.id)), [datos.recientes]);
  const q = busqueda.trim();

  // Sin escribir: primero lo usado hace poco, luego todo por nombre.
  const lista = useMemo(() => {
    if (q) return datos.coleccion.filter((x) => coincideBusqueda(x.clave, q));
    const arriba = datos.recientes
      .map((r) => datos.coleccion.find((x) => x.id === r.id))
      .filter((x): x is PerfumeRegistrable => Boolean(x));
    return [...arriba, ...datos.coleccion.filter((x) => !recientes.has(x.id))];
  }, [q, datos, recientes]);

  function nuevaFragancia(tipo?: 'frasco' | 'decant') {
    cerrarHoja();
    router.push({ pathname: '/hoy/nueva', params: { tipo, nombre: q || undefined, fecha } });
  }

  return (
    <EvitarTeclado>
      <View style={estilos.cajaBusqueda}>
        <Ionicons name="search" size={18} color={color.textoTenue} />
        <TextInput
          value={busqueda}
          onChangeText={setBusqueda}
          placeholder="¿Qué te has puesto? Nombre o marca…"
          placeholderTextColor={color.textoTenue}
          selectionColor={color.acento}
          keyboardAppearance="dark"
          autoFocus={!inicial}
          autoCorrect={false}
          autoCapitalize="none"
          returnKeyType="search"
          clearButtonMode="while-editing"
          accessibilityLabel="Buscar en tu colección"
          style={estilos.entradaBusqueda}
        />
        {busqueda && Platform.OS !== 'ios' ? (
          <Pressable
            accessibilityRole="button"
            accessibilityLabel="Borrar la búsqueda"
            onPress={() => setBusqueda('')}
            style={estilos.borrarBusqueda}
          >
            <Ionicons name="close-circle" size={18} color={color.textoTenue} />
          </Pressable>
        ) : null}
      </View>
      {avisoNoEncontrado ? (
        <View style={{ paddingHorizontal: espacio.l, paddingBottom: espacio.m }}>
          <Aviso>{avisoNoEncontrado}</Aviso>
        </View>
      ) : null}
      <FlatList
        data={lista}
        keyExtractor={(x) => x.id}
        keyboardShouldPersistTaps="handled"
        keyboardDismissMode="on-drag"
        contentContainerStyle={{ paddingBottom: espacio.xxl * 2 }}
        ListHeaderComponent={
          !q && datos.recientes.length > 0 ? (
            <Etiqueta style={estilos.cabeceraLista}>Usados hace poco, y el resto por nombre</Etiqueta>
          ) : undefined
        }
        ItemSeparatorComponent={() => <View style={estilos.separador} />}
        renderItem={({ item }) => (
          <Pressable
            accessibilityRole="button"
            accessibilityLabel={`${item.nombre}, ${item.marca}${item.decant ? ', decant' : ''}`}
            onPress={() => alElegir(item)}
            android_ripple={{ color: color.superficieAlta }}
            style={({ pressed }) => [estilos.fila, pressed && { backgroundColor: color.superficieAlta }]}
          >
            <View style={{ flex: 1, minWidth: 0 }}>
              <Text style={estilos.nombreFila} numberOfLines={1}>
                {item.nombre}
              </Text>
              <Text style={texto.tenue} numberOfLines={1}>
                {item.marca}
                {item.decant ? ' · decant' : ''}
              </Text>
            </View>
            {yaHoy.has(item.id) ? <Text style={[texto.tenue, { color: color.idTotal }]}>✓ hoy</Text> : null}
            <Ionicons name="chevron-forward" size={18} color={color.textoTenue} />
          </Pressable>
        )}
        ListEmptyComponent={
          <View style={{ padding: espacio.l, gap: espacio.m }}>
            {q ? (
              <>
                <Text style={texto.cuerpo}>Nada con «{q}» en tu colección.</Text>
                <View style={{ flexDirection: 'row', gap: espacio.s }}>
                  <Boton titulo="Es un frasco nuevo" variante="secundario" style={{ flex: 1 }} alPulsar={() => nuevaFragancia('frasco')} />
                  <Boton titulo="Es un decant" variante="secundario" style={{ flex: 1 }} alPulsar={() => nuevaFragancia('decant')} />
                </View>
              </>
            ) : (
              <Vacio
                titulo="Tu colección está vacía"
                texto="Añade lo que te pones para registrarlo."
                accion={<Boton titulo="Nueva fragancia" alPulsar={() => nuevaFragancia()} style={{ alignSelf: 'stretch' }} />}
              />
            )}
          </View>
        }
        ListFooterComponent={
          lista.length > 0 ? (
            <Pressable
              accessibilityRole="button"
              onPress={() => nuevaFragancia()}
              style={({ pressed }) => [estilos.fila, { marginTop: espacio.l }, pressed && { opacity: 0.6 }]}
            >
              <Ionicons name="add-circle-outline" size={22} color={color.acento} />
              <View style={{ flex: 1 }}>
                <Text style={[texto.cuerpo, { color: color.acento, fontWeight: '600' }]}>Nueva fragancia</Text>
                <Text style={texto.tenue}>Un frasco recién comprado, un decant, el probador de una tienda.</Text>
              </View>
            </Pressable>
          ) : undefined
        }
      />
    </EvitarTeclado>
  );
}

/* ------------------------------------------------------------- formulario */

function Formulario({
  datos,
  perfume,
  p,
  reemplazar,
  alCambiarPerfume,
}: {
  datos: DatosHoy;
  perfume: PerfumeRegistrable;
  p: Parametros;
  reemplazar: string | null;
  alCambiarPerfume?: () => void;
}) {
  const hoy = hoyDelMovil();
  // Solo se apunta para mañana si se viene de una sugerencia para mañana.
  const manana = desplazarDias(hoy, 1);
  const ultimaFecha = p.fecha === manana ? manana : hoy;
  const fechaInicial = esFechaIso(p.fecha) && p.fecha <= ultimaFecha ? p.fecha : hoy;
  const momentoInicial: Momento =
    p.momento === 'DIA' || p.momento === 'NOCHE' ? p.momento : fechaInicial === hoy ? momentoDelMovil() : 'DIA';
  const contextoPorDefecto = (m: Momento) =>
    contextoParaMomento(datos.contextos, m, datos.contextoPorMomento[m])?.id ?? '';
  const contextoPedido =
    datos.contextos.find((c) => c.id === p.contextoId) ?? datos.contextos.find((c) => c.nombre === p.contextoNombre);

  const [fecha, setFecha] = useState(fechaInicial);
  const [momento, setMomento] = useState<Momento>(momentoInicial);
  const [contextoId, setContextoId] = useState(
    contextoPedido && admiteMomento(contextoPedido, momentoInicial) ? contextoPedido.id : contextoPorDefecto(momentoInicial),
  );
  // Mientras no se toque a mano, el contexto sigue al momento.
  const [contextoTocado, setContextoTocado] = useState(Boolean(contextoPedido));
  const spraysIniciales = p.sprays && /^\d+$/.test(p.sprays) ? Number(p.sprays) : perfume.spraysHabituales;
  const [sprays, setSprays] = useState<number | null>(spraysIniciales ?? null);
  const duracionInicial = DURACIONES_VALIDAS.find((d) => d === p.duracion) ?? null;
  const valoracionInicial = p.valoracion && /^[1-5]$/.test(p.valoracion) ? Number(p.valoracion) : null;
  const comentarioInicial = (p.comentario ?? '').slice(0, 2000);
  const [masCampos, setMasCampos] = useState(
    duracionInicial !== null || valoracionInicial !== null || comentarioInicial !== '',
  );
  const [duracion, setDuracion] = useState<DuracionPercibida | null>(duracionInicial);
  const [valoracion, setValoracion] = useState<number | null>(valoracionInicial);
  const [comentario, setComentario] = useState(comentarioInicial);
  const [guardando, setGuardando] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const resumen = useQuery({
    queryKey: claves.perfume(perfume.id),
    queryFn: () => get<ResumenPerfume>(`/perfumes/${perfume.id}`),
  });
  const previa = useQuery({
    queryKey: ['idoneidad', perfume.id, fecha, momento, contextoId],
    queryFn: () =>
      get<Previsualizacion>(`/idoneidad${conConsulta({ perfumeId: perfume.id, fecha, momento, contextoId })}`),
    enabled: Boolean(contextoId),
    retry: false,
  });
  const dia = useDia(fecha);
  const duplicado =
    dia.data?.usos.some((u) => u.perfumeId === perfume.id && u.id !== reemplazar) ??
    (fecha === datos.hoy && datos.yaHoy.includes(perfume.id) && !reemplazar);

  function cambiarMomento(m: Momento) {
    setMomento(m);
    const valido = datos.contextos.some((c) => c.id === contextoId && admiteMomento(c, m));
    if (!contextoTocado || !valido) setContextoId(contextoPorDefecto(m));
  }

  // Fechas a un toque: casi siempre es hoy; la de los parametros si es otra.
  const fechas = [...new Set([hoy, desplazarDias(hoy, -1), desplazarDias(hoy, -2), fechaInicial])].sort().reverse();
  const fechaDeCalendario = fechas.includes(fecha) ? null : fecha;

  async function guardar() {
    const contexto = datos.contextos.find((c) => c.id === contextoId);
    if (!contexto || guardando) return;
    setGuardando(true);
    setError(null);
    const uso = {
      perfume,
      fecha,
      momento,
      contextoId,
      contexto: contexto.nombre,
      sprays,
      duracionPercibida: duracion,
      valoracionDia: valoracion,
      comentario,
    };
    const r = reemplazar ? await reemplazarUso(reemplazar, uso) : await registrarUso(uso);
    setGuardando(false);
    if (!r.ok) {
      setError(r.mensaje);
      return;
    }
    cerrarHoja();
  }

  const r = resumen.data;
  const promedios = r
    ? [
        r.promedios.spraysHabituales !== null ? `${r.promedios.spraysHabituales} sprays` : null,
        r.promedios.duracionEsperada ? `dura ${DURACION_LEGIBLE[r.promedios.duracionEsperada]}` : null,
        r.promedios.valoracionMedia !== null ? `${Math.round(r.promedios.valoracionMedia * 10) / 10}/5` : null,
      ].filter(Boolean)
    : [];

  return (
    <EvitarTeclado>
      <ScrollView
        contentContainerStyle={estilos.formulario}
        keyboardShouldPersistTaps="handled"
        keyboardDismissMode="interactive"
      >
        <View style={estilos.tarjeta}>
          <View style={{ flexDirection: 'row', alignItems: 'flex-start', gap: espacio.m }}>
            <View style={{ flex: 1, gap: 2 }}>
              <Text style={estilos.nombre}>{perfume.nombre}</Text>
              <Text style={texto.tenue}>
                {perfume.marca}
                {perfume.decant ? ' · decant' : ''}
              </Text>
            </View>
            {alCambiarPerfume ? (
              <Pressable accessibilityRole="button" onPress={alCambiarPerfume} style={estilos.cambiar} hitSlop={4}>
                <Text style={{ color: color.acento, fontWeight: '600', fontSize: 15 }}>Cambiar</Text>
              </Pressable>
            ) : null}
          </View>
          {r ? (
            <Text style={texto.tenue}>
              {r.historial.length > 0
                ? `${r.historial.length} ${r.historial.length === 1 ? 'uso' : 'usos'} · último ${fechaRelativa(r.historial[0]!.fecha, hoy).toLowerCase()}`
                : 'Todavía no lo has usado'}
              {promedios.length > 0 ? ` · ${promedios.join(' · ')}` : ''}
            </Text>
          ) : null}
        </View>

        <View style={{ gap: espacio.s }}>
          <Etiqueta>Fecha</Etiqueta>
          <FilaChips>
            {fechas.map((f) => (
              <Chip key={f} titulo={fechaRelativa(f, hoy)} activo={fecha === f} alPulsar={() => setFecha(f)} />
            ))}
          </FilaChips>
          {/* Cualquier otro dia pasado, con el calendario del sistema. */}
          <CampoFecha
            valor={fechaDeCalendario}
            alCambiar={(f) => f && setFecha(f)}
            maximo={ultimaFecha}
            vacio="Otro día…"
          />
        </View>

        <View style={{ gap: espacio.s }}>
          <Etiqueta>Momento</Etiqueta>
          <SelectorMomento valor={momento} alCambiar={cambiarMomento} />
        </View>

        <View style={{ gap: espacio.s }}>
          <Etiqueta>Contexto</Etiqueta>
          <FilaChips>
            {contextosDelMomento(datos.contextos, momento).map((c) => (
              <Chip
                key={c.id}
                titulo={c.nombre}
                activo={contextoId === c.id}
                alPulsar={() => {
                  setContextoId(c.id);
                  setContextoTocado(true);
                }}
              />
            ))}
          </FilaChips>
        </View>

        <View style={{ gap: espacio.s }}>
          <Etiqueta>Sprays</Etiqueta>
          <Contador valor={sprays} alCambiar={setSprays} />
        </View>

        {previa.data ? (
          <View style={estilos.tarjeta}>
            <View style={{ flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' }}>
              <Text style={texto.subtitulo}>Idoneidad</Text>
              <InsigniaIdoneidad pct={previa.data.idoneidad.pct} />
            </View>
            <DesgloseIdoneidad detalle={previa.data.idoneidad.detalle} explicacion={previa.data.idoneidad.explicacion} />
            <Text style={[texto.tenue, { fontSize: 13 }]}>{previa.data.estacion.explicacion}</Text>
          </View>
        ) : null}

        {duplicado ? (
          <Aviso>Ya tienes este perfume registrado en esta fecha. Puedes guardarlo igual.</Aviso>
        ) : null}

        <Pressable
          accessibilityRole="button"
          accessibilityState={{ expanded: masCampos }}
          onPress={() => {
            haptico.seleccion();
            setMasCampos((v) => !v);
          }}
          style={estilos.desplegar}
        >
          <Text style={texto.cuerpo}>Duración, valoración y comentario</Text>
          <Ionicons name={masCampos ? 'chevron-up' : 'chevron-down'} size={20} color={color.textoTenue} />
        </Pressable>
        {masCampos ? (
          <View style={{ gap: espacio.l }}>
            <View style={{ gap: espacio.xs }}>
              <Text style={texto.tenue}>Duración percibida</Text>
              <SelectorDuracion valor={duracion} alCambiar={setDuracion} />
            </View>
            <View style={{ gap: espacio.xs }}>
              <Text style={texto.tenue}>Valoración del día</Text>
              <SelectorValoracion valor={valoracion} alCambiar={setValoracion} />
            </View>
            <View style={{ gap: espacio.xs }}>
              <Text style={texto.tenue}>Comentario</Text>
              <TextInput
                value={comentario}
                onChangeText={setComentario}
                multiline
                maxLength={2000}
                placeholderTextColor={color.textoTenue}
                selectionColor={color.acento}
                keyboardAppearance="dark"
                accessibilityLabel="Comentario"
                style={estilos.comentario}
              />
            </View>
          </View>
        ) : null}
      </ScrollView>

      <View style={estilos.pie}>
        {error ? (
          <Text accessibilityRole="alert" style={[texto.tenue, { color: color.idNula }]}>
            {error}
          </Text>
        ) : null}
        <Boton
          titulo={reemplazar ? 'Guardar cambios' : 'Registrar uso'}
          cargando={guardando}
          desactivado={!contextoId}
          alPulsar={() => void guardar()}
        />
      </View>
    </EvitarTeclado>
  );
}

/** − 3 + : los sprays a un toque, sin teclado. Vacio es «sin indicar». */
function Contador({ valor, alCambiar }: { valor: number | null; alCambiar: (v: number | null) => void }) {
  const cambiar = (d: number) => {
    haptico.seleccion();
    const nuevo = Math.min(100, Math.max(0, (valor ?? 0) + d));
    alCambiar(nuevo);
  };
  return (
    <View style={{ flexDirection: 'row', alignItems: 'center', gap: espacio.m }}>
      <View style={estilos.contador}>
        <Pressable
          accessibilityRole="button"
          accessibilityLabel="Un spray menos"
          disabled={valor === null || valor <= 0}
          onPress={() => cambiar(-1)}
          style={({ pressed }) => [estilos.paso, pressed && { opacity: 0.5 }, (valor === null || valor <= 0) && { opacity: 0.35 }]}
        >
          <Ionicons name="remove" size={22} color={color.texto} />
        </Pressable>
        <Text accessibilityLiveRegion="polite" style={estilos.valorContador}>
          {valor ?? '–'}
        </Text>
        <Pressable
          accessibilityRole="button"
          accessibilityLabel="Un spray más"
          onPress={() => cambiar(1)}
          style={({ pressed }) => [estilos.paso, pressed && { opacity: 0.5 }]}
        >
          <Ionicons name="add" size={22} color={color.texto} />
        </Pressable>
      </View>
      {valor !== null ? (
        <Pressable accessibilityRole="button" onPress={() => alCambiar(null)} style={{ minHeight: TACTIL, justifyContent: 'center' }}>
          <Text style={texto.tenue}>Sin indicar</Text>
        </Pressable>
      ) : null}
    </View>
  );
}

const estilos = StyleSheet.create({
  raiz: { flex: 1, backgroundColor: color.fondo },
  botonCabecera: { minHeight: TACTIL - 4, justifyContent: 'center', paddingHorizontal: espacio.xs },
  cajaBusqueda: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.s,
    margin: espacio.l,
    paddingHorizontal: espacio.m,
    minHeight: TACTIL,
    backgroundColor: color.superficie,
    borderWidth: 1,
    borderColor: color.bordeControl,
  },
  borrarBusqueda: { width: TACTIL, height: TACTIL, alignItems: 'center', justifyContent: 'center', marginRight: -espacio.m },
  entradaBusqueda: { flex: 1, color: color.texto, fontSize: 17, paddingVertical: espacio.m },
  cabeceraLista: { paddingHorizontal: espacio.l, paddingBottom: espacio.s },
  fila: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.m,
    minHeight: TACTIL + 12,
    paddingHorizontal: espacio.l,
    paddingVertical: espacio.s,
  },
  separador: { height: StyleSheet.hairlineWidth, backgroundColor: color.borde, marginLeft: espacio.l },
  nombreFila: { fontFamily: fuente.display, fontSize: 17, lineHeight: 22, color: color.texto },
  formulario: { padding: espacio.l, gap: espacio.xl, paddingBottom: espacio.xxl },
  tarjeta: {
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    padding: espacio.l,
    gap: espacio.s,
  },
  nombre: { fontFamily: fuente.display, fontSize: 22, lineHeight: 28, color: color.texto },
  cambiar: { minHeight: TACTIL, minWidth: TACTIL, justifyContent: 'center', alignItems: 'flex-end', marginTop: -espacio.s },
  contador: { flexDirection: 'row', alignItems: 'center', borderWidth: 1, borderColor: color.bordeControl },
  paso: { width: TACTIL + 4, height: TACTIL, alignItems: 'center', justifyContent: 'center' },
  valorContador: { minWidth: 44, textAlign: 'center', fontSize: 20, fontWeight: '600', color: color.texto },
  desplegar: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    minHeight: TACTIL,
    borderTopWidth: StyleSheet.hairlineWidth,
    borderBottomWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
  },
  comentario: {
    minHeight: 96,
    borderWidth: 1,
    borderColor: color.bordeControl,
    backgroundColor: color.superficie,
    color: color.texto,
    padding: espacio.m,
    fontSize: 16,
    textAlignVertical: 'top',
  },
  pie: {
    padding: espacio.l,
    gap: espacio.s,
    borderTopWidth: StyleSheet.hairlineWidth,
    borderTopColor: color.borde,
    backgroundColor: color.fondo,
  },
});
