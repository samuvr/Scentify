/**
 * Seccion 10.4 — Tarea programada del recordatorio diario.
 *
 * La dispara el cron de Vercel (ver vercel.json). Se protege con CRON_SECRET
 * porque es una ruta publica: sin cabecera valida, 401.
 *
 * El cron es diario, no horario, porque el plan Hobby rechaza el despliegue
 * entero si correria mas de una vez al dia. Basta: `enviarRecordatoriosPendientes`
 * envia cuando la hora local ya ha pasado la configurada, no cuando coincide
 * con ella, asi que una sola pasada al final del dia cubre cualquier hora
 * anterior.
 *
 * Es idempotente: si el cron se ejecuta dos veces el mismo dia, el segundo
 * intento no envia nada.
 */
import { NextResponse } from 'next/server';
import { enviarRecordatoriosPendientes, limpiarRecordatoriosViejos } from '@/servicios/recordatorio';
import { limpiarClimaViejo } from '@/servicios/clima';
import { comprobarRecibos } from '@/servicios/push-app';
import { borrarTokensCaducados } from '@/servicios/tokens';
import { limpiarIntentosViejos } from '@/servicios/intentos';
import { limpiarEnlacesCaducados } from '@/servicios/recuperar-clave';

export const dynamic = 'force-dynamic';
/** Lo mismo que espera el workflow horario, con margen. */
export const maxDuration = 230;

function autorizado(peticion: Request): boolean {
  const esperado = process.env.CRON_SECRET;
  if (!esperado) return false;
  // Vercel manda `Authorization: Bearer <CRON_SECRET>` en sus crons.
  return peticion.headers.get('authorization') === `Bearer ${esperado}`;
}

export async function GET(peticion: Request) {
  if (!autorizado(peticion)) {
    return NextResponse.json({ error: 'No autorizado' }, { status: 401 });
  }

  // Antes de enviar: las sesiones caducadas (y con ellas sus tokens de
  // avisos) y los recibos de la pasada anterior, para no escribir a moviles
  // que ya se sabe que no estan.
  await borrarTokensCaducados();
  const recibos = await comprobarRecibos();
  const resultado = await enviarRecordatoriosPendientes();
  await limpiarRecordatoriosViejos();
  // De paso, los intentos fallidos de entrar que ya no cuentan y los enlaces
  // de restablecer la contraseña ya caducados.
  await limpiarIntentosViejos();
  await limpiarEnlacesCaducados();
  await limpiarClimaViejo();
  return NextResponse.json({ ...resultado, recibos });
}
