/**
 * Lo que se marca de un perfume que aun no tienes, igual que en el alta de la
 * web: la ficha con IA (la foto y la busqueda de la app, o el prompt para otro
 * asistente), la piramide de notas, las estaciones, el momento y los
 * contextos. Lo usan «¿Merece la pena?» y «Lo he comprado».
 */
import { entregarPrompt } from '~/componentes/prompt';
import Ionicons from '@expo/vector-icons/Ionicons';
import { router } from 'expo-router';
import { useRef, useState } from 'react';
import { Pressable, StyleSheet, Text, TextInput, View } from 'react-native';
import { leerRespuestaFicha, promptFichaManual, type FichaDePrompt } from '@/dominio/ficha-por-prompt';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Campo, Etiqueta } from '~/componentes/ui';
import { color, espacio, TACTIL, texto } from '~/tema';
import { fichaDelCatalogo } from '~/pantallas/coleccion/datos';
import { BuscarInfoIa, claveDePerfume } from '~/pantallas/ia/BuscarInfoIa';
import { mensajeDeFallo, useIa, type LecturaFoto } from '~/pantallas/ia/datos';
import { FotoIa } from '~/pantallas/ia/FotoIa';
import { EditorPiramide, SelectorChips } from './piezas';
import { ESTACIONES, MOMENTOS, TEXTO_ESTACION, TEXTO_MOMENTO } from './textos';
import type { Marcas, NivelNota, Vocabulario } from './tipos';

const OPCIONES_ESTACION = ESTACIONES.map((e) => ({ valor: e, titulo: TEXTO_ESTACION[e] }));
const OPCIONES_MOMENTO = MOMENTOS.map((m) => ({ valor: m, titulo: TEXTO_MOMENTO[m] }));

/** Lo escrito en la piramide sin pulsar Intro tambien cuenta (como en la web). */
export function conPendientes(m: Marcas, pendientes: Partial<Record<NivelNota, string>>): Marcas {
  const notas = [...m.notas];
  for (const [nivel, crudo] of Object.entries(pendientes) as [NivelNota, string][]) {
    const nombre = crudo.trim();
    if (nombre && !notas.some((n) => n.nombre === nombre && n.nivel === nivel)) notas.push({ nombre, nivel });
  }
  return { ...m, notas };
}

/** Lo que falta para poder valorar o guardar; null si esta todo. */
export function queFalta(m: Marcas): string | null {
  if (!m.nombre.trim() || !m.marca.trim()) return 'Falta el nombre o la marca.';
  if (m.contextoIds.length === 0) return 'Marca al menos un contexto.';
  if (m.estaciones.length === 0) return 'Marca al menos una estación.';
  if (m.momentos.length === 0) return 'Marca al menos un momento del día.';
  return null;
}

export function FormularioMarcas({
  marcas,
  alCambiar,
  vocabulario,
  nombreFijo,
  pendientes,
}: {
  marcas: Marcas;
  alCambiar: (m: Marcas) => void;
  vocabulario: Vocabulario | undefined;
  /** Con un deseo o una ficha del catálogo, el nombre y la marca no se tocan aquí. */
  nombreFijo?: boolean;
  /** Donde se apunta lo escrito sin confirmar en cada nivel de la piramide. */
  pendientes: Partial<Record<NivelNota, string>>;
}) {
  const cambiar = (parte: Partial<Marcas>) => alCambiar({ ...marcas, ...parte });
  const contextos = (vocabulario?.contextos ?? []).filter((c) => !c.archivado);
  const conocidas = (vocabulario?.notas ?? []).map((n) => n.nombre);

  const ia = useIa();
  const [cargandoFicha, setCargandoFicha] = useState(false);
  /** La ficha que se ha elegido aquí, para poder deshacerlo. */
  const [elegida, setElegida] = useState<string | null>(null);
  const [errorFicha, setErrorFicha] = useState<string | null>(null);
  const [descartadoIa, setDescartadoIa] = useState<string | null>(null);
  // Al volver del servidor se parte de lo marcado entonces, no al pulsar.
  const ultimas = useRef(marcas);
  ultimas.current = marcas;

  /** Es uno del catálogo: su ficha rellena lo común y propone lo que falte. */
  async function usarFicha(id: string) {
    setCargandoFicha(true);
    setErrorFicha(null);
    try {
      const f = await fichaDelCatalogo(id);
      const m = ultimas.current;
      alCambiar({
        ...m,
        fichaId: f.id,
        nombre: f.nombre,
        marca: f.marca,
        concentracion: f.concentracion,
        anioLanzamiento: f.anioLanzamiento,
        fragranticaUrl: f.fragranticaUrl ?? m.fragranticaUrl,
        notas: f.notas,
        familiaIds: f.familiaIds,
        estaciones: m.estaciones.length > 0 ? m.estaciones : f.estaciones,
        momentos: m.momentos.length > 0 ? m.momentos : f.momentos,
        parecidos: [],
        llamadaIaId: undefined,
      });
      setElegida(f.id);
      haptico.exito();
    } catch (e) {
      haptico.error();
      setErrorFicha(mensajeDeFallo(e));
    } finally {
      setCargandoFicha(false);
    }
  }

  function usarLectura(l: LecturaFoto) {
    const m = ultimas.current;
    const nombre = l.nombre ?? m.nombre;
    const marca = l.marca ?? m.marca;
    const concentracion = l.concentracion ?? m.concentracion;
    alCambiar({ ...m, nombre, marca, concentracion, fichaId: null });
    setDescartadoIa(claveDePerfume(nombre, marca, concentracion));
  }

  const verMio = (id: string) => router.push(`/coleccion/${id}`, { withAnchor: true });

  return (
    <View style={{ gap: espacio.xl }}>
      {ia.foto && !nombreFijo && !marcas.fichaId ? (
        <FotoIa
          ocupado={cargandoFicha}
          elegir={(c) => void usarFicha(c.id)}
          ninguno={usarLectura}
          verMio={verMio}
        />
      ) : null}
      {errorFicha ? <Aviso tipo="error">{errorFicha}</Aviso> : null}
      {elegida && marcas.fichaId === elegida ? (
        <View style={{ gap: espacio.s }}>
          <Aviso tipo="hecho">Usando la ficha de Scentify de {marcas.nombre}.</Aviso>
          <Boton
            titulo="No es este"
            variante="fantasma"
            alPulsar={() =>
              cambiar({ fichaId: null, notas: [], familiaIds: [], concentracion: null, anioLanzamiento: null, fragranticaUrl: '' })
            }
          />
        </View>
      ) : null}
      {nombreFijo ? null : (
        <View style={{ gap: espacio.l }}>
          <Campo
            etiqueta="Nombre"
            value={marcas.nombre}
            onChangeText={(nombre) => cambiar({ nombre, fichaId: null })}
            autoCapitalize="words"
            autoCorrect={false}
            spellCheck={false}
            autoComplete="off"
            accessibilityLabel="Nombre"
          />
          <Campo
            etiqueta="Marca"
            value={marcas.marca}
            onChangeText={(marca) => cambiar({ marca, fichaId: null })}
            autoCapitalize="words"
            autoCorrect={false}
            spellCheck={false}
            autoComplete="off"
            accessibilityLabel="Marca"
          />
        </View>
      )}

      {ia.ficha && !marcas.fichaId ? (
        <BuscarInfoIa
          nombre={marcas.nombre}
          marca={marcas.marca}
          concentracion={marcas.concentracion}
          deFoto={descartadoIa !== null}
          sinCatalogo={descartadoIa === claveDePerfume(marcas.nombre, marcas.marca, marcas.concentracion)}
          ocupado={cargandoFicha}
          elegir={(c) => void usarFicha(c.id)}
          aplicar={(f, llamadaIaId) => alCambiar({ ...aplicarFicha(ultimas.current, f), llamadaIaId })}
          verMio={verMio}
        />
      ) : null}

      <FichaConIa marcas={marcas} alCambiar={alCambiar} vocabulario={vocabulario} conLaApp={ia.ficha} />

      <View style={{ gap: espacio.m }}>
        <Etiqueta>Notas</Etiqueta>
        <Text style={[texto.tenue, { fontSize: 13 }]}>
          Con la pirámide se ve si se parece a algo que ya tienes.
        </Text>
        <EditorPiramide
          notas={marcas.notas}
          alCambiar={(notas) => cambiar({ notas })}
          conocidas={conocidas}
          alPendiente={(nivel, t) => {
            pendientes[nivel] = t;
          }}
        />
      </View>

      <View style={{ gap: espacio.m }}>
        <Etiqueta>Estaciones</Etiqueta>
        <SelectorChips opciones={OPCIONES_ESTACION} elegidos={marcas.estaciones} alCambiar={(estaciones) => cambiar({ estaciones })} />
      </View>

      <View style={{ gap: espacio.m }}>
        <Etiqueta>Momento</Etiqueta>
        <SelectorChips opciones={OPCIONES_MOMENTO} elegidos={marcas.momentos} alCambiar={(momentos) => cambiar({ momentos })} />
      </View>

      <View style={{ gap: espacio.m }}>
        <Etiqueta>Contextos</Etiqueta>
        {contextos.length > 0 ? (
          <SelectorChips
            opciones={contextos.map((c) => ({ valor: c.id, titulo: c.nombre }))}
            elegidos={marcas.contextoIds}
            alCambiar={(contextoIds) => cambiar({ contextoIds })}
          />
        ) : (
          <Text style={texto.tenue}>{vocabulario ? 'No tienes contextos.' : 'Cargando tus contextos…'}</Text>
        )}
      </View>
    </View>
  );
}

/* ---------------------------------------------------------------- la IA */

const compartirPrompt = entregarPrompt;

/** Mezcla la ficha de la IA con lo marcado: lo que trae, manda; lo que no, se queda. */
function aplicarFicha(m: Marcas, f: FichaDePrompt): Marcas {
  return {
    ...m,
    concentracion: f.concentracion ?? m.concentracion,
    anioLanzamiento: f.anio ?? m.anioLanzamiento,
    notas: f.notas.length > 0 ? f.notas : m.notas,
    familiaIds: f.familiaIds.length > 0 ? f.familiaIds : m.familiaIds,
    estaciones: f.estaciones.length > 0 ? f.estaciones : m.estaciones,
    momentos: f.momentos.length > 0 ? f.momentos : m.momentos,
    contextoIds: f.contextoIds.length > 0 ? f.contextoIds : m.contextoIds,
    parecidos: f.parecidos.length > 0 ? f.parecidos.map((p) => ({ nombre: p.nombre, marca: p.marca })) : m.parecidos,
  };
}

function FichaConIa({
  marcas,
  alCambiar,
  vocabulario,
  conLaApp,
}: {
  marcas: Marcas;
  alCambiar: (m: Marcas) => void;
  vocabulario: Vocabulario | undefined;
  /** La app ya busca sola: esto queda para quien prefiera otro asistente. */
  conLaApp: boolean;
}) {
  const [abierta, setAbierta] = useState(false);
  const [pegado, setPegado] = useState('');
  const [error, setError] = useState<string | null>(null);
  const [leida, setLeida] = useState<FichaDePrompt | null>(null);
  const contextos = (vocabulario?.contextos ?? []).filter((c) => !c.archivado);
  const sinNombre = !marcas.nombre.trim() || !marcas.marca.trim();

  function leer() {
    const lectura = leerRespuestaFicha(pegado, vocabulario?.familias ?? [], contextos);
    if (!lectura.ok) {
      haptico.error();
      setError(lectura.mensaje);
      return;
    }
    haptico.exito();
    setError(null);
    setLeida(lectura.ficha);
    setPegado('');
    alCambiar({ ...aplicarFicha(marcas, lectura.ficha), llamadaIaId: undefined });
  }

  return (
    <View style={estilos.tarjeta}>
      <Pressable
        accessibilityRole="button"
        accessibilityState={{ expanded: abierta }}
        onPress={() => {
          haptico.seleccion();
          setAbierta((a) => !a);
        }}
        style={estilos.cabecera}
      >
        <Ionicons name="sparkles-outline" size={20} color={color.acento} />
        <View style={{ flex: 1 }}>
          <Text style={[texto.cuerpo, { fontWeight: '600' }]}>
            {conLaApp ? 'Usar otro agente de IA' : 'Rellenar con IA'}
          </Text>
          <Text style={[texto.tenue, { fontSize: 13 }]}>
            {leida ? 'Ficha leída. Revisa lo marcado abajo.' : 'Notas, estaciones, momento y contextos de golpe.'}
          </Text>
        </View>
        <Ionicons name={abierta ? 'chevron-up' : 'chevron-down'} size={18} color={color.textoTenue} />
      </Pressable>

      {abierta ? (
        <View style={{ gap: espacio.m }}>
          <Text style={texto.tenue}>
            1. Comparte el prompt con tu asistente de IA (Claude, ChatGPT, Gemini…), que buscará el perfume.
          </Text>
          <Boton
            titulo="Copiar el prompt para la IA"
            variante="secundario"
            desactivado={sinNombre || !vocabulario}
            icono={<Ionicons name="share-outline" size={18} color={color.texto} />}
            alPulsar={() =>
              void compartirPrompt(
                promptFichaManual(
                  { nombre: marcas.nombre, marca: marcas.marca, pista: marcas.fragranticaUrl || undefined },
                  vocabulario?.familias ?? [],
                  contextos.map((c) => c.nombre),
                ),
              )
            }
          />
          {sinNombre ? <Text style={[texto.tenue, { fontSize: 13 }]}>Escribe antes el nombre y la marca.</Text> : null}
          <Text style={texto.tenue}>2. Pega aquí su respuesta entera.</Text>
          <TextInput
            value={pegado}
            onChangeText={setPegado}
            multiline
            placeholder="{ … }"
            placeholderTextColor={color.textoTenue}
            selectionColor={color.acento}
            keyboardAppearance="dark"
            autoCapitalize="none"
            autoCorrect={false}
            style={estilos.pegar}
            accessibilityLabel="Respuesta del asistente"
          />
          {error ? <Aviso tipo="error">{error}</Aviso> : null}
          <Boton titulo="Leer la respuesta" desactivado={!pegado.trim()} alPulsar={leer} />
          {leida?.resumen ? <Text style={texto.tenue}>{leida.resumen}</Text> : null}
          {leida && leida.descartado.length > 0 ? (
            <Text style={[texto.tenue, { fontSize: 13 }]}>No se ha usado: {leida.descartado.join(', ')}.</Text>
          ) : null}
        </View>
      ) : null}
    </View>
  );
}

const estilos = StyleSheet.create({
  tarjeta: {
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    padding: espacio.l,
    gap: espacio.m,
  },
  cabecera: { minHeight: TACTIL, flexDirection: 'row', alignItems: 'center', gap: espacio.m },
  pegar: {
    minHeight: 120,
    maxHeight: 220,
    borderWidth: 1,
    borderColor: color.bordeControl,
    backgroundColor: color.fondo,
    color: color.texto,
    padding: espacio.m,
    fontSize: 14,
    textAlignVertical: 'top',
  },
});
