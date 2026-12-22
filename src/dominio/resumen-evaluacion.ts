/**
 * El veredicto de «¿Merece la pena?» en palabras: el titulo y la frase con su
 * porque. Aqui y no en el componente para que la API (la app) diga lo mismo
 * que la web.
 */
import { recuentoPorNivel, type EvaluacionCompra, type Veredicto } from './evaluacion-compra';
import type { Estacion, Momento } from './tipos';

export const TITULO_VEREDICTO: Record<Veredicto, string> = {
  merece: 'Merece la pena',
  aporta: 'Aporta algo',
  prescindible: 'Compra prescindible',
  'sin-datos': 'No se puede valorar',
};

const plural = (n: number, uno: string, varios: string) => `${n} ${n === 1 ? uno : varios}`;

/** «A, B y C» */
export function enumerar(lista: string[]): string {
  if (lista.length <= 1) return lista.join('');
  return `${lista.slice(0, -1).join(', ')} y ${lista.at(-1)}`;
}

const ESTACION = { PRIMAVERA: 'primavera', VERANO: 'verano', OTONO: 'otoño', INVIERNO: 'invierno' } as const;

/**
 * Con que se ha valorado un deseo sin preguntar nada (ver
 * `servicios/valorar-ficha`): para que contextos, momentos y estaciones, y de
 * donde salen los contextos si no los ha dicho nadie.
 */
export function explicarSupuesto(
  supuesto: {
    contextoIds: readonly string[];
    estaciones: readonly Estacion[];
    momentos: readonly Momento[];
    segun: readonly string[];
  },
  nombres: Record<string, string>,
): string | null {
  const contextos = supuesto.contextoIds.map((id) => nombres[id]).filter((n): n is string => !!n);
  if (contextos.length === 0) return null;
  const momento =
    supuesto.momentos.length === 1
      ? supuesto.momentos[0] === 'DIA'
        ? ', de día'
        : ', de noche'
      : ', de día y de noche';
  const estaciones =
    supuesto.estaciones.length >= 4
      ? ' y todo el año'
      : ` y en ${enumerar(supuesto.estaciones.map((e) => ESTACION[e]))}`;
  const base = `Lo he valorado para ${enumerar(contextos)}${momento}${estaciones}.`;
  if (supuesto.segun.length === 0) return base;
  return `${base} Los contextos los he sacado de los tuyos que más se le parecen: ${enumerar(supuesto.segun.slice(0, 3))}.`;
}

/** El porque del veredicto en una frase. */
export function resumenEvaluacion(ev: EvaluacionCompra): string {
  if (ev.veredicto === 'sin-datos') {
    return 'Los contextos que has marcado no tienen frecuencia de uso, o no existen en los momentos marcados. Ponles frecuencia en Configuración para poder valorarlo.';
  }
  const r = recuentoPorNivel(ev.casillas);
  const suma = [
    r.vacia > 0 ? `llena ${plural(r.vacia, 'casilla vacía', 'casillas vacías')}` : null,
    r.escasa > 0 ? `refuerza ${plural(r.escasa, 'escasa', 'escasas')}` : null,
  ].filter(Boolean) as string[];
  const sobra = [
    r.normal > 0 ? `${plural(r.normal, 'va', 'van')} bien` : null,
    r.holgada > 0 ? `${plural(r.holgada, 'va', 'van')} holgada${r.holgada === 1 ? '' : 's'}` : null,
  ].filter(Boolean) as string[];
  const partes: string[] = [];
  if (suma.length > 0) {
    const texto = enumerar(suma);
    partes.push(`${texto.charAt(0).toUpperCase()}${texto.slice(1)}.`);
  } else {
    partes.push('No llena ninguna casilla floja.');
  }
  if (sobra.length > 0) {
    partes.push(`De las demás que cubre, ${enumerar(sobra)}.`);
  }
  if (ev.parecidos.length > 0 && ev.veredicto !== ev.veredictoPorCasillas) {
    partes.push(
      `Por las casillas sería «${TITULO_VEREDICTO[ev.veredictoPorCasillas]}», pero se parece a algo que ya tienes.`,
    );
  }
  return partes.join(' ');
}

const NIVEL_NOTA = { SALIDA: 'salida', CORAZON: 'corazón', FONDO: 'fondo' } as const;

/** «: comparten salida (bergamota) y fondo (ámbar, almizcle)», o nada si solo lo dice la ficha. */
export function explicarParecido(comunes: EvaluacionCompra['parecidos'][number]['comunes']): string {
  const partes = (['SALIDA', 'CORAZON', 'FONDO'] as const)
    .filter((n) => comunes[n].length > 0)
    .map((n) => `${NIVEL_NOTA[n]} (${comunes[n].join(', ')})`);
  return partes.length > 0 ? `: comparten ${enumerar(partes)}` : '';
}
