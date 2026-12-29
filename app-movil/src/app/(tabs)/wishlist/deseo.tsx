/**
 * Alta o edicion de un deseo (4.5), en hoja. `?id=` edita uno; sin el, crea.
 *
 * Primero se elige el perfume del catálogo; si no está, se crea su ficha en
 * `/wishlist/ficha`. Elegido, se ve si se parece a algo que ya tengo y si
 * aporta algo, y solo queda la prioridad, el precio y las notas personales.
 *
 * Android no pinta la cabecera nativa de una hoja (`formSheet`): allí
 * «Cancelar» y «Guardar» van en una fila propia, fija encima del contenido.
 */
import { router, Stack, useFocusEffect, useLocalSearchParams, usePreventRemove } from 'expo-router';
import { useCallback, useRef, useState } from 'react';
import { Platform, ScrollView, StyleSheet, Text, View } from 'react-native';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Campo, Cargando, Etiqueta, FotoPerfume } from '~/componentes/ui';
import { confirmar } from '~/pantallas/wishlist/acciones';
import { BuscadorDeDeseo } from '~/pantallas/wishlist/BuscadorDeDeseo';
import {
  borrarDeseo,
  deseoEnCache,
  guardarDeseo,
  recogerFicha,
  useValoracionDeFicha,
  useWishlist,
  type FichaElegida,
} from '~/pantallas/wishlist/datos';
import { ValoracionDeFicha } from '~/pantallas/wishlist/ValoracionDeFicha';
import { Segmentado, TextoCabecera } from '~/pantallas/wishlist/piezas';
import { leerPrecio, precioParaCampo, PRIORIDADES, TEXTO_PRIORIDAD } from '~/pantallas/wishlist/textos';
import type { Deseo, Prioridad } from '~/pantallas/wishlist/tipos';
import { color, espacio, fuente, texto } from '~/tema';

const OPCIONES_PRIORIDAD = [...PRIORIDADES].reverse().map((p) => ({ valor: p, titulo: TEXTO_PRIORIDAD[p] }));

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
  const inicial: FichaElegida | null = deseo?.fichaId
    ? {
        ficha: {
          id: deseo.fichaId,
          nombre: deseo.nombre,
          marca: deseo.marca,
          concentracion: deseo.concentracion,
          anioLanzamiento: null,
          fotoUrl: deseo.fotoUrl,
        },
        contextoIds: deseo.contextoIds ?? [],
      }
    : null;
  const [elegida, setElegida] = useState<FichaElegida | null>(inicial);
  const [prioridad, setPrioridad] = useState<Prioridad>(deseo?.prioridad ?? 'LO_QUIERO');
  const [precio, setPrecio] = useState(precioParaCampo(deseo?.precioObjetivo ?? null));
  const notasIniciales = deseo?.notas ?? (hueco ? `Para el hueco ${hueco}.` : '');
  const [notas, setNotas] = useState(notasIniciales);
  const [guardando, setGuardando] = useState(false);
  const [error, setError] = useState<string | null>(null);

  // Al volver de crear la ficha.
  useFocusEffect(
    useCallback(() => {
      const creada = recogerFicha();
      if (creada) setElegida(creada);
    }, []),
  );
  const fichaId = elegida?.ficha.id ?? null;
  const miFrascoId = useValoracionDeFicha(fichaId, elegida?.contextoIds ?? []).data?.miFrascoId;

  const precioLeido = leerPrecio(precio);
  const errorPrecio = precioLeido === 'mal' ? 'Escribe un número, p. ej. 89,90.' : null;

  const cambiado =
    fichaId !== (deseo?.fichaId ?? null) ||
    (elegida?.contextoIds ?? []).join() !== (deseo?.contextoIds ?? []).join() ||
    prioridad !== (deseo?.prioridad ?? 'LO_QUIERO') ||
    precio !== precioParaCampo(deseo?.precioObjetivo ?? null) ||
    notas !== notasIniciales;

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
    if (!elegida || errorPrecio || guardando) {
      haptico.error();
      return;
    }
    setGuardando(true);
    setError(null);
    try {
      await guardarDeseo(deseo?.id ?? null, {
        fichaId: elegida.ficha.id,
        // Lo que ha supuesto el servidor no se guarda: cambia con la colección.
        contextoIds: elegida.contextoIds,
        prioridad,
        precioObjetivo: precioLeido === 'mal' ? null : precioLeido,
        notas: notas.trim() || null,
      });
      haptico.exito();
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

  const titulo = deseo ? 'Editar deseo' : 'Añadir deseo';
  const botonCancelar = <TextoCabecera titulo="Cancelar" alPulsar={cancelar} />;
  const botonGuardar = (
    <TextoCabecera
      titulo={guardando ? 'Guardando…' : 'Guardar'}
      principal
      desactivado={guardando || !elegida}
      alPulsar={() => void guardar()}
    />
  );

  return (
    <View style={estilos.pantalla}>
      <Stack.Screen
        options={{
          title: titulo,
          // Con cambios, no se cierra al deslizar: hay que pasar por «Cancelar».
          gestureEnabled: !cambiado || saliendo,
          headerLeft: () => botonCancelar,
          headerRight: () => botonGuardar,
        }}
      />
      {Platform.OS === 'android' ? (
        <View style={estilos.cabecera}>
          {botonCancelar}
          <Text accessibilityRole="header" style={estilos.tituloCabecera} numberOfLines={1}>
            {titulo}
          </Text>
          {botonGuardar}
        </View>
      ) : null}
      {/* Fuera del scroll: se ve se guarde desde arriba o desde abajo. */}
      {error ? (
        <View style={estilos.error}>
          <Aviso tipo="error">{error}</Aviso>
        </View>
      ) : null}
      <ScrollView
        contentContainerStyle={estilos.contenido}
        keyboardShouldPersistTaps="handled"
        keyboardDismissMode="interactive"
        automaticallyAdjustKeyboardInsets
      >
        {elegida ? (
          <>
            <View style={estilos.perfume}>
              <FotoPerfume url={elegida.ficha.fotoUrl} nombre={elegida.ficha.nombre} tamano={60} alto={80} />
              <View style={{ flex: 1, gap: 2 }}>
                <Text style={estilos.nombre} numberOfLines={2}>
                  {elegida.ficha.nombre}
                </Text>
                <Text style={texto.tenue}>
                  {[elegida.ficha.marca, elegida.ficha.concentracion, elegida.ficha.anioLanzamiento]
                    .filter(Boolean)
                    .join(' · ')}
                </Text>
              </View>
              <TextoCabecera titulo="Cambiar" alPulsar={() => setElegida(null)} />
            </View>
            {miFrascoId ? <Aviso>Este perfume ya está en tu colección.</Aviso> : null}
            <ValoracionDeFicha
              fichaId={elegida.ficha.id}
              contextoIds={elegida.contextoIds}
              alCambiar={(contextoIds) => setElegida({ ...elegida, contextoIds })}
            />
          </>
        ) : (
          <>
            {deseo && !deseo.fichaId ? (
              <Aviso>Elige «{deseo.nombre}» del catálogo para que pueda valorarlo por ti.</Aviso>
            ) : null}
            <BuscadorDeDeseo
              inicial={deseo && !deseo.fichaId ? deseo.nombre : ''}
              marca={deseo && !deseo.fichaId ? deseo.marca : undefined}
              alElegir={(ficha) => setElegida({ ficha, contextoIds: [] })}
            />
          </>
        )}

        {elegida ? (
          <>
            <View style={{ gap: espacio.s }}>
              <Etiqueta>Prioridad</Etiqueta>
              <Segmentado
                etiqueta="Prioridad"
                opciones={OPCIONES_PRIORIDAD}
                valor={prioridad}
                alCambiar={setPrioridad}
              />
            </View>

            <View style={{ gap: espacio.xs }}>
              <Campo
                etiqueta="Precio objetivo (€)"
                value={precio}
                onChangeText={setPrecio}
                keyboardType="decimal-pad"
                placeholder="Opcional"
                error={errorPrecio}
                accessibilityLabel="Precio objetivo en euros"
              />
              <Text style={[texto.tenue, { fontSize: 13 }]}>Lo máximo que pagarías, no lo que cuesta.</Text>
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
          </>
        ) : null}

        {elegida ? (
          <Boton
            titulo={deseo ? 'Guardar cambios' : 'Añadir a la wishlist'}
            cargando={guardando}
            alPulsar={() => void guardar()}
          />
        ) : null}

        {deseo ? <Boton titulo="Quitar de la wishlist" variante="peligro" alPulsar={() => void quitar()} /> : null}
      </ScrollView>
    </View>
  );
}

const estilos = StyleSheet.create({
  pantalla: { flex: 1, backgroundColor: color.fondo },
  cabecera: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    gap: espacio.m,
    paddingHorizontal: espacio.l,
    paddingVertical: espacio.s,
    borderBottomWidth: StyleSheet.hairlineWidth,
    borderBottomColor: color.borde,
  },
  tituloCabecera: { flexShrink: 1, fontFamily: fuente.display, fontSize: 18, color: color.texto },
  error: { paddingHorizontal: espacio.l, paddingTop: espacio.l },
  perfume: { flexDirection: 'row', alignItems: 'center', gap: espacio.m },
  nombre: { fontFamily: fuente.display, fontSize: 20, lineHeight: 26, color: color.texto },
  contenido: { padding: espacio.l, gap: espacio.l, paddingBottom: espacio.xxl * 2 },
});
