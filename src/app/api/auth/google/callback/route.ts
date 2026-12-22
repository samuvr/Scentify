/** La vuelta de Google: abre la sesion en la web o le pasa un codigo a la app. */
import { cookies } from 'next/headers';
import { abrirSesion, destinoTrasEntrar } from '@/servicios/auth';
import {
  codigoParaLaApp,
  COOKIE_GOOGLE,
  cuentaDeGoogle,
  identidadDeGoogle,
  leerIda,
} from '@/servicios/google';

export const dynamic = 'force-dynamic';

export async function GET(peticion: Request): Promise<Response> {
  const { origin, searchParams } = new URL(peticion.url);
  const almacen = await cookies();
  const ida = leerIda(almacen.get(COOKIE_GOOGLE)?.value);
  almacen.delete({ name: COOKIE_GOOGLE, path: '/api/auth/google' });

  const fallo = (motivo: 'cancelado' | 'error' | 'correo') =>
    redirigir(ida?.reto ? `scentify://google?error=${motivo}` : `/login?google=${motivo}`);

  // Sin la cookie, o con otro `state`, esta vuelta no la empezo este navegador.
  if (!ida || searchParams.get('state') !== ida.estado) return fallo('error');
  const codigo = searchParams.get('code');
  if (!codigo) return fallo(searchParams.get('error') === 'access_denied' ? 'cancelado' : 'error');

  try {
    const quien = await identidadDeGoogle(codigo, ida, origin);
    if (!quien) return fallo('error');
    const cuenta = await cuentaDeGoogle(quien);
    if (!cuenta.ok) return fallo('correo');

    const { userId, contrasenaAnulada } = cuenta;
    if (ida.reto) {
      const paraLaApp = codigoParaLaApp({ userId, reto: ida.reto, contrasenaAnulada });
      return redirigir(`scentify://google?codigo=${encodeURIComponent(paraLaApp)}`);
    }
    await abrirSesion(userId);
    if (contrasenaAnulada) return redirigir('/mas/cuenta?google=vinculada');
    return redirigir(await destinoTrasEntrar(userId, ida.siguiente));
  } catch (error) {
    console.error('[google]', error);
    return fallo('error');
  }
}

function redirigir(location: string): Response {
  return new Response(null, { status: 302, headers: { location, 'cache-control': 'no-store' } });
}
