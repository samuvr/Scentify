/**
 * La IA del alta: quien puede usarla, si esta encendida y con que limites.
 *
 * Es el unico sitio que decide el permiso. Ahora solo quien administra; para
 * abrirla a todos basta con cambiar `puedeUsarIa`, y todos los endpoints,
 * servicios y pantallas lo siguen.
 */
import 'server-only';
import { esAdmin } from '../admin';

/** Que parte de la IA se le enseña a alguien en el alta. */
export interface OpcionesIa {
  foto: boolean;
  ficha: boolean;
}

export type CodigoErrorIa =
  | 'SIN_PERMISO'
  | 'APAGADA'
  | 'TOPE'
  | 'NO_ENCONTRADO'
  | 'RECHAZADA'
  | 'TIEMPO'
  | 'PROVEEDOR';

const ESTADO_HTTP: Record<CodigoErrorIa, number> = {
  // Para quien no tiene permiso, no existe.
  SIN_PERMISO: 404,
  APAGADA: 503,
  TOPE: 429,
  NO_ENCONTRADO: 422,
  RECHAZADA: 422,
  TIEMPO: 504,
  PROVEEDOR: 502,
};

/** Un fallo que se le puede enseñar tal cual a quien da de alta. */
export class ErrorIa extends Error {
  constructor(
    readonly codigo: CodigoErrorIa,
    mensaje: string,
  ) {
    super(mensaje);
  }

  get estadoHttp(): number {
    return ESTADO_HTTP[this.codigo];
  }
}

const MODELO = 'claude-haiku-5-5';

/** Un entero de una variable de entorno, o el de por defecto si no lo es. */
function entero(valor: string | undefined, porDefecto: number): number {
  return valor && /^\d{1,6}$/.test(valor.trim()) ? Number(valor.trim()) : porDefecto;
}

export function configIa() {
  const e = process.env;
  return {
    encendida: e.SCENTIFY_IA === '1',
    claveClaude: e.ANTHROPIC_API_KEY?.trim() || null,
    claveSerper: e.SERPER_API_KEY?.trim() || null,
    modeloFoto: e.SCENTIFY_IA_MODELO_FOTO?.trim() || MODELO,
    modeloFicha: e.SCENTIFY_IA_MODELO_FICHA?.trim() || MODELO,
    topes: {
      FOTO: entero(e.SCENTIFY_IA_TOPE_FOTOS, 600),
      FICHA: entero(e.SCENTIFY_IA_TOPE_FICHAS, 300),
    },
    busquedas: Math.max(1, entero(e.SCENTIFY_IA_BUSQUEDAS, 6)),
    paginas: entero(e.SCENTIFY_IA_PAGINAS, 3),
  };
}

export async function puedeUsarIa(userId: string): Promise<boolean> {
  return esAdmin(userId);
}

/** Lo que se le enseña en el alta, o null si nada. */
export async function opcionesIa(userId: string): Promise<OpcionesIa | null> {
  const c = configIa();
  if (!c.encendida || !c.claveClaude || !(await puedeUsarIa(userId))) return null;
  return { foto: true, ficha: c.claveSerper !== null };
}

/** Corta si no puede usarla. Lo llama cada servicio, no solo el endpoint. */
export async function exigirIa(userId: string, que: keyof OpcionesIa): Promise<void> {
  if (!(await puedeUsarIa(userId))) throw new ErrorIa('SIN_PERMISO', 'No encontrado.');
  if (!(await opcionesIa(userId))?.[que]) {
    throw new ErrorIa('APAGADA', 'La búsqueda con IA está apagada o le falta una clave.');
  }
}
