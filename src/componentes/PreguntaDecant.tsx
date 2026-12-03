'use client';

/**
 * «¿Se ha acabado?» tras usar un decant.
 *
 * Va en la tarjeta del uso, en Hoy y en el dia del calendario: todos los
 * caminos de registro (un toque, «Me lo pongo», el formulario completo, la
 * cola sin conexion al sincronizar) acaban enseñando ahi el uso. Con «Sí», el
 * decant pasa a gastado y deja de sugerirse; se puede deshacer en el momento
 * o reactivar despues desde su ficha.
 *
 * «Todavía no» solo esconde la pregunta de ese uso, en este navegador: no hay
 * nada que guardar, y el siguiente uso volvera a preguntar.
 */
import { useEffect, useState, useTransition } from 'react';
import { accionMarcarDecant } from '@/app/acciones';
import type { EstadoPerfume } from '@/dominio/tipos';

const clave = (usoId: string) => `scentify-decant-sigue:${usoId}`;

function yaContestado(usoId: string): boolean {
  try {
    return localStorage.getItem(clave(usoId)) === '1';
  } catch {
    return false;
  }
}

export function PreguntaDecant({
  usoId,
  perfumeId,
  estado,
}: {
  usoId: string;
  perfumeId: string;
  estado: EstadoPerfume;
}) {
  // Hasta leer el navegador no se sabe si ya se contesto: mejor no enseñarla
  // un instante y quitarla, que es lo que se ve como un parpadeo.
  const [sigue, setSigue] = useState<boolean | null>(null);
  /** Marcado como acabado desde esta tarjeta: es donde tiene sentido «Deshacer». */
  const [acabadoAqui, setAcabadoAqui] = useState(false);
  const [error, setError] = useState(false);
  const [enviando, iniciar] = useTransition();

  useEffect(() => setSigue(yaContestado(usoId)), [usoId]);

  function marcar(gastado: boolean) {
    setError(false);
    const datos = new FormData();
    datos.set('perfumeId', perfumeId);
    datos.set('gastado', gastado ? '1' : '0');
    iniciar(async () => {
      try {
        await accionMarcarDecant(datos);
        setAcabadoAqui(gastado);
      } catch {
        setError(true);
      }
    });
  }

  function todaviaNo() {
    try {
      localStorage.setItem(clave(usoId), '1');
    } catch {
      // Sin almacenamiento, se esconde hasta recargar.
    }
    setSigue(true);
  }

  const aviso = error ? (
    <p role="alert" className="aviso-error">
      No se ha podido guardar: no hay conexión. Vuelve a tocarlo en un rato.
    </p>
  ) : null;

  if (estado === 'DECANT_GASTADO') {
    if (!acabadoAqui) return null;
    return (
      <div className="flex items-center justify-between gap-3 border-t border-borde/70 pt-3 text-sm">
        <p role="status">Decant acabado: ya no te lo sugeriré.</p>
        <button
          type="button"
          disabled={enviando}
          onClick={() => marcar(false)}
          className="boton-fantasma shrink-0 px-2 text-sm"
        >
          Deshacer
        </button>
        {aviso}
      </div>
    );
  }

  if (estado !== 'DECANT' || sigue !== false) return null;

  return (
    <div className="space-y-2 border-t border-borde/70 pt-3">
      <p className="text-sm font-medium text-texto-tenue">¿Se ha acabado el decant?</p>
      <div className="flex gap-2">
        <button
          type="button"
          disabled={enviando}
          aria-busy={enviando}
          onClick={() => marcar(true)}
          className="boton-secundario flex-1 text-sm"
        >
          Sí, se ha acabado
        </button>
        <button
          type="button"
          disabled={enviando}
          onClick={todaviaNo}
          className="boton-fantasma flex-1 text-sm"
        >
          Todavía no
        </button>
      </div>
      {aviso}
    </div>
  );
}
