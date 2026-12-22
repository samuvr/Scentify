'use client';

import { useActionState } from 'react';
import { accionBorrarCuenta } from '../../acciones';

/** Sin contraseña (cuenta solo de Google) se confirma escribiendo el correo. */
export function FormularioBorrarCuenta({ conContrasena }: { conContrasena: boolean }) {
  const [error, accion, pendiente] = useActionState(accionBorrarCuenta, null);

  return (
    <form action={accion} className="space-y-3">
      <div>
        <input type="hidden" name="con" value={conContrasena ? 'contrasena' : 'correo'} />
        <label htmlFor="confirmacion">
          {conContrasena ? 'Tu contraseña' : 'Escribe tu correo para confirmar'}
        </label>
        <input
          id="confirmacion"
          name="confirmacion"
          type={conContrasena ? 'password' : 'email'}
          autoComplete={conContrasena ? 'current-password' : 'off'}
          required
          className="mt-1"
        />
      </div>
      <label className="flex items-start gap-3 text-sm">
        <input type="checkbox" name="confirmo" value="si" required className="mt-0.5 h-5 w-5 shrink-0" />
        <span>Entiendo que se borra todo y que no se puede deshacer.</span>
      </label>
      {error ? (
        <p className="aviso-error" role="alert">
          {error}
        </p>
      ) : null}
      <button type="submit" disabled={pendiente} className="boton-secundario w-full text-red-300">
        {pendiente ? 'Borrando…' : 'Borrar mi cuenta'}
      </button>
    </form>
  );
}
