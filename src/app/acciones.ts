'use server';

/**
 * Acciones de servidor. Todo lo que muta pasa por aqui, siempre con el usuario
 * de la sesion resuelto en el servidor: el cliente nunca manda un `user_id`.
 */
import { revalidatePath } from 'next/cache';
import { headers } from 'next/headers';
import { redirect } from 'next/navigation';
import { z } from 'zod';
import { destinoSeguro, esUuid } from '@/dominio/navegacion';
import { redondearCoordenada } from '@/dominio/ubicacion';
import {
  DURACIONES,
  ESTACIONES,
  esquemaDeseo,
  esquemaFichaNueva,
  esquemaEvaluacion,
  esquemaPerfume,
  esquemaPropuesta,
  esquemaRecuperar,
  esquemaRegistro,
  esquemaRestablecer,
  esquemaUso,
  esquemaValoracionRapida,
  MENSAJE_RECUPERAR,
  MENSAJES_REGISTRO,
  mensajeEsperaRecuperar,
} from '@/dominio/esquemas';
import type { EstadoPerfume } from '@/dominio/tipos';
import {
  esquemaConsultaLote,
  guardarLote,
  loQueYaTengo,
  type ResultadoDelLote,
} from '@/servicios/lote';
import {
  cerrarSesion,
  destinoTrasEntrar,
  exigirUsuario,
  iniciarSesion,
  marcarTutorialVisto,
  registrarUsuario,
} from '@/servicios/auth';
import { borrarCuenta } from '@/servicios/cuenta';
import { ipDe, MENSAJE_ESPERA } from '@/servicios/intentos';
import { pedirRestablecimiento, restablecerClave } from '@/servicios/recuperar-clave';
import {
  actualizarPerfume,
  archivarPerfume,
  cambiarEstado,
  crearPerfume,
  ErrorDuplicado,
  ErrorValidacion,
  marcarDecantGastado,
  type DatosPerfume,
} from '@/servicios/perfumes';
import {
  crearDeseo,
  actualizarDeseo,
  borrarDeseo,
  crearFichaDeCatalogo,
  ErrorDeseoRepetido,
  ErrorFichaDesconocida,
  loQueSeDiceDelDeseo,
  marcarConvertido,
} from '@/servicios/wishlist';
import { miFrascoDeFicha } from '@/servicios/consultas';
import { valorarFicha } from '@/servicios/valorar-ficha';
import type { EvaluacionCompra } from '@/dominio/evaluacion-compra';
import { evaluarCompraDe } from '@/servicios/pantalla-evaluar';
import { leerRecordatorio } from '@/servicios/recordatorio';
import { cerrarTodasLasSesiones } from '@/servicios/tokens';
import { guardarAjuste, guardarContextos } from '@/servicios/ajustes';
import { leerAjusteContexto, type AjusteContexto } from '@/dominio/contextos';
import { ajustarMarca, rechazarPropuesta } from '@/servicios/recategorizacion';
import { HORA_MAXIMA_RECORDATORIO } from '@/servicios/recordatorio';
import { zonaDelUsuario } from '@/servicios/zona';
import { buscarLugares } from '@/servicios/clima';
import {
  borrarUso,
  completarUso,
  descartarRecomendacion,
  reemplazarUso,
  desplazarDias,
  hoyIso,
  previsualizarIdoneidad,
  registrarUso,
  type DatosUso,
} from '@/servicios/usos';



/** Convierte un FormData en objeto, tratando los vacios como ausentes. */
function desdeFormulario(datos: FormData): Record<string, unknown> {
  const objeto: Record<string, unknown> = {};
  for (const [clave, valor] of datos.entries()) {
    if (typeof valor !== 'string' || valor === '') continue;
    objeto[clave] = valor;
  }
  const estaciones = datos.getAll('estacionesForzadas').filter((v) => typeof v === 'string');
  if (estaciones.length > 0) objeto.estacionesForzadas = estaciones;
  return objeto;
}

/* ------------------------------------------------------------------ sesion */

async function ipDeLaPeticion(): Promise<string | null> {
  const cabeceras = await headers();
  return ipDe((n) => cabeceras.get(n));
}

export async function accionIniciarSesion(_previo: string | null, datos: FormData) {
  const email = String(datos.get('email') ?? '');
  const clave = String(datos.get('password') ?? '');
  const resultado = await iniciarSesion(email, clave, await ipDeLaPeticion());
  if (!resultado.ok) return resultado.esperar ? MENSAJE_ESPERA : 'Correo o contraseña incorrectos.';
  redirect(await destinoTrasEntrar(resultado.userId, datos.get('siguiente')));
}

/**
 * Devuelve el correo junto al error porque React vacia el formulario al
 * terminar la accion, y reescribirlo en el movil por una errata en la
 * contrasenia es justo lo que hace abandonar. Ella no vuelve al navegador.
 */
export type EstadoRegistro = { error: string; email: string };

export async function accionRegistrarse(
  _previo: EstadoRegistro | null,
  datos: FormData,
): Promise<EstadoRegistro> {
  const entrada = {
    email: String(datos.get('email') ?? ''),
    password: String(datos.get('password') ?? ''),
  };
  const conError = (error: string) => ({ error, email: entrada.email });

  const analisis = esquemaRegistro.safeParse(entrada);
  if (!analisis.success) return conError(analisis.error.issues[0]?.message ?? 'Datos no válidos.');

  const { email, password } = analisis.data;
  const resultado = await registrarUsuario(email, password, { ip: await ipDeLaPeticion() });
  if (!resultado.ok) return conError(MENSAJES_REGISTRO[resultado.motivo]);
  redirect(await destinoTrasEntrar(resultado.userId, datos.get('siguiente')));
}

/** Termina o salta el tutorial y sigue a donde se iba (o a donde se pida). */
export async function accionTutorialVisto(datos: FormData): Promise<void> {
  await marcarTutorialVisto(await exigirUsuario());
  redirect(destinoSeguro(datos.get('siguiente')));
}

/**
 * «He olvidado la contraseña». Con el correo bien escrito, el mismo mensaje
 * haya o no cuenta; el correo vuelve para no tener que reescribirlo si hay
 * que esperar.
 */
export type EstadoRecuperar = { enviado: true; mensaje: string } | { enviado: false; error: string; email: string };

export async function accionPedirRestablecimiento(
  _previo: EstadoRecuperar | null,
  datos: FormData,
): Promise<EstadoRecuperar> {
  const email = String(datos.get('email') ?? '');
  const analisis = esquemaRecuperar.safeParse({ email });
  if (!analisis.success) {
    return { enviado: false, error: analisis.error.issues[0]?.message ?? 'Datos no válidos.', email };
  }
  const cabeceras = await headers();
  // Solo cuenta fuera de produccion (alli manda SCENTIFY_URL), y aun asi
  // `baseDeEnlaces` se queda solo con el origen: ver por que alli.
  const proto = cabeceras.get('x-forwarded-proto') === 'http' ? 'http' : 'https';
  const origen = cabeceras.get('origin') ?? `${proto}://${cabeceras.get('host') ?? 'localhost'}`;
  const resultado = await pedirRestablecimiento(analisis.data.email, ipDe((n) => cabeceras.get(n)), origen);
  if (!resultado.ok) return { enviado: false, error: mensajeEsperaRecuperar(resultado.esperar), email };
  return { enviado: true, mensaje: MENSAJE_RECUPERAR };
}

/** Cambia la contraseña con el token del enlace y manda a entrar con ella. */
export async function accionRestablecerClave(_previo: string | null, datos: FormData): Promise<string> {
  const password = String(datos.get('password') ?? '');
  if (password !== String(datos.get('repetida') ?? '')) return 'Las dos contraseñas no coinciden.';
  const analisis = esquemaRestablecer.safeParse({ token: String(datos.get('token') ?? ''), password });
  if (!analisis.success) return analisis.error.issues[0]?.message ?? 'Datos no válidos.';
  const resultado = await restablecerClave(
    analisis.data.token,
    analisis.data.password,
    await ipDeLaPeticion(),
  );
  if (!resultado.ok) return resultado.mensaje;
  // La cookie de este navegador, si la habia, ya no vale: que no se quede.
  await cerrarSesion();
  redirect('/login?restablecida=1');
}

export async function accionCerrarSesion() {
  await cerrarSesion();
  redirect('/login');
}

/** En todos los navegadores y en la app, como el mismo boton de la app. */
export async function accionCerrarTodasLasSesiones() {
  await cerrarTodasLasSesiones(await exigirUsuario());
  await cerrarSesion();
  redirect('/login');
}

/**
 * Borra la cuenta entera tras pedir la contraseña (o el correo, si solo entra
 * con Google) y que se marque «entiendo
 * que no se puede deshacer». Sale con la sesion cerrada a /login, que
 * confirma que esta hecho.
 */
export async function accionBorrarCuenta(_previo: string | null, datos: FormData) {
  const userId = await exigirUsuario();
  if (datos.get('confirmo') !== 'si') return 'Marca la casilla para confirmar.';
  const confirmacion = String(datos.get('confirmacion') ?? '');
  if (!confirmacion) return 'Rellena el campo para confirmar.';
  const borrado = await borrarCuenta(userId, confirmacion);
  if (borrado.resultado === 'esperar') return MENSAJE_ESPERA;
  if (borrado.resultado === 'contrasena-incorrecta') {
    return datos.get('con') === 'correo' ? 'Ese no es el correo de tu cuenta.' : 'La contraseña no es correcta.';
  }
  await cerrarSesion();
  // A /login y no a /borrar-cuenta: en /login el sincronizador offline olvida
  // la cache y la cola de este navegador, que eran de la cuenta borrada.
  redirect('/login?borrada=1');
}

/* -------------------------------------------------------------------- usos */

export async function accionRegistrarUso(_previo: unknown, datos: FormData) {
  const userId = await exigirUsuario();
  const analisis = esquemaUso.safeParse(desdeFormulario(datos));
  if (!analisis.success) {
    return { ok: false as const, error: 'Faltan datos del registro.' };
  }

  let resultado;
  try {
    resultado = await registrarUso(userId, analisis.data as DatosUso);
  } catch (error) {
    if (error instanceof ErrorValidacion) return { ok: false as const, error: error.message };
    throw error;
  }
  revalidatePath('/');
  revalidatePath('/coleccion');
  revalidatePath('/estadisticas');

  return {
    ok: true as const,
    id: resultado.id,
    yaExistia: resultado.yaExistia,
    idoneidad: resultado.idoneidad,
    estacion: resultado.estacion,
  };
}

export async function accionCompletarUso(datos: FormData) {
  const userId = await exigirUsuario();
  const usoId = String(datos.get('usoId') ?? '');
  const esquema = z.object({
    sprays: z.coerce.number().int().min(0).max(100).nullable(),
    duracionPercibida: z.enum(DURACIONES).nullable(),
    valoracionDia: z.coerce.number().int().min(1).max(5).nullable(),
    comentario: z.string().max(2000).nullable(),
  });
  // Aqui un campo vacio no es «no lo toques», es «ya no lo se»: el formulario
  // manda siempre los cuatro, y dejar uno en blanco lo vuelve a dejar en «—».
  // `desdeFormulario` descartaba los vacios, y con todo en blanco salia un
  // UPDATE sin columnas que Drizzle rechaza.
  const leer = (clave: string) => {
    const valor = datos.get(clave);
    return typeof valor === 'string' && valor.trim() !== '' ? valor.trim() : null;
  };
  const analisis = esquema.safeParse({
    sprays: leer('sprays'),
    duracionPercibida: leer('duracionPercibida'),
    valoracionDia: leer('valoracionDia'),
    comentario: leer('comentario'),
  });
  if (!usoId) return { ok: false as const, error: 'Falta el registro.' };
  if (!analisis.success) {
    return { ok: false as const, error: 'Revisa los datos: los sprays van de 0 a 100.' };
  }

  await completarUso(userId, usoId, analisis.data);
  revalidarUsos();
  return { ok: true as const };
}

export async function accionBorrarUso(datos: FormData) {
  const userId = await exigirUsuario();
  const usoId = String(datos.get('usoId') ?? '');
  if (usoId) await borrarUso(userId, usoId);
  revalidarUsos();
}

/** Todo lo que enseña usos: Hoy, la ficha, el calendario y las estadisticas. */
function revalidarUsos() {
  revalidatePath('/');
  revalidatePath('/coleccion', 'layout');
  revalidatePath('/mas/calendario', 'layout');
  revalidatePath('/estadisticas');
}

/**
 * «Ajustar» tras un registro de un toque: el viejo solo se borra al guardar
 * el nuevo, y los dos cambios van juntos. Salir del formulario sin guardar
 * deja el registro de antes como estaba.
 */
export async function accionReemplazarUso(
  viejoId: string,
  entrada: unknown,
): Promise<{ ok: true; id: string } | { ok: false; error: string }> {
  const userId = await exigirUsuario();
  const analisis = esquemaUso.safeParse(entrada);
  if (!esUuid(viejoId) || !analisis.success) {
    return { ok: false, error: 'Faltan datos del registro.' };
  }
  try {
    const resultado = await reemplazarUso(userId, viejoId, analisis.data as DatosUso);
    revalidarUsos();
    return { ok: true, id: resultado.id };
  } catch (error) {
    if (error instanceof ErrorValidacion) return { ok: false, error: error.message };
    throw error;
  }
}


/**
 * Cierre del dia de un toque: guarda solo el campo que se ha tocado, sin
 * boton Guardar. Null lo quita (volver a tocar la misma estrella).
 */
export async function accionValorarUso(
  usoId: string,
  campos: unknown,
): Promise<{ ok: boolean }> {
  const userId = await exigirUsuario();
  const analisis = esquemaValoracionRapida.safeParse(campos);
  if (!esUuid(usoId) || !analisis.success) return { ok: false };
  await completarUso(userId, usoId, analisis.data);
  revalidarUsos();
  return { ok: true };
}

export async function accionDescartarRecomendacion(datos: FormData) {
  const userId = await exigirUsuario();
  const perfumeId = String(datos.get('perfumeId') ?? '');
  // Solo hoy o mañana: es lo unico que la pantalla deja pedir.
  const hoy = hoyIso(await zonaDelUsuario());
  const fecha = datos.get('fecha') === desplazarDias(hoy, 1) ? desplazarDias(hoy, 1) : hoy;
  const momento = datos.get('momento');
  const contextoId = String(datos.get('contextoId') ?? '');
  if (perfumeId) {
    await descartarRecomendacion(userId, perfumeId, fecha, {
      contextoId: esUuid(contextoId) ? contextoId : null,
      momento: momento === 'DIA' || momento === 'NOCHE' ? momento : null,
    });
  }
  revalidatePath('/recomendacion');
  revalidatePath('/');
}

/** Vista previa de idoneidad mientras se rellena el formulario. */
export async function accionPrevisualizar(datos: {
  perfumeId: string;
  fecha: string;
  momento: 'DIA' | 'NOCHE';
  contextoId: string;
  estacionesForzadas?: (typeof ESTACIONES)[number][];
}) {
  const userId = await exigirUsuario();
  return previsualizarIdoneidad(userId, datos);
}

/* ----------------------------------------------------------------- ajustes */

export async function accionGuardarConfiguracion(datos: FormData) {
  const userId = await exigirUsuario();

  const ubicacion = z
    .object({
      lat: z.coerce.number().min(-90).max(90),
      lon: z.coerce.number().min(-180).max(180),
      etiqueta: z.string().min(1).max(120),
    })
    .safeParse({
      lat: datos.get('lat'),
      lon: datos.get('lon'),
      etiqueta: datos.get('etiqueta'),
    });
  if (datos.get('modoUbicacion') === 'auto') {
    await guardarAjuste(userId, 'ubicacion', { modo: 'auto' });
  } else if (ubicacion.success) {
    await guardarAjuste(userId, 'ubicacion', {
      modo: 'fija',
      ...ubicacion.data,
      lat: redondearCoordenada(ubicacion.data.lat),
      lon: redondearCoordenada(ubicacion.data.lon),
    });
  }

  revalidatePath('/');
  revalidatePath('/mas', 'layout');
  revalidatePath('/recomendacion');
  redirect('/mas/ubicacion?guardado=1');
}

/**
 * Contextos: si son atemporales, en que momentos existen y cuanto se usan. Va
 * en un formulario aparte del de la ubicacion. Si un contexto no valida no se guarda ninguno, y se dice cual.
 */
export async function accionGuardarContextos(datos: FormData) {
  const userId = await exigirUsuario();
  const ids = datos.getAll('contexto').map(String).filter(esUuid);
  const atemporales = new Set(datos.getAll('atemporal').map(String));
  const ajustes = new Map<string, AjusteContexto & { atemporal: boolean }>();
  for (const id of ids) {
    const leido = leerAjusteContexto({
      momentos: datos.getAll(`momentos-${id}`).map(String),
      usosSemana: String(datos.get(`usos-${id}`) ?? ''),
      pctNoche: String(datos.get(`noche-${id}`) ?? ''),
    });
    if (!leido.ok) {
      const nombre = String(datos.get(`nombre-${id}`) ?? 'Un contexto');
      redirect(
        `/mas/contextos?errorContextos=${encodeURIComponent(`${nombre}: ${leido.error}.`)}`,
      );
    }
    ajustes.set(id, { ...leido.ajuste, atemporal: atemporales.has(id) });
  }
  await guardarContextos(userId, ajustes);

  // Momentos y frecuencias cambian el registro, la recomendacion, los
  // huecos, el reparto, el viaje y los filtros de la coleccion.
  revalidatePath('/', 'layout');
  redirect('/mas/contextos?guardado=1');
}

/* --------------------------------------------------------------- perfumes */


export type RespuestaPerfume =
  | { ok: true; id: string; deseoConvertido?: boolean }
  | { ok: false; error: string; duplicado?: string };

export async function accionGuardarPerfume(
  perfumeId: string | null,
  entrada: unknown,
): Promise<RespuestaPerfume> {
  const userId = await exigirUsuario();
  const analisis = esquemaPerfume.safeParse(entrada);
  if (!analisis.success) {
    return { ok: false, error: analisis.error.issues[0]?.message ?? 'Datos no válidos.' };
  }

  try {
    const { deseoId, ...datos } = analisis.data;
    const id = perfumeId
      ? (await actualizarPerfume(userId, perfumeId, datos as DatosPerfume), perfumeId)
      : await crearPerfume(userId, datos as DatosPerfume);

    // «Convertir en colección» cierra el deseo: antes se quedaba en la lista.
    if (!perfumeId && deseoId) {
      await marcarConvertido(userId, deseoId, id);
      revalidatePath('/mas/wishlist');
    }
    revalidatePath('/coleccion');
    revalidatePath(`/coleccion/${id}`);
    return { ok: true, id, deseoConvertido: Boolean(!perfumeId && deseoId) };
  } catch (error) {
    if (error instanceof ErrorDuplicado) {
      return { ok: false, error: error.message, duplicado: error.perfumeId };
    }
    if (error instanceof ErrorValidacion) return { ok: false, error: error.message };
    throw error;
  }
}

export async function accionArchivar(datos: FormData) {
  const userId = await exigirUsuario();
  const perfumeId = String(datos.get('perfumeId') ?? '');
  const archivar = datos.get('archivar') === '1';
  if (perfumeId) await archivarPerfume(userId, perfumeId, archivar);
  revalidatePath('/coleccion');
  revalidatePath(`/coleccion/${perfumeId}`);
}

export async function accionCambiarEstado(datos: FormData) {
  const userId = await exigirUsuario();
  const perfumeId = String(datos.get('perfumeId') ?? '');
  const estado = datos.get('estado') === 'LO_TUVE' ? 'LO_TUVE' : 'LO_TENGO';
  if (perfumeId) await cambiarEstado(userId, perfumeId, estado);
  revalidatePath('/coleccion');
  revalidatePath(`/coleccion/${perfumeId}`);
}

/**
 * «¿Se ha acabado?» de un decant: desde la ficha, o justo despues de
 * registrar su uso. `gastado=0` lo deshace (o lo reactiva).
 */
export async function accionMarcarDecant(datos: FormData): Promise<void> {
  const userId = await exigirUsuario();
  const perfumeId = String(datos.get('perfumeId') ?? '');
  if (!esUuid(perfumeId)) return;
  await marcarDecantGastado(userId, perfumeId, datos.get('gastado') === '1');
  revalidatePath('/coleccion');
  revalidatePath(`/coleccion/${perfumeId}`);
  revalidatePath('/recomendacion');
  revalidatePath('/estadisticas');
  revalidatePath('/');
}

/* ------------------------------------------------------ recategorizacion */


function revalidarMarcas(perfumeId: string) {
  revalidatePath(`/coleccion/${perfumeId}`);
  revalidatePath('/coleccion');
  revalidatePath('/mas/huecos');
  revalidatePath('/estadisticas');
  revalidatePath('/recomendacion');
  revalidatePath('/');
}

/** Aplica una propuesta de recategorizacion: solo esa marca, sin el editor. */
export async function accionAjustarMarca(datos: FormData) {
  const userId = await exigirUsuario();
  const analisis = esquemaPropuesta.safeParse(Object.fromEntries(datos.entries()));
  if (!analisis.success || !analisis.data.accion) return;
  const { perfumeId, eje, valor, accion } = analisis.data;
  try {
    await ajustarMarca(userId, perfumeId, eje, valor, accion!);
  } catch (error) {
    // El eje se quedaria vacio, o ya no existe: no hay nada que hacer.
    if (!(error instanceof ErrorValidacion)) throw error;
  }
  revalidarMarcas(perfumeId);
}

/** «Fue casualidad»: oculta esa propuesta 90 dias. */
export async function accionRechazarPropuesta(datos: FormData) {
  const userId = await exigirUsuario();
  const analisis = esquemaPropuesta.safeParse(Object.fromEntries(datos.entries()));
  if (!analisis.success) return;
  const { perfumeId, eje, valor } = analisis.data;
  await rechazarPropuesta(userId, perfumeId, eje, valor, hoyIso(await zonaDelUsuario()));
  revalidarMarcas(perfumeId);
}

/* --------------------------------------------------------------- wishlist */


export type RespuestaDeseo =
  | {
      ok: true;
      /** Aviso de la seccion 10.2. No bloquea: el deseo ya esta guardado. */
      aviso: string | null;
    }
  | { ok: false; error: string };

export async function accionGuardarDeseo(
  id: string | null,
  entrada: unknown,
): Promise<RespuestaDeseo> {
  const userId = await exigirUsuario();
  const analisis = esquemaDeseo.safeParse(entrada);
  if (!analisis.success) {
    return { ok: false, error: analisis.error.issues[0]?.message ?? 'Datos no válidos.' };
  }

  let deseoId = id;
  try {
    if (!id) deseoId = await crearDeseo(userId, analisis.data);
    else if (!(await actualizarDeseo(userId, id, analisis.data))) {
      return { ok: false, error: 'Ese deseo ya no está en la wishlist.' };
    }
  } catch (error) {
    if (
      error instanceof ErrorDeseoRepetido ||
      error instanceof ErrorFichaDesconocida ||
      error instanceof ErrorValidacion
    ) {
      return { ok: false, error: error.message };
    }
    throw error;
  }
  revalidatePath('/mas/wishlist');
  return { ok: true, aviso: (await loQueSeDiceDelDeseo(userId, deseoId!)).aviso };
}

/**
 * Crea la ficha de un perfume que no esta en el catalogo, sin añadirlo a la
 * coleccion: para elegirlo despues en la wishlist.
 */
export async function accionCrearFicha(
  entrada: unknown,
): Promise<{ ok: true; id: string } | { ok: false; error: string }> {
  const userId = await exigirUsuario();
  const analisis = esquemaFichaNueva.safeParse(entrada);
  if (!analisis.success) {
    return { ok: false, error: analisis.error.issues[0]?.message ?? 'Datos no válidos.' };
  }
  try {
    return { ok: true, id: await crearFichaDeCatalogo(userId, analisis.data) };
  } catch (error) {
    if (error instanceof ErrorValidacion) return { ok: false, error: error.message };
    throw error;
  }
}

/** La valoracion automatica de un perfume del catalogo, antes de guardar el deseo. */
export async function accionValorarFicha(fichaId: string, contextoIds: string[]) {
  const userId = await exigirUsuario();
  if (!esUuid(fichaId)) return null;
  const [valoracion, miFrascoId] = await Promise.all([
    valorarFicha(userId, { fichaId, contextoIds: contextoIds.filter(esUuid) }),
    miFrascoDeFicha(userId, fichaId),
  ]);
  return valoracion ? { valoracion, miFrascoId } : null;
}

export async function accionBorrarDeseo(datos: FormData) {
  const userId = await exigirUsuario();
  const id = String(datos.get('id') ?? '');
  if (id) await borrarDeseo(userId, id);
  revalidatePath('/mas/wishlist');
}

/* --------------------------------------------------------- evaluar compra */


export type RespuestaEvaluacion =
  | {
      ok: true;
      evaluacion: EvaluacionCompra;
      /** Nombre de cada contexto, para pintar las casillas. */
      nombres: Record<string, string>;
    }
  | { ok: false; error: string };

/**
 * ¿Merece la pena comprarlo? No guarda nada: cruza lo marcado con el reparto
 * de la coleccion y con lo que ya tengo que se le parece.
 */
export async function accionEvaluarCompra(entrada: unknown): Promise<RespuestaEvaluacion> {
  const userId = await exigirUsuario();
  const analisis = esquemaEvaluacion.safeParse(entrada);
  if (!analisis.success) {
    return { ok: false, error: analisis.error.issues[0]?.message ?? 'Datos no válidos.' };
  }
  return { ok: true, ...(await evaluarCompraDe(userId, analisis.data)) };
}

/* ------------------------------------------------------ varios a la vez */

/** Lo que ya tengo de cada perfume del lote, para avisar antes de guardar. */
export async function accionYaTengo(
  entrada: unknown,
): Promise<({ id: string; estado: EstadoPerfume } | null)[]> {
  const userId = await exigirUsuario();
  const lista = esquemaConsultaLote.safeParse(entrada);
  return lista.success ? loQueYaTengo(userId, lista.data) : [];
}

/** Guarda de una vez lo revisado en «Varios a la vez» (ver `servicios/lote.ts`). */
export async function accionGuardarLote(entrada: unknown): Promise<ResultadoDelLote[]> {
  const userId = await exigirUsuario();
  const resultados = await guardarLote(userId, entrada);
  revalidatePath('/coleccion');
  revalidatePath('/mas/wishlist');
  return resultados;
}

/* ------------------------------------------------------- recordatorio */

/**
 * Cambia el recordatorio de la noche. Llega solo lo que se toca (el
 * interruptor, «Pregúntame qué tal» o la hora) y se junta con lo guardado:
 * antes eran tres controles con un «Guardar» cada uno.
 */
export async function accionAjustarRecordatorio(cambios: unknown): Promise<{ ok: boolean }> {
  const userId = await exigirUsuario();
  const analisis = z
    .object({
      activo: z.boolean().optional(),
      hora: z.number().int().min(0).max(HORA_MAXIMA_RECORDATORIO).optional(),
      cierre: z.boolean().optional(),
    })
    .strict()
    .safeParse(cambios);
  if (!analisis.success) return { ok: false };

  const actual = await leerRecordatorio(userId);
  // El cron no tiene peticion de la que sacar la zona: se guarda con el
  // ajuste, y «su hora» y «hoy» se miden en la del usuario.
  await guardarAjuste(userId, 'recordatorio', {
    ...actual,
    ...analisis.data,
    zona: await zonaDelUsuario(),
  });
  revalidatePath('/mas', 'layout');
  return { ok: true };
}

/**
 * Destinos del modo viaje por su nombre. Sin esto habia que salir de la app a
 * buscar la latitud y la longitud. Lista vacia si no lo encuentra; null si no
 * se ha podido buscar.
 */
export async function accionBuscarDestino(nombre: string) {
  await exigirUsuario();
  const texto = String(nombre ?? '').trim().slice(0, 100);
  if (texto.length < 2) return [];
  return buscarLugares(texto);
}
