/**
 * «Me recuerda a»: la validacion de lo que se guarda en la ficha y el
 * porcentaje de los votos de las fichas antiguas.
 */
import { describe, expect, it } from 'vitest';
import { parecidosValidos } from '@/dominio/parecidos';
import { porcentajePositivo } from '@/dominio/parecidos-puro';

const CON_VOTOS = [
  { marca: 'Armaf', nombre: 'Club de Nuit Intense Man', positivos: 1200, negativos: 87 },
  { marca: 'Versace', nombre: 'Eros', positivos: 640, negativos: 112 },
  { marca: 'Rasasi', nombre: 'Hawas for Him', positivos: 95, negativos: 41 },
];
const SIN_VOTOS = [
  { marca: 'Armaf', nombre: 'Club de Nuit Intense Man' },
  { marca: null, nombre: 'Eros Versace' },
];

describe('porcentaje a favor', () => {
  it.each([
    [1200, 87, 93],
    [1, 2, 33],
    [5, 0, 100],
    [0, 5, 0],
  ])('%i a favor y %i en contra: %i %%', (positivos, negativos, pct) => {
    expect(porcentajePositivo({ positivos, negativos })).toBe(pct);
  });

  it('sin votos no hay porcentaje', () => {
    expect(porcentajePositivo({ positivos: 0, negativos: 0 })).toBeNull();
    expect(porcentajePositivo({})).toBeNull();
  });
});

describe('lo guardado se valida antes de usarlo', () => {
  const bueno = { leidosEn: '2026-10-16T20:00:00.000Z', perfumes: CON_VOTOS };

  it('una lectura antigua, con votos, pasa tal cual', () => {
    expect(parecidosValidos(bueno)).toEqual(bueno);
  });

  it('los de la IA, sin votos, también', () => {
    const deIa = { leidosEn: '2026-12-18T10:00:00.000Z', perfumes: SIN_VOTOS };
    expect(parecidosValidos(deIa)).toEqual(deIa);
  });

  it.each([
    ['null', null],
    ['undefined', undefined],
    ['sin fecha', { perfumes: CON_VOTOS }],
    ['fecha que no es fecha', { ...bueno, leidosEn: 'ayer' }],
    ['lista vacía', { ...bueno, perfumes: [] }],
    ['más de tres', { ...bueno, perfumes: [...CON_VOTOS, CON_VOTOS[0]] }],
    ['votos negativos', { ...bueno, perfumes: [{ ...CON_VOTOS[0], negativos: -1 }] }],
    ['votos con decimales', { ...bueno, perfumes: [{ ...CON_VOTOS[0], positivos: 1.5 }] }],
    ['votos como texto', { ...bueno, perfumes: [{ ...CON_VOTOS[0], positivos: '640' }] }],
    ['nombre vacío', { ...bueno, perfumes: [{ ...CON_VOTOS[0], nombre: '' }] }],
    ['perfumes que no son una lista', { ...bueno, perfumes: 'Eros' }],
  ])('devuelve null: %s', (_etiqueta, crudo) => {
    expect(parecidosValidos(crudo)).toBeNull();
  });
});
