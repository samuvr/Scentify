/**
 * Alta y edicion de un perfume, en una sola pantalla que se desplaza (la web
 * va por pasos; en el movil, una hoja con secciones se recorre con el pulgar
 * y se ve todo lo marcado). Lo comun de la ficha (nombre, marca, notas,
 * familias, concentracion, año) es de todas las cuentas: elegir una ficha del
 * catalogo lo rellena y deja solo lo personal. La IA de la app lee la foto del
 * frasco y busca la ficha en internet; si no esta disponible, o se prefiere,
 * se comparte el prompt con otro agente y se lee su respuesta pegada.
 */
import { CampoFecha } from '~/componentes/CampoFecha';
import { entregarPrompt } from '~/componentes/prompt';
import Ionicons from '@expo/vector-icons/Ionicons';
import { router, Stack, usePreventRemove } from 'expo-router';
import { useEffect, useMemo, useRef, useState, type ComponentRef, type ReactNode } from 'react';
import {
  AccessibilityInfo,
  Pressable,
  ScrollView,
  StyleSheet,
  Text,
  TextInput,
  View,
  type ScrollViewInstance,
} from 'react-native';
import { Image } from 'expo-image';
import { leerRespuestaFicha, promptFichaManual, type FichaDePrompt } from '@/dominio/ficha-por-prompt';
import { familiasDeAcordes } from '@/dominio/familias';
import { promptSugerencia } from '@/dominio/sugerencia-contextos';
import { normalizar } from '@/dominio/texto';
import { ErrorApi, esSinConexion } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Campo, Chip, FilaChips, Parrafo } from '~/componentes/ui';
import { abrirMenu, confirmar } from './acciones';
import { actualizarPerfume, crearPerfume, fichaDelCatalogo, useCatalogo } from './datos';
import { elegirFoto, type Origen } from './foto';
import { FotoFrasco, Segmentado, TextoCabecera } from './piezas';
import { crearFicha } from '~/pantallas/wishlist/datos';
import { BuscarInfoIa, claveDePerfume } from '~/pantallas/ia/BuscarInfoIa';
import { useIa, type LecturaFoto } from '~/pantallas/ia/datos';
import { FotoIa } from '~/pantallas/ia/FotoIa';
import {
  CONCENTRACIONES,
  esDecant,
  ESTACIONES,
  hoyIso,
  NIVELES,
  NOMBRE_ESTACION,
  NOMBRE_MOMENTO,
  TEXTO_ESTADO,
} from './textos';
import type {
  Concentracion,
  CuerpoPerfume,
  Estacion,
  EstadoPerfume,
  FichaParaAlta,
  Momento,
  Nivel,
  Vocabulario,
} from './tipos';
import { color, espacio, TACTIL, texto } from '~/tema';

export interface Valores {
  nombre: string;
  marca: string;
  concentracion: Concentracion | '';
  anioLanzamiento: string;
  volumenMl: string;
  fechaCompra: string;
  estado: EstadoPerfume;
  valoracion: number | null;
  notasPersonales: string;
  fragranticaUrl: string;
  notas: { nombre: string; nivel: Nivel }[];
  familiaIds: string[];
  contextoIds: string[];
  estaciones: Estacion[];
  momentos: Momento[];
}

export const VALORES_VACIOS: Valores = {
  nombre: '',
  marca: '',
  concentracion: '',
  anioLanzamiento: '',
  volumenMl: '',
  fechaCompra: '',
  estado: 'LO_TENGO',
  valoracion: null,
  notasPersonales: '',
  fragranticaUrl: '',
  notas: [],
  familiaIds: [],
  contextoIds: [],
  estaciones: [],
  momentos: [],
};

const alternar = <T,>(lista: T[], valor: T): T[] =>
  lista.includes(valor) ? lista.filter((v) => v !== valor) : [...lista, valor];

/** «Bergamota, Pimienta rosa, Oud» son tres notas, no una. */
const partirNotas = (t: string) =>
  t
    .split(/[,;\n]/)
    .map((n) => n.trim())
    .filter(Boolean);

/**
 * Vuelca una ficha del catalogo en el formulario. Lo de la ficha se sustituye
 * entero; las estaciones y los momentos, que son personales, solo se proponen
 * si todavia no hay nada marcado.
 */
function conFicha(previo: Valores, ficha: FichaParaAlta): Valores {
  return {
    ...previo,
    nombre: ficha.nombre,
    marca: ficha.marca,
    concentracion: ficha.concentracion ?? '',
    anioLanzamiento: ficha.anioLanzamiento?.toString() ?? '',
    fragranticaUrl: ficha.fragranticaUrl ?? previo.fragranticaUrl,
    notas: ficha.notas,
    familiaIds: ficha.familiaIds,
    estaciones: previo.estaciones.length > 0 ? previo.estaciones : ficha.estaciones,
    momentos: previo.momentos.length > 0 ? previo.momentos : ficha.momentos,
  };
}

export function FormularioPerfume({
  vocabulario,
  perfumeId,
  iniciales,
  fichaInicial,
  compartidaCon = 0,
  fichaEditable = false,
  abrirConIa = false,
  recienComprado = false,
  deseoId,
  fotoActual = null,
  fotoPropia = false,
  paraWishlist,
}: {
  vocabulario: Vocabulario;
  /** Al editar. */
  perfumeId?: string;
  iniciales: Valores;
  /** La ficha del catalogo elegida antes de abrir el alta. */
  fichaInicial?: FichaParaAlta | null;
  /** Al editar: cuantas personas mas tienen este perfume y veran la ficha. */
  compartidaCon?: number;
  /** Si quien edita administra: la ficha es de todos y solo la cambia esa persona. */
  fichaEditable?: boolean;
  /** «Rehacer la ficha con IA»: abre con esa seccion delante. */
  abrirConIa?: boolean;
  /** «Lo he comprado» desde un decant: pasa a frasco con la compra de hoy. */
  recienComprado?: boolean;
  /** Alta desde un deseo de la wishlist: al guardar, el deseo sale de ella. */
  deseoId?: string;
  /** Al editar: la foto que se ve ahora (propia o del catalogo). */
  fotoActual?: string | null;
  /** Al editar: si la que se ve es una foto propia (se puede quitar). */
  fotoPropia?: boolean;
  /**
   * Para la wishlist: lo que se quiere no está en el catálogo. Lo mismo que el
   * alta, pero solo se crea la ficha (sin frasco, foto ni inventario) y se
   * entrega para seguir con el deseo.
   */
  paraWishlist?: (ficha: FichaParaAlta, contextoIds: string[]) => void;
}) {
  const { contextos, familias } = vocabulario;
  const editando = Boolean(perfumeId);
  const [v, setV] = useState<Valores>(() => (fichaInicial ? conFicha(iniciales, fichaInicial) : iniciales));
  const ultimos = useRef(v);
  ultimos.current = v;
  const [fichaId, setFichaId] = useState<string | null>(fichaInicial?.id ?? null);
  /** La ficha ya esta en el catalogo y no la puede cambiar: se edita solo lo suyo. */
  const fichaCerrada = !fichaEditable && (editando || fichaId !== null);
  const [fotoDeFicha, setFotoDeFicha] = useState<string | null>(fichaInicial?.fotoUrl ?? null);
  /** Foto propia: undefined si no se ha tocado, null para quitarla. */
  const [foto, setFoto] = useState<string | null | undefined>(undefined);
  const [pendientes, setPendientesEstado] = useState<Record<Nivel, string>>({ SALIDA: '', CORAZON: '', FONDO: '' });
  // Lo escrito, tambien en una ref: al pulsar Intro y perder el foco seguidos,
  // la segunda llamada ya no debe volver a añadir lo mismo.
  const pendientesRef = useRef(pendientes);
  const setPendientes = (f: Record<Nivel, string> | ((p: Record<Nivel, string>) => Record<Nivel, string>)) => {
    const nuevo = typeof f === 'function' ? f(pendientesRef.current) : f;
    pendientesRef.current = nuevo;
    setPendientesEstado(nuevo);
  };
  const [fichaPrompt, setFichaPrompt] = useState<FichaDePrompt | null>(null);
  const ia = useIa();
  /** La busqueda de la app de la que sale `fichaPrompt`; null si es una respuesta pegada. */
  const [llamadaIaId, setLlamadaIaId] = useState<string | null>(null);
  /** Lo leido en una foto que no estaba en el catalogo: no hace falta volver a mirarlo. */
  const [descartadoIa, setDescartadoIa] = useState<string | null>(null);
  const [conPrompt, setConPrompt] = useState(false);
  const [respuesta, setRespuesta] = useState('');
  const [errorIa, setErrorIa] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [guardando, setGuardando] = useState(false);
  // Los errores de guardar se pintan al final de la hoja; si se pulso
  // «Añadir» en la cabecera, se baja hasta ellos para que se vean.
  const scrollRef = useRef<ScrollViewInstance>(null);
  const marcaRef = useRef<ComponentRef<typeof TextInput>>(null);
  const [verError, setVerError] = useState(0);
  useEffect(() => {
    if (verError > 0) scrollRef.current?.scrollToEnd({ animated: true });
  }, [verError]);
  const fallarAlGuardar = (mensaje: string) => {
    haptico.error();
    // El Aviso se anuncia solo cuando cambia de texto: el mismo error otra vez se anuncia aqui.
    if (mensaje === error) AccessibilityInfo.announceForAccessibility(mensaje);
    setError(mensaje);
    setVerError((n) => n + 1);
  };
  const [cargandoFicha, setCargandoFicha] = useState(false);
  const cambiar = (parcial: Partial<Valores>) => setV((p) => ({ ...p, ...parcial }));

  // Cambios sin guardar: se pregunta antes de cerrar.
  const inicial = useRef(JSON.stringify(v));
  const [guardado, setGuardado] = useState(false);
  const sucio =
    !guardado &&
    (JSON.stringify(v) !== inicial.current || foto !== undefined || Object.values(pendientes).some((p) => p.trim()));
  usePreventRemove(sucio, ({ repeat }) => {
    void confirmar(
      editando ? '¿Descartar los cambios?' : '¿Descartar este perfume?',
      'Lo que has escrito no se ha guardado.',
      'Descartar',
      true,
    ).then((si) => {
      if (si) repeat();
    });
  });

  // Salir tras guardar: se navega cuando ya se ha pintado `guardado`, para
  // que la pregunta de descartar no salte (un setTimeout no lo garantiza).
  const [salida, setSalida] = useState<(() => void) | null>(null);
  useEffect(() => {
    salida?.();
  }, [salida]);
  const salirCon = (ir: () => void) => {
    setGuardado(true);
    setSalida(() => ir);
  };

  /* --------------------------------------------- busqueda en el catalogo */

  // Mientras se escribe el nombre se mira si ya esta en Scentify (y si ya lo tengo).
  const [nombreBuscado, setNombreBuscado] = useState('');
  useEffect(() => {
    const espera = setTimeout(() => setNombreBuscado(editando || fichaId ? '' : v.nombre), 300);
    return () => clearTimeout(espera);
  }, [v.nombre, editando, fichaId]);
  const catalogo = useCatalogo(nombreBuscado);
  const coincidencias = nombreBuscado.trim().length >= 3 ? (catalogo.data?.resultados ?? []) : [];
  const yaLoTengo = !editando ? coincidencias.find((c) => c.miPerfumeId) : undefined;

  const usarFicha = async (id: string) => {
    setCargandoFicha(true);
    setError(null);
    try {
      const ficha = await fichaDelCatalogo(id);
      if (paraWishlist) {
        haptico.exito();
        salirCon(() => paraWishlist(ficha, []));
        return;
      }
      setV((p) => conFicha(p, ficha));
      setFichaId(id);
      // Lo que hubiera traido la IA era de otro perfume.
      setFichaPrompt(null);
      setLlamadaIaId(null);
      setFotoDeFicha(ficha.fotoUrl);
      haptico.exito();
    } catch {
      setError('No se ha podido cargar la ficha. Sigue a mano o inténtalo otra vez.');
    } finally {
      setCargandoFicha(false);
    }
  };

  /* --------------------------------------------------------------- notas */

  const añadirNotas = (nivel: Nivel, textoNotas?: string) => {
    const nuevas = partirNotas(textoNotas ?? pendientesRef.current[nivel]);
    setPendientes((p) => ({ ...p, [nivel]: '' }));
    if (nuevas.length === 0) return;
    haptico.seleccion();
    setV((p) => ({ ...p, notas: [...p.notas, ...nuevas.map((nombre) => ({ nombre, nivel }))] }));
  };

  /** Las notas con lo que quede escrito sin añadir. */
  const notasFinales = () => [
    ...v.notas,
    ...NIVELES.flatMap(({ clave }) => partirNotas(pendientes[clave]).map((nombre) => ({ nombre, nivel: clave }))),
  ];

  /* ----------------------------------------------------------------- IA */

  const listoParaIa = v.nombre.trim() !== '' && v.marca.trim() !== '';
  const compartirPrompt = entregarPrompt;

  /** Lo leido en la foto que no esta en el catalogo: al formulario, para corregirlo. */
  const usarLectura = (l: LecturaFoto) => {
    // Lo que haya ahora, no lo que habia al hacer la foto.
    const actual = ultimos.current;
    const nombre = l.nombre ?? actual.nombre;
    const marca = l.marca ?? actual.marca;
    const concentracion = l.concentracion ?? actual.concentracion;
    cambiar({ nombre, marca, concentracion });
    setDescartadoIa(claveDePerfume(nombre, marca, concentracion || null));
  };
  const verMio = paraWishlist
    ? undefined
    : (id: string) => router.push({ pathname: '/coleccion/[id]', params: { id, desde: 'modal' } });

  const aplicarFichaDePrompt = (f: FichaDePrompt, llamadaId: string | null = null) => {
    setFichaPrompt(f);
    setLlamadaIaId(llamadaId);
    setPendientes({ SALIDA: '', CORAZON: '', FONDO: '' });
    setV((p) => ({
      ...p,
      nombre: p.nombre.trim() || f.nombre || '',
      marca: p.marca.trim() || f.marca || '',
      concentracion: f.concentracion ?? p.concentracion,
      anioLanzamiento: f.anio ? String(f.anio) : p.anioLanzamiento,
      notas: f.notas.length > 0 ? f.notas : p.notas,
      familiaIds: f.familiaIds.length > 0 ? f.familiaIds : p.familiaIds,
      estaciones: f.estaciones.length > 0 ? f.estaciones : p.estaciones,
      momentos: f.momentos.length > 0 ? f.momentos : p.momentos,
      contextoIds: f.contextoIds.length > 0 ? f.contextoIds : p.contextoIds,
    }));
  };

  const leerRespuesta = () => {
    const lectura = leerRespuestaFicha(respuesta, familias, contextos);
    if (!lectura.ok) {
      haptico.error();
      setErrorIa(lectura.mensaje);
      return;
    }
    setErrorIa(null);
    setRespuesta('');
    aplicarFichaDePrompt(lectura.ficha);
    haptico.exito();
  };

  /* --------------------------------------------------------------- foto */

  const menuFoto = () =>
    abrirMenu({
      titulo: 'Foto del frasco',
      mensaje: 'Tu foto solo la ves tú; sin ella se usa la del catálogo.',
      opciones: [
        { texto: 'Hacer una foto', accion: () => void tomarFoto('camara') },
        { texto: 'Elegir de la galería', accion: () => void tomarFoto('galeria') },
        ...(foto || (foto === undefined && fotoPropia)
          ? [{ texto: 'Quitar mi foto', destructiva: true, accion: () => setFoto(null) }]
          : []),
      ],
    });
  const tomarFoto = async (origen: Origen) => {
    try {
      const nueva = await elegirFoto(origen);
      if (nueva) {
        setFoto(nueva);
        haptico.exito();
      }
    } catch (e) {
      haptico.error();
      setError(e instanceof Error ? e.message : 'No se ha podido usar la foto.');
    }
  };

  /* ------------------------------------------------------------- guardar */

  const faltan = [
    v.nombre.trim() === '' || v.marca.trim() === '' ? 'nombre y marca' : null,
    v.estaciones.length === 0 ? 'una estación' : null,
    v.momentos.length === 0 ? 'un momento' : null,
    v.contextoIds.length === 0 ? 'un contexto' : null,
  ].filter((f): f is string => f !== null);

  const numero = (t: string) => {
    const n = Number.parseInt(t, 10);
    return Number.isFinite(n) ? n : null;
  };

  const guardar = async (confirmarDuplicado = false) => {
    if (faltan.length > 0) {
      fallarAlGuardar(`Falta marcar ${faltan.join(', ')}.`);
      return;
    }
    if (v.fechaCompra && !/^\d{4}-\d{2}-\d{2}$/.test(v.fechaCompra)) {
      fallarAlGuardar('La fecha de compra va en AAAA-MM-DD.');
      return;
    }
    if (v.fechaCompra && !fechaExiste(v.fechaCompra)) {
      fallarAlGuardar('Esa fecha de compra no existe.');
      return;
    }
    const anio = numero(v.anioLanzamiento);
    if (anio !== null && (anio < 1700 || anio > 2200)) {
      fallarAlGuardar('El año de lanzamiento va entre 1700 y 2200.');
      return;
    }
    const ml = numero(v.volumenMl);
    if (ml !== null && ml <= 0) {
      fallarAlGuardar('Los ml tienen que ser más de 0.');
      return;
    }
    setGuardando(true);
    setError(null);
    const notas = notasFinales();
    if (paraWishlist) {
      try {
        const ficha = await crearFicha({
          nombre: v.nombre.trim(),
          marca: v.marca.trim(),
          concentracion: v.concentracion || null,
          anioLanzamiento: anio,
          ...(fichaPrompt && fichaPrompt.parecidos.length > 0 ? { parecidos: fichaPrompt.parecidos } : {}),
          ...(llamadaIaId ? { llamadaIaId } : {}),
          notas: notas.map((n, orden) => ({ nombre: n.nombre.slice(0, 80), nivel: n.nivel, orden })),
          familiaIds: v.familiaIds,
          estaciones: v.estaciones,
          momentos: v.momentos,
        });
        haptico.exito();
        salirCon(() => paraWishlist(ficha as FichaParaAlta, v.contextoIds));
      } catch (e) {
        fallarAlGuardar(
          esSinConexion(e)
            ? 'Sin conexión: no se ha guardado. Tus datos siguen aquí; vuelve a pulsar cuando tengas cobertura.'
            : e instanceof Error
              ? e.message
              : 'No se ha podido guardar. Inténtalo otra vez.',
        );
      } finally {
        setGuardando(false);
      }
      return;
    }
    const cuerpo: CuerpoPerfume = {
      fichaId,
      nombre: v.nombre.trim(),
      marca: v.marca.trim(),
      concentracion: v.concentracion || null,
      anioLanzamiento: numero(v.anioLanzamiento),
      volumenMl: numero(v.volumenMl),
      fechaCompra: v.fechaCompra || null,
      estado: v.estado,
      valoracion: v.valoracion,
      notasPersonales: v.notasPersonales.trim() || null,
      ...(foto !== undefined ? { foto } : {}),
      fragranticaUrl: v.fragranticaUrl || null,
      // Solo si la respuesta de la IA los trae: si no, se quedan los que hubiera.
      ...(fichaPrompt && fichaPrompt.parecidos.length > 0 ? { parecidos: fichaPrompt.parecidos } : {}),
      ...(llamadaIaId ? { llamadaIaId } : {}),
      notas: notas.map((n, orden) => ({ nombre: n.nombre.slice(0, 80), nivel: n.nivel, orden })),
      familiaIds: v.familiaIds,
      contextoIds: v.contextoIds,
      estaciones: v.estaciones,
      momentos: v.momentos,
      ...(confirmarDuplicado ? { confirmarDuplicado: true } : {}),
      ...(deseoId ? { deseoId } : {}),
    };
    try {
      if (perfumeId) {
        await actualizarPerfume(perfumeId, cuerpo);
        haptico.exito();
        // La ficha de debajo se refresca sola.
        salirCon(() => (router.canGoBack() ? router.back() : router.replace(`/coleccion/${perfumeId}`)));
      } else {
        const r = await crearPerfume(cuerpo);
        haptico.exito();
        salirCon(() => router.replace(`/coleccion/${r.id}`));
      }
    } catch (e) {
      if (e instanceof ErrorApi && e.codigo === 'DUPLICADO') {
        haptico.error();
        const suyo = typeof e.extra.perfumeId === 'string' ? e.extra.perfumeId : null;
        abrirMenu({
          titulo: 'Ya tienes este perfume en tu colección',
          opciones: [
            ...(suyo
              ? [
                  {
                    texto: 'Ver el que tengo',
                    accion: () => salirCon(() => router.replace(`/coleccion/${suyo}`)),
                  },
                ]
              : []),
            { texto: 'Es otro frasco, añadirlo', accion: () => void guardar(true) },
          ],
        });
      } else if (esSinConexion(e)) {
        fallarAlGuardar('Sin conexión: no se ha guardado. Tus datos siguen aquí; vuelve a pulsar cuando tengas cobertura.');
      } else {
        fallarAlGuardar(e instanceof Error ? e.message : 'No se ha podido guardar. Inténtalo otra vez.');
      }
    } finally {
      setGuardando(false);
    }
  };

  /* --------------------------------------------------------------- vista */

  const decant = esDecant(v.estado);
  const estadosPosibles: EstadoPerfume[] = decant ? ['DECANT', 'DECANT_GASTADO'] : ['LO_TENGO', 'LO_TUVE'];
  const textoGuardar = editando ? 'Guardar' : paraWishlist ? 'Seguir' : 'Añadir';
  const textoFinal = editando
    ? 'Guardar cambios'
    : paraWishlist
      ? 'Guardar y seguir con el deseo'
      : decant ? 'Añadir a mis decants' : 'Añadir a la colección';
  const verFoto = foto === null ? (fotoDeFicha ?? null) : (foto ?? fotoActual ?? fotoDeFicha);
  const campoConcentracion = (
    <>
      <Text style={texto.tenue}>Concentración</Text>
      <FilaChips>
        {CONCENTRACIONES.map((c) => (
          <Chip
            key={c}
            titulo={c}
            activo={v.concentracion === c}
            alPulsar={() => cambiar({ concentracion: v.concentracion === c ? '' : c })}
          />
        ))}
      </FilaChips>
    </>
  );
  /** Con la busqueda de la app va junto a ella, que la usa. */
  const concentracionArriba = ia.ficha && !fichaCerrada;
  const campoAnio = (
    <Campo
      etiqueta="Año"
      accessibilityLabel="Año"
      value={v.anioLanzamiento}
      onChangeText={(t) => cambiar({ anioLanzamiento: t.replace(/\D/g, '').slice(0, 4) })}
      keyboardType="number-pad"
      inputMode="numeric"
    />
  );
  const alternativaPrompt = (
    <>
      <Parrafo tenue style={{ fontSize: 14 }}>
        Envía el prompt a tu agente de IA (ChatGPT, Claude, Gemini…) con la búsqueda en internet activada, copia
        su respuesta y pégala aquí: se rellenan las notas, las familias, las estaciones, el momento y los contextos.
      </Parrafo>
      <Boton
        titulo="Copiar el prompt para la IA"
        variante="secundario"
        desactivado={!listoParaIa}
        icono={<Ionicons name="share-outline" size={18} color={color.texto} />}
        alPulsar={() =>
          void compartirPrompt(
            promptFichaManual(
              { nombre: v.nombre, marca: v.marca, concentracion: v.concentracion || undefined },
              familias,
              contextos.map((c) => c.nombre),
            ),
          )
        }
      />
      {!listoParaIa ? <Parrafo tenue style={{ fontSize: 13 }}>Escribe antes el nombre y la marca.</Parrafo> : null}
      <Campo
        value={respuesta}
        onChangeText={(t) => {
          setRespuesta(t);
          setErrorIa(null);
        }}
        multiline
        placeholder={'Pega aquí la respuesta: ```json { "nombre": … } ```'}
        accessibilityLabel="Respuesta del agente de IA"
        style={estilos.areaTexto}
        error={errorIa}
        autoCorrect={false}
        autoCapitalize="none"
      />
      <Boton titulo="Rellenar con la respuesta" desactivado={!respuesta.trim()} alPulsar={leerRespuesta} />
    </>
  );
  const seccionIa = fichaCerrada ? null : (
    <Seccion titulo="Rellenar con IA" detalle="Opcional">
      {ia.ficha ? (
        <>
          {campoConcentracion}
          <BuscarInfoIa
            nombre={v.nombre}
            marca={v.marca}
            concentracion={v.concentracion || null}
            deFoto={descartadoIa !== null}
            sinCatalogo={editando || descartadoIa === claveDePerfume(v.nombre, v.marca, v.concentracion || null)}
            ocupado={cargandoFicha}
            elegir={(c) => void usarFicha(c.id)}
            aplicar={aplicarFichaDePrompt}
            verMio={verMio}
          />
          <Boton
            titulo={conPrompt ? 'Ocultar el prompt' : 'Usar otro agente de IA con un prompt'}
            variante="fantasma"
            alPulsar={() => setConPrompt((c) => !c)}
          />
        </>
      ) : null}
      {!ia.ficha || conPrompt ? alternativaPrompt : null}
      {fichaPrompt ? (
        <ResumenDePrompt ficha={fichaPrompt} familias={familias} deLaApp={llamadaIaId !== null} />
      ) : null}
    </Seccion>
  );

  return (
    // Sin KeyboardAvoidingView: en una hoja modal bajo cabecera no cuenta el
    // hueco de arriba y el final quedaba tapado. En iOS el ScrollView ajusta
    // sus margenes al teclado (UIKit convierte bien las coordenadas); en
    // Android la ventana se redimensiona (adjustResize).
    <View style={{ flex: 1, backgroundColor: color.fondo }}>
      <Stack.Screen
        options={{
          headerLeft: () => <TextoCabecera titulo="Cancelar" alPulsar={() => router.back()} />,
          headerRight: () => (
            <TextoCabecera
              titulo={guardando ? 'Guardando…' : textoGuardar}
              fuerte
              desactivado={guardando}
              alPulsar={() => void guardar()}
            />
          ),
        }}
      />
      <ScrollView
        ref={scrollRef}
        contentInsetAdjustmentBehavior="automatic"
        automaticallyAdjustKeyboardInsets
        keyboardShouldPersistTaps="handled"
        keyboardDismissMode="interactive"
        contentContainerStyle={estilos.contenido}
      >
        {recienComprado ? (
          <Aviso tipo="hecho">Enhorabuena. Revisa lo marcado, añade el volumen o la valoración si quieres, y guárdalo.</Aviso>
        ) : null}

        {paraWishlist ? (
          <Parrafo tenue>
            Rellena su ficha como si fuera uno tuyo. No se añade a tu colección: al terminar sigues con el deseo, ya con
            su valoración.
          </Parrafo>
        ) : (
          <Segmentado
            opciones={[
              { valor: 'frasco', titulo: 'Frasco' },
              { valor: 'decant', titulo: 'Decant' },
            ]}
            valor={decant ? 'decant' : 'frasco'}
            alCambiar={(t) => cambiar({ estado: t === 'decant' ? 'DECANT' : 'LO_TENGO' })}
            etiquetaAccesible="Frasco o decant"
          />
        )}

        {editando && fichaEditable && compartidaCon > 0 ? (
          <Aviso>
            {compartidaCon === 1 ? 'Otra persona tiene' : `Otras ${compartidaCon} personas tienen`} este perfume. Lo
            que cambies en nombre, marca, notas, familias, concentración o año lo verán también; tus estaciones,
            momentos, contextos e inventario son solo tuyos.
          </Aviso>
        ) : null}

        {editando && fichaCerrada ? (
          <Parrafo tenue style={{ fontSize: 14 }}>
            El nombre, la marca, las notas y las familias son comunes a todos y los revisa quien administra Scentify.
          </Parrafo>
        ) : null}

        {!editando && fichaId ? (
          <View style={[estilos.tarjeta, { borderColor: color.idTotal }]}>
            <Parrafo>
              Usando la ficha de Scentify de <Text style={{ fontWeight: '700' }}>{v.nombre}</Text>. Solo te queda lo
              tuyo: estaciones, momentos, contextos e inventario.
            </Parrafo>
            <Boton
              titulo="No es este"
              variante="fantasma"
              alPulsar={() => {
                setFichaId(null);
                setFotoDeFicha(null);
              }}
            />
          </View>
        ) : null}

        {abrirConIa ? seccionIa : null}

        {ia.foto && !editando && !fichaId ? (
          <FotoIa ocupado={cargandoFicha} elegir={(c) => void usarFicha(c.id)} ninguno={usarLectura} verMio={verMio} />
        ) : null}

        <Seccion titulo="Perfume">
          <Campo
            etiqueta="Nombre"
            accessibilityLabel="Nombre"
            value={v.nombre}
            onChangeText={(nombre) => cambiar({ nombre })}
            editable={!fichaCerrada}
            autoCapitalize="words"
            autoCorrect={false}
            spellCheck={false}
            returnKeyType="next"
            submitBehavior="submit"
            onSubmitEditing={() => marcaRef.current?.focus()}
            placeholder="Sauvage"
          />
          <Campo
            ref={marcaRef}
            etiqueta="Marca"
            accessibilityLabel="Marca"
            value={v.marca}
            onChangeText={(marca) => cambiar({ marca })}
            editable={!fichaCerrada}
            autoCapitalize="words"
            autoCorrect={false}
            spellCheck={false}
            returnKeyType="done"
            placeholder="Dior"
          />
          <Sugerencias
            texto={v.marca}
            opciones={vocabulario.marcas}
            alElegir={(marca) => cambiar({ marca })}
          />
          {yaLoTengo?.miPerfumeId && !paraWishlist ? (
            <Aviso>
              Ya tienes {yaLoTengo.nombre} ({[yaLoTengo.marca, yaLoTengo.concentracion].filter(Boolean).join(' · ')}).
            </Aviso>
          ) : null}
          {coincidencias.length > 0 ? (
            <View style={estilos.tarjeta}>
              <Text style={[texto.cuerpo, { fontWeight: '600' }]}>Ya está en Scentify</Text>
              {coincidencias.map((c) => (
                <Pressable
                  key={c.id}
                  accessibilityRole="button"
                  disabled={cargandoFicha}
                  onPress={() => {
                    haptico.seleccion();
                    if (c.miPerfumeId && !paraWishlist) router.push({ pathname: '/coleccion/[id]', params: { id: c.miPerfumeId, desde: 'modal' } });
                    else void usarFicha(c.id);
                  }}
                  style={({ pressed }) => [estilos.filaCatalogo, pressed && { backgroundColor: color.superficieAlta }]}
                >
                  <FotoFrasco url={c.fotoUrl} nombre={c.nombre} ancho={36} alto={48} />
                  <View style={{ flex: 1 }}>
                    <Text style={texto.cuerpo} numberOfLines={1}>
                      {c.nombre}
                    </Text>
                    <Text style={texto.tenue} numberOfLines={1}>
                      {[c.marca, c.concentracion, c.anioLanzamiento].filter(Boolean).join(' · ')}
                    </Text>
                  </View>
                  <Text style={{ color: color.acento, fontSize: 15 }}>{c.miPerfumeId ? 'Ya lo tienes' : 'Usar'}</Text>
                </Pressable>
              ))}
              <Parrafo tenue style={{ fontSize: 13 }}>
                Si no es ninguno, sigue: se creará una ficha nueva.
              </Parrafo>
            </View>
          ) : null}
        </Seccion>

        {abrirConIa ? null : seccionIa}

        {fichaCerrada ? null : (
          <>
            <Seccion titulo="Notas" detalle="Varias a la vez separadas por comas">
              {NIVELES.map(({ clave, titulo }) => (
                <EditorNotas
                  key={clave}
                  titulo={titulo}
                  notas={v.notas.map((n, i) => ({ ...n, i })).filter((n) => n.nivel === clave)}
                  pendiente={pendientes[clave]}
                  conocidas={vocabulario.notas}
                  alEscribir={(t) => setPendientes((p) => ({ ...p, [clave]: t }))}
                  alAñadir={(t) => añadirNotas(clave, t)}
                  alQuitar={(i) => cambiar({ notas: v.notas.filter((_, j) => j !== i) })}
                />
              ))}
            </Seccion>

            <Seccion titulo="Familias">
              <FilaChips>
                {familias.map((f) => (
                  <Chip
                    key={f.id}
                    titulo={f.nombre}
                    activo={v.familiaIds.includes(f.id)}
                    alPulsar={() => cambiar({ familiaIds: alternar(v.familiaIds, f.id) })}
                  />
                ))}
              </FilaChips>
            </Seccion>

          </>
        )}

        <Seccion titulo="Estaciones" detalle="Mínimo una">
          <FilaChips>
            {ESTACIONES.map((e) => (
              <Chip
                key={e}
                titulo={NOMBRE_ESTACION[e]}
                activo={v.estaciones.includes(e)}
                alPulsar={() => cambiar({ estaciones: alternar(v.estaciones, e) })}
              />
            ))}
          </FilaChips>
        </Seccion>

        <Seccion titulo="Momento" detalle="Día, noche o ambos">
          <FilaChips>
            {(['DIA', 'NOCHE'] as const).map((m) => (
              <Chip
                key={m}
                titulo={NOMBRE_MOMENTO[m]}
                activo={v.momentos.includes(m)}
                alPulsar={() => cambiar({ momentos: alternar(v.momentos, m) })}
              />
            ))}
          </FilaChips>
        </Seccion>

        <Seccion titulo="Contextos" detalle="Mínimo uno, los que quieras">
          <FilaChips>
            {contextos.map((c) => (
              <Chip
                key={c.id}
                titulo={c.nombre}
                activo={v.contextoIds.includes(c.id)}
                alPulsar={() => cambiar({ contextoIds: alternar(v.contextoIds, c.id) })}
              />
            ))}
          </FilaChips>
          <Boton
            titulo="Sugerir contextos con IA"
            variante="fantasma"
            icono={<Ionicons name="sparkles-outline" size={18} color={color.acento} />}
            alPulsar={() =>
              void compartirPrompt(
                promptSugerencia(
                  {
                    nombre: v.nombre,
                    marca: v.marca,
                    concentracion: v.concentracion || undefined,
                    anio: v.anioLanzamiento || undefined,
                    notas: notasFinales(),
                    familias: familias.filter((f) => v.familiaIds.includes(f.id)).map((f) => f.nombre),
                  },
                  contextos.map((c) => c.nombre),
                ),
              )
            }
          />
        </Seccion>

        {paraWishlist ? (
          <Seccion titulo={concentracionArriba ? 'Año' : 'Concentración y año'} detalle="Opcional">
            {concentracionArriba ? null : campoConcentracion}
            {campoAnio}
          </Seccion>
        ) : (
          <>
            <Seccion titulo="Foto">
              <Pressable
                accessibilityRole="button"
                accessibilityLabel="Cambiar la foto del frasco"
                onPress={() => {
                  haptico.toque();
                  menuFoto();
                }}
                style={({ pressed }) => [estilos.filaFoto, pressed && { opacity: 0.7 }]}
              >
                {foto ? (
                  <Image source={{ uri: foto }} style={{ width: 72, height: 96 }} contentFit="cover" />
                ) : (
                  <FotoFrasco url={verFoto} nombre={v.nombre || '?'} ancho={72} alto={96} />
                )}
                <View style={{ flex: 1, gap: 2 }}>
                  <Text style={texto.cuerpo}>{foto ? 'Foto nueva' : foto === null ? 'Sin foto propia' : 'Tu foto del frasco'}</Text>
                  <Text style={texto.tenue}>
                    {foto === undefined && !fotoActual && !fotoDeFicha
                      ? 'Hazle una foto o elige una de la galería.'
                      : 'Toca para cambiarla.'}
                  </Text>
                </View>
                <Ionicons name="camera-outline" size={22} color={color.acento} />
              </Pressable>
            </Seccion>

            <Seccion titulo="Inventario y valoración" detalle="Opcional">
              <Text style={texto.tenue}>Estado</Text>
              <Segmentado
                opciones={estadosPosibles.map((e) => ({ valor: e, titulo: TEXTO_ESTADO[e] }))}
                valor={v.estado}
                alCambiar={(estado) => cambiar({ estado })}
                etiquetaAccesible="Estado"
              />
              {fichaCerrada || concentracionArriba ? null : campoConcentracion}
              <View style={{ flexDirection: 'row', gap: espacio.m }}>
                <View style={{ flex: 1 }}>
                  <Campo
                    etiqueta="Volumen (ml)"
                    accessibilityLabel="Volumen (ml)"
                    value={v.volumenMl}
                    onChangeText={(t) => cambiar({ volumenMl: t.replace(/\D/g, '') })}
                    keyboardType="number-pad"
                    inputMode="numeric"
                  />
                </View>
                {fichaCerrada ? null : <View style={{ flex: 1 }}>{campoAnio}</View>}
              </View>
              <View style={{ flexDirection: 'row', gap: espacio.m, alignItems: 'flex-end' }}>
                <View style={{ flex: 1 }}>
                  <CampoFecha
                    etiqueta="Fecha de compra"
                    valor={v.fechaCompra || null}
                    alCambiar={(f) => cambiar({ fechaCompra: f ?? '' })}
                    maximo={hoyIso()}
                    borrable
                  />
                </View>
                <Chip titulo="Hoy" activo={v.fechaCompra === hoyIso()} alPulsar={() => cambiar({ fechaCompra: hoyIso() })} />
              </View>
              <Text style={texto.tenue}>Valoración</Text>
              <View style={{ flexDirection: 'row', gap: espacio.s }}>
                {[1, 2, 3, 4, 5].map((n) => {
                  const activo = (v.valoracion ?? 0) >= n;
                  return (
                    <Pressable
                      key={n}
                      accessibilityRole="button"
                      accessibilityLabel={`${n} de 5`}
                      accessibilityState={{ selected: v.valoracion === n }}
                      onPress={() => {
                        haptico.seleccion();
                        cambiar({ valoracion: v.valoracion === n ? null : n });
                      }}
                      style={({ pressed }) => [estilos.estrella, activo && estilos.estrellaActiva, pressed && { opacity: 0.7 }]}
                    >
                      <Ionicons name={activo ? 'star' : 'star-outline'} size={20} color={activo ? color.sobreAcento : color.textoTenue} />
                    </Pressable>
                  );
                })}
              </View>
              <Campo
                etiqueta="Notas personales"
                accessibilityLabel="Notas personales"
                value={v.notasPersonales}
                onChangeText={(notasPersonales) => cambiar({ notasPersonales })}
                multiline
                style={estilos.areaTexto}
              />
            </Seccion>
          </>
        )}

        {error ? <Aviso tipo="error">{error}</Aviso> : null}
        <View style={{ gap: espacio.s }}>
          <Boton titulo={guardando ? 'Guardando…' : textoFinal} cargando={guardando} alPulsar={() => void guardar()} />
          {faltan.length > 0 ? (
            <Parrafo tenue style={{ textAlign: 'center', fontSize: 14 }}>
              Falta marcar {faltan.join(', ')}.
            </Parrafo>
          ) : null}
        </View>
      </ScrollView>
    </View>
  );
}

/* ----------------------------------------------------------------- piezas */

function Seccion({ titulo, detalle, children }: { titulo: string; detalle?: string; children: ReactNode }) {
  return (
    <View style={{ gap: espacio.m }}>
      <View style={{ flexDirection: 'row', alignItems: 'baseline', gap: espacio.s }}>
        <Text accessibilityRole="header" style={texto.subtitulo}>
          {titulo}
        </Text>
        {detalle ? <Text style={[texto.tenue, { fontSize: 13 }]}>{detalle}</Text> : null}
      </View>
      {children}
    </View>
  );
}

/** Autocompletado sencillo: hasta seis opciones que empiezan por lo escrito. */
function Sugerencias({ texto: escrito, opciones, alElegir }: { texto: string; opciones: string[]; alElegir: (v: string) => void }) {
  const buscado = normalizar(escrito);
  const lista = useMemo(() => {
    if (buscado.length < 2) return [];
    return opciones
      .filter((o) => {
        const n = normalizar(o);
        return n !== buscado && (n.startsWith(buscado) || n.includes(` ${buscado}`));
      })
      .slice(0, 6);
  }, [buscado, opciones]);
  if (lista.length === 0) return null;
  return (
    <ScrollView horizontal showsHorizontalScrollIndicator={false} keyboardShouldPersistTaps="handled" contentContainerStyle={{ gap: espacio.s }}>
      {lista.map((o) => (
        <Pressable
          key={o}
          accessibilityRole="button"
          accessibilityLabel={`Usar ${o}`}
          hitSlop={4}
          onPress={() => {
            haptico.seleccion();
            alElegir(o);
          }}
          style={({ pressed }) => [estilos.sugerencia, pressed && { backgroundColor: color.superficieAlta }]}
        >
          <Text style={{ color: color.texto, fontSize: 15 }}>{o}</Text>
        </Pressable>
      ))}
    </ScrollView>
  );
}

function EditorNotas({
  titulo,
  notas,
  pendiente,
  conocidas,
  alEscribir,
  alAñadir,
  alQuitar,
}: {
  titulo: string;
  notas: { nombre: string; i: number }[];
  pendiente: string;
  conocidas: { id: string; nombre: string }[];
  alEscribir: (t: string) => void;
  alAñadir: (t?: string) => void;
  alQuitar: (i: number) => void;
}) {
  const nombres = useMemo(() => conocidas.map((n) => n.nombre), [conocidas]);
  const ultimo = pendiente.split(/[,;]/).pop() ?? '';
  return (
    <View style={{ gap: espacio.s }}>
      <Text style={[texto.cuerpo, { fontWeight: '600' }]}>{titulo}</Text>
      {notas.length > 0 ? (
        <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: espacio.s }}>
          {notas.map((n) => (
            <Pressable
              key={`${n.nombre}-${n.i}`}
              accessibilityRole="button"
              accessibilityLabel={`Quitar ${n.nombre}`}
              hitSlop={4}
              onPress={() => {
                haptico.seleccion();
                alQuitar(n.i);
              }}
              style={({ pressed }) => [estilos.nota, pressed && { opacity: 0.7 }]}
            >
              <Text style={{ color: color.sobreAcento, fontSize: 15 }}>{n.nombre}</Text>
              <Ionicons name="close" size={15} color={color.sobreAcento} />
            </Pressable>
          ))}
        </View>
      ) : null}
      <View style={{ flexDirection: 'row', gap: espacio.s }}>
        <TextInput
          value={pendiente}
          onChangeText={alEscribir}
          onSubmitEditing={() => alAñadir()}
          onBlur={() => alAñadir()}
          submitBehavior="submit"
          returnKeyType="done"
          autoCorrect={false}
          spellCheck={false}
          placeholder={`Añadir nota de ${titulo.toLowerCase()}…`}
          placeholderTextColor={color.textoTenue}
          selectionColor={color.acento}
          keyboardAppearance="dark"
          accessibilityLabel={`Añadir nota de ${titulo.toLowerCase()}`}
          style={estilos.campoNota}
        />
        <Pressable
          accessibilityRole="button"
          accessibilityLabel={`Añadir a ${titulo.toLowerCase()}`}
          disabled={!pendiente.trim()}
          onPress={() => alAñadir()}
          style={({ pressed }) => [estilos.botonMas, !pendiente.trim() && { opacity: 0.4 }, pressed && { opacity: 0.6 }]}
        >
          <Ionicons name="add" size={22} color={color.texto} />
        </Pressable>
      </View>
      <Sugerencias
        texto={ultimo.trim()}
        opciones={nombres}
        alElegir={(nombre) => {
          const previas = pendiente.split(/[,;]/).slice(0, -1).join(',');
          alAñadir(previas ? `${previas},${nombre}` : nombre);
        }}
      />
    </View>
  );
}

/** Lo que cuenta el agente, de donde lo saca y lo que no se ha podido usar. */
function ResumenDePrompt({
  ficha,
  familias,
  deLaApp,
}: {
  ficha: FichaDePrompt;
  familias: { id: string; slug: string; nombre: string }[];
  /** La ha buscado la app, no un agente de fuera. */
  deLaApp: boolean;
}) {
  const sinFamilia = ficha.acordes.filter((a) => familiasDeAcordes([a], familias).length === 0);
  const hosts = ficha.fuentes
    .map((u) => {
      try {
        return new URL(u).hostname.replace(/^www\./, '');
      } catch {
        return null;
      }
    })
    .filter(Boolean);
  return (
    <View style={[estilos.tarjeta, { borderColor: color.idTotal }]}>
      <Text style={[texto.cuerpo, { fontWeight: '600' }]}>
        {deLaApp ? 'Rellenado con lo encontrado en internet' : 'Rellenado con la respuesta de tu agente de IA'}
      </Text>
      <Parrafo tenue style={{ fontSize: 14 }}>Revísalo antes de guardar.</Parrafo>
      {ficha.resumen ? <Parrafo style={{ fontSize: 15 }}>{ficha.resumen}</Parrafo> : null}
      {ficha.acordes.length > 0 ? (
        <Parrafo tenue style={{ fontSize: 13 }}>
          Acordes: {ficha.acordes.join(', ')}.{sinFamilia.length > 0 ? ` Sin familia en Scentify: ${sinFamilia.join(', ')}.` : ''}
        </Parrafo>
      ) : null}
      {ficha.parecidos.length > 0 ? (
        <Parrafo tenue style={{ fontSize: 13 }}>
          Me recuerda a: {ficha.parecidos.map((p) => (p.marca ? `${p.nombre} (${p.marca})` : p.nombre)).join(', ')}
        </Parrafo>
      ) : null}
      {hosts.length > 0 ? <Parrafo tenue style={{ fontSize: 13 }}>Fuentes: {hosts.join(', ')}</Parrafo> : null}
      {ficha.descartado.length > 0 ? (
        <Parrafo tenue style={{ fontSize: 13 }}>No se ha usado: {ficha.descartado.join(', ')}.</Parrafo>
      ) : null}
    </View>
  );
}

const estilos = StyleSheet.create({
  contenido: { padding: espacio.l, gap: espacio.xxl, paddingBottom: espacio.xxl * 3 },
  tarjeta: {
    backgroundColor: color.superficie,
    borderWidth: 1,
    borderColor: color.borde,
    padding: espacio.l,
    gap: espacio.s,
  },
  areaTexto: { minHeight: 110, textAlignVertical: 'top' },
  filaCatalogo: { flexDirection: 'row', alignItems: 'center', gap: espacio.m, minHeight: TACTIL + 8, paddingVertical: espacio.xs },
  filaFoto: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.l,
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    padding: espacio.m,
  },
  sugerencia: {
    minHeight: 40,
    paddingHorizontal: espacio.m,
    justifyContent: 'center',
    borderWidth: 1,
    borderStyle: 'dashed',
    borderColor: color.bordeControl,
  },
  nota: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    minHeight: 40,
    paddingHorizontal: espacio.m,
    backgroundColor: color.acento,
  },
  campoNota: {
    flex: 1,
    minHeight: TACTIL,
    borderWidth: 1,
    borderColor: color.bordeControl,
    backgroundColor: color.superficie,
    color: color.texto,
    paddingHorizontal: espacio.l,
    fontSize: 16,
  },
  botonMas: {
    width: TACTIL,
    height: TACTIL,
    borderWidth: 1,
    borderColor: color.bordeControl,
    alignItems: 'center',
    justifyContent: 'center',
  },
  estrella: {
    flex: 1,
    minHeight: TACTIL,
    alignItems: 'center',
    justifyContent: 'center',
    borderWidth: 1,
    borderColor: color.bordeControl,
  },
  estrellaActiva: { backgroundColor: color.acento, borderColor: color.acento },
});

/** AAAA-MM-DD que existe en el calendario (sin 30 de febrero). */
function fechaExiste(fecha: string): boolean {
  const [a, m, d] = fecha.split('-').map(Number);
  const f = new Date(Date.UTC(a, m - 1, d));
  return f.getUTCFullYear() === a && f.getUTCMonth() === m - 1 && f.getUTCDate() === d;
}
