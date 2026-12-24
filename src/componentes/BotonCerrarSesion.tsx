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
import { accionCerrarSesion, accionCerrarTodasLasSesiones } from '@/app/acciones';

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

  async function salir(titulo: string, cerrar: () => Promise<void>) {
    if (!(await confirmar({ titulo, boton: 'Cerrar sesión' }))) return;
    iniciar(async () => {
      await darDeBajaAvisos().catch(() => undefined);
      await cerrar();
    });
  }

  return (
    <div className="space-y-2">
      <button
        type="button"
        className="fila-toque w-full justify-center rounded-xl bg-superficie text-id-nula"
        disabled={saliendo}
        onClick={() => void salir('¿Cerrar la sesión en este dispositivo?', accionCerrarSesion)}
      >
        {saliendo ? 'Cerrando sesión…' : 'Cerrar sesión'}
      </button>
      <button
        type="button"
        className="fila-toque w-full justify-center rounded-xl bg-superficie text-id-nula"
        disabled={saliendo}
        onClick={() =>
          void salir('¿Cerrar la sesión en todos los navegadores y en la app?', accionCerrarTodasLasSesiones)
        }
      >
        Cerrar sesión en todos los dispositivos
      </button>
    </div>
  );
}
