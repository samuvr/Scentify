'use client';

/**
 * Importacion con previsualizacion y validacion ANTES de confirmar, y
 * restauracion de la copia completa, que es destructiva y se confirma escribiendo.
 */
import { useState } from 'react';
import { useRouter } from 'next/navigation';
import {
  accionImportar,
  accionPrevisualizarImportacion,
  accionRestaurarCopia,
} from '@/app/acciones';
import type { CambiosCategorizacion, ModoDuplicados } from '@/dominio/csv';
import type { PrevisualizacionImportacion } from '@/servicios/datos';

const OPCIONES_DUPLICADOS: { modo: ModoDuplicados; texto: string }[] = [
  { modo: 'omitir', texto: 'Omitirlos, no tocar nada' },
  { modo: 'actualizar', texto: 'Actualizar sus contextos, estaciones y momentos' },
  { modo: 'duplicar', texto: 'Darlos de alta otra vez como otro frasco' },
];

const EJES: { clave: keyof CambiosCategorizacion; titulo: string }[] = [
  { clave: 'estaciones', titulo: 'Estaciones' },
  { clave: 'momentos', titulo: 'Momentos' },
  { clave: 'contextos', titulo: 'Contextos' },
];

/** «Estaciones: −VERANO +INVIERNO · Contextos: +Oficina», o nada si no cambia. */
function describirCambios(cambios: CambiosCategorizacion): string {
  return EJES.map(({ clave, titulo }) => {
    const { quitar, anadir } = cambios[clave];
    const partes = [...quitar.map((v) => `−${v}`), ...anadir.map((v) => `+${v}`)];
    return partes.length ? `${titulo}: ${partes.join(' ')}` : null;
  })
    .filter(Boolean)
    .join(' · ');
}

export function PanelDatos() {
  const router = useRouter();
  const [csv, setCsv] = useState('');
  const [previa, setPrevia] = useState<PrevisualizacionImportacion | null>(null);
  const [modo, setModo] = useState<ModoDuplicados>('omitir');
  const [resumen, setResumen] = useState<string | null>(null);
  const [trabajando, setTrabajando] = useState(false);

  const [confirmacion, setConfirmacion] = useState('');
  const [errorCopia, setErrorCopia] = useState<string | null>(null);

  async function leerFichero(fichero: File | undefined, destino: (t: string) => void) {
    if (!fichero) return;
    destino(await fichero.text());
  }

  async function previsualizar() {
    setTrabajando(true);
    setResumen(null);
    setPrevia(await accionPrevisualizarImportacion(csv));
    setTrabajando(false);
  }

  async function confirmarImportacion() {
    setTrabajando(true);
    const resultado = await accionImportar(csv, modo);
    setTrabajando(false);
    setPrevia(null);
    setCsv('');
    setResumen(
      `Importados ${resultado.creados}. Actualizados: ${resultado.actualizados}. ` +
        `Omitidos por duplicado: ${resultado.omitidos}.` +
        (resultado.errores.length ? ` Con error: ${resultado.errores.length}.` : ''),
    );
    router.refresh();
  }

  async function restaurar(json: string) {
    setTrabajando(true);
    const resultado = await accionRestaurarCopia(json);
    setTrabajando(false);
    if (resultado.ok) {
      setErrorCopia(null);
      setConfirmacion('');
      setResumen('Copia restaurada.');
      router.refresh();
    } else {
      setErrorCopia(resultado.error ?? 'No se ha podido restaurar.');
    }
  }

  return (
    <>
      <section className="tarjeta space-y-3">
        <h2 className="font-semibold">Importar colección desde CSV</h2>
        <p className="text-sm text-texto-tenue">
          Columnas obligatorias: <code>nombre</code>, <code>marca</code>, <code>contextos</code>,{' '}
          <code>estaciones</code> y <code>momentos</code>. Las listas se separan con punto y coma.
          Se ve todo antes de confirmar.
        </p>

        <input
          type="file"
          accept=".csv,text/csv"
          onChange={(e) => leerFichero(e.target.files?.[0], setCsv)}
          className="text-sm"
          aria-label="Fichero CSV"
        />
        <textarea
          rows={4}
          placeholder="…o pega aquí el CSV"
          value={csv}
          onChange={(e) => setCsv(e.target.value)}
        />
        <button
          type="button"
          disabled={!csv.trim() || trabajando}
          onClick={previsualizar}
          className="boton-secundario w-full"
        >
          Previsualizar
        </button>

        {previa ? (
          <div className="space-y-3 border-t border-borde pt-3">
            <p className="text-sm">
              <strong>{previa.filas.length}</strong> filas válidas
              {previa.errores.length > 0 ? ` · ${previa.errores.length} con error` : ''}
              {previa.duplicados.length > 0 ? ` · ${previa.duplicados.length} ya en colección` : ''}
            </p>

            {previa.errores.length > 0 ? (
              <ul className="aviso-error space-y-1">
                {previa.errores.slice(0, 10).map((e) => (
                  <li key={`${e.linea}-${e.motivo}`}>
                    Línea {e.linea}: {e.motivo}
                  </li>
                ))}
              </ul>
            ) : null}

            {previa.contextosDesconocidos.length > 0 ? (
              <p className="aviso-atencion">
                Contextos que no existen: {previa.contextosDesconocidos.join(', ')}. Créalos antes
                de importar, o corrige esas filas.
              </p>
            ) : null}
            {previa.cabecerasDesconocidas.length > 0 ? (
              <p className="text-sm text-texto-tenue">
                Columnas ignoradas: {previa.cabecerasDesconocidas.join(', ')}.
              </p>
            ) : null}

            {previa.filas.length > 0 ? (
              <div className="tabla-scroll">
                <table className="w-full min-w-[30rem] text-left text-sm">
                  <thead className="text-texto-tenue">
                    <tr>
                      <th className="py-1 pr-3">Nombre</th>
                      <th className="py-1 pr-3">Marca</th>
                      <th className="py-1 pr-3">Estado</th>
                      <th className="py-1">Contextos</th>
                    </tr>
                  </thead>
                  <tbody>
                    {previa.filas.slice(0, 8).map((f) => (
                      <tr key={`${f.nombre}-${f.marca}`} className="border-t border-borde">
                        <td className="py-1 pr-3">{f.nombre}</td>
                        <td className="py-1 pr-3">{f.marca}</td>
                        <td className="py-1 pr-3">{f.estado === 'LO_TENGO' ? 'Lo tengo' : f.estado === 'LO_TUVE' ? 'Lo tuve' : 'Muestra'}</td>
                        <td className="py-1">{f.contextos.join(', ') || '—'}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
                {previa.filas.length > 8 ? (
                  <p className="pt-1 text-xs text-texto-tenue">
                    …y {previa.filas.length - 8} más.
                  </p>
                ) : null}
              </div>
            ) : null}

            {previa.duplicados.length > 0 ? (
              <fieldset className="space-y-2">
                <legend className="text-sm font-medium">
                  Los {previa.duplicados.length} que ya están en la colección:
                </legend>
                {OPCIONES_DUPLICADOS.map((o) => (
                  <label key={o.modo} className="flex items-center gap-3 text-sm">
                    <input
                      type="radio"
                      name="modo-duplicados"
                      value={o.modo}
                      checked={modo === o.modo}
                      onChange={() => setModo(o.modo)}
                      className="h-5 w-5"
                    />
                    {o.texto}
                  </label>
                ))}
              </fieldset>
            ) : null}

            {modo === 'actualizar' && previa.actualizaciones.length > 0 ? (
              <div className="space-y-1 text-sm">
                <p className="text-texto-tenue">
                  Con cambios: {previa.actualizaciones.filter((a) => a.cambios).length} · sin
                  cambios: {previa.actualizaciones.filter((a) => !a.cambios).length}. Del resto del
                  frasco solo cambia lo que venga relleno, y a la ficha solo se le añade lo que le
                  falte.
                </p>
                <ul className="space-y-1">
                  {previa.actualizaciones
                    .filter((a) => a.cambios)
                    .map((a) => (
                      <li key={a.linea} className="border-t border-borde pt-1">
                        <strong>{a.nombre}</strong> · {a.marca}
                        {a.frascos > 1 ? ` (${a.frascos} frascos)` : ''}
                        <br />
                        <span className="text-texto-tenue">
                          {a.cambios ? describirCambios(a.cambios) : ''}
                        </span>
                      </li>
                    ))}
                </ul>
              </div>
            ) : null}

            <button
              type="button"
              disabled={
                previa.filas.length === 0 ||
                trabajando ||
                (modo === 'omitir' && previa.filas.length === previa.duplicados.length)
              }
              onClick={confirmarImportacion}
              className="boton-primario w-full"
            >
              {modo === 'omitir' && previa.duplicados.length > 0
                ? `Importar ${previa.filas.length - previa.duplicados.length} perfumes nuevos`
                : modo === 'actualizar' && previa.duplicados.length > 0
                  ? `Importar ${previa.filas.length - previa.duplicados.length} y actualizar ${previa.duplicados.length}`
                  : `Importar ${previa.filas.length} perfumes`}
            </button>
          </div>
        ) : null}

        {resumen ? <p className="aviso-hecho">{resumen}</p> : null}
      </section>

      <section className="tarjeta space-y-3">
        <h2 className="font-semibold">Restaurar copia JSON</h2>
        <p className="aviso-error">
          Reemplaza toda tu colección y tu histórico por los de la copia. No se puede deshacer.
        </p>
        <input
          type="file"
          accept=".json,application/json"
          onChange={async (e) => {
            const fichero = e.target.files?.[0];
            if (!fichero) return;
            const json = await fichero.text();
            if (confirmacion !== 'RESTAURAR') {
              setErrorCopia('Escribe RESTAURAR en la casilla antes de elegir el fichero.');
              return;
            }
            await restaurar(json);
          }}
          className="text-sm"
          aria-label="Fichero de copia"
        />
        <div>
          <label htmlFor="confirmar">Escribe RESTAURAR para habilitarlo</label>
          <input
            id="confirmar"
            value={confirmacion}
            onChange={(e) => setConfirmacion(e.target.value)}
            className="mt-1"
          />
        </div>
        {errorCopia ? <p className="aviso-error">{errorCopia}</p> : null}
      </section>
    </>
  );
}
