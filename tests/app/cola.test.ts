/** La cola sin conexion de la app: lo ultimo que se toca es lo que queda. */
import { beforeEach, describe, expect, it, vi } from 'vitest';
import { cargar } from './entorno-app';

class ErrorApi extends Error {
  constructor(
    readonly estado: number,
    readonly codigo: string,
  ) {
    super(codigo);
  }
}
const sinRed = () => new ErrorApi(0, 'SIN_CONEXION');

const { api } = vi.hoisted(() => ({ api: vi.fn() }));
vi.mock('~/api/cliente', () => ({ api, ErrorApi }));
vi.mock('~/sesion/token', () => ({ leerToken: async () => 'sct_prueba' }));
vi.mock('~/datos/consultas', () => ({ invalidarTrasUso: () => undefined }));

const valorar = (n: number) => ({
  id: 'completar-u1-valoracionDia',
  metodo: 'PATCH',
  ruta: '/usos/u1',
  cuerpo: { valoracionDia: n },
  descripcion: 'Completar un registro',
});

describe('cola sin conexión de la app', () => {
  let cola: any;
  /** Lo que ha guardado el servidor, en orden. */
  let recibido: number[];
  const recibir = async (_m: string, _r: string, cuerpo: { valoracionDia: number }) => {
    recibido.push(cuerpo.valoracionDia);
  };

  beforeEach(async () => {
    recibido = [];
    api.mockReset().mockImplementation(recibir);
    cola = await cargar('~/datos/cola');
    await cola.olvidarCola();
  });

  it('corregir con red algo pendiente no deja que lo viejo llegue después', async () => {
    api.mockRejectedValueOnce(sinRed());
    expect(await cola.enviarOEncolar(valorar(2))).toEqual({ encolado: true });
    expect((await cola.enviarOEncolar(valorar(5))).encolado).toBe(false);
    await cola.vaciarCola();
    expect(recibido).toEqual([2, 5]);
  });

  it('sin red, corregir sustituye lo pendiente', async () => {
    api.mockRejectedValue(sinRed());
    await cola.enviarOEncolar(valorar(2));
    await cola.enviarOEncolar(valorar(5));
    await cola.vaciarCola();
    api.mockReset().mockImplementation(recibir);
    await cola.vaciarCola();
    expect(recibido).toEqual([5]);
  });

  it('un cambio que entra mientras se envía el anterior sigue pendiente', async () => {
    api.mockRejectedValueOnce(sinRed());
    await cola.enviarOEncolar(valorar(1));

    let terminar!: () => void;
    const enviando = new Promise<void>((r) => (terminar = r));
    api
      // El envio del 1 se queda a medias; mientras, el 4 entra en la cola.
      .mockImplementationOnce(async (m, r, c) => {
        await enviando;
        await recibir(m, r, c);
      })
      .mockImplementationOnce(async () => {
        throw sinRed();
      });
    const vaciado = cola.vaciarCola();
    const nuevo = cola.enviarOEncolar(valorar(4));
    terminar();
    await vaciado;
    await nuevo;
    await cola.vaciarCola();
    expect(recibido.at(-1)).toBe(4);
  });

  it('dice si antes había otra cuenta en el móvil, y tira lo suyo', async () => {
    expect(await cola.asignarCola('ana')).toBe(false);
    expect(await cola.asignarCola('ana')).toBe(false);
    api.mockRejectedValueOnce(sinRed());
    await cola.enviarOEncolar(valorar(3));
    expect(await cola.asignarCola('luis')).toBe(true);
    await cola.vaciarCola();
    expect(recibido).toEqual([]);
  });
});
