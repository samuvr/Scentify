/**
 * Esquemas de entrada, compartidos por las acciones de la web y la API de la
 * app nativa (`/api/v1`): lo que vale en una vale en la otra.
 *
 * Son zod puro, sin nada del servidor, asi que la app tambien puede usarlos
 * para validar antes de mandar.
 */
import { z } from 'zod';
import { esFechaIso } from './navegacion';
import { MAXIMO_FOTO_IA, MAXIMO_FOTO } from './foto';
import { esquemaParecido } from './parecidos';
import { MAXIMO_PARECIDOS } from './parecidos-puro';

const esquemaEmail = z.string().trim().email('Ese correo no es válido.').max(200);

/** La misma regla al crear la cuenta y al restablecer la contraseña. */
export const esquemaPassword = z
  .string()
  .min(8, 'La contraseña necesita al menos 8 caracteres.')
  .max(200, 'La contraseña es demasiado larga.');

export const esquemaRegistro = z.object({
  email: esquemaEmail,
  password: esquemaPassword,
});

/** «He olvidado la contraseña»: solo el correo. */
export const esquemaRecuperar = z.object({ email: esquemaEmail });

/** La nueva contraseña con el token del enlace del correo. */
export const esquemaRestablecer = z.object({
  token: z.string().trim().min(1, 'Falta el enlace.').max(200, 'El enlace no es válido.'),
  password: esquemaPassword,
});

export const MENSAJES_REGISTRO = {
  EXISTE: 'Ya hay una cuenta con ese correo. Entra con tu contraseña.',
  ESPERA: 'Demasiados intentos. Espera unos minutos.',
} as const;

/** Lo que se contesta al pedir el enlace, haya o no cuenta con ese correo. */
export const MENSAJE_RECUPERAR =
  'Si hay una cuenta con ese correo, te hemos mandado un enlace para cambiar la contraseña. Caduca en una hora; si no lo ves, mira en la carpeta de spam.';

/**
 * Al pasarse del limite de enlaces: cuanto falta y, sobre todo, que el ultimo
 * correo que haya llegado sigue valiendo. Pedir uno anula el anterior, asi que
 * el ultimo siempre es bueno durante su hora, aunque lo pidiera otro: quien
 * pide enlaces con tu correo no te deja sin poder cambiar la contraseña.
 */
export function mensajeEsperaRecuperar(segundos: number): string {
  // Mas de una hora es el tope del dia: el ultimo enlace puede haber caducado.
  if (segundos > 3600) {
    return `Hoy ya se han pedido demasiados enlaces para este correo. Si el último te llegó hace menos de una hora, todavía sirve; si no, vuelve a probar dentro de ${Math.ceil(segundos / 3600)} horas.`;
  }
  const cuando = segundos < 90 ? 'en un minuto' : `dentro de ${Math.ceil(segundos / 60)} minutos`;
  return `Ya se han pedido varios enlaces para este correo. Usa el del último correo que te haya llegado (vale una hora) o vuelve a probar ${cuando}.`;
}

export const MENSAJES_RESTABLECER = {
  NO_VALIDO: 'Este enlace no es válido o ya no sirve. Pide otro desde «¿Has olvidado la contraseña?».',
  USADO: 'Este enlace ya se ha usado. Si necesitas cambiar la contraseña otra vez, pide otro.',
  CADUCADO: 'Este enlace ha caducado (dura una hora). Pide otro.',
  ESPERA: 'Demasiados intentos. Espera unos minutos.',
} as const;

/* ------------------------------------------------------------------ usos */

export const ESTACIONES = ['PRIMAVERA', 'VERANO', 'OTONO', 'INVIERNO'] as const;

export const MOMENTOS = ['DIA', 'NOCHE'] as const;

export const DURACIONES = ['MENOS_2H', 'DE_2_4H', 'DE_4_6H', 'DE_6_8H', 'MAS_8H'] as const;

/** Un dia que existe: «2025-02-30» tiene la forma, pero la base lo rechaza con un 500. */
export const esquemaFecha = z
  .string()
  .regex(/^\d{4}-\d{2}-\d{2}$/, 'La fecha va en AAAA-MM-DD.')
  .refine(esFechaIso, 'Esa fecha no existe.');

/**
 * El enlace de la ficha se pinta como enlace: solo http(s). Otra cosa
 * (`javascript:`…) se descarta sin bloquear el guardado.
 */
const esquemaEnlace = z
  .string()
  .url()
  .max(500)
  .nullable()
  .optional()
  .transform((url) => (url && !/^https?:\/\//i.test(url) ? null : url));

export const esquemaUso = z.object({
  id: z.string().uuid().optional(),
  perfumeId: z.string().uuid(),
  fecha: esquemaFecha,
  momento: z.enum(MOMENTOS),
  contextoId: z.string().uuid(),
  sprays: z.coerce.number().int().min(0).max(100).nullable().optional(),
  duracionPercibida: z.enum(DURACIONES).nullable().optional(),
  valoracionDia: z.coerce.number().int().min(1).max(5).nullable().optional(),
  comentario: z.string().max(2000).nullable().optional(),
  estacionesForzadas: z.array(z.enum(ESTACIONES)).optional(),
});

export const esquemaValoracionRapida = z
  .object({
    valoracionDia: z.number().int().min(1).max(5).nullable().optional(),
    duracionPercibida: z.enum(DURACIONES).nullable().optional(),
  })
  .strict();

/**
 * Una foto ya reducida en el navegador (ver `reducirFoto`): la propia de un
 * frasco o la de una ficha del catalogo. El tope deja margen sobre lo que sale
 * de ahi y frena un envio a mano de una foto entera, que se serviria en cada
 * visita.
 */
export const esquemaFoto = z
  .string()
  .max(MAXIMO_FOTO, 'La foto es demasiado grande.')
  .regex(/^data:image\/(jpeg|png|webp);base64,[A-Za-z0-9+/]+=*$/, 'La foto no es válida.');

/** Una foto para que la IA lea la etiqueta (ver `reducirFotoParaIa`). */
export const esquemaFotoIa = z.object({
  foto: z
    .string()
    .max(MAXIMO_FOTO_IA, 'La foto es demasiado grande.')
    .regex(/^data:image\/jpeg;base64,[A-Za-z0-9+/]+=*$/, 'La foto no es válida.'),
});

export const esquemaConcentracion = z.enum(['EDC', 'EDT', 'EDP', 'EXTRAIT', 'PARFUM', 'ACEITE', 'OTRO']);

/** El perfume que se busca con IA, en el catalogo o en internet. */
export const esquemaBuscadoIa = z.object({
  nombre: z.string().trim().min(1, 'Escribe el nombre.').max(200),
  marca: z.string().trim().min(1, 'Escribe la marca.').max(200),
  concentracion: esquemaConcentracion.nullable().optional(),
});

export const esquemaFichaIa = esquemaBuscadoIa.extend({
  origen: z.enum(['FOTO', 'FORMULARIO']),
});

/** Lo que marca quien prueba. Solo se guarda lo que venga. */
export const esquemaMarcaIa = z
  .object({
    id: z.string().uuid(),
    aciertoMarca: z.boolean().nullable().optional(),
    aciertoNombre: z.boolean().nullable().optional(),
    aciertoConcentracion: z.boolean().nullable().optional(),
    enCandidatos: z.boolean().nullable().optional(),
    valoracion: z.enum(['BUENA', 'CON_FALLOS', 'MALA']).nullable().optional(),
    nota: z.string().trim().max(1000).nullable().optional(),
  })
  .strict();

/** Lo que se puede pasar a una ficha del catalogo desde una comparacion. */
export const CAMPOS_DE_IA = ['notas', 'anio', 'familias', 'resumen'] as const;
export type CampoDeIa = (typeof CAMPOS_DE_IA)[number];

export const esquemaUsarIa = z.object({
  fichaId: z.string().uuid(),
  llamadaId: z.string().uuid(),
  campos: z.array(z.enum(CAMPOS_DE_IA)).min(1),
});

/**
 * Las notas de una ficha son de todos: sin tope, un alta podia meter miles en
 * el vocabulario comun. El mismo que al leer la respuesta de la IA.
 */
const MAXIMO_NOTAS = 90;

export const esquemaPerfume = z.object({
  /** Ficha del catalogo elegida al dar de alta, si se ha elegido una. */
  fichaId: z.string().uuid().nullable().optional(),
  nombre: z.string().min(1).max(200),
  marca: z.string().min(1).max(200),
  concentracion: esquemaConcentracion.nullable().optional(),
  anioLanzamiento: z.coerce.number().int().min(1700).max(2200).nullable().optional(),
  volumenMl: z.coerce.number().int().positive().max(10_000, 'Son demasiados ml.').nullable().optional(),
  fechaCompra: esquemaFecha.nullable().optional(),
  estado: z.enum(['LO_TENGO', 'LO_TUVE', 'DECANT', 'DECANT_GASTADO']),
  valoracion: z.coerce.number().int().min(1).max(5).nullable().optional(),
  notasPersonales: z.string().max(4000).nullable().optional(),
  /** Foto propia del frasco. Sin el campo se queda la que hubiera; null la quita. */
  foto: esquemaFoto.nullable().optional(),
  fragranticaUrl: esquemaEnlace,
  /**
   * «Me recuerda a», si la respuesta de la IA lo trae en este alta o
   * edicion. La fecha la pone el servidor. Si no tiene la forma esperada se
   * descarta y se guarda lo demas: nunca bloquea un alta.
   */
  parecidos: z
    .unknown()
    .optional()
    .transform((crudo) => {
      const analisis = z.array(esquemaParecido).max(MAXIMO_PARECIDOS).safeParse(crudo);
      return analisis.success && analisis.data.length > 0
        ? { leidosEn: new Date().toISOString(), perfumes: analisis.data }
        : undefined;
    }),
  /**
   * La busqueda con la IA de la app de la que sale la ficha. De ella se toman
   * el resumen y las fuentes; si no vale, no bloquea el alta.
   */
  llamadaIaId: z.string().uuid().optional().catch(undefined),
  notas: z.array(
    z.object({
      nombre: z.string().min(1).max(80),
      nivel: z.enum(['SALIDA', 'CORAZON', 'FONDO']),
      orden: z.number().int().min(0).max(32_767).optional(),
    }),
  ).max(MAXIMO_NOTAS, `Como mucho ${MAXIMO_NOTAS} notas.`),
  familiaIds: z.array(z.string().uuid()).max(20, 'Demasiadas familias.'),
  contextoIds: z.array(z.string().uuid()).min(1, 'Marca al menos un contexto.').max(100, 'Demasiados contextos.'),
  estaciones: z.array(z.enum(ESTACIONES)).min(1, 'Marca al menos una estación.').max(ESTACIONES.length),
  momentos: z.array(z.enum(MOMENTOS)).min(1, 'Marca al menos un momento del día.').max(MOMENTOS.length),
  confirmarDuplicado: z.boolean().optional(),
  /** El deseo de la wishlist del que viene el alta: se marca como conseguido. */
  deseoId: z.string().uuid().nullable().optional(),
});

export const esquemaPropuesta = z.object({
  perfumeId: z.string().uuid(),
  eje: z.enum(['contexto', 'momento', 'estacion']),
  valor: z.string().min(1).max(64),
  accion: z.enum(['añadir', 'quitar']).optional(),
});

/**
 * Una ficha nueva para el catalogo, sin frasco: lo que se rellena (con IA o a
 * mano) cuando el perfume que se quiere en la wishlist no esta en Scentify.
 * Las mismas exigencias que el alta en la coleccion, menos los contextos, que
 * son de cada cuenta y van en el deseo.
 */
export const esquemaFichaNueva = esquemaPerfume
  .pick({
    nombre: true,
    marca: true,
    concentracion: true,
    anioLanzamiento: true,
    fragranticaUrl: true,
    parecidos: true,
    llamadaIaId: true,
    notas: true,
    familiaIds: true,
    estaciones: true,
    momentos: true,
  })
  .extend({ nombre: z.string().trim().min(1).max(200), marca: z.string().trim().min(1).max(200) });

/**
 * Un deseo. Lo normal es `fichaId`: el perfume se elige del catalogo y de su
 * ficha sale todo menos la prioridad, el precio y las notas personales. Con
 * `ficha` se crea de paso (o se usa la que ya hubiera igual). `nombre`,
 * `marca` y `notasFondo` son la forma de antes, que siguen mandando las
 * versiones de la app ya instaladas: se busca la ficha por el nombre.
 */
export const esquemaDeseo = z
  .object({
    fichaId: z.string().uuid().nullable().optional(),
    ficha: esquemaFichaNueva.optional(),
    /** Para que contextos lo querria, si se sabe. Sin el, lo guardado no cambia. */
    contextoIds: z.array(z.string().uuid()).max(50).nullable().optional(),
    nombre: z.string().trim().min(1).max(200).optional(),
    marca: z.string().trim().min(1).max(200).optional(),
    prioridad: z.enum(['EN_EL_RADAR', 'LO_QUIERO', 'LO_NECESITO']),
    precioObjetivo: z.coerce.number().min(0).max(99_999_999.99, 'Ese precio es demasiado alto.').nullable().optional(),
    notas: z.string().max(2000).nullable().optional(),
    fragranticaUrl: esquemaEnlace,
    notasFondo: z.array(z.string().min(1).max(80)).max(30).optional(),
  })
  .refine((d) => d.fichaId || d.ficha || (d.nombre && d.marca), {
    message: 'Elige el perfume del catálogo.',
    path: ['fichaId'],
  });

export const esquemaEvaluacion = z.object({
  nombre: z.string().max(200),
  marca: z.string().max(200),
  contextoIds: z.array(z.string().uuid()).min(1, 'Marca al menos un contexto.'),
  estaciones: z.array(z.enum(ESTACIONES)).min(1, 'Marca al menos una estación.'),
  momentos: z.array(z.enum(MOMENTOS)).min(1, 'Marca al menos un momento del día.'),
  /** La piramide entera: el parecido mira salida, corazon y fondo. */
  notas: z
    .array(z.object({ nombre: z.string().min(1).max(80), nivel: z.enum(['SALIDA', 'CORAZON', 'FONDO']) }))
    .max(MAXIMO_NOTAS),
  /** «Me recuerda a», segun la respuesta de la IA. */
  recuerdaA: z.array(esquemaParecido).max(MAXIMO_PARECIDOS),
});

/** Cada perfume del lote: a la coleccion (frasco o decant) o a la wishlist. */
export const esquemaDelLote = z.discriminatedUnion('destino', [
  z.object({ destino: z.literal('COLECCION'), perfume: z.unknown() }),
  z.object({
    destino: z.literal('WISHLIST'),
    deseo: z.object({
      nombre: z.string().trim().min(1).max(200),
      marca: z.string().trim().min(1).max(200),
      notas: z.string().max(2000).nullable().optional(),
      notasFondo: z.array(z.string().min(1).max(80)).max(30).optional(),
      /** La ficha que ha dado la IA, para el catalogo. Si no vale, el deseo entra igual. */
      ficha: esquemaFichaNueva.optional().catch(undefined),
      contextoIds: z.array(z.string().uuid()).max(50).nullable().optional(),
    }),
  }),
]);

/**
 * Los campos del cierre del dia, sueltos: solo cambia lo que llega, y null lo
 * deja en blanco. Para la app, que los manda de uno en uno.
 */
export const esquemaCamposUso = z
  .object({
    sprays: z.number().int().min(0).max(100).nullable().optional(),
    duracionPercibida: z.enum(DURACIONES).nullable().optional(),
    valoracionDia: z.number().int().min(1).max(5).nullable().optional(),
    comentario: z.string().max(2000).nullable().optional(),
  })
  .strict();
