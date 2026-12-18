/**
 * Esquemas de entrada, compartidos por las acciones de la web y la API de la
 * app nativa (`/api/v1`): lo que vale en una vale en la otra.
 *
 * Son zod puro, sin nada del servidor, asi que la app tambien puede usarlos
 * para validar antes de mandar.
 */
import { z } from 'zod';

export const esquemaRegistro = z.object({
  email: z.string().trim().email('Ese correo no es válido.').max(200),
  password: z
    .string()
    .min(8, 'La contraseña necesita al menos 8 caracteres.')
    .max(200, 'La contraseña es demasiado larga.'),
  codigo: z.string().trim().min(1, 'Falta el código de invitación.').max(200),
});

export const MENSAJES_REGISTRO = {
  CERRADO: 'El registro está cerrado.',
  CODIGO: 'El código de invitación no es correcto.',
  EXISTE: 'Ya hay una cuenta con ese correo. Entra con tu contraseña.',
} as const;
