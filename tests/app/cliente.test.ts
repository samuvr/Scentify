/** El cliente de la API de la app: ninguna peticion se queda colgada. */
import { afterEach, beforeAll, describe, expect, it, vi } from 'vitest';
import { cargar } from './entorno-app';

const llavero = vi.hoisted(() => ({ token: 'sct_prueba', porCerrar: [] as string[] }));
vi.mock('~/sesion/token', () => ({
  leerToken: async () => llavero.token,
  leerPorCerrar: async () => llavero.porCerrar,
  guardarPorCerrar: async (t: string[]) => void (llavero.porCerrar = t),
}));
vi.mock('~/ubicacion/ubicacion', () => ({ cabeceraUbicacion: async () => null }));

/** Cabeceras y medio cuerpo, y luego nada. */
const aMedias = (estado: number) =>
  new Response(
    new ReadableStream({ start: (c) => c.enqueue(new TextEncoder().encode('{"a":')) }),
    { status: estado },
  );

describe('cliente de la API de la app', () => {
  let cliente: any;
  beforeAll(async () => {
    vi.stubEnv('EXPO_PUBLIC_API_URL', 'https://ejemplo.com');
    cliente = await cargar('~/api/cliente');
  });
  afterEach(() => vi.unstubAllGlobals());

  it('una respuesta que se corta a medias acaba como «sin conexión»', async () => {
    vi.stubGlobal('fetch', async () => aMedias(200));
    await expect(cliente.api('GET', '/hoy', undefined, 50)).rejects.toMatchObject({ codigo: 'SIN_CONEXION' });
  });

  it('si no contesta, también', async () => {
    vi.stubGlobal('fetch', () => new Promise(() => undefined));
    await expect(cliente.api('GET', '/hoy', undefined, 50)).rejects.toMatchObject({ codigo: 'SIN_CONEXION' });
  });

  it('un error que se corta a medias conserva su estado', async () => {
    vi.stubGlobal('fetch', async () => aMedias(503));
    await expect(cliente.api('GET', '/hoy', undefined, 50)).rejects.toMatchObject({
      estado: 503,
      codigo: 'ERROR_INTERNO',
    });
  });

  it('lee las respuestas, las vacías y los errores de siempre', async () => {
    const perdida = vi.fn();
    cliente.cuandoSePierdaLaSesion(perdida);
    vi.stubGlobal('fetch', async () => Response.json({ a: 1 }));
    expect(await cliente.api('GET', '/hoy')).toEqual({ a: 1 });
    vi.stubGlobal('fetch', async () => new Response(null, { status: 204 }));
    expect(await cliente.api('DELETE', '/usos/1')).toBeUndefined();
    expect(perdida).not.toHaveBeenCalled();
    vi.stubGlobal('fetch', async () =>
      Response.json({ error: { codigo: 'NO_AUTENTICADO', mensaje: 'Entra.' } }, { status: 401 }),
    );
    await expect(cliente.api('GET', '/hoy')).rejects.toMatchObject({ estado: 401, message: 'Entra.' });
    expect(perdida).toHaveBeenCalledOnce();
  });

  it('un 401 de la sesión anterior no echa a quien ha vuelto a entrar', async () => {
    const perdida = vi.fn();
    cliente.cuandoSePierdaLaSesion(perdida);
    vi.stubGlobal('fetch', async () => {
      llavero.token = 'sct_nueva';
      return Response.json({ error: { codigo: 'NO_AUTENTICADO', mensaje: 'Entra.' } }, { status: 401 });
    });
    await expect(cliente.api('GET', '/hoy')).rejects.toMatchObject({ estado: 401 });
    expect(perdida).not.toHaveBeenCalled();
  });

  it('salir sin red aparta el token, y se cierra al volver la red', async () => {
    const { cerrarOApartar, cerrarPendientes } = await cargar('~/sesion/por-cerrar');
    vi.stubGlobal('fetch', async () => {
      throw new TypeError('sin red');
    });
    await cerrarOApartar('sct_vieja', 50);
    await cerrarPendientes();
    expect(llavero.porCerrar).toEqual(['sct_vieja']);
    const pedido = vi.fn(async (_url: string, _init: RequestInit) => new Response(null, { status: 204 }));
    vi.stubGlobal('fetch', pedido);
    await cerrarPendientes();
    expect(llavero.porCerrar).toEqual([]);
    expect(pedido.mock.calls[0]![1]).toMatchObject({
      method: 'DELETE',
      headers: { authorization: 'Bearer sct_vieja' },
    });
  });
});
