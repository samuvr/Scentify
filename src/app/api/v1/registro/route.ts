/**
 * Registro desde la app, con el mismo codigo de invitacion que la web.
 *
 * POST { email, password, codigo, dispositivo? } → 201 { token, caducaEn, usuario }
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
  const { email, password, codigo, dispositivo } = await cuerpo(peticion, esquema);
  const resultado = await registrarUsuario(email, password, codigo, {
    conCookie: false,
    ip: ipDe((n) => peticion.headers.get(n)),
  });
  if (!resultado.ok) {
    if (resultado.motivo === 'ESPERA') demasiadosIntentos(resultado.esperar);
    const mensaje = MENSAJES_REGISTRO[resultado.motivo];
    if (resultado.motivo === 'EXISTE') throw new ErrorApi(409, 'CONFLICTO', mensaje);
    if (resultado.motivo === 'CERRADO') throw new ErrorApi(403, 'REGISTRO_CERRADO', mensaje);
    throw new ErrorApi(403, 'CODIGO_INVITACION', mensaje);
  }
  const { token, caducaEn } = await crearToken(resultado.userId, dispositivo);
  return json({ token, caducaEn, usuario: await datosDeUsuario(resultado.userId) }, 201);
});
