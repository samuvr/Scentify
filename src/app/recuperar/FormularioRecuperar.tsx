'use client';

import { useActionState } from 'react';
import { accionPedirRestablecimiento } from '../acciones';

export function FormularioRecuperar() {
  const [estado, accion, pendiente] = useActionState(accionPedirRestablecimiento, null);

  if (estado?.enviado) {
    return (
      <p className="aviso-hecho" role="status">
        {estado.mensaje}
      </p>
    );
  }

  return (
    <form action={accion} className="tarjeta space-y-4">
      <p className="text-sm text-texto-tenue">
        Escribe el correo de tu cuenta y te mandaremos un enlace para elegir una contraseña nueva.
      </p>
      <div>
        <label htmlFor="email">Correo</label>
        <input
          id="email"
          name="email"
          type="email"
          autoComplete="username"
          defaultValue={estado?.email}
          required
          className="mt-1"
        />
      </div>
      {estado ? <p className="aviso-error">{estado.error}</p> : null}
      <button type="submit" disabled={pendiente} className="boton-primario w-full">
        {pendiente ? 'Enviando…' : 'Mandarme el enlace'}
      </button>
    </form>
  );
}
