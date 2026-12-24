/**
 * Seccion 9 — CSV de colección e histórico, para exportar.
 *
 * Escrito a mano en vez de tirar de libreria: comillas, comas dentro del
 * campo, saltos de linea dentro del campo y CRLF. Nada mas. El lector se
 * queda para comprobar en los tests que lo exportado se lee entero.
 */

export type FilaCsv = string[];

/* ------------------------------------------------------------- escritura */

/**
 * Un texto que empieza por «=», «+», «-» o «@» lo ejecuta Excel como formula al
 * abrir el fichero, y aqui hay textos de otros (fichas del catalogo, lo que
 * escribe la IA): va con un apostrofo delante. Los numeros negativos, tal cual.
 */
const sinFormula = (valor: string) =>
  /^[=+\-@\t\r]/.test(valor) && !/^-\d+(?:[.,]\d+)?$/.test(valor) ? `'${valor}` : valor;

/** Entrecomilla solo cuando hace falta, y duplica las comillas interiores. */
function escaparCampo(valor: string): string {
  return /[",\n\r]/.test(valor) ? `"${valor.replace(/"/g, '""')}"` : valor;
}

export function serializarCsv(filas: FilaCsv[]): string {
  return filas.map((fila) => fila.map((campo) => escaparCampo(sinFormula(campo))).join(',')).join('\r\n');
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

/** Los campos multivalor se separan por punto y coma. */
export const SEPARADOR_LISTA = ';';
