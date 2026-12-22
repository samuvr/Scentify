/**
 * Empieza la entrada con Google: deja la cookie de ida y manda a Google.
 *
 * ?siguiente=  a donde volver despues (solo rutas de esta web)
 * ?reto=       la app: SHA-256 en base64url de su secreto. La vuelta va a la
 *              app y no a la web.
 */
import { cookies } from 'next/headers';
import { destinoSeguro } from '@/dominio/navegacion';
import {
  COOKIE_GOOGLE,
  DURACION_IDA_MS,
  empezarConGoogle,
  esReto,
  googleDisponible,
} from '@/servicios/google';

export const dynamic = 'force-dynamic';

export async function GET(peticion: Request): Promise<Response> {
  const { origin, searchParams } = new URL(peticion.url);
  const reto = searchParams.get('reto');
  const siguiente = searchParams.get('siguiente');
  if (!googleDisponible() || (reto !== null && !esReto(reto))) {
    return redirigir(reto === null ? '/login?google=error' : 'scentify://google?error=error');
  }
  const { url, cookie } = empezarConGoogle(origin, {
    siguiente: siguiente ? destinoSeguro(siguiente) : undefined,
    reto: reto ?? undefined,
  });
  (await cookies()).set(COOKIE_GOOGLE, cookie, {
    httpOnly: true,
    // Lax y no strict: a la vuelta se llega desde Google.
    sameSite: 'lax',
    secure: process.env.NODE_ENV === 'production',
    path: '/api/auth/google',
    maxAge: DURACION_IDA_MS / 1000,
  });
  return redirigir(url);
}

function redirigir(location: string): Response {
  return new Response(null, { status: 302, headers: { location, 'cache-control': 'no-store' } });
}
