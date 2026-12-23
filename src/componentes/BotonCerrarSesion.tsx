'use client';

/**
 * «Cerrar sesión» que antes da de baja los avisos de este navegador: la
 * suscripcion push es del navegador, no de la cuenta, y si se quedara viva
 * los avisos de esta cuenta seguirian llegando a quien entre despues (y la
 * politica de privacidad promete que se dan de baja al salir).
 *
 * Si no hay red o el navegador no tiene push, se cierra la sesion igual.
 */
import { useTransition } from 'react';
import { confirmar } from './Menu';
import { accionCerrarSesion } from '@/app/acciones';

async function darDeBajaAvisos(): Promise<void> {
  if (!('serviceWorker' in navigator)) return;
  const registro = await navigator.serviceWorker.getRegistration();
  const suscripcion = await registro?.pushManager?.getSubscription();
  if (!suscripcion) return;
  await fetch('/api/push', {
    method: 'DELETE',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify({ endpoint: suscripcion.endpoint }),
  }).catch(() => undefined);
  await suscripcion.unsubscribe();
}

export function BotonCerrarSesion() {
  const [saliendo, iniciar] = useTransition();

  async function salir() {
    if (!(await confirmar({ titulo: '¿Cerrar la sesión en este dispositivo?', boton: 'Cerrar sesión' }))) return;
    iniciar(async () => {
      await darDeBajaAvisos().catch(() => undefined);
      await accionCerrarSesion();
    });
  }

  return (
    <button
      type="button"
      className="fila-toque justify-center rounded-xl bg-superficie text-id-nula"
      disabled={saliendo}
      onClick={() => void salir()}
    >
      {saliendo ? 'Cerrando sesión…' : 'Cerrar sesión'}
    </button>
  );
}
