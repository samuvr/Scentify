/**
 * Lo que cuesta cada llamada de IA. Los precios estan solo aqui.
 *
 * En dolares y estimado: la factura buena es la de cada proveedor. Consultado
 * en diciembre de 2026.
 */

/** Dolares por millon de tokens. */
interface Tarifa {
  entrada: number;
  salida: number;
}

/**
 * Por modelo: la normal y la de las peticiones que pasan de
 * `TOKENS_TARIFA_LARGA` tokens de entrada, que se cobran enteras a la cara.
 */
const TARIFAS: Record<string, { normal: Tarifa; larga: Tarifa }> = {
  'claude-haiku-5-5': {
    normal: { entrada: 0.1, salida: 0.5 },
    larga: { entrada: 0.5, salida: 2.5 },
  },
};

export const TOKENS_TARIFA_LARGA = 100_000;
/** Sobre el precio de entrada: leer de la cache y escribir en ella (5 minutos). */
const CACHE_LECTURA = 0.1;
const CACHE_ESCRITURA = 1.25;

/**
 * Dolares por consulta a Serper, a la tarifa de su paquete mas pequeño. Las
 * 2.500 primeras son gratis, pero se cuentan igual: es lo que costara despues.
 */
export const PRECIO_BUSQUEDA = 1 / 1000;

/** Los tokens de UNA peticion, como los da la API. */
export interface TokensPeticion {
  entrada: number;
  cacheLectura: number;
  cacheEscritura: number;
  salida: number;
}

/** Lo gastado en una llamada nuestra, que pueden ser varias peticiones. */
export interface Consumo extends TokensPeticion {
  busquedas: number;
  paginas: number;
  /** null si el modelo no tiene tarifa puesta: mejor sin dato que uno falso. */
  coste: number | null;
}

export const SIN_CONSUMO: Consumo = {
  entrada: 0,
  cacheLectura: 0,
  cacheEscritura: 0,
  salida: 0,
  busquedas: 0,
  paginas: 0,
  coste: 0,
};

export function costeDePeticion(modelo: string, t: TokensPeticion): number | null {
  const tarifas = Object.hasOwn(TARIFAS, modelo) ? TARIFAS[modelo] : undefined;
  if (!tarifas) return null;
  const prompt = t.entrada + t.cacheLectura + t.cacheEscritura;
  const { entrada, salida } = prompt > TOKENS_TARIFA_LARGA ? tarifas.larga : tarifas.normal;
  const deEntrada = t.entrada + t.cacheLectura * CACHE_LECTURA + t.cacheEscritura * CACHE_ESCRITURA;
  return (deEntrada * entrada + t.salida * salida) / 1_000_000;
}

/** Suma una peticion al modelo. Cada una se tarifa por su cuenta. */
export function sumarPeticion(c: Consumo, modelo: string, t: TokensPeticion, paginas = 0): Consumo {
  const coste = costeDePeticion(modelo, t);
  return {
    entrada: c.entrada + t.entrada,
    cacheLectura: c.cacheLectura + t.cacheLectura,
    cacheEscritura: c.cacheEscritura + t.cacheEscritura,
    salida: c.salida + t.salida,
    busquedas: c.busquedas,
    paginas: c.paginas + paginas,
    coste: c.coste === null || coste === null ? null : c.coste + coste,
  };
}

/** Suma consultas al buscador. */
export function sumarBusquedas(c: Consumo, creditos: number): Consumo {
  return {
    ...c,
    busquedas: c.busquedas + creditos,
    coste: c.coste === null ? null : c.coste + creditos * PRECIO_BUSQUEDA,
  };
}
