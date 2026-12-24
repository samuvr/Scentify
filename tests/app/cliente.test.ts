/** El cliente de la API de la app: ninguna peticion se queda colgada. */
import { afterEach, beforeAll, describe, expect, it, vi } from 'vitest';
import { cargar } from './entorno-app';

vi.mock('~/sesion/token', () => ({ leerToken: async () => 'sct_prueba' }));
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
});
