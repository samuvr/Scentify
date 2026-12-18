/** Ayudas para llamar a las rutas de `/api/v1` en los tests, sin servidor. */
// eslint-disable-next-line @typescript-eslint/no-explicit-any
type Manejador = (p: Request, c: { params: Promise<any> }) => Promise<Response>;

export async function llamar(
  manejador: Manejador,
  {
    metodo = 'GET',
    ruta = '/api/v1/x',
    token,
    cuerpo,
    params = {},
  }: {
    metodo?: string;
    ruta?: string;
    token?: string;
    cuerpo?: unknown;
    params?: Record<string, string>;
  } = {},
): Promise<{ estado: number; datos: any }> {
  const peticion = new Request(`http://localhost${ruta}`, {
    method: metodo,
    headers: {
      ...(token ? { authorization: `Bearer ${token}` } : {}),
      ...(cuerpo !== undefined ? { 'content-type': 'application/json' } : {}),
    },
    body: cuerpo === undefined ? undefined : typeof cuerpo === 'string' ? cuerpo : JSON.stringify(cuerpo),
  });
  const respuesta = await manejador(peticion, { params: Promise.resolve(params) });
  const texto = await respuesta.text();
  return { estado: respuesta.status, datos: texto ? JSON.parse(texto) : null };
}
