/**
 * «Lo he comprado»: el alta en la colección de algo de la wishlist (o recién
 * valorado), como «Convertir en colección» en la web. Lleva el `deseoId`, así
 * que al guardar el deseo pasa a «Conseguidos».
 *
 * `?deseoId=` empieza con lo que sepa el servidor del deseo (y la ficha del
 * catálogo si encaja); `?borrador=` trae lo ya marcado en «¿Merece la pena?».
 */
import { aIso, CampoFecha } from '~/componentes/CampoFecha';
import { router, Stack, useLocalSearchParams, usePreventRemove } from 'expo-router';
import { useRef, useState } from 'react';
import { ScrollView, StyleSheet, Text, View, type HostInstance, type ScrollViewInstance } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { ErrorApi } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Campo, Cargando, Chip, Etiqueta, ErrorConReintento, FilaChips, FotoPerfume } from '~/componentes/ui';
import { confirmar, elegir } from '~/pantallas/wishlist/acciones';
import { darDeAlta, leerBorrador, marcasDeLlegada, useLlegada, useVocabulario } from '~/pantallas/wishlist/datos';
import { EvitarTeclado, mostrarCampoEnfocado } from '~/pantallas/wishlist/EvitarTeclado';
import { conPendientes, FormularioMarcas, queFalta } from '~/pantallas/wishlist/FormularioMarcas';
import { Estrellas, Segmentado, TextoCabecera } from '~/pantallas/wishlist/piezas';
import { CONCENTRACIONES, hoyIso, TEXTO_CONCENTRACION } from '~/pantallas/wishlist/textos';
import type { Marcas, NivelNota } from '~/pantallas/wishlist/tipos';
import { color, espacio, fuente, texto } from '~/tema';

const TIPOS = [
  { valor: 'LO_TENGO', titulo: 'Frasco' },
  { valor: 'DECANT', titulo: 'Decant' },
] as const;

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

export default function LoHeComprado() {
  const { deseoId, borrador } = useLocalSearchParams<{ deseoId?: string; borrador?: string }>();
  const deEvaluar = leerBorrador(borrador);
  // Sin lo marcado al valorar (o si la app se cerró), lo que sepa el servidor.
  const llegada = useLlegada({ deseoId }, Boolean(deseoId) && !deEvaluar);

  if (deEvaluar) return <Formulario inicial={deEvaluar} deseoId={deseoId ?? null} fotoUrl={null} />;
  if (!deseoId) return <Formulario inicial={VACIAS} deseoId={null} fotoUrl={null} />;
  if (!llegada.data) {
    return (
      <View style={estilos.pantalla}>
        <View style={estilos.contenido}>
          {llegada.isError ? (
            <ErrorConReintento error={llegada.error} alReintentar={() => void llegada.refetch()} />
          ) : (
            <Cargando />
          )}
        </View>
      </View>
    );
  }
  return (
    <Formulario
      inicial={marcasDeLlegada(llegada.data)}
      deseoId={deseoId}
      fotoUrl={llegada.data.ficha?.fotoUrl ?? null}
      miFrascoId={llegada.data.miFrascoId}
    />
  );
}

function Formulario({
  inicial,
  deseoId,
  fotoUrl,
  miFrascoId,
}: {
  inicial: Marcas;
  deseoId: string | null;
  fotoUrl: string | null;
  miFrascoId?: string | null;
}) {
  const scroll = useRef<ScrollViewInstance>(null);
  const pie = useRef<HostInstance>(null);
  const vocabulario = useVocabulario();
  const [marcas, setMarcas] = useState<Marcas>(inicial);
  const pendientes = useRef<Partial<Record<NivelNota, string>>>({}).current;
  const [estado, setEstado] = useState<'LO_TENGO' | 'DECANT'>('LO_TENGO');
  const [volumen, setVolumen] = useState('');
  const [fecha, setFecha] = useState(hoyIso);
  const [valoracion, setValoracion] = useState<number | null>(null);
  const [notasPersonales, setNotasPersonales] = useState('');
  const [guardando, setGuardando] = useState(false);
  const [error, setError] = useState<string | null>(null);
  // Lo de partida se fija al montar: el padre recalcula `inicial` en cada render.
  const [dePartida] = useState(inicial);
  const [hoy] = useState(hoyIso);
  const tocado =
    marcas !== dePartida ||
    estado !== 'LO_TENGO' ||
    volumen.trim() !== '' ||
    fecha !== hoy ||
    valoracion !== null ||
    notasPersonales.trim() !== '';

  const nombreFijo = Boolean(deseoId || marcas.fichaId);
  const volumenMl = volumen.trim() ? Number(volumen.trim()) : null;
  const errorVolumen =
    volumenMl !== null && (!Number.isInteger(volumenMl) || volumenMl <= 0) ? 'Escribe los ml, p. ej. 100.' : null;
  const errorFecha = leerErrorFecha(fecha.trim());

  // Con algo marcado se pregunta antes de cerrar, venga el cierre de
  // «Cancelar», del deslizamiento o del botón atrás de Android.
  const [saliendo, setSaliendo] = useState(false);
  const desbloquear = usePreventRemove(tocado && !saliendo, ({ repeat }) => {
    void confirmar('¿Descartar el alta?', 'Lo marcado no se guardará.', 'Descartar').then((si) => {
      if (!si) return;
      setSaliendo(true);
      repeat();
    });
  });
  /** Salir sin preguntar: ya guardado, o hacia el frasco que ya existe. */
  function salirCon(ir: () => void) {
    setSaliendo(true);
    desbloquear();
    ir();
  }

  function cancelar() {
    router.back();
  }

  async function guardar(confirmarDuplicado = false) {
    const completas = conPendientes(marcas, pendientes);
    const falta = queFalta(completas) ?? errorVolumen ?? errorFecha;
    if (falta) {
      haptico.error();
      setError(falta);
      return;
    }
    setMarcas(completas);
    setGuardando(true);
    setError(null);
    try {
      const { id } = await darDeAlta(
        completas,
        {
          estado,
          volumenMl,
          fechaCompra: fecha.trim() || null,
          valoracion,
          notasPersonales: notasPersonales.trim() || null,
        },
        deseoId,
        confirmarDuplicado,
      );
      haptico.exito();
      // Fuera el modal (y la valoración, si se venía de ella) y a la ficha nueva.
      salirCon(() => {
        router.dismissAll();
        router.push(`/coleccion/${id}`, { withAnchor: true });
      });
    } catch (e) {
      haptico.error();
      if (e instanceof ErrorApi && e.codigo === 'DUPLICADO') {
        const perfumeId = typeof e.extra.perfumeId === 'string' ? e.extra.perfumeId : null;
        elegir('Ya lo tienes', 'Hay un frasco de este perfume en tu colección.', [
          ...(perfumeId
            ? [
                {
                  texto: 'Ver el que tienes',
                  accion: () =>
                    salirCon(() => {
                      router.dismissAll();
                      router.push(`/coleccion/${perfumeId}`, { withAnchor: true });
                    }),
                },
              ]
            : []),
          { texto: 'Añadirlo igualmente', accion: () => void guardar(true) },
        ]);
      } else {
        setError(e instanceof Error ? e.message : 'No se ha podido guardar. Tus datos siguen aquí.');
      }
    } finally {
      setGuardando(false);
    }
  }

  const textoBoton = guardando ? 'Guardando…' : estado === 'DECANT' ? 'Añadir a mis decants' : 'Añadir a la colección';

  return (
    <EvitarTeclado
      style={estilos.pantalla}
      alAjustar={(arriba) => mostrarCampoEnfocado(scroll.current, pie.current, arriba)}
    >
      {(tecladoArriba) => (
        <>
          <Stack.Screen
            options={{
              headerLeft: () => <TextoCabecera titulo="Cancelar" alPulsar={() => cancelar()} />,
              // Con algo marcado, no se cierra al deslizar: hay que pasar por «Cancelar».
              gestureEnabled: !tocado || saliendo,
            }}
          />
          <ScrollView
            ref={scroll}
            contentInsetAdjustmentBehavior="automatic"
            contentContainerStyle={estilos.contenido}
            keyboardShouldPersistTaps="handled"
            keyboardDismissMode="interactive"
          >
            <Aviso tipo="hecho">Enhorabuena. Revisa lo marcado, añade el volumen o la valoración si quieres, y guárdalo.</Aviso>
            {miFrascoId ? (
              <View style={{ gap: espacio.s }}>
                <Aviso>Este perfume ya está en tu colección.</Aviso>
                <Boton
                  titulo="Ver el que tienes"
                  variante="secundario"
                  alPulsar={() =>
                    salirCon(() => {
                      router.dismissAll();
                      router.push(`/coleccion/${miFrascoId}`, { withAnchor: true });
                    })
                  }
                />
              </View>
            ) : null}

            {nombreFijo ? (
              <View style={estilos.perfume}>
                <FotoPerfume url={fotoUrl} nombre={marcas.nombre || '?'} tamano={64} />
                <View style={{ flex: 1, gap: 2 }}>
                  <Text style={estilos.nombre} numberOfLines={2}>
                    {marcas.nombre}
                  </Text>
                  <Text style={texto.tenue}>{marcas.marca}</Text>
                </View>
              </View>
            ) : null}

            <View style={{ gap: espacio.s }}>
              <Etiqueta>Qué es</Etiqueta>
              <Segmentado etiqueta="Tipo" opciones={TIPOS} valor={estado} alCambiar={setEstado} />
            </View>

            <FormularioMarcas
              marcas={marcas}
              alCambiar={setMarcas}
              vocabulario={vocabulario.data}
              nombreFijo={nombreFijo}
              pendientes={pendientes}
            />

            <View style={{ gap: espacio.m }}>
              <Etiqueta>Concentración</Etiqueta>
              <FilaChips>
                {CONCENTRACIONES.map((c) => (
                  <Chip
                    key={c}
                    titulo={TEXTO_CONCENTRACION[c]}
                    activo={marcas.concentracion === c}
                    alPulsar={() => setMarcas({ ...marcas, concentracion: marcas.concentracion === c ? null : c })}
                  />
                ))}
              </FilaChips>
            </View>

            <View style={{ gap: espacio.l }}>
              <Etiqueta>Inventario y valoración (opcional)</Etiqueta>
              <View style={{ flexDirection: 'row', gap: espacio.m }}>
                <View style={{ flex: 1 }}>
                  <Campo
                    etiqueta="Volumen (ml)"
                    value={volumen}
                    onChangeText={setVolumen}
                    keyboardType="number-pad"
                    placeholder={estado === 'DECANT' ? '10' : '100'}
                    error={errorVolumen}
                    accessibilityLabel="Volumen en mililitros"
                  />
                </View>
                <View style={{ flex: 1 }}>
                  <CampoFecha
                    etiqueta="Fecha de compra"
                    valor={fecha.trim() || null}
                    alCambiar={(v) => setFecha(v ?? '')}
                    maximo={aIso(new Date())}
                    vacio="Sin fecha"
                    borrable
                    corta
                    error={errorFecha}
                  />
                </View>
              </View>
              <View style={{ gap: espacio.xs }}>
                <Text style={texto.tenue}>Valoración</Text>
                <Estrellas valor={valoracion} alCambiar={setValoracion} />
              </View>
              <Campo
                etiqueta="Notas personales"
                value={notasPersonales}
                onChangeText={setNotasPersonales}
                multiline
                style={{ minHeight: 96, textAlignVertical: 'top' }}
                accessibilityLabel="Notas personales"
              />
            </View>

          </ScrollView>
          {/* La zona segura la mide la propia vista: con useSafeAreaInsets llegaba la
              de la pestaña (con su barra), no la del modal, y el botón quedaba alto. */}
          <View ref={pie} collapsable={false}>
            <SafeAreaView
              edges={{ bottom: tecladoArriba ? 'off' : 'maximum' }}
              style={[estilos.pie, { paddingBottom: tecladoArriba ? espacio.m : espacio.l }]}
            >
              {error ? <Aviso tipo="error">{error}</Aviso> : null}
              <Boton titulo={textoBoton} cargando={guardando} alPulsar={() => void guardar()} />
            </SafeAreaView>
          </View>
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

/** El formato y, además, que el día exista: el 30 de febrero no lo admite la base de datos. */
function leerErrorFecha(f: string): string | null {
  if (!f) return null;
  if (!/^\d{4}-\d{2}-\d{2}$/.test(f)) return 'La fecha va en AAAA-MM-DD.';
  const [a, m, d] = f.split('-').map(Number);
  const dia = new Date(Date.UTC(a, m - 1, d));
  const existe = dia.getUTCFullYear() === a && dia.getUTCMonth() === m - 1 && dia.getUTCDate() === d;
  return existe ? null : 'Esa fecha no existe.';
}
