/**
 * Revisar una ficha: ver y corregir lo que se dio de alta, ponerle o quitarle la foto,
 * marcarla como revisada (y pasar a la siguiente) o borrarla para todos.
 */
import Link from 'next/link';
import { notFound } from 'next/navigation';
import { esUuid } from '@/dominio/navegacion';
import { urlDeFotoDeFicha } from '@/dominio/foto';
import { fotoDelFrasco } from '@/dominio/fragrantica';
import {
  alcanceDeBorrar,
  exigirAdmin,
  fichaParaRevisar,
  fichasNuevas,
  fichasSinFoto,
} from '@/servicios/admin';
import { accionBorrarFicha, accionMarcarRevisada } from '../../acciones';
import { listarFamilias } from '@/servicios/consultas';
import { FormularioFicha } from './FormularioFicha';
import { FotoDeFicha } from './FotoDeFicha';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Revisar ficha', robots: { index: false } };

export const dynamic = 'force-dynamic';

const NIVELES = { SALIDA: 'Salida', CORAZON: 'Corazón', FONDO: 'Fondo' } as const;

export default async function PaginaFichaAdmin({
  params,
  searchParams,
}: {
  params: Promise<{ id: string }>;
  searchParams: Promise<Record<string, string | undefined>>;
}) {
  await exigirAdmin();
  const { id } = await params;
  const p = await searchParams;
  if (!esUuid(id)) notFound();
  const lista = p.lista === 'sin-foto' ? 'sin-foto' : 'nuevas';

  const [ficha, familias, enLista, alcance] = await Promise.all([
    fichaParaRevisar(id),
    listarFamilias(),
    lista === 'nuevas' ? fichasNuevas() : fichasSinFoto(),
    alcanceDeBorrar(id),
  ]);
  if (!ficha) notFound();

  // La siguiente de la misma lista, para ir despachando sin volver atras.
  const posicion = enLista.findIndex((f) => f.id === id);
  const siguiente = enLista.find((f, i) => f.id !== id && (posicion < 0 || i > posicion));

  const notasPorNivel = (['SALIDA', 'CORAZON', 'FONDO'] as const)
    .map((nivel) => ({
      nivel,
      notas: ficha.notas.filter((n) => n.nivel === nivel).map((n) => n.nombre),
    }))
    .filter((g) => g.notas.length > 0);

  return (
    <div className="space-y-5">
      <header className="space-y-2">
        <Link href={lista === 'nuevas' ? '/admin/fichas' : '/admin/fichas?lista=sin-foto'} className="text-sm underline">
          ← {lista === 'nuevas' ? 'Nuevas' : 'Sin foto'}
        </Link>
        <h1 className="titulo">{ficha.nombre}</h1>
        <p className="text-texto-tenue">
          {ficha.marca}
          {ficha.concentracion ? ` · ${ficha.concentracion}` : ''}
          {ficha.anioLanzamiento ? ` · ${ficha.anioLanzamiento}` : ''}
        </p>
        <div className="flex flex-wrap gap-2 text-sm">
          <span className="etiqueta">
            {ficha.frascos === 1 ? '1 frasco' : `${ficha.frascos} frascos`}
          </span>
          <span className="etiqueta">{ficha.deCatalogo ? 'Catálogo precargado' : 'Alta a mano'}</span>
          {ficha.revisadaEn ? <span className="etiqueta">Revisada</span> : null}
        </div>
      </header>

      {p.error === 'sin-confirmar' ? (
        <p className="aviso-error" role="alert">
          No se ha borrado nada: faltaba confirmarlo, o ha cambiado quién lo tiene. Revisa abajo
          a cuánta gente afecta.
        </p>
      ) : null}

      <section className="tarjeta space-y-3">
        <h2 className="font-semibold">Foto del catálogo</h2>
        <FotoDeFicha
          fichaId={ficha.id}
          actual={ficha.fotoEn ? urlDeFotoDeFicha(ficha.id, ficha.fotoEn) : null}
          deFragrantica={fotoDelFrasco(ficha.fragranticaUrl, 'grande')}
        />
      </section>

      <section className="tarjeta space-y-2 text-sm">
        <h2 className="font-semibold">Ficha</h2>
        {ficha.familias.length > 0 ? (
          <p>
            <span className="text-texto-tenue">Familias: </span>
            {ficha.familias.join(', ')}
          </p>
        ) : null}
        {notasPorNivel.length > 0 ? (
          notasPorNivel.map((g) => (
            <p key={g.nivel}>
              <span className="text-texto-tenue">{NIVELES[g.nivel]}: </span>
              {g.notas.join(', ')}
            </p>
          ))
        ) : (
          <p className="text-texto-tenue">Sin pirámide.</p>
        )}
        {ficha.resumen ? <p className="text-texto-tenue">{ficha.resumen}</p> : null}
        {ficha.fuentes && ficha.fuentes.length > 0 ? (
          <p className="break-words text-xs text-texto-tenue">Fuentes: {ficha.fuentes.join(' · ')}</p>
        ) : null}
        <p className="text-xs text-texto-tenue">
          Alta: {ficha.creadoEn.toLocaleDateString('es-ES', { dateStyle: 'medium' })}
        </p>
        <details>
          <summary className="cursor-pointer py-2 font-medium">Editar la ficha</summary>
          <FormularioFicha
            ficha={{
              id: ficha.id,
              nombre: ficha.nombre,
              marca: ficha.marca,
              concentracion: ficha.concentracion,
              anioLanzamiento: ficha.anioLanzamiento,
              notas: ficha.notas,
              familiaIds: ficha.familiaIds,
            }}
            familias={familias.map((x) => ({ id: x.id, nombre: x.nombre }))}
          />
        </details>
      </section>

      <form action={accionMarcarRevisada} className="space-y-2">
        <input type="hidden" name="fichaId" value={ficha.id} />
        <input type="hidden" name="lista" value={lista} />
        <input type="hidden" name="revisada" value={ficha.revisadaEn ? '0' : '1'} />
        <input type="hidden" name="siguiente" value={ficha.revisadaEn ? '' : (siguiente?.id ?? '')} />
        <button type="submit" className={ficha.revisadaEn ? 'boton-secundario w-full' : 'boton-primario w-full'}>
          {ficha.revisadaEn
            ? 'Volver a dejarla sin revisar'
            : siguiente
              ? 'Revisada, a la siguiente'
              : 'Marcar como revisada'}
        </button>
      </form>

      {siguiente && ficha.revisadaEn ? (
        <Link href={`/admin/fichas/${siguiente.id}?lista=${lista}`} className="boton-secundario w-full">
          Siguiente: {siguiente.nombre}
        </Link>
      ) : null}

      <section className="tarjeta space-y-3 text-sm">
        <h2 className="font-semibold">Borrar el perfume</h2>
        <form action={accionBorrarFicha} className="space-y-3">
          <input type="hidden" name="fichaId" value={ficha.id} />
          <input type="hidden" name="frascos" value={alcance.frascos} />
          {alcance.frascos > 0 ? (
            <>
              <p>
                Se borra para todos: {contar(alcance.frascos, 'frasco')} de{' '}
                {contar(alcance.cuentas, 'cuenta')} y {contar(alcance.usos, 'uso')} de su historial.
              </p>
              <label className="flex items-start gap-3">
                <input type="checkbox" name="confirmo" value="si" required />
                <span>Entiendo que se borra todo eso y que no se puede deshacer.</span>
              </label>
            </>
          ) : (
            <p className="text-texto-tenue">
              Nadie lo tiene en su colección. No se puede deshacer.
            </p>
          )}
          <button type="submit" className="boton-secundario w-full text-red-300">
            {alcance.frascos > 0 ? 'Borrar para todos' : 'Borrar el perfume'}
          </button>
        </form>
      </section>
    </div>
  );
}

function contar(n: number, singular: string): string {
  return `${n} ${singular}${n === 1 ? '' : 's'}`;
}
