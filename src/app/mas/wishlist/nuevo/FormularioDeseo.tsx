'use client';

/** Un deseo (4.5) con su perfume ya elegido: la valoracion y lo que pone el usuario. */
import { useRef, useState } from 'react';
import { useRouter } from 'next/navigation';
import { accionGuardarDeseo, accionValorarFicha, type RespuestaDeseo } from '@/app/acciones';
import type { ValoracionFicha } from '@/servicios/valorar-ficha';
import { ValoracionDeFicha } from './ValoracionDeFicha';

type Prioridad = 'EN_EL_RADAR' | 'LO_QUIERO' | 'LO_NECESITO';

export function FormularioDeseo({
  deseoId,
  fichaId,
  contextoIds: iniciales,
  contextos,
  valoracion: valoracionInicial,
  prioridad,
  precioObjetivo,
  notas,
}: {
  /** Con un deseo, lo edita en vez de crear uno nuevo. */
  deseoId: string | null;
  fichaId: string;
  contextoIds: string[];
  contextos: { id: string; nombre: string }[];
  valoracion: ValoracionFicha;
  prioridad: Prioridad;
  precioObjetivo: string | null;
  notas: string | null;
}) {
  const router = useRouter();
  const [guardando, setGuardando] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const [contextoIds, setContextoIds] = useState(iniciales);
  const [valoracion, setValoracion] = useState(valoracionInicial);
  const [valorando, setValorando] = useState(false);
  const ultima = useRef(0);

  async function cambiarContextos(ids: string[]) {
    setContextoIds(ids);
    setValorando(true);
    // Tocando varios seguidos, solo cuenta la respuesta al ultimo.
    const esta = ++ultima.current;
    try {
      const r = await accionValorarFicha(fichaId, ids);
      if (esta === ultima.current && r) setValoracion(r.valoracion);
    } catch {
      if (esta === ultima.current) setError('No se ha podido valorar otra vez. Inténtalo de nuevo.');
    } finally {
      if (esta === ultima.current) setValorando(false);
    }
  }

  async function guardar(datos: FormData) {
    setGuardando(true);
    setError(null);
    let respuesta: RespuestaDeseo;
    try {
      respuesta = await accionGuardarDeseo(deseoId, {
        fichaId,
        contextoIds,
        prioridad: String(datos.get('prioridad') ?? 'LO_QUIERO'),
        precioObjetivo: datos.get('precioObjetivo') || null,
        notas: datos.get('notas') || null,
      });
    } catch {
      setGuardando(false);
      setError('Sin conexión: no se ha guardado. Lo escrito sigue aquí.');
      return;
    }
    setGuardando(false);
    if (respuesta.ok) router.replace('/mas/wishlist');
    else setError(respuesta.error);
  }

  return (
    <form action={guardar} className="space-y-4">
      <ValoracionDeFicha
        valoracion={valoracion}
        contextos={contextos}
        contextoIds={contextoIds}
        ocupada={valorando}
        alCambiar={(ids) => void cambiarContextos(ids)}
      />
      <div>
        <label htmlFor="d-prioridad">Prioridad</label>
        <select id="d-prioridad" name="prioridad" defaultValue={prioridad} className="mt-1">
          <option value="EN_EL_RADAR">En el radar</option>
          <option value="LO_QUIERO">Lo quiero</option>
          <option value="LO_NECESITO">Lo necesito</option>
        </select>
      </div>
      <div>
        <label htmlFor="d-precio">Precio objetivo (€)</label>
        {/* Lo maximo que estoy dispuesto a pagar, no una estimacion de mercado. */}
        <input
          id="d-precio"
          name="precioObjetivo"
          type="number"
          inputMode="decimal"
          step="0.01"
          min="0"
          defaultValue={precioObjetivo ?? ''}
          className="mt-1"
        />
      </div>
      <div>
        <label htmlFor="d-notas">Notas personales</label>
        <textarea id="d-notas" name="notas" rows={3} defaultValue={notas ?? ''} className="mt-1" />
      </div>
      {error ? (
        <p className="aviso-error" role="alert">
          {error}
        </p>
      ) : null}
      <button type="submit" disabled={guardando} className="boton-primario w-full">
        {guardando ? 'Guardando…' : deseoId ? 'Guardar cambios' : 'Añadir a la wishlist'}
      </button>
    </form>
  );
}
