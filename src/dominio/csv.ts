/**
 * Seccion 9 — CSV de colección e histórico.
 *
 * La importacion exige lo mismo que el alta manual: nombre, marca y al menos un
 * contexto, una estacion y un momento. Un perfume a medio categorizar no sirve
 * para el motor de recomendacion, asi que es mejor rechazar la fila y decir por
 * que en la previsualizacion que meterla coja.
 *
 * Se escribe el parser a mano en vez de tirar de libreria porque el formato que
 * hay que soportar es el que exporta esta misma app mas lo que salga de un
 * Excel o un Google Sheets: comillas, comas dentro del campo, saltos de linea
 * dentro del campo y CRLF. Nada mas.
 */

import { idDeFichaFragrantica } from './fragrantica';
import { claveBusqueda } from './texto';
import { esEstadoPerfume, type EstadoPerfume } from './tipos';

export type FilaCsv = string[];

/* ------------------------------------------------------------- escritura */

/** Entrecomilla solo cuando hace falta, y duplica las comillas interiores. */
function escaparCampo(valor: string): string {
  return /[",\n\r]/.test(valor) ? `"${valor.replace(/"/g, '""')}"` : valor;
}

export function serializarCsv(filas: FilaCsv[]): string {
  return filas.map((fila) => fila.map(escaparCampo).join(',')).join('\r\n');
}

/* --------------------------------------------------------------- lectura */

/**
 * Parser de CSV en una pasada. Reconoce campos entrecomillados con comas y
 * saltos dentro, comillas escapadas duplicandolas, y acepta LF y CRLF.
 */
export function parsearCsv(texto: string): FilaCsv[] {
  const filas: FilaCsv[] = [];
  let fila: FilaCsv = [];
  let campo = '';
  let entreComillas = false;
  let hayContenido = false;

  // El BOM de Excel, si viene, no es parte del primer encabezado.
  const fuente = texto.replace(/^﻿/, '');

  for (let i = 0; i < fuente.length; i += 1) {
    const c = fuente[i];

    if (entreComillas) {
      if (c === '"') {
        if (fuente[i + 1] === '"') {
          campo += '"';
          i += 1;
        } else {
          entreComillas = false;
        }
      } else {
        campo += c;
      }
      continue;
    }

    if (c === '"') {
      entreComillas = true;
      hayContenido = true;
    } else if (c === ',') {
      fila.push(campo);
      campo = '';
      hayContenido = true;
    } else if (c === '\n' || c === '\r') {
      if (c === '\r' && fuente[i + 1] === '\n') i += 1;
      fila.push(campo);
      // Una linea en blanco entre registros no es una fila vacia.
      if (hayContenido || fila.some((v) => v !== '')) filas.push(fila);
      fila = [];
      campo = '';
      hayContenido = false;
    } else {
      campo += c;
      hayContenido = true;
    }
  }

  if (hayContenido || campo !== '' || fila.length > 0) {
    fila.push(campo);
    if (fila.some((v) => v !== '')) filas.push(fila);
  }

  return filas;
}

/* ---------------------------------------------- mapeo de la coleccion */

export const CABECERAS_COLECCION = [
  'nombre',
  'marca',
  'concentracion',
  'anio_lanzamiento',
  'volumen_ml',
  'fecha_compra',
  'estado',
  'valoracion',
  'notas_salida',
  'notas_corazon',
  'notas_fondo',
  'familias',
  'contextos',
  'estaciones',
  'momentos',
  'fragrantica_url',
  'notas_personales',
] as const;

export type CabeceraColeccion = (typeof CABECERAS_COLECCION)[number];

/** Los campos multivalor se separan por punto y coma. */
export const SEPARADOR_LISTA = ';';

export interface FilaColeccion {
  /** Linea del fichero de la que sale, para poder señalarla en los errores. */
  linea: number;
  nombre: string;
  marca: string;
  concentracion: string | null;
  anioLanzamiento: number | null;
  volumenMl: number | null;
  fechaCompra: string | null;
  estado: EstadoPerfume;
  /**
   * Si el fichero traia el estado. Sin el, una fila nueva entra como LO_TENGO,
   * pero al actualizar un frasco que ya existe no se le cambia.
   */
  estadoIndicado: boolean;
  valoracion: number | null;
  notasSalida: string[];
  notasCorazon: string[];
  notasFondo: string[];
  familias: string[];
  contextos: string[];
  estaciones: string[];
  momentos: string[];
  fragranticaUrl: string | null;
  notasPersonales: string | null;
}

export interface ErrorFila {
  /** Numero de linea en el fichero, contando la cabecera como la 1. */
  linea: number;
  motivo: string;
}

export interface ResultadoImportacion {
  filas: FilaColeccion[];
  errores: ErrorFila[];
  /** Cabeceras del fichero que no se reconocen; se ignoran sin romper nada. */
  cabecerasDesconocidas: string[];
}

const CONCENTRACIONES = ['EDC', 'EDT', 'EDP', 'EXTRAIT', 'PARFUM', 'ACEITE', 'OTRO'];
const ESTACIONES_VALIDAS = ['PRIMAVERA', 'VERANO', 'OTONO', 'INVIERNO'];
const MOMENTOS_VALIDOS = ['DIA', 'NOCHE'];

const lista = (valor: string): string[] =>
  valor
    .split(SEPARADOR_LISTA)
    .map((v) => v.trim())
    .filter(Boolean);

const entero = (valor: string): number | null => {
  const limpio = valor.trim();
  if (limpio === '') return null;
  const numero = Number(limpio);
  return Number.isInteger(numero) ? numero : null;
};

/**
 * Valida la estructura del CSV. No resuelve nombres de contexto ni de familia
 * contra la base de datos: eso lo hace el servicio, que es quien sabe cuales
 * existen.
 */
export function analizarCsvColeccion(texto: string): ResultadoImportacion {
  const filas = parsearCsv(texto);
  const errores: ErrorFila[] = [];

  const cabecera = filas[0];
  if (!cabecera) {
    return { filas: [], errores: [{ linea: 1, motivo: 'El fichero está vacío.' }], cabecerasDesconocidas: [] };
  }

  const claves = cabecera.map((c) => c.trim().toLowerCase());
  const indice = (clave: CabeceraColeccion) => claves.indexOf(clave);
  const cabecerasDesconocidas = claves.filter(
    (c) => c !== '' && !(CABECERAS_COLECCION as readonly string[]).includes(c),
  );

  const obligatorias: CabeceraColeccion[] = [
    'nombre',
    'marca',
    'contextos',
    'estaciones',
    'momentos',
  ];
  const ausentes = obligatorias.filter((c) => indice(c) < 0);
  if (ausentes.length > 0) {
    return {
      filas: [],
      errores: [
        {
          linea: 1,
          motivo: `Faltan columnas obligatorias: ${ausentes.map((c) => `«${c}»`).join(', ')}.`,
        },
      ],
      cabecerasDesconocidas,
    };
  }

  const validas: FilaColeccion[] = [];

  filas.slice(1).forEach((fila, i) => {
    const linea = i + 2;
    const campo = (clave: CabeceraColeccion): string => {
      const pos = indice(clave);
      return pos >= 0 ? (fila[pos] ?? '').trim() : '';
    };

    const nombre = campo('nombre');
    const marca = campo('marca');
    if (!nombre || !marca) {
      errores.push({ linea, motivo: 'Nombre y marca son obligatorios.' });
      return;
    }

    const concentracion = campo('concentracion').toUpperCase();
    if (concentracion && !CONCENTRACIONES.includes(concentracion)) {
      errores.push({ linea, motivo: `Concentración desconocida: «${concentracion}».` });
      return;
    }

    // Los decants tambien: la exportacion los escribe, y su propio CSV tiene
    // que volver a entrar. MUESTRA es como se llamaban antes los decants, y
    // sigue llegando en los ficheros exportados entonces.
    const leido = campo('estado').toUpperCase() || 'LO_TENGO';
    const estadoBruto = leido === 'MUESTRA' ? 'DECANT' : leido;
    if (!esEstadoPerfume(estadoBruto)) {
      errores.push({ linea, motivo: `Estado desconocido: «${leido}».` });
      return;
    }

    const valoracion = entero(campo('valoracion'));
    if (valoracion !== null && (valoracion < 1 || valoracion > 5)) {
      errores.push({ linea, motivo: 'La valoración va de 1 a 5.' });
      return;
    }

    const fechaCompra = campo('fecha_compra');
    if (fechaCompra && !/^\d{4}-\d{2}-\d{2}$/.test(fechaCompra)) {
      errores.push({ linea, motivo: 'La fecha de compra debe ser AAAA-MM-DD.' });
      return;
    }

    const estaciones = lista(campo('estaciones')).map((e) => e.toUpperCase());
    const desconocida = estaciones.find((e) => !ESTACIONES_VALIDAS.includes(e));
    if (desconocida) {
      errores.push({ linea, motivo: `Estación desconocida: «${desconocida}».` });
      return;
    }

    if (estaciones.length === 0) {
      errores.push({ linea, motivo: 'Falta la columna «estaciones»: marca al menos una.' });
      return;
    }

    const momentos = lista(campo('momentos')).map((m) => m.toUpperCase());
    const momentoMalo = momentos.find((m) => !MOMENTOS_VALIDOS.includes(m));
    if (momentoMalo) {
      errores.push({ linea, motivo: `Momento desconocido: «${momentoMalo}».` });
      return;
    }
    if (momentos.length === 0) {
      errores.push({ linea, motivo: 'Falta la columna «momentos»: marca DIA, NOCHE o ambos.' });
      return;
    }
    if (lista(campo('contextos')).length === 0) {
      errores.push({ linea, motivo: 'Falta la columna «contextos»: marca al menos uno.' });
      return;
    }

    validas.push({
      linea,
      nombre,
      marca,
      concentracion: concentracion || null,
      anioLanzamiento: entero(campo('anio_lanzamiento')),
      volumenMl: entero(campo('volumen_ml')),
      fechaCompra: fechaCompra || null,
      estado: estadoBruto,
      estadoIndicado: campo('estado') !== '',
      valoracion,
      notasSalida: lista(campo('notas_salida')),
      notasCorazon: lista(campo('notas_corazon')),
      notasFondo: lista(campo('notas_fondo')),
      familias: lista(campo('familias')),
      contextos: lista(campo('contextos')),
      estaciones,
      momentos,
      fragranticaUrl: campo('fragrantica_url') || null,
      notasPersonales: campo('notas_personales') || null,
    });
  });

  return { filas: validas, errores, cabecerasDesconocidas };
}

/* ------------------------------------------ filas que ya estan en la coleccion */

/**
 * Que hacer con una fila cuyo perfume ya esta en la coleccion:
 *  - `omitir`: no se toca nada.
 *  - `actualizar`: se reescriben sus contextos, estaciones y momentos con los
 *    del fichero, y los demas datos del frasco que vengan rellenos.
 *  - `duplicar`: se da de alta otro frasco, como antes de existir esta opcion.
 */
export const MODOS_DUPLICADOS = ['omitir', 'actualizar', 'duplicar'] as const;
export type ModoDuplicados = (typeof MODOS_DUPLICADOS)[number];

export const esModoDuplicados = (valor: unknown): valor is ModoDuplicados =>
  (MODOS_DUPLICADOS as readonly unknown[]).includes(valor);

/** Lo minimo de un frasco existente para casarlo con una fila. */
export interface FrascoExistente {
  id: string;
  /** `claveBusqueda` de su ficha: nombre y marca normalizados. */
  clave: string;
  concentracion: string | null;
  /** El numero de la URL de Fragrantica de su ficha, si la tiene. */
  idFragrantica: string | null;
}

/**
 * Los frascos propios a los que se refiere una fila.
 *
 * Primero por la URL de Fragrantica: el numero de la ficha no depende de como
 * se escribiera la marca al darla de alta («Lattafa» o «Lattafa Perfumes»).
 * Si la fila no trae URL o ningun frasco la tiene, por nombre y marca; y si
 * ademas trae concentracion y algun frasco la tiene, solo esos, que un EDT y
 * un EDP del mismo nombre son perfumes distintos.
 */
export function frascosQueCasan<T extends FrascoExistente>(
  fila: Pick<FilaColeccion, 'nombre' | 'marca' | 'concentracion' | 'fragranticaUrl'>,
  frascos: T[],
): T[] {
  const id = fila.fragranticaUrl ? idDeFichaFragrantica(fila.fragranticaUrl) : null;
  if (id) {
    const porUrl = frascos.filter((f) => f.idFragrantica === id);
    if (porUrl.length > 0) return porUrl;
  }

  const clave = claveBusqueda(fila.nombre, fila.marca);
  const mismos = frascos.filter((f) => f.clave === clave);
  if (fila.concentracion) {
    const misma = mismos.filter((f) => f.concentracion === fila.concentracion);
    if (misma.length > 0) return misma;
  }
  return mismos;
}

export interface Categorizacion {
  contextos: string[];
  estaciones: string[];
  momentos: string[];
}

export interface DiferenciaLista {
  quitar: string[];
  anadir: string[];
}

export type CambiosCategorizacion = Record<keyof Categorizacion, DiferenciaLista>;

function diferencia(antes: string[], despues: string[]): DiferenciaLista {
  return {
    quitar: antes.filter((v) => !despues.includes(v)),
    anadir: [...new Set(despues)].filter((v) => !antes.includes(v)),
  };
}

/**
 * Lo que cambiaria en la categorizacion de un frasco, o `null` si nada. Los
 * contextos tienen que llegar ya con el nombre con el que estan guardados.
 */
export function compararCategorizacion(
  antes: Categorizacion,
  despues: Categorizacion,
): CambiosCategorizacion | null {
  const cambios: CambiosCategorizacion = {
    contextos: diferencia(antes.contextos, despues.contextos),
    estaciones: diferencia(antes.estaciones, despues.estaciones),
    momentos: diferencia(antes.momentos, despues.momentos),
  };
  const hayAlgo = Object.values(cambios).some((d) => d.quitar.length > 0 || d.anadir.length > 0);
  return hayAlgo ? cambios : null;
}
