'use client';

/**
 * Seccion 4.1 — Alta y edicion en pasos, optimizada para movil.
 *
 * Un paso por pantalla, una columna, botones grandes. El paso 2 es la ficha
 * con IA: un prompt que se copia a cualquier agente de IA, cuya respuesta
 * rellena el formulario entero (ver `ficha-por-prompt.ts`). Es opcional: se
 * puede seguir a mano sin perder nada de lo escrito, porque el estado vive
 * aqui y la respuesta solo se aplica al pegarla.
 *
 * La ficha (nombre, marca, notas, familias, concentracion, anio) es comun a
 * todas las cuentas. Al escribir el nombre se busca en ese catalogo, y elegir
 * una ficha rellena todo eso de golpe: solo queda lo personal. Una ficha que
 * ya existe solo la cambia quien administra (`fichaEditable`).
 */
import { useEffect, useRef, useState } from 'react';
import { useRouter } from 'next/navigation';
import {
  accionCrearFicha,
  accionEvaluarCompra,
  accionGuardarDeseo,
  accionGuardarPerfume,
  type RespuestaEvaluacion,
  type RespuestaPerfume,
} from '@/app/acciones';
import { ResultadoEvaluacion } from '@/componentes/ResultadoEvaluacion';
import { esDecant, type Estacion, type EstadoPerfume } from '@/dominio/tipos';
import { familiasDeAcordes } from '@/dominio/familias';
import type { FichaParaAlta } from '@/servicios/consultas';
import { promptSugerencia } from '@/dominio/sugerencia-contextos';
import { VALORES_VACIOS, type Nivel, type ValoresPerfume } from '@/componentes/valores-perfume';
import { Parecidos } from '@/componentes/Parecidos';
import { AltaPorPrompt } from '@/componentes/AltaPorPrompt';
import { SelectorFoto } from '@/componentes/SelectorFoto';
import { BuscarInfoIa } from '@/componentes/ia/BuscarInfoIa';
import { FotoIa } from '@/componentes/ia/FotoIa';
import { MarcarFicha, MarcarFoto } from '@/componentes/ia/MarcasIa';
import { accionMarcarIa } from '@/app/admin/prueba-ia/acciones';
import type { OpcionesIa } from '@/servicios/ia/config';
import {
  leerRespuestaFicha,
  promptFichaManual,
  type FichaDePrompt,
} from '@/dominio/ficha-por-prompt';

const NIVELES: { clave: Nivel; titulo: string }[] = [
  { clave: 'SALIDA', titulo: 'Salida' },
  { clave: 'CORAZON', titulo: 'Corazón' },
  { clave: 'FONDO', titulo: 'Fondo' },
];

const ESTACIONES: { clave: Estacion; nombre: string }[] = [
  { clave: 'PRIMAVERA', nombre: 'Primavera' },
  { clave: 'VERANO', nombre: 'Verano' },
  { clave: 'OTONO', nombre: 'Otoño' },
  { clave: 'INVIERNO', nombre: 'Invierno' },
];

/** Primer paso que es solo mio: lo anterior viene hecho con la ficha. */
const PRIMER_PASO_PERSONAL = 4;

interface ResultadoCatalogo {
  id: string;
  nombre: string;
  marca: string;
  concentracion: string | null;
  anioLanzamiento: number | null;
  miPerfumeId: string | null;
  personas: number;
}

const PASOS = [
  'Nombre y marca',
  'Ficha con IA',
  'Notas',
  'Familias',
  'Estaciones',
  'Momento',
  'Contextos',
  'Foto e inventario',
] as const;

function alternar<T>(lista: T[], valor: T): T[] {
  return lista.includes(valor) ? lista.filter((v) => v !== valor) : [...lista, valor];
}

/**
 * Los acordes que ha dado la IA bajo las familias: cuales se han marcado y
 * cuales no tienen familia en Scentify, para que se vea por que falta algo.
 */
function Acordes({
  acordes,
  familias,
}: {
  acordes: string[];
  familias: { id: string; slug: string; nombre: string }[];
}) {
  const sinFamilia = acordes.filter((a) => familiasDeAcordes([a], familias).length === 0);
  return (
    <div className="space-y-1 text-xs text-texto-tenue">
      <p>Acordes según la IA: {acordes.join(', ')}.</p>
      <p>
        Se marcan solas las familias que coinciden.
        {sinFamilia.length > 0 ? ` Sin familia en Scentify: ${sinFamilia.join(', ')}.` : ''}
      </p>
    </div>
  );
}

export function FormularioPerfume({
  perfumeId,
  iniciales,
  contextos,
  familias,
  notasConocidas,
  fichaCatalogo,
  compartidaCon = 0,
  fichaEditable = false,
  abrirConIa = false,
  respuestaInicial,
  deseoId,
  evaluar = false,
  paraRegistrar = false,
  paraWishlist,
  fechaUso,
  recienComprado = false,
  fotoActual = null,
  hayFotoDeFicha = false,
  ia = null,
}: {
  /**
   * La IA de la propia app (foto y busqueda en internet), si quien da de alta
   * puede usarla. Sin ella, el prompt para copiar y pegar, como siempre.
   */
  ia?: OpcionesIa | null;
  /** Al editar: la foto propia ya guardada, si la hay. */
  fotoActual?: string | null;
  /** La ficha del catalogo tiene foto: es la que se ve sin una propia. */
  hayFotoDeFicha?: boolean;
  perfumeId?: string;
  /**
   * «Nueva fragancia» desde Hoy o el calendario: los mismos pasos que el
   * alta, con frasco o decant a elegir, y al guardar se va a registrar el
   * uso. Un decant se queda sin el paso de inventario: es de usar y tirar.
   */
  paraRegistrar?: boolean;
  /**
   * El perfume que se quiere en la wishlist no esta en el catalogo: los mismos
   * pasos que el alta, pero solo se crea su ficha. Al terminar (o si resulta
   * que si estaba) se vuelve a la pantalla del deseo con el elegido.
   */
  paraWishlist?: { alElegir: string };
  /** El uso es de un dia concreto del calendario, no de hoy. */
  fechaUso?: string;
  /** Al editar desde «Lo he comprado» de un decant: abre el inventario. */
  recienComprado?: boolean;
  /**
   * «¿Merece la pena?»: los mismos pasos que el alta, pero sin inventario y
   * acabando en la evaluacion en vez de guardar. No se guarda nada hasta
   * pulsar «Lo he comprado», que convierte la pantalla en el alta.
   */
  evaluar?: boolean;
  /** Alta desde «Convertir en colección»: al guardar, el deseo sale de la wishlist. */
  deseoId?: string;
  /** Al editar, «Rehacer la ficha con IA»: abre en ese paso. */
  abrirConIa?: boolean;
  /**
   * La respuesta del agente de IA compartida hacia Scentify desde su app
   * («Compartir → Scentify»): se lee al abrir y rellena el formulario.
   */
  respuestaInicial?: string;
  iniciales?: ValoresPerfume;
  /** Ficha del catalogo que ya encaja con lo que llega (p. ej. desde un deseo). Se usa directamente. */
  fichaCatalogo?: FichaParaAlta | null;
  /** Al editar: cuantas personas mas tienen este perfume y veran la ficha. */
  compartidaCon?: number;
  /** Si quien edita administra: la ficha es de todos y solo la cambia esa persona. */
  fichaEditable?: boolean;
  contextos: { id: string; nombre: string }[];
  familias: { id: string; slug: string; nombre: string }[];
  notasConocidas: string[];
}) {
  const router = useRouter();
  const [paso, setPaso] = useState(
    fichaCatalogo || (perfumeId && !fichaEditable) ? PRIMER_PASO_PERSONAL : abrirConIa ? 1 : 0,
  );
  /**
   * Con la ficha ya hecha —rellenada por la IA o elegida del catalogo— ir
   * paso a paso es pulsar «Siguiente» sobre cosas ya rellenas. La revision
   * lo pone todo en una pantalla: lo comun resumido, a la vista solo lo que
   * hay que decidir, y el inventario plegado. Los pasos siguen ahi para
   * corregir lo que haga falta.
   */
  // Al editar tambien: cambiar un contexto eran siete toques de «Siguiente».
  const [modo, setModo] = useState<'pasos' | 'revision'>(
    perfumeId ? (abrirConIa ? 'pasos' : 'revision') : fichaCatalogo ? 'revision' : 'pasos',
  );
  const [v, setV] = useState<ValoresPerfume>(() =>
    fichaCatalogo ? conFicha(iniciales ?? VALORES_VACIOS, fichaCatalogo) : (iniciales ?? VALORES_VACIOS),
  );
  const [fichaId, setFichaId] = useState<string | null>(fichaCatalogo?.id ?? null);
  /** La ficha elegida tiene foto de catalogo: es la que se vera sin una propia. */
  const [fichaConFoto, setFichaConFoto] = useState(Boolean(fichaCatalogo?.fotoEn));
  const [catalogo, setCatalogo] = useState<ResultadoCatalogo[]>([]);
  const [cargandoFicha, setCargandoFicha] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [guardando, setGuardando] = useState(false);
  /** El frasco que ya tengo de este perfume, si el servidor lo ha encontrado. */
  const [duplicadoDe, setDuplicadoDe] = useState<string | null>(null);
  /** El prompt de sugerir contextos, mientras se enseña. */
  const [prompt, setPrompt] = useState<string | null>(null);
  /** La ficha que ha devuelto el agente de IA, en un alta mediante prompt. */
  const [fichaPrompt, setFichaPrompt] = useState<FichaDePrompt | null>(null);
  /** Lo que ha hecho la IA en esta alta, para marcar si ha acertado. */
  const [fotoIa, setFotoIa] = useState<{ id: string; enCandidatos: boolean | null } | null>(
    null,
  );
  const [fichaIa, setFichaIa] = useState<string | null>(null);
  /** El perfume cuyos candidatos ya se han descartado: no se vuelven a enseñar. */
  const [descartadoIa, setDescartadoIa] = useState<string | null>(null);
  const claveIa = JSON.stringify([v.nombre, v.marca, v.concentracion]);
  /** El resultado de «¿Merece la pena?», mientras se enseña. */
  const [evaluacion, setEvaluacion] = useState<Extract<RespuestaEvaluacion, { ok: true }> | null>(
    null,
  );
  const [evaluando, setEvaluando] = useState(false);
  /** Tras evaluar, «Lo he comprado»: a partir de ahi es un alta normal. */
  const [comprado, setComprado] = useState(recienComprado);
  const [enWishlist, setEnWishlist] = useState<'no' | 'guardando' | 'si'>('no');
  /** Evaluando no hay nada que perder al salir; tras «Lo he comprado», si. */
  const soloEvaluar = evaluar && !comprado;
  /**
   * La ficha ya esta en el catalogo y no la puede cambiar: solo se enseña, y
   * se edita lo suyo. Evaluando si, porque ahi no se guarda nada.
   */
  const fichaCerrada = !fichaEditable && !soloEvaluar && Boolean(perfumeId || fichaId);
  const primerPaso = fichaCerrada ? PRIMER_PASO_PERSONAL : 0;
  const avisarAlSalir = useRef(!evaluar);
  useEffect(() => {
    avisarAlSalir.current = !soloEvaluar;
  }, [soloEvaluar]);

  const cambiar = (parcial: Partial<ValoresPerfume>) => setV((previo) => ({ ...previo, ...parcial }));
  /** Foto propia: undefined si no se ha tocado, null para quitarla. */
  const [foto, setFoto] = useState<string | null | undefined>(undefined);

  /** Lo escrito en cada campo de nota y aun no añadido. */
  const [pendientes, setPendientes] = useState<Record<Nivel, string>>({
    SALIDA: '',
    CORAZON: '',
    FONDO: '',
  });

  /** «Bergamota, Pimienta rosa, Oud» son tres notas, no una. */
  const partirNotas = (texto: string) =>
    texto
      .split(/[,;\n]/)
      .map((n) => n.trim())
      .filter(Boolean);

  function añadirNotas(nivel: Nivel) {
    const nuevas = partirNotas(pendientes[nivel]);
    setPendientes((p) => ({ ...p, [nivel]: '' }));
    if (nuevas.length === 0) return;
    setV((previo) => ({
      ...previo,
      notas: [...previo.notas, ...nuevas.map((nombre) => ({ nombre, nivel }))],
    }));
  }

  /** Las notas con lo que quede escrito sin añadir, para guardar. */
  function conNotasPendientes() {
    const extra = NIVELES.flatMap(({ clave }) =>
      partirNotas(pendientes[clave]).map((nombre) => ({ nombre, nivel: clave })),
    );
    if (extra.length === 0) return v.notas;
    const todas = [...v.notas, ...extra];
    setV((previo) => ({ ...previo, notas: todas }));
    setPendientes({ SALIDA: '', CORAZON: '', FONDO: '' });
    return todas;
  }

  /*
   * Aviso al salir con cambios sin guardar. Al editar, cerrar o recargar la
   * pestaña tiraba lo cambiado sin decir nada.
   */
  const inicial = useRef(JSON.stringify(v));
  const sinCambios = useRef(true);
  useEffect(() => {
    sinCambios.current = JSON.stringify(v) === inicial.current;
  }, [v]);
  useEffect(() => {
    const alSalir = (e: BeforeUnloadEvent) => {
      if (sinCambios.current || !avisarAlSalir.current) return;
      e.preventDefault();
    };
    window.addEventListener('beforeunload', alSalir);
    return () => window.removeEventListener('beforeunload', alSalir);
  }, []);

  /**
   * Lo compartido desde la app del agente de IA se aplica al abrir. Si no se
   * entiende, se dice y se sigue con el alta normal. El ref evita repetirlo.
   */
  const [avisoCompartido, setAvisoCompartido] = useState<string | null>(null);
  const yaAplicada = useRef(false);
  useEffect(() => {
    if (!respuestaInicial || yaAplicada.current) return;
    yaAplicada.current = true;
    const lectura = leerRespuestaFicha(respuestaInicial, familias, contextos);
    if (lectura.ok) aplicarFichaDePrompt(lectura.ficha);
    else setAvisoCompartido(`No se ha podido usar lo compartido. ${lectura.mensaje}`);
    // Solo al montar.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  /**
   * Mientras se escribe el nombre se mira si alguien lo ha dado de alta ya.
   * Tambien es el aviso de duplicado: el resultado dice si ya lo tengo.
   */
  useEffect(() => {
    if (perfumeId || fichaId || v.nombre.trim().length < 3) {
      setCatalogo([]);
      return;
    }
    const control = new AbortController();
    const espera = setTimeout(async () => {
      try {
        const r = await fetch(`/api/catalogo?q=${encodeURIComponent(v.nombre)}`, {
          signal: control.signal,
        });
        const datos = await r.json();
        setCatalogo(datos.resultados ?? []);
      } catch {
        // Sin conexion no hay catalogo, pero el alta a mano sigue.
      }
    }, 300);
    return () => {
      clearTimeout(espera);
      control.abort();
    };
  }, [v.nombre, perfumeId, fichaId]);

  /** De vuelta al deseo, con el perfume elegido y para que se querria. */
  function volverAlDeseo(id: string, contextoIds: string[]) {
    sinCambios.current = true;
    const separador = paraWishlist?.alElegir.includes('?') ? '&' : '?';
    const elegido = new URLSearchParams({ ficha: id });
    if (contextoIds.length > 0) elegido.set('contextos', contextoIds.join(','));
    router.replace(`${paraWishlist?.alElegir}${separador}${elegido}`);
  }

  async function crearFicha() {
    setGuardando(true);
    setError(null);
    const notas = conNotasPendientes();
    try {
      const respuesta = await accionCrearFicha(comoFicha(notas));
      if (respuesta.ok) volverAlDeseo(respuesta.id, v.contextoIds);
      else setError(respuesta.error);
    } catch {
      setError('No se ha podido guardar. Tus datos siguen aquí: inténtalo otra vez.');
    } finally {
      setGuardando(false);
    }
  }

  async function usarFicha(id: string) {
    if (paraWishlist) {
      volverAlDeseo(id, []);
      return;
    }
    setCargandoFicha(true);
    setError(null);
    try {
      const r = await fetch(`/api/catalogo?id=${id}`);
      const datos = await r.json();
      if (!r.ok || !datos.ficha) throw new Error();
      setV((previo) => conFicha(previo, datos.ficha));
      setFichaId(id);
      // Lo que hubiera traido la IA era de otro perfume.
      setFichaPrompt(null);
      setFichaIa(null);
      setFichaConFoto(Boolean(datos.ficha.fotoEn));
      setCatalogo([]);
      setPaso(PRIMER_PASO_PERSONAL);
      setModo('revision');
    } catch {
      setError('No se ha podido cargar la ficha. Sigue a mano o inténtalo otra vez.');
    } finally {
      setCargandoFicha(false);
    }
  }

  /**
   * Arma el prompt con lo que haya escrito hasta ahora para pegarlo en un
   * agente de IA. No llama a ninguna API: la opinion sale de la conversacion.
   */
  function prepararPrompt() {
    setPrompt(
      promptSugerencia(
        {
          nombre: v.nombre,
          marca: v.marca,
          concentracion: v.concentracion || undefined,
          anio: v.anioLanzamiento || undefined,
          notas: conNotasPendientes(),
          familias: familias.filter((f) => v.familiaIds.includes(f.id)).map((f) => f.nombre),
        },
        contextos.map((c) => c.nombre),
      ),
    );
  }

  /**
   * Alta mediante prompt: lo pegado lo ha pedido el usuario a proposito, asi
   * que sustituye lo que hubiera (salvo nombre y marca, que ya ha escrito el).
   * Acaba en la revision, donde se corrige lo que haga falta.
   */
  function aplicarFichaDePrompt(f: FichaDePrompt, llamadaId: string | null = null) {
    setFichaPrompt(f);
    setFichaIa(llamadaId);
    setPendientes({ SALIDA: '', CORAZON: '', FONDO: '' });
    setV((previo) => ({
      ...previo,
      nombre: previo.nombre.trim() || f.nombre || '',
      marca: previo.marca.trim() || f.marca || '',
      concentracion: f.concentracion ?? previo.concentracion,
      anioLanzamiento: f.anio ? String(f.anio) : previo.anioLanzamiento,
      notas: f.notas.length > 0 ? f.notas : previo.notas,
      familiaIds: f.familiaIds.length > 0 ? f.familiaIds : previo.familiaIds,
      estaciones: f.estaciones.length > 0 ? f.estaciones : previo.estaciones,
      momentos: f.momentos.length > 0 ? f.momentos : previo.momentos,
      contextoIds: f.contextoIds.length > 0 ? f.contextoIds : previo.contextoIds,
    }));
    setModo('revision');
    window.scrollTo({ top: 0 });
  }

  // Con una ficha del catalogo elegida, lo comun ya esta hecho y es de todos.
  const altaPorPrompt = () =>
    fichaId && !perfumeId ? null : (
      <AltaPorPrompt
        abiertoAlInicio
        listo={v.nombre.trim() !== '' && v.marca.trim() !== ''}
        generar={() =>
          promptFichaManual(
            { nombre: v.nombre, marca: v.marca, concentracion: v.concentracion || undefined },
            familias,
            contextos.map((c) => c.nombre),
          )
        }
        leer={(texto) => leerRespuestaFicha(texto, familias, contextos)}
        aplicar={(f) => aplicarFichaDePrompt(f)}
      />
    );

  const buscarConIa = () =>
    fichaId && !perfumeId ? null : (
      <BuscarInfoIa
        nombre={v.nombre}
        marca={v.marca}
        concentracion={v.concentracion}
        origen={fotoIa ? 'FOTO' : 'FORMULARIO'}
        sinCatalogo={Boolean(perfumeId) || descartadoIa === claveIa}
        ocupado={cargandoFicha}
        elegir={(id) => void usarFicha(id)}
        aplicar={aplicarFichaDePrompt}
        respaldo={altaPorPrompt()}
      />
    );

  /** El resumen y las fuentes van a la ficha solo si los ha buscado la app. */
  const procedencia = () =>
    fichaIa && fichaPrompt
      ? { resumen: fichaPrompt.resumen ?? undefined, fuentes: fichaPrompt.fuentes }
      : {};

  /** Lo comun del perfume, para el catalogo. */
  const comoFicha = (notas: ValoresPerfume['notas']) => ({
    nombre: v.nombre,
    marca: v.marca,
    concentracion: v.concentracion || null,
    anioLanzamiento: v.anioLanzamiento || null,
    fragranticaUrl: v.fragranticaUrl || null,
    parecidos: fichaPrompt && fichaPrompt.parecidos.length > 0 ? fichaPrompt.parecidos : undefined,
    ...procedencia(),
    notas: notas.map((n, orden) => ({ ...n, orden })),
    familiaIds: v.familiaIds,
    estaciones: v.estaciones,
    momentos: v.momentos,
  });

  async function guardar(confirmarDuplicado = false) {
    setGuardando(true);
    setError(null);
    setDuplicadoDe(null);
    // Una nota escrita sin pulsar Intro tambien cuenta.
    const notas = conNotasPendientes();
    let respuesta: RespuestaPerfume;
    try {
      respuesta = await accionGuardarPerfume(perfumeId ?? null, {
        fichaId,
        nombre: v.nombre,
        marca: v.marca,
        concentracion: v.concentracion || null,
        anioLanzamiento: v.anioLanzamiento || null,
        volumenMl: v.volumenMl || null,
        fechaCompra: v.fechaCompra || null,
        estado: v.estado,
        valoracion: v.valoracion || null,
        notasPersonales: v.notasPersonales || null,
        foto,
        fragranticaUrl: v.fragranticaUrl || null,
        // Solo si la respuesta de la IA los trae: si no, se quedan los que hubiera.
        parecidos: fichaPrompt && fichaPrompt.parecidos.length > 0 ? fichaPrompt.parecidos : undefined,
        ...procedencia(),
        notas: notas.map((n, orden) => ({ ...n, orden })),
        familiaIds: v.familiaIds,
        contextoIds: v.contextoIds,
        estaciones: v.estaciones,
        momentos: v.momentos,
        confirmarDuplicado,
        deseoId: deseoId ?? null,
      });
    } catch {
      // Sin cobertura la accion ni llega: el boton se quedaba en «Guardando…»
      // para siempre. Lo marcado sigue en pantalla para reintentar.
      setError(
        navigator.onLine
          ? 'No se ha podido guardar. Tus datos siguen aquí: inténtalo otra vez.'
          : 'Sin conexión: no se ha guardado. Tus datos siguen aquí; vuelve a pulsar cuando tengas cobertura.',
      );
      return;
    } finally {
      setGuardando(false);
    }

    if (respuesta.ok) {
      sinCambios.current = true;
      // Guardada la fragancia nueva, lo que queda es registrar el uso: a Hoy
      // (o al dia del calendario) con la ya elegida.
      if (paraRegistrar && !perfumeId) {
        const elegir = `elegir=${respuesta.id}`;
        router.push(fechaUso ? `/mas/calendario/${fechaUso}?${elegir}` : `/?${elegir}`);
        return;
      }
      // Al editar se sustituye el editor en el historial: «atrás» desde la
      // ficha volvia al formulario ya guardado.
      const destino = `/coleccion/${respuesta.id}${
        perfumeId ? '?guardado=1' : respuesta.deseoConvertido ? '?guardado=deseo' : ''
      }`;
      if (perfumeId) router.replace(destino);
      else router.push(destino);
    } else if (respuesta.duplicado) {
      setDuplicadoDe(respuesta.duplicado);
    } else setError(respuesta.error);
  }

  async function evaluarCompra() {
    setEvaluando(true);
    setError(null);
    const notas = conNotasPendientes();
    try {
      const respuesta = await accionEvaluarCompra({
        nombre: v.nombre,
        marca: v.marca,
        contextoIds: v.contextoIds,
        estaciones: v.estaciones,
        momentos: v.momentos,
        notas: notas.slice(0, 90),
        recuerdaA: fichaPrompt?.parecidos ?? [],
      });
      if (respuesta.ok) {
        setEvaluacion(respuesta);
        window.scrollTo({ top: 0 });
      } else setError(respuesta.error);
    } catch {
      setError(
        navigator.onLine
          ? 'No se ha podido valorar. Inténtalo otra vez.'
          : 'Sin conexión: no se puede valorar ahora.',
      );
    } finally {
      setEvaluando(false);
    }
  }

  /** Tras evaluar: lo he comprado. Se sigue como un alta, con lo marcado. */
  function loHeComprado() {
    setComprado(true);
    setEvaluacion(null);
    setModo('revision');
    setV((previo) => ({
      ...previo,
      estado: 'LO_TENGO',
      fechaCompra: previo.fechaCompra || new Date().toLocaleDateString('sv-SE'),
    }));
    window.scrollTo({ top: 0 });
  }

  async function guardarEnWishlist() {
    if (!evaluacion) return;
    setEnWishlist('guardando');
    setError(null);
    try {
      const respuesta = await accionGuardarDeseo(null, {
        fichaId,
        ficha: comoFicha(v.notas),
        contextoIds: v.contextoIds,
        // Lo que merece la pena entra mas arriba en la lista.
        prioridad: evaluacion.evaluacion.veredicto === 'merece' ? 'LO_QUIERO' : 'EN_EL_RADAR',
      });
      if (respuesta.ok) setEnWishlist('si');
      else {
        setEnWishlist('no');
        setError(respuesta.error ?? 'No se ha podido guardar en la wishlist.');
      }
    } catch {
      setEnWishlist('no');
      setError('No se ha podido guardar en la wishlist. Inténtalo otra vez.');
    }
  }

  /**
   * En un alta con una ficha del catalogo, lo comun es de todos: «Cambiar» el
   * nombre o la marca reescribia la ficha y renombraba el perfume de las demas
   * cuentas. Si no es este perfume, se suelta la ficha y se sigue a mano.
   */
  function noEsEste() {
    setFichaId(null);
    irAPaso(0);
  }

  /** Evaluando o con un decant para registrar, el inventario sobra: se acaba en los contextos. */
  const sinInventario =
    soloEvaluar || Boolean(paraWishlist) || (paraRegistrar && !perfumeId && esDecant(v.estado));
  const ultimoPaso = sinInventario ? PASOS.length - 2 : PASOS.length - 1;

  const puedeAvanzar = [
    v.nombre.trim() !== '' && v.marca.trim() !== '',
    true,
    true,
    true,
    v.estaciones.length > 0,
    v.momentos.length > 0,
    v.contextoIds.length > 0,
    true,
  ][paso];

  const campoConcentracion = () => (
    <div>
      <label htmlFor="concentracion">Concentración</label>
      <select
        id="concentracion"
        value={v.concentracion}
        onChange={(e) => cambiar({ concentracion: e.target.value })}
        className="mt-1"
      >
        <option value="">Sin indicar</option>
        {['EDC', 'EDT', 'EDP', 'EXTRAIT', 'PARFUM', 'ACEITE', 'OTRO'].map((c) => (
          <option key={c} value={c}>
            {c}
          </option>
        ))}
      </select>
    </div>
  );

  const campoAnio = () => (
    <div>
      <label htmlFor="anio">Año</label>
      <input
        id="anio"
        type="number"
        inputMode="numeric"
        value={v.anioLanzamiento}
        onChange={(e) => cambiar({ anioLanzamiento: e.target.value })}
        className="mt-1"
      />
    </div>
  );

  const seccionNombre = () => (
      <section className="space-y-4">
        {ia?.foto && !perfumeId ? (
          <FotoIa
            ocupado={cargandoFicha}
            alLeer={(id) => setFotoIa({ id, enCandidatos: null })}
            elegir={(id, enCandidatos) => {
              // Elegir uno ya dice si el bueno estaba entre los tres primeros.
              if (fotoIa) {
                setFotoIa({ ...fotoIa, enCandidatos });
                void accionMarcarIa({ id: fotoIa.id, enCandidatos }).catch(() => {});
              }
              void usarFicha(id);
            }}
            ninguno={(l) => {
              const leido = {
                nombre: l.nombre ?? '',
                marca: l.marca ?? '',
                concentracion: l.concentracion ?? '',
              };
              cambiar(leido);
              setDescartadoIa(JSON.stringify([leido.nombre, leido.marca, leido.concentracion]));
            }}
          />
        ) : null}
        <div>
          <label htmlFor="nombre">Nombre</label>
          <input
            id="nombre"
            value={v.nombre}
            onChange={(e) => cambiar({ nombre: e.target.value })}
            className="mt-1"
          />
        </div>
        <div>
          <label htmlFor="marca">Marca</label>
          <input
            id="marca"
            value={v.marca}
            onChange={(e) => cambiar({ marca: e.target.value })}
            list="marcas-conocidas"
            className="mt-1"
          />
        </div>
        {/* Sin paso de inventario, que es donde se dicen normalmente. */}
        {paraWishlist ? (
          <div className="grid grid-cols-2 gap-3">
            {campoConcentracion()}
            {campoAnio()}
          </div>
        ) : ia ? (
          campoConcentracion()
        ) : null}
        {ia?.ficha ? buscarConIa() : null}
        {catalogo.length > 0 ? (
          <div className="tarjeta space-y-3">
            <p className="font-medium">Ya está en Scentify</p>
            <ul className="space-y-2">
              {catalogo.map((c) => (
                <li key={c.id} className="flex items-center justify-between gap-3">
                  <span className="min-w-0">
                    <span className="block truncate">{c.nombre}</span>
                    <span className="block truncate text-sm text-texto-tenue">
                      {[c.marca, c.concentracion, c.anioLanzamiento].filter(Boolean).join(' · ')}
                    </span>
                  </span>
                  {c.miPerfumeId ? (
                    <a href={`/coleccion/${c.miPerfumeId}`} className="shrink-0 text-sm underline">
                      Ya lo tienes
                    </a>
                  ) : (
                    <button
                      type="button"
                      disabled={cargandoFicha}
                      onClick={() => usarFicha(c.id)}
                      className="boton-secundario shrink-0 px-3 text-sm"
                    >
                      Usar esta ficha
                    </button>
                  )}
                </li>
              ))}
            </ul>
            <p className="text-sm text-texto-tenue">
              Si no es ninguno, sigue: se creará una ficha nueva.
            </p>
          </div>
        ) : null}
      </section>
  );

  const seccionIa = () => ia?.ficha ? (
      <section className="space-y-4">
        <p className="text-sm text-texto-tenue">
          Opcional. La IA busca el perfume en internet y rellena la ficha. Si prefieres, sigue a
          mano con «Siguiente».
        </p>
        {buscarConIa()}
      </section>
  ) : (
      <section className="space-y-4">
        <p className="text-sm text-texto-tenue">
          Opcional. Copia el prompt en tu agente de IA (ChatGPT, Claude, Gemini…), pega aquí su
          respuesta y se rellena todo. Si prefieres, sigue a mano con «Siguiente».
        </p>
        {altaPorPrompt()}
      </section>
  );

  const seccionNotas = () => (
      <section className="space-y-5">
        {NIVELES.map(({ clave, titulo }) => (
          <div key={clave} className="space-y-2">
            <p className="font-semibold">{titulo}</p>
            <div className="flex flex-wrap gap-2">
              {v.notas
                .map((n, i) => ({ ...n, i }))
                .filter((n) => n.nivel === clave)
                .map((n) => (
                  <button
                    key={`${n.nombre}-${n.i}`}
                    type="button"
                    onClick={() => cambiar({ notas: v.notas.filter((_, i) => i !== n.i) })}
                    data-activo="true"
                    className="chip"
                  >
                    {n.nombre} <span aria-hidden="true">×</span>
                    <span className="sr-only">quitar</span>
                  </button>
                ))}
            </div>
            <div className="flex gap-2">
              <input
                type="text"
                list="notas-conocidas"
                enterKeyHint="enter"
                aria-label={`Añadir nota de ${titulo.toLowerCase()}`}
                placeholder={`Añadir nota de ${titulo.toLowerCase()}…`}
                value={pendientes[clave]}
                onChange={(e) => setPendientes((p) => ({ ...p, [clave]: e.target.value }))}
                // Al salir del campo (p. ej. al pulsar «Siguiente») lo escrito
                // se añade: antes se perdia si no se pulsaba Intro.
                onBlur={() => añadirNotas(clave)}
                onKeyDown={(e) => {
                  if (e.key !== 'Enter') return;
                  e.preventDefault();
                  añadirNotas(clave);
                }}
              />
              <button
                type="button"
                onClick={() => añadirNotas(clave)}
                disabled={!pendientes[clave].trim()}
                className="boton-secundario shrink-0 px-4"
                aria-label={`Añadir a ${titulo.toLowerCase()}`}
              >
                +
              </button>
            </div>
          </div>
        ))}
        <p className="text-xs text-texto-tenue">
          Varias a la vez separadas por comas. Las notas que no existan se crean solas.
        </p>
      </section>
  );

  const seccionFamilias = () => (
      <section className="space-y-3">
        <p className="text-sm text-texto-tenue">Familias olfativas y acordes principales.</p>
        <div className="flex flex-wrap gap-2">
          {familias.map((f) => (
            <button
              key={f.id}
              type="button"
              aria-pressed={v.familiaIds.includes(f.id)}
              onClick={() => cambiar({ familiaIds: alternar(v.familiaIds, f.id) })}
              className="chip"
            >
              {f.nombre}
            </button>
          ))}
        </div>
        {fichaPrompt && fichaPrompt.acordes.length > 0 ? (
          <Acordes acordes={fichaPrompt.acordes} familias={familias} />
        ) : null}
      </section>
  );

  const seccionEstaciones = () => (
      <section className="space-y-3">
        <p className="text-sm text-texto-tenue">Marca las estaciones. Mínimo una.</p>
        <ul className="space-y-2">
          {ESTACIONES.map(({ clave, nombre }) => (
            <li key={clave}>
              <button
                type="button"
                aria-pressed={v.estaciones.includes(clave)}
                onClick={() => cambiar({ estaciones: alternar(v.estaciones, clave) })}
                className="opcion fila-toque justify-between"
              >
                <span className="font-medium">{nombre}</span>
              </button>
            </li>
          ))}
        </ul>
      </section>
  );

  const seccionMomento = () => (
      <section className="space-y-3">
        <p className="text-sm text-texto-tenue">Día, noche o ambos. Mínimo uno.</p>
        <ul className="space-y-2">
          {(['DIA', 'NOCHE'] as const).map((m) => (
            <li key={m}>
              <button
                type="button"
                aria-pressed={v.momentos.includes(m)}
                onClick={() => cambiar({ momentos: alternar(v.momentos, m) })}
                className="opcion fila-toque justify-between"
              >
                <span className="font-medium">{m === 'DIA' ? 'Día' : 'Noche'}</span>
              </button>
            </li>
          ))}
        </ul>
      </section>
  );

  const seccionContextos = () => (
      <section className="space-y-3">
        <p className="text-sm text-texto-tenue">Mínimo uno, los que quieras.</p>
        <PromptDeContextos prompt={prompt} preparar={prepararPrompt} cerrar={() => setPrompt(null)} />
        <div className="flex flex-wrap gap-2">
          {contextos.map((c) => (
            <button
              key={c.id}
              type="button"
              aria-pressed={v.contextoIds.includes(c.id)}
              onClick={() => cambiar({ contextoIds: alternar(v.contextoIds, c.id) })}
              className="chip"
            >
              {c.nombre}
            </button>
          ))}
        </div>
      </section>
  );

  // Cada tipo tiene sus dos estados: el frasco se tiene o se tuvo; el decant
  // esta en uso o se ha acabado. Frasco o decant se elige arriba.
  const estadosPosibles = esDecant(v.estado)
    ? (['DECANT', 'DECANT_GASTADO'] as const)
    : (['LO_TENGO', 'LO_TUVE'] as const);
  const TEXTO_ESTADO: Record<EstadoPerfume, string> = {
    LO_TENGO: 'Lo tengo',
    LO_TUVE: 'Lo tuve',
    DECANT: 'En uso',
    DECANT_GASTADO: 'Se ha acabado',
  };
  /**
   * Frasco o decant: en el alta (tambien al compartir hacia Scentify), y al
   * editar, para corregir lo guardado con el tipo equivocado (un frasco que
   * era un decant, o un «Lo he comprado» pulsado por error), y en «Nueva
   * fragancia». No al evaluar.
   */
  const elegirTipo = !soloEvaluar && !paraWishlist;
  const selectorTipo = () => (
    <div role="group" aria-label="Frasco o decant" className="grid grid-cols-2 gap-2">
      {[
        { decant: false, texto: 'Frasco' },
        { decant: true, texto: 'Decant' },
      ].map(({ decant, texto }) => (
        <button
          key={texto}
          type="button"
          aria-pressed={esDecant(v.estado) === decant}
          onClick={() => {
            if (esDecant(v.estado) === decant) return;
            cambiar({ estado: decant ? 'DECANT' : 'LO_TENGO' });
            // Al pasar a decant en «Nueva fragancia» desaparece el ultimo paso
            // (inventario): si se estaba en el, se vuelve al anterior.
            if (decant && paraRegistrar && !perfumeId && paso > PASOS.length - 2) {
              setPaso(PASOS.length - 2);
            }
          }}
          className="opcion"
        >
          {texto}
        </button>
      ))}
    </div>
  );

  const seccionFoto = () => (
    <SelectorFoto
      valor={foto}
      actual={fotoActual}
      respaldo={
        hayFotoDeFicha || (fichaId && fichaConFoto)
          ? 'ficha'
          : v.fragranticaUrl
            ? 'fragrantica'
            : null
      }
      onCambio={setFoto}
    />
  );

  const seccionInventario = () => (
      <section className="space-y-4">
        {modo === 'pasos' ? seccionFoto() : null}
        <div>
          <span className="block text-sm font-medium text-texto-tenue">Estado</span>
          <div className="mt-1 grid grid-cols-2 gap-2">
            {estadosPosibles.map((e) => (
              <button
                key={e}
                type="button"
                aria-pressed={v.estado === e}
                onClick={() => cambiar({ estado: e })}
                className="opcion"
              >
                {TEXTO_ESTADO[e]}
              </button>
            ))}
          </div>
        </div>
        {fichaCerrada ? null : campoConcentracion()}
        <div className="grid grid-cols-2 gap-3">
          <div>
            <label htmlFor="volumen">Volumen (ml)</label>
            <input
              id="volumen"
              type="number"
              inputMode="numeric"
              min={1}
              value={v.volumenMl}
              onChange={(e) => cambiar({ volumenMl: e.target.value })}
              className="mt-1"
            />
          </div>
          {fichaCerrada ? null : campoAnio()}
        </div>
        <div>
          <label htmlFor="compra">Fecha de compra</label>
          <input
            id="compra"
            type="date"
            value={v.fechaCompra}
            onChange={(e) => cambiar({ fechaCompra: e.target.value })}
            className="mt-1"
          />
        </div>
        <div>
          <span className="block text-sm font-medium text-texto-tenue">Valoración</span>
          <div className="mt-1 flex gap-2">
            {[1, 2, 3, 4, 5].map((n) => (
              <button
                key={n}
                type="button"
                aria-label={`${n} de 5`}
                data-activo={Number(v.valoracion) >= n}
                onClick={() => cambiar({ valoracion: v.valoracion === String(n) ? '' : String(n) })}
                className="opcion flex-1 px-0"
              >
                {n}
              </button>
            ))}
          </div>
        </div>
        <div>
          <label htmlFor="personales">Notas personales</label>
          <textarea
            id="personales"
            rows={3}
            value={v.notasPersonales}
            onChange={(e) => cambiar({ notasPersonales: e.target.value })}
            className="mt-1"
          />
        </div>
      </section>
  );

  /** Lo que la revision necesita antes de dejar guardar. */
  const faltan = [
    v.nombre.trim() === '' || v.marca.trim() === '' ? 'nombre y marca' : null,
    v.estaciones.length === 0 ? 'una estación' : null,
    v.momentos.length === 0 ? 'un momento' : null,
    v.contextoIds.length === 0 ? 'un contexto' : null,
  ].filter((f): f is string => f !== null);

  const puedeRevisar =
    Boolean(perfumeId) || Boolean(fichaId) || Boolean(fichaPrompt);

  /** Salta a un paso para corregirlo; desde alli se vuelve a la revision. */
  const irAPaso = (n: number) => {
    setPaso(n);
    setModo('pasos');
  };

  const revision = () => {
    const notasDe = (nivel: Nivel) =>
      v.notas.filter((n) => n.nivel === nivel).map((n) => n.nombre);
    const familiasElegidas = familias.filter((f) => v.familiaIds.includes(f.id)).map((f) => f.nombre);
    const yaLoTengo = !perfumeId ? catalogo.find((c) => c.miPerfumeId) : undefined;
    return (
      <div className="space-y-6">
        {yaLoTengo?.miPerfumeId ? (
          <div className="aviso-atencion space-y-2">
            <p>
              Ya tienes {yaLoTengo.nombre} ({[yaLoTengo.marca, yaLoTengo.concentracion].filter(Boolean).join(' · ')}).
            </p>
            <a href={`/coleccion/${yaLoTengo.miPerfumeId}`} className="underline">
              Ver el tuyo
            </a>
          </div>
        ) : null}
        <section className="tarjeta space-y-3">
          <div className="flex items-start justify-between gap-3">
            <div className="min-w-0">
              <p className="font-display text-xl">{v.nombre || 'Sin nombre'}</p>
              <p className="text-sm text-texto-tenue">
                {[v.marca, v.concentracion, v.anioLanzamiento].filter(Boolean).join(' · ') || 'Sin marca'}
              </p>
            </div>
            {fichaCerrada && perfumeId ? null : fichaId && !perfumeId ? (
              <button type="button" onClick={noEsEste} className="shrink-0 text-sm underline">
                No es este
              </button>
            ) : (
              <button type="button" onClick={() => irAPaso(0)} className="shrink-0 text-sm underline">
                Cambiar
              </button>
            )}
          </div>
          <div className="flex items-start justify-between gap-3 text-sm">
            <div className="min-w-0 space-y-1">
              {NIVELES.map(({ clave, titulo }) => (
                <p key={clave}>
                  <span className="text-texto-tenue">{titulo}: </span>
                  {notasDe(clave).join(', ') || '—'}
                </p>
              ))}
            </div>
            {fichaCerrada ? null : (
              <button type="button" onClick={() => irAPaso(2)} className="shrink-0 underline">
                Editar
              </button>
            )}
          </div>
          <div className="flex items-start justify-between gap-3 text-sm">
            <p className="min-w-0">
              <span className="text-texto-tenue">Familias: </span>
              {familiasElegidas.join(', ') || '—'}
            </p>
            {fichaCerrada ? null : (
              <button type="button" onClick={() => irAPaso(3)} className="shrink-0 underline">
                Editar
              </button>
            )}
          </div>
          {fichaPrompt ? (
            <ResumenDePrompt
              ficha={fichaPrompt}
              deLaApp={fichaIa !== null}
              escrito={v}
              usarNombre={(nombre, marca) => cambiar({ nombre, marca })}
            />
          ) : null}
          {/* Lo que propone la IA: se guarda en la ficha al terminar. */}
          {fichaPrompt && fichaPrompt.parecidos.length > 0 ? (
            <div className="space-y-1 text-sm">
              <p className="text-texto-tenue">Me recuerda a:</p>
              <Parecidos perfumes={fichaPrompt.parecidos} />
            </div>
          ) : null}
          {fichaCerrada && perfumeId ? (
            <p className="text-xs text-texto-tenue">
              La ficha es común a todos y la revisa quien administra Scentify.
            </p>
          ) : null}
          {perfumeId && !fichaCerrada ? (
            <button type="button" onClick={() => irAPaso(1)} className="text-sm underline">
              Rehacer la ficha con IA
            </button>
          ) : null}
        </section>

        <div className="space-y-2">
          <h2 className="subtitulo">Estaciones</h2>
          {seccionEstaciones()}
        </div>
        <div className="space-y-2">
          <h2 className="subtitulo">Momento</h2>
          {seccionMomento()}
        </div>
        <div className="space-y-2">
          <h2 className="subtitulo">Contextos</h2>
          {seccionContextos()}
        </div>
        {sinInventario ? null : <div className="tarjeta">{seccionFoto()}</div>}
        {sinInventario ? null : (
          // Recien comprado, abierto: es lo unico que falta por decir.
          <details className="tarjeta" open={comprado}>
            <summary className="cursor-pointer font-medium">
              Inventario y valoración <span className="text-texto-tenue">(opcional)</span>
            </summary>
            <div className="pt-4">{seccionInventario()}</div>
          </details>
        )}
      </div>
    );
  };

  if (evaluacion) {
    return (
      <ResultadoEvaluacion evaluacion={evaluacion.evaluacion} nombres={evaluacion.nombres}>
        <div className="space-y-2">
          {error ? (
            <p className="aviso-error" role="alert">
              {error}
            </p>
          ) : null}
          <button type="button" onClick={loHeComprado} className="boton-primario w-full">
            Lo he comprado
          </button>
          {deseoId ? null : enWishlist === 'si' ? (
            <p className="aviso-hecho">
              Guardado en la{' '}
              <a href="/mas/wishlist" className="underline">
                wishlist
              </a>
              .
            </p>
          ) : (
            <button
              type="button"
              disabled={enWishlist === 'guardando'}
              onClick={() => void guardarEnWishlist()}
              className="boton-secundario w-full"
            >
              {enWishlist === 'guardando' ? 'Guardando…' : 'Guardar en la wishlist'}
            </button>
          )}
          <button
            type="button"
            onClick={() => setEvaluacion(null)}
            className="w-full text-center text-sm underline"
          >
            Cambiar lo marcado
          </button>
        </div>
      </ResultadoEvaluacion>
    );
  }

  /** Lo que hace el boton final: valorar o guardar. */
  const textoFinal = soloEvaluar
    ? evaluando
      ? 'Valorando…'
      : '¿Merece la pena?'
    : guardando
      ? 'Guardando…'
      : paraWishlist
        ? 'Guardar y seguir con el deseo'
      : perfumeId
        ? 'Guardar cambios'
        : paraRegistrar
          ? 'Guardar y registrar el uso'
          : esDecant(v.estado)
            ? 'Añadir a mis decants'
            : 'Añadir a la colección';
  const accionFinal = () =>
    void (soloEvaluar ? evaluarCompra() : paraWishlist ? crearFicha() : guardar());
  const ocupado = soloEvaluar ? evaluando : guardando;

  return (
    <div className="space-y-5">
      {avisoCompartido ? (
        <p className="aviso-atencion" role="alert">
          {avisoCompartido}
        </p>
      ) : null}
      {comprado ? (
        <p className="aviso-hecho">
          Enhorabuena. Revisa lo marcado, añade el volumen o la valoración si quieres, y guárdalo.
        </p>
      ) : null}
      {elegirTipo ? selectorTipo() : null}
      {modo === 'pasos' ? (
        <div className="space-y-2">
          <p className="text-sm text-texto-tenue">
            Paso {paso + 1} de {ultimoPaso + 1} · {PASOS[paso]}
          </p>
          <div className="h-1.5 overflow-hidden bg-borde">
            <div
              className="h-full bg-acento transition-all"
              style={{ width: `${((paso + 1) / (ultimoPaso + 1)) * 100}%` }}
            />
          </div>
        </div>
      ) : null}

      {perfumeId && fichaEditable && compartidaCon > 0 ? (
        <p className="aviso-atencion">
          {compartidaCon === 1 ? 'Otra persona tiene' : `Otras ${compartidaCon} personas tienen`} este
          perfume. Lo que cambies en nombre, marca, notas, familias, concentración o año lo verán
          también; tus estaciones, momentos, contextos e inventario son solo tuyos.
        </p>
      ) : null}

      {!perfumeId && fichaId ? (
        <div className="aviso-hecho flex items-start justify-between gap-3">
          <p>
            Usando la ficha de Scentify de <strong className="text-texto">{v.nombre}</strong>. Solo
            te queda lo tuyo: estaciones, momentos, contextos e inventario.
          </p>
          <button
            type="button"
            onClick={() => setFichaId(null)}
            className="shrink-0 text-sm underline"
          >
            Quitar
          </button>
        </div>
      ) : null}

      {modo === 'pasos' && paso === 0 ? seccionNombre() : null}

      {modo === 'pasos' && paso === 1 ? seccionIa() : null}

      {modo === 'pasos' && paso === 2 ? seccionNotas() : null}

      {modo === 'pasos' && paso === 3 ? seccionFamilias() : null}

      {modo === 'pasos' && paso === 4 ? seccionEstaciones() : null}

      {modo === 'pasos' && paso === 5 ? seccionMomento() : null}

      {modo === 'pasos' && paso === 6 ? seccionContextos() : null}

      {modo === 'pasos' && paso === 7 ? seccionInventario() : null}

      {modo === 'revision' ? revision() : null}

      {fotoIa || fichaIa ? (
        <details className="tarjeta" open={modo === 'revision'}>
          <summary className="cursor-pointer font-medium">Prueba de IA: ¿ha acertado?</summary>
          <div className="space-y-4 pt-3">
            {fotoIa ? (
              <MarcarFoto
                key={`${fotoIa.id}${fotoIa.enCandidatos}`}
                id={fotoIa.id}
                iniciales={{ enCandidatos: fotoIa.enCandidatos }}
              />
            ) : null}
            {fichaIa ? <MarcarFicha key={fichaIa} id={fichaIa} /> : null}
          </div>
        </details>
      ) : null}

      {error ? (
        <p className="aviso-error" role="alert">
          {error}
        </p>
      ) : null}

      {duplicadoDe ? (
        <div className="aviso-atencion space-y-2" role="alert">
          <p>Ya tienes este perfume en tu colección.</p>
          <div className="flex flex-wrap gap-2">
            <a href={`/coleccion/${duplicadoDe}`} className="boton-secundario px-4 text-sm">
              Ver el que tengo
            </a>
            <button
              type="button"
              disabled={guardando}
              onClick={() => void guardar(true)}
              className="boton-fantasma px-3 text-sm"
            >
              Es otro frasco, añadirlo
            </button>
          </div>
        </div>
      ) : null}

      {modo === 'revision' ? (
        <div className="space-y-2">
          <button
            type="button"
            disabled={ocupado || faltan.length > 0}
            onClick={accionFinal}
            className="boton-primario w-full"
          >
            {textoFinal}
          </button>
          {faltan.length > 0 ? (
            <p className="text-center text-sm text-texto-tenue">Falta marcar {faltan.join(', ')}.</p>
          ) : null}
        </div>
      ) : null}

      {modo === 'pasos' && puedeRevisar ? (
        <button
          type="button"
          onClick={() => setModo('revision')}
          className="w-full text-center text-sm underline"
        >
          Revisar todo en una pantalla
        </button>
      ) : null}

      <div className={modo === 'pasos' ? 'flex gap-2' : 'hidden'}>
        {paso > primerPaso ? (
          <button type="button" onClick={() => setPaso(paso - 1)} className="boton-secundario flex-1">
            Atrás
          </button>
        ) : null}
        {paso < ultimoPaso ? (
          <button
            type="button"
            disabled={!puedeAvanzar}
            onClick={() => setPaso(paso + 1)}
            className="boton-primario flex-1"
          >
            Siguiente
          </button>
        ) : (
          <button
            type="button"
            disabled={ocupado || (sinInventario && !puedeAvanzar)}
            onClick={accionFinal}
            className="boton-primario flex-1"
          >
            {textoFinal}
          </button>
        )}
      </div>

      <datalist id="notas-conocidas">
        {notasConocidas.map((n) => (
          <option key={n} value={n} />
        ))}
      </datalist>
    </div>
  );
}

/**
 * Vuelca una ficha del catalogo en el formulario. Lo de la ficha se sustituye
 * entero; de las estaciones y los momentos, que son personales, solo se
 * proponen los de quien la dio de alta si todavia no hay nada marcado.
 */
function conFicha(previo: ValoresPerfume, ficha: FichaParaAlta): ValoresPerfume {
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

/**
 * «Sugerir contextos con IA»: en vez de llamar a la API, enseña un prompt con
 * todo lo necesario para pegarlo en una conversacion de un agente de IA.
 */
function PromptDeContextos({
  prompt,
  preparar,
  cerrar,
}: {
  prompt: string | null;
  preparar: () => void;
  cerrar: () => void;
}) {
  const [copiado, setCopiado] = useState<'no' | 'si' | 'error'>('no');
  if (!prompt) {
    return (
      <button
        type="button"
        onClick={() => {
          setCopiado('no');
          preparar();
        }}
        className="boton-secundario w-full text-sm"
      >
        Sugerir contextos con IA
      </button>
    );
  }
  async function copiar() {
    try {
      await navigator.clipboard.writeText(prompt ?? '');
      setCopiado('si');
    } catch {
      setCopiado('error');
    }
  }
  return (
    <div className="tarjeta space-y-3 text-sm">
      <p>
        Copia este texto y pégalo en una conversación nueva de tu agente de IA. Te dirá qué
        contextos encajan y por qué; luego márcalos aquí abajo.
      </p>
      <textarea
        readOnly
        rows={8}
        value={prompt}
        onFocus={(e) => e.currentTarget.select()}
        aria-label="Prompt para el agente de IA"
        className="font-mono text-xs"
      />
      <div className="grid grid-cols-2 gap-2">
        <button type="button" onClick={copiar} className="boton-primario text-sm">
          {copiado === 'si' ? 'Copiado' : 'Copiar'}
        </button>
        <button type="button" onClick={cerrar} className="boton-secundario text-sm">
          Cerrar
        </button>
      </div>
      {copiado === 'error' ? (
        <p className="aviso-atencion">No se ha podido copiar: selecciona el texto y cópialo a mano.</p>
      ) : null}
      <p className="text-xs text-texto-tenue">
        Si cambias las notas o las familias, ciérralo y vuelve a pulsar para regenerarlo.
      </p>
    </div>
  );
}

/**
 * En la revision de un alta mediante prompt: lo que cuenta el agente, de
 * donde lo ha sacado y lo que no se ha podido usar, para revisarlo con ojo.
 */
function ResumenDePrompt({
  ficha,
  deLaApp,
  escrito,
  usarNombre,
}: {
  ficha: FichaDePrompt;
  /** La ha buscado la propia app, no un agente al que se le pego el prompt. */
  deLaApp: boolean;
  escrito: { nombre: string; marca: string };
  usarNombre: (nombre: string, marca: string) => void;
}) {
  const { nombre, marca } = ficha;
  // Lo escrito manda, pero con otra grafia saldria una ficha repetida.
  const otroNombre =
    deLaApp &&
    nombre &&
    marca &&
    (nombre !== escrito.nombre.trim() || marca !== escrito.marca.trim());
  return (
    <div className="space-y-1 border-t border-borde pt-3 text-xs text-texto-tenue">
      <p>
        {deLaApp ? 'Buscado en internet con IA' : 'Rellenado con la respuesta de tu agente de IA'}:
        revísalo antes de guardar.
      </p>
      {otroNombre ? (
        <p className="text-sm text-texto">
          Según lo encontrado es «{nombre}» de {marca}.{' '}
          <button type="button" onClick={() => usarNombre(nombre, marca)} className="underline">
            Usar ese nombre
          </button>
        </p>
      ) : null}
      {deLaApp && ficha.fuentes.length === 0 ? (
        <p className="aviso-atencion">No ha citado ninguna página de la búsqueda: revísalo bien.</p>
      ) : null}
      {ficha.resumen ? <p className="text-texto">{ficha.resumen}</p> : null}
      {ficha.fuentes.length > 0 ? (
        <p>
          Fuentes:{' '}
          {ficha.fuentes.map((url, i) => (
            <span key={url}>
              {i > 0 ? ', ' : ''}
              <a href={url} target="_blank" rel="noopener noreferrer" className="underline">
                {new URL(url).hostname.replace(/^www\./, '')}
              </a>
            </span>
          ))}
        </p>
      ) : null}
      {ficha.descartado.length > 0 ? (
        <p>No se ha usado: {ficha.descartado.join(', ')}.</p>
      ) : null}
    </div>
  );
}
