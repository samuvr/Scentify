/**
 * Los resultados de la prueba de IA: acierto por modelo, coste y tiempo
 * medios, y cuanto costaria a escala. Funciones puras sobre las filas de
 * `llamada_ia`.
 */
import type { FilaCsv } from './csv';
import { normalizar } from './texto';

export const VALORACIONES_FICHA = ['BUENA', 'CON_FALLOS', 'MALA'] as const;
export type ValoracionFicha = (typeof VALORACIONES_FICHA)[number];

export interface LlamadaIa {
  id: string;
  creadoEn: Date;
  tipo: 'FOTO' | 'FICHA';
  origen: 'FOTO' | 'FORMULARIO' | 'COMPARACION';
  modelo: string;
  estado: 'EN_CURSO' | 'OK' | 'ERROR';
  /** Que se pidio (en una ficha) o que se leyo (en una foto). */
  nombre: string | null;
  marca: string | null;
  concentracion: string | null;
  candidatos: string[];
  tokensEntrada: number;
  tokensCacheLectura: number;
  tokensCacheEscritura: number;
  tokensSalida: number;
  busquedas: number;
  paginas: number;
  ms: number | null;
  coste: number | null;
  error: string | null;
  aciertoMarca: boolean | null;
  aciertoNombre: boolean | null;
  aciertoConcentracion: boolean | null;
  enCandidatos: boolean | null;
  valoracion: ValoracionFicha | null;
  nota: string | null;
}

/** Aciertos sobre lo marcado: lo que aun no se ha marcado no cuenta. */
export interface Acierto {
  si: number;
  de: number;
}

export interface ResumenModelo {
  tipo: 'FOTO' | 'FICHA';
  modelo: string;
  llamadas: number;
  errores: number;
  costeMedio: number | null;
  costeTotal: number;
  msMedio: number | null;
  marca: Acierto;
  nombre: Acierto;
  concentracion: Acierto;
  enCandidatos: Acierto;
  valoraciones: Record<ValoracionFicha, number>;
}

const media = (valores: number[]): number | null =>
  valores.length > 0 ? valores.reduce((a, b) => a + b, 0) / valores.length : null;

/**
 * Lo gastado entre las que han terminado bien: un fallo a medias tambien se
 * paga, y uno que no llega a costar nada no debe abaratar la media.
 */
function costeMedio(llamadas: LlamadaIa[]): number | null {
  const buenas = llamadas.filter((l) => l.estado === 'OK' && l.coste !== null).length;
  const total = llamadas.reduce((a, l) => a + (l.coste ?? 0), 0);
  return buenas > 0 ? total / buenas : null;
}

const aciertos = (valores: (boolean | null)[]): Acierto => ({
  si: valores.filter((v) => v === true).length,
  de: valores.filter((v) => v !== null).length,
});

/** Un resumen por tipo y modelo. Las que siguen en curso no cuentan. */
export function resumirLlamadas(llamadas: LlamadaIa[]): ResumenModelo[] {
  const grupos = new Map<string, LlamadaIa[]>();
  for (const l of llamadas) {
    if (l.estado === 'EN_CURSO') continue;
    const clave = `${l.tipo}|${l.modelo}`;
    grupos.set(clave, [...(grupos.get(clave) ?? []), l]);
  }
  return [...grupos.values()]
    .map((g) => {
      return {
        tipo: g[0]!.tipo,
        modelo: g[0]!.modelo,
        llamadas: g.length,
        errores: g.filter((l) => l.estado === 'ERROR').length,
        costeMedio: costeMedio(g),
        costeTotal: g.reduce((a, l) => a + (l.coste ?? 0), 0),
        msMedio: media(g.map((l) => l.ms).filter((m): m is number => m !== null)),
        marca: aciertos(g.map((l) => l.aciertoMarca)),
        nombre: aciertos(g.map((l) => l.aciertoNombre)),
        concentracion: aciertos(g.map((l) => l.aciertoConcentracion)),
        enCandidatos: aciertos(g.map((l) => l.enCandidatos)),
        valoraciones: Object.fromEntries(
          VALORACIONES_FICHA.map((v) => [v, g.filter((l) => l.valoracion === v).length]),
        ) as Record<ValoracionFicha, number>,
      };
    })
    .sort((a, b) => b.tipo.localeCompare(a.tipo) || a.modelo.localeCompare(b.modelo));
}

export const ALTAS_PROYECTADAS = [1_000, 10_000] as const;

/**
 * Lo que costarian N altas con lo medido hasta ahora. `conFoto` es el caso
 * mas caro: una foto y una ficha por alta, sin que ninguna este en el catalogo.
 */
export function proyectar(llamadas: LlamadaIa[]) {
  const mediaDe = (tipo: LlamadaIa['tipo']) =>
    costeMedio(llamadas.filter((l) => l.tipo === tipo && l.estado !== 'EN_CURSO'));
  const [foto, ficha] = [mediaDe('FOTO'), mediaDe('FICHA')];
  const por = (n: number, ...costes: (number | null)[]) =>
    costes.some((c) => c === null) ? null : n * costes.reduce<number>((a, c) => a + c!, 0);
  return ALTAS_PROYECTADAS.map((altas) => ({
    altas,
    soloFoto: por(altas, foto),
    soloFicha: por(altas, ficha),
    conFoto: por(altas, foto, ficha),
  }));
}

/* ------------------------------------------------------------------- csv */

/**
 * Un texto que escribe un modelo a partir de webs ajenas puede empezar por
 * «=»: Excel lo ejecutaria como formula al abrir el fichero.
 */
const seguro = (t: string | null) => (t && /^[=+\-@\t\r]/.test(t) ? `'${t}` : (t ?? ''));
const siNo = (v: boolean | null) => (v === null ? '' : v ? 'si' : 'no');

export function filasCsvIa(llamadas: LlamadaIa[]): FilaCsv[] {
  return [
    [
      'fecha', 'tipo', 'origen', 'modelo', 'estado', 'nombre', 'marca', 'concentracion',
      'candidatos', 'tokens_entrada', 'tokens_cache_lectura', 'tokens_cache_escritura',
      'tokens_salida', 'busquedas', 'paginas', 'ms', 'coste_usd', 'error', 'acierto_marca',
      'acierto_nombre', 'acierto_concentracion', 'en_candidatos', 'valoracion', 'nota',
    ],
    ...llamadas.map((l) => [
      l.creadoEn.toISOString(),
      l.tipo,
      l.origen,
      seguro(l.modelo),
      l.estado,
      seguro(l.nombre),
      seguro(l.marca),
      l.concentracion ?? '',
      seguro(l.candidatos.join(' | ')),
      String(l.tokensEntrada),
      String(l.tokensCacheLectura),
      String(l.tokensCacheEscritura),
      String(l.tokensSalida),
      String(l.busquedas),
      String(l.paginas),
      l.ms === null ? '' : String(l.ms),
      l.coste === null ? '' : l.coste.toFixed(6),
      seguro(l.error),
      siNo(l.aciertoMarca),
      siNo(l.aciertoNombre),
      siNo(l.aciertoConcentracion),
      siNo(l.enCandidatos),
      l.valoracion ?? '',
      seguro(l.nota),
    ]),
  ];
}

/* ------------------------------------------------------------ comparacion */

/** Dos listas (notas de un nivel, familias) enfrentadas: que comparten y que no. */
export function compararListas(existente: string[], generada: string[]) {
  const deA = new Set(existente.map(normalizar));
  const deB = new Set(generada.map(normalizar));
  return {
    comunes: generada.filter((n) => deA.has(normalizar(n))),
    soloExistente: existente.filter((n) => !deB.has(normalizar(n))),
    soloGenerada: generada.filter((n) => !deA.has(normalizar(n))),
  };
}
