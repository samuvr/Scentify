/** GET → { ia: { foto, ficha } | null }: que parte de la IA se enseña en el alta. */
import { conSesion, json } from '@/servicios/api-v1';
import { opcionesIa } from '@/servicios/ia/config';

export const dynamic = 'force-dynamic';

export const GET = conSesion(async ({ userId }) => {
  const o = await opcionesIa(userId);
  return json({ ia: o ? { foto: o.foto, ficha: o.ficha } : null });
});
