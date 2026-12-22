/**
 * Datos que salen del servidor y tienen que volver intactos: van firmados
 * (HMAC con `AUTH_SECRET`) y caducan. Cada uso lleva su `proposito` dentro de
 * la firma, para que lo sellado para una cosa no valga para otra. No van
 * cifrados: quien los lleva puede leerlos.
 */
import 'server-only';
import { createHmac, timingSafeEqual } from 'node:crypto';

export type Proposito = 'google-ida' | 'google-app';

function firma(proposito: Proposito, carga: string): Buffer {
  const secreto = process.env.AUTH_SECRET;
  if (!secreto) throw new Error('Falta AUTH_SECRET.');
  return createHmac('sha256', secreto).update(`sello:${proposito}:${carga}`).digest();
}

export function sellar(proposito: Proposito, datos: object, duracionMs: number): string {
  const carga = Buffer.from(
    JSON.stringify({ datos, expira: Date.now() + duracionMs }),
  ).toString('base64url');
  return `${carga}.${firma(proposito, carga).toString('base64url')}`;
}

/** Lo sellado, o null si no es nuestro, es de otra cosa o ha caducado. */
export function abrirSello<T>(proposito: Proposito, sello: string | null | undefined): T | null {
  const [carga, recibida, sobra] = (sello ?? '').split('.');
  if (!carga || !recibida || sobra !== undefined) return null;
  const esperada = firma(proposito, carga);
  const suya = Buffer.from(recibida, 'base64url');
  if (suya.length !== esperada.length || !timingSafeEqual(suya, esperada)) return null;
  const { datos, expira } = JSON.parse(Buffer.from(carga, 'base64url').toString()) as {
    datos: T;
    expira: number;
  };
  return expira > Date.now() ? datos : null;
}
