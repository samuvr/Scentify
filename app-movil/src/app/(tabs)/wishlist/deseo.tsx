/**
 * Alta o edicion de un deseo (4.5), en hoja. `?id=` edita uno; sin el, crea.
 *
 * Las notas de fondo son opcionales, pero son las que permiten el aviso de
 * solapamiento (10.2): al guardar, si se parece a algo que ya tienes, se
 * enseña el aviso que devuelve la API. Nunca impide guardar.
 */
import { router, Stack, useLocalSearchParams, usePreventRemove } from 'expo-router';
import { useMemo, useRef, useState } from 'react';
import { ScrollView, StyleSheet, Text, View, type TextInputInstance } from 'react-native';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Campo, Cargando, Etiqueta } from '~/componentes/ui';
import { avisarConAlerta, confirmar } from '~/pantallas/wishlist/acciones';
import { borrarDeseo, deseoEnCache, guardarDeseo, useVocabulario, useWishlist } from '~/pantallas/wishlist/datos';
import { EditorListaNotas, Segmentado, TextoCabecera } from '~/pantallas/wishlist/piezas';
import { leerPrecio, precioParaCampo, PRIORIDADES, TEXTO_PRIORIDAD } from '~/pantallas/wishlist/textos';
import type { Deseo, Prioridad } from '~/pantallas/wishlist/tipos';
import { color, espacio, texto } from '~/tema';

const OPCIONES_PRIORIDAD = [...PRIORIDADES]
  .reverse()
  .map((p) => ({ valor: p, titulo: TEXTO_PRIORIDAD[p] }));

export default function HojaDeseo() {
  // `hueco` llega desde Tú › Análisis (p. ej. «Cita + Otoño + Día»).
  const { id, hueco } = useLocalSearchParams<{ id?: string; hueco?: string }>();
  const enCache = id ? deseoEnCache(id) : null;
  // Si se llega sin la lista en cache (un enlace), se pide.
  const lista = useWishlist('prioridad');
  const encontrado = enCache ?? (id ? (lista.data?.deseos.find((d) => d.id === id) ?? null) : null);
  // El primero que se encuentra se queda: al quitarlo desde esta hoja sale de
  // la lista al momento, y la hoja no debe cambiar a «ya no está» mientras se cierra.
  const fijado = useRef<Deseo | null>(null);
  if (encontrado && !fijado.current) fijado.current = encontrado;
  const deseo = fijado.current ?? encontrado;

  if (id && !deseo) {
    return (
      <View style={estilos.pantalla}>
        <Stack.Screen options={{ title: 'Editar deseo' }} />
        {lista.isPending ? (
          <Cargando />
        ) : (
          <View style={{ padding: espacio.l, gap: espacio.m }}>
            <Aviso tipo="error">Ese deseo ya no está en la wishlist.</Aviso>
            <Boton titulo="Cerrar" variante="secundario" alPulsar={() => router.back()} />
          </View>
        )}
      </View>
    );
  }
  return <Formulario key={deseo?.id ?? 'nuevo'} deseo={deseo} hueco={deseo ? undefined : hueco} />;
}

function Formulario({ deseo, hueco }: { deseo: Deseo | null; hueco?: string }) {
  const vocabulario = useVocabulario();
  const conocidas = useMemo(() => vocabulario.data?.notas.map((n) => n.nombre) ?? [], [vocabulario.data]);

  const [nombre, setNombre] = useState(deseo?.nombre ?? '');
  const [marca, setMarca] = useState(deseo?.marca ?? '');
  const [prioridad, setPrioridad] = useState<Prioridad>(deseo?.prioridad ?? 'EN_EL_RADAR');
  const [precio, setPrecio] = useState(precioParaCampo(deseo?.precioObjetivo ?? null));
  const [notasFondo, setNotasFondo] = useState<string[]>(deseo?.notasFondo ?? []);
  const pendiente = useRef('');
  const campoMarca = useRef<TextInputInstance>(null);
  const notasIniciales = deseo?.notas ?? (hueco ? `Para el hueco ${hueco}.` : '');
  const [notas, setNotas] = useState(notasIniciales);
  const [guardando, setGuardando] = useState(false);
  const [intentado, setIntentado] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const precioLeido = leerPrecio(precio);
  const errores = {
    nombre: !nombre.trim() ? 'Falta el nombre.' : null,
    marca: !marca.trim() ? 'Falta la marca.' : null,
    precio: precioLeido === 'mal' ? 'Escribe un número, p. ej. 89,90.' : null,
  };
  const valido = !errores.nombre && !errores.marca && !errores.precio;

  const cambiado =
    nombre !== (deseo?.nombre ?? '') ||
    marca !== (deseo?.marca ?? '') ||
    prioridad !== (deseo?.prioridad ?? 'EN_EL_RADAR') ||
    precio !== precioParaCampo(deseo?.precioObjetivo ?? null) ||
    notas !== (deseo?.notas ?? '') ||
    notasFondo.join('|') !== (deseo?.notasFondo ?? []).join('|');

  // Con cambios se pregunta antes de cerrar, venga el cierre de «Cancelar»,
  // del deslizamiento o del botón atrás de Android.
  const [saliendo, setSaliendo] = useState(false);
  const desbloquear = usePreventRemove(cambiado && !saliendo, ({ repeat }) => {
    void confirmar('¿Descartar los cambios?', 'Lo escrito no se guardará.', 'Descartar').then((si) => {
      if (!si) return;
      setSaliendo(true);
      repeat();
    });
  });
  /** Salir sin preguntar: ya guardado o quitado. */
  function salir() {
    setSaliendo(true);
    desbloquear();
    router.back();
  }

  function cancelar() {
    router.back();
  }

  async function guardar() {
    setIntentado(true);
    if (!valido || guardando) {
      haptico.error();
      return;
    }
    setGuardando(true);
    setError(null);
    // Lo escrito en notas de fondo sin pulsar Intro tambien cuenta.
    const suelta = pendiente.current.trim();
    const fondo = suelta && !notasFondo.includes(suelta) ? [...notasFondo, suelta] : notasFondo;
    try {
      const respuesta = await guardarDeseo(deseo?.id ?? null, {
        nombre: nombre.trim(),
        marca: marca.trim(),
        prioridad,
        precioObjetivo: precioLeido === 'mal' ? null : precioLeido,
        notas: notas.trim() || null,
        // El PUT reescribe el deseo entero: la URL que tuviera se conserva.
        fragranticaUrl: deseo?.fragranticaUrl ?? null,
        notasFondo: fondo.slice(0, 30),
      });
      haptico.exito();
      if (respuesta.aviso) {
        await avisarConAlerta(
          deseo ? 'Guardado, pero se parece a algo que ya tienes' : 'Añadido, pero se parece a algo que ya tienes',
          `${respuesta.aviso}\n\nEs solo un aviso: ya está en la wishlist.`,
        );
      }
      salir();
    } catch (e) {
      haptico.error();
      setError(e instanceof Error ? e.message : 'No se ha podido guardar.');
    } finally {
      setGuardando(false);
    }
  }

  async function quitar() {
    if (!deseo) return;
    const si = await confirmar(`¿Quitar ${deseo.nombre} de la wishlist?`, 'No se puede deshacer.', 'Quitar');
    if (!si) return;
    try {
      await borrarDeseo(deseo.id);
      haptico.exito();
      salir();
    } catch (e) {
      haptico.error();
      setError(e instanceof Error ? e.message : 'No se ha podido quitar.');
    }
  }

  return (
    <View style={estilos.pantalla}>
      <Stack.Screen
        options={{
          title: deseo ? 'Editar deseo' : 'Añadir deseo',
          // Con cambios, no se cierra al deslizar: hay que pasar por «Cancelar».
          gestureEnabled: !cambiado || saliendo,
          headerLeft: () => <TextoCabecera titulo="Cancelar" alPulsar={() => cancelar()} />,
          headerRight: () => (
            <TextoCabecera
              titulo={guardando ? 'Guardando…' : 'Guardar'}
              principal
              desactivado={guardando}
              alPulsar={() => void guardar()}
            />
          ),
        }}
      />
      <ScrollView
        contentContainerStyle={estilos.contenido}
        keyboardShouldPersistTaps="handled"
        keyboardDismissMode="interactive"
        automaticallyAdjustKeyboardInsets
      >
        <Campo
          etiqueta="Nombre"
          value={nombre}
          onChangeText={setNombre}
          autoFocus={!deseo}
          autoCapitalize="words"
          // Nombres de perfume y de casa: el corrector los cambiaría por palabras del diccionario.
          autoCorrect={false}
          spellCheck={false}
          autoComplete="off"
          returnKeyType="next"
          submitBehavior="submit"
          onSubmitEditing={() => campoMarca.current?.focus()}
          error={intentado ? errores.nombre : null}
          accessibilityLabel="Nombre"
        />
        <Campo
          etiqueta="Marca"
          value={marca}
          onChangeText={setMarca}
          ref={campoMarca}
          autoCapitalize="words"
          autoCorrect={false}
          spellCheck={false}
          autoComplete="off"
          returnKeyType="done"
          error={intentado ? errores.marca : null}
          accessibilityLabel="Marca"
        />
        <MarcasSugeridas escrito={marca} marcas={vocabulario.data?.marcas ?? []} alElegir={setMarca} />

        <View style={{ gap: espacio.s }}>
          <Etiqueta>Prioridad</Etiqueta>
          <Segmentado etiqueta="Prioridad" opciones={OPCIONES_PRIORIDAD} valor={prioridad} alCambiar={setPrioridad} />
        </View>

        <View style={{ gap: espacio.xs }}>
          <Campo
            etiqueta="Precio objetivo (€)"
            value={precio}
            onChangeText={setPrecio}
            keyboardType="decimal-pad"
            placeholder="Opcional"
            error={errores.precio}
            accessibilityLabel="Precio objetivo en euros"
          />
          <Text style={[texto.tenue, { fontSize: 13 }]}>Lo máximo que pagarías, no lo que cuesta.</Text>
        </View>

        <View style={{ gap: espacio.s }}>
          <Etiqueta>Notas de fondo</Etiqueta>
          <Text style={[texto.tenue, { fontSize: 13 }]}>
            Opcional, pero es lo que permite avisarte si se parece a algo que ya tienes.
          </Text>
          <EditorListaNotas
            notas={notasFondo}
            alCambiar={setNotasFondo}
            conocidas={conocidas}
            marcador="Añadir nota y pulsar Intro…"
            etiqueta="Notas de fondo"
            alPendiente={(t) => {
              pendiente.current = t;
            }}
          />
        </View>

        <Campo
          etiqueta="Notas personales"
          value={notas}
          onChangeText={setNotas}
          multiline
          placeholder="Dónde lo probaste, tallas, ofertas…"
          style={{ minHeight: 96, textAlignVertical: 'top' }}
          accessibilityLabel="Notas personales"
        />

        {error ? <Aviso tipo="error">{error}</Aviso> : null}

        {deseo ? (
          <Boton titulo="Quitar de la wishlist" variante="peligro" alPulsar={() => void quitar()} />
        ) : null}
      </ScrollView>
    </View>
  );
}

/** Las marcas de tu colección que encajan con lo escrito, para no escribirlas entera. */
function MarcasSugeridas({
  escrito,
  marcas,
  alElegir,
}: {
  escrito: string;
  marcas: string[];
  alElegir: (m: string) => void;
}) {
  const q = escrito.trim().toLowerCase();
  if (q.length < 2) return null;
  const propuestas = marcas
    .filter((m) => m.toLowerCase().startsWith(q) && m.toLowerCase() !== q)
    .slice(0, 4);
  if (propuestas.length === 0) return null;
  return (
    <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: espacio.s, marginTop: -espacio.s }}>
      {propuestas.map((m) => (
        <Boton key={m} titulo={m} variante="secundario" alPulsar={() => alElegir(m)} />
      ))}
    </View>
  );
}

const estilos = StyleSheet.create({
  pantalla: { flex: 1, backgroundColor: color.fondo },
  contenido: { padding: espacio.l, gap: espacio.l, paddingBottom: espacio.xxl * 2 },
});
