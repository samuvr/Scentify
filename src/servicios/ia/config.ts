/**
 * La IA del alta: quien puede usarla, si esta encendida y con que limites.
 *
 * Es el unico sitio que decide el permiso: `SCENTIFY_IA=1` la abre a todas las
 * cuentas, `admin` la deja solo para quien administra y cualquier otra cosa la
 * apaga. Los endpoints, servicios y pantallas lo siguen.
 */
import 'server-only';
import { esAdmin } from '../admin';

/** Que parte de la IA se le enseña a alguien en el alta. */
export interface OpcionesIa {
  foto: boolean;
  ficha: boolean;
  /** Marcar si ha acertado: solo quien administra. */
  marcas: boolean;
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

/** Dolares al dia. Con un valor que no se entiende, el de por defecto: nunca sin tope. */
function dolares(valor: string | undefined, porDefecto: number): number {
  return valor && /^\d{1,5}(?:[.,]\d{1,2})?$/.test(valor.trim())
    ? Number(valor.trim().replace(',', '.'))
    : porDefecto;
}

export function configIa() {
  const e = process.env;
  return {
    encendida: e.SCENTIFY_IA === '1' || e.SCENTIFY_IA === 'admin',
    paraTodos: e.SCENTIFY_IA === '1',
    claveClaude: e.ANTHROPIC_API_KEY?.trim() || null,
    claveSerper: e.SERPER_API_KEY?.trim() || null,
    modeloFoto: e.SCENTIFY_IA_MODELO_FOTO?.trim() || MODELO,
    modeloFicha: e.SCENTIFY_IA_MODELO_FICHA?.trim() || MODELO,
    /** Al dia y por persona. */
    topes: {
      FOTO: entero(e.SCENTIFY_IA_TOPE_FOTOS, 30),
      FICHA: entero(e.SCENTIFY_IA_TOPE_FICHAS, 10),
    },
    topesAdmin: {
      FOTO: entero(e.SCENTIFY_IA_TOPE_FOTOS_ADMIN, 600),
      FICHA: entero(e.SCENTIFY_IA_TOPE_FICHAS_ADMIN, 300),
    },
    /** Al dia y entre todos: el registro es libre, y sin esto no habria techo. */
    topeGasto: dolares(e.SCENTIFY_IA_TOPE_GASTO, 3),
    busquedas: Math.max(1, entero(e.SCENTIFY_IA_BUSQUEDAS, 6)),
    paginas: entero(e.SCENTIFY_IA_PAGINAS, 3),
  };
}

export async function puedeUsarIa(userId: string): Promise<boolean> {
  return configIa().paraTodos || esAdmin(userId);
}

/** Lo que se le enseña en el alta, o null si nada. */
export async function opcionesIa(userId: string): Promise<OpcionesIa | null> {
  const c = configIa();
  if (!c.encendida || !c.claveClaude || !(await puedeUsarIa(userId))) return null;
  return { foto: true, ficha: c.claveSerper !== null, marcas: await esAdmin(userId) };
}

/** Corta si no puede usarla. Lo llama cada servicio, no solo el endpoint. */
export async function exigirIa(userId: string, que: 'foto' | 'ficha'): Promise<void> {
  if (!(await puedeUsarIa(userId))) throw new ErrorIa('SIN_PERMISO', 'No encontrado.');
  if (!(await opcionesIa(userId))?.[que]) {
    throw new ErrorIa('APAGADA', 'La búsqueda con IA está apagada o le falta una clave.');
  }
}

/** Los de configuracion (una clave, el saldo) solo le sirven a quien administra. */
export async function mensajeDeErrorIa(error: ErrorIa, userId: string): Promise<string> {
  const interno = error.codigo === 'PROVEEDOR' || error.codigo === 'APAGADA';
  return interno && !(await esAdmin(userId))
    ? 'La IA no ha podido con esto ahora mismo. Prueba más tarde.'
    : error.message;
}
