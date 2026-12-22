'use client';

/**
 * El perfume que se quiere, buscado por su nombre en el catalogo. Todo lo
 * demas (marca, notas, foto) sale de su ficha; si no esta, se crea.
 */
import Link from 'next/link';
import { useEffect, useState } from 'react';
import { fotoDeFicha } from '@/dominio/foto';
import { MINIMO_CARACTERES_BUSQUEDA } from '@/dominio/texto';
import { FotoFrasco } from '@/componentes/FotoFrasco';

interface Resultado {
  id: string;
  nombre: string;
  marca: string;
  concentracion: string | null;
  anioLanzamiento: number | null;
  fragranticaUrl: string | null;
  fotoEn: string | null;
  miPerfumeId: string | null;
}

export function BuscadorDeDeseo({
  inicial,
  marca,
  volverA,
}: {
  inicial: string;
  /** La marca que ya se sabe, para no volver a escribirla si hay que crear la ficha. */
  marca?: string;
  /** La pantalla del deseo, a la que se añade la ficha elegida. */
  volverA: string;
}) {
  const [nombre, setNombre] = useState(inicial);
  const [resultados, setResultados] = useState<Resultado[] | null>(null);
  const [fallo, setFallo] = useState(false);
  const buscado = nombre.trim();
  const corto = buscado.length < MINIMO_CARACTERES_BUSQUEDA;

  useEffect(() => {
    setFallo(false);
    if (corto) {
      setResultados(null);
      return;
    }
    const control = new AbortController();
    const espera = setTimeout(async () => {
      try {
        const r = await fetch(`/api/catalogo?q=${encodeURIComponent(buscado)}`, {
          signal: control.signal,
        });
        if (!r.ok) throw new Error();
        setResultados((await r.json()).resultados ?? []);
      } catch {
        if (!control.signal.aborted) setFallo(true);
      }
    }, 250);
    return () => {
      clearTimeout(espera);
      control.abort();
    };
  }, [buscado, corto]);

  const elegir = (id: string) => `${volverA}${volverA.includes('?') ? '&' : '?'}ficha=${id}`;
  const crear = `/mas/wishlist/ficha?${new URLSearchParams({
    nombre: buscado,
    ...(marca ? { marca } : {}),
    volver: volverA.split('?')[1] ?? '',
  })}`;

  return (
    <div className="space-y-4">
      <div>
        <label htmlFor="d-nombre">¿Qué perfume quieres?</label>
        <input
          id="d-nombre"
          type="search"
          autoFocus
          autoComplete="off"
          value={nombre}
          onChange={(e) => setNombre(e.target.value)}
          placeholder="Escribe el nombre"
          className="mt-1"
        />
      </div>

      {fallo ? (
        <p className="aviso-error" role="alert">
          No se ha podido buscar. Comprueba la conexión y sigue escribiendo.
        </p>
      ) : null}

      {resultados && resultados.length > 0 ? (
        <ul className="tarjeta divide-y divide-borde py-1">
          {resultados.map((r) => (
            <li key={r.id}>
              <Link href={elegir(r.id)} className="fila-toque gap-3">
                <FotoFrasco src={fotoDeFicha(r, 'miniatura')} className="h-12 w-9" />
                <span className="min-w-0 flex-1">
                  <span className="block truncate">{r.nombre}</span>
                  <span className="block truncate text-sm text-texto-tenue">
                    {[r.marca, r.concentracion, r.anioLanzamiento].filter(Boolean).join(' · ')}
                  </span>
                </span>
                {r.miPerfumeId ? <span className="text-xs text-texto-tenue">Ya lo tienes</span> : null}
              </Link>
            </li>
          ))}
        </ul>
      ) : null}

      {resultados && !corto ? (
        <div className="tarjeta space-y-3">
          <p className="text-sm text-texto-tenue">
            {resultados.length === 0
              ? `«${buscado}» todavía no está en Scentify. Añádelo con tu agente de IA y sigue desde ahí.`
              : '¿No es ninguno de estos?'}
          </p>
          <Link
            href={crear}
            className={`${resultados.length === 0 ? 'boton-primario' : 'boton-secundario'} w-full`}
          >
            Añadir «{buscado}» a Scentify
          </Link>
        </div>
      ) : null}
    </div>
  );
}
