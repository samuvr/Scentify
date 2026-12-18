'use client';

import { useActionState } from 'react';
import { accionRestablecerClave } from '../acciones';

export function FormularioRestablecer({ token }: { token: string }) {
  const [error, accion, pendiente] = useActionState(accionRestablecerClave, null);

  return (
    <form action={accion} className="tarjeta space-y-4">
      <input type="hidden" name="token" value={token} />
      {/* Para que el gestor de contraseñas sepa de que cuenta es. */}
      <input type="text" name="usuario" autoComplete="username" hidden readOnly />
      <div>
        <label htmlFor="password">Contraseña nueva</label>
        <input
          id="password"
          name="password"
          type="password"
          autoComplete="new-password"
          minLength={8}
          required
          className="mt-1"
        />
        <p className="mt-1 text-xs text-texto-tenue">Al menos 8 caracteres.</p>
      </div>
      <div>
        <label htmlFor="repetida">Repítela</label>
        <input
          id="repetida"
          name="repetida"
          type="password"
          autoComplete="new-password"
          minLength={8}
          required
          className="mt-1"
        />
      </div>
      {error ? <p className="aviso-error">{error}</p> : null}
      <p className="text-xs text-texto-tenue">
        Al cambiarla se cerrará la sesión en todos tus dispositivos, también en la app.
      </p>
      <button type="submit" disabled={pendiente} className="boton-primario w-full">
        {pendiente ? 'Guardando…' : 'Cambiar la contraseña'}
      </button>
    </form>
  );
}
