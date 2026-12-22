/**
 * Ultimo paso de entrar con Google en la app (ver `servicios/google.ts`).
 *
 * POST { codigo, verificador, dispositivo? }
 *   → 201 { token, caducaEn, usuario, contrasenaAnulada }
 */
import { z } from 'zod';
import { datosDeUsuario } from '@/servicios/auth';
import { cuerpo, ErrorApi, json, publica } from '@/servicios/api-v1';
import { canjearCodigoDeApp } from '@/servicios/google';
import { crearToken } from '@/servicios/tokens';

export const dynamic = 'force-dynamic';

const esquema = z.object({
  codigo: z.string().min(1).max(2000),
  verificador: z.string().min(43).max(128),
  dispositivo: z.string().max(120).nullish(),
});

export const POST = publica(async ({ peticion }) => {
  const { codigo, verificador, dispositivo } = await cuerpo(peticion, esquema);
  const canje = canjearCodigoDeApp(codigo, verificador);
  const usuario = canje && (await datosDeUsuario(canje.userId));
  if (!usuario) {
    throw new ErrorApi(401, 'CREDENCIALES_INCORRECTAS', 'No se ha podido entrar con Google. Prueba otra vez.');
  }
  const { token, caducaEn } = await crearToken(usuario.id, dispositivo);
  return json({ token, caducaEn, usuario, contrasenaAnulada: canje.contrasenaAnulada }, 201);
});
