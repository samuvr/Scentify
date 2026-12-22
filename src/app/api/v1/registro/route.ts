/**
 * Registro desde la app, libre como en la web.
 *
 * POST { email, password, dispositivo? } → 201 { token, caducaEn, usuario }
 */
import { z } from 'zod';
import { esquemaRegistro, MENSAJES_REGISTRO } from '@/dominio/esquemas';
import { datosDeUsuario, registrarUsuario } from '@/servicios/auth';
import { cuerpo, demasiadosIntentos, ErrorApi, json, publica } from '@/servicios/api-v1';
import { ipDe } from '@/servicios/intentos';
import { crearToken } from '@/servicios/tokens';

export const dynamic = 'force-dynamic';

const esquema = esquemaRegistro.extend({ dispositivo: z.string().max(120).nullish() });

export const POST = publica(async ({ peticion }) => {
  const { email, password, dispositivo } = await cuerpo(peticion, esquema);
  const resultado = await registrarUsuario(email, password, {
    conCookie: false,
    ip: ipDe((n) => peticion.headers.get(n)),
  });
  if (!resultado.ok) {
    if (resultado.motivo === 'ESPERA') demasiadosIntentos(resultado.esperar);
    throw new ErrorApi(409, 'CONFLICTO', MENSAJES_REGISTRO.EXISTE);
  }
  const { token, caducaEn } = await crearToken(resultado.userId, dispositivo);
  return json({ token, caducaEn, usuario: await datosDeUsuario(resultado.userId) }, 201);
});
