import { readdirSync, readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import type { Concentracion } from '@/dominio/ficha-por-prompt';
import { buscarParecidos, puntuar, type FichaBuscable } from '@/dominio/parecido-catalogo';

const DIR = new URL('../datos/catalogo/', import.meta.url);
const CATALOGO: FichaBuscable[] = readdirSync(DIR)
  .filter((f) => f.endsWith('.json'))
  .flatMap((f) => JSON.parse(readFileSync(new URL(f, DIR), 'utf8')) as FichaBuscable[])
  .map((f, i) => ({ ...f, id: String(i), concentracion: f.concentracion ?? null }));

const buscar = (nombre: string, marca: string | null, concentracion: Concentracion | null = null) =>
  buscarParecidos({ nombre, marca, concentracion }, CATALOGO);
const primero = (...a: Parameters<typeof buscar>) => {
  const [c] = buscar(...a);
  return c ? `${c.nombre}|${c.marca}|${c.concentracion}` : null;
};

describe('buscarParecidos, con las fichas del catálogo', () => {
  it('encuentra cada ficha por su nombre, marca y concentración', () => {
    const fallos = CATALOGO.filter((f) => {
      const [c] = buscar(f.nombre, f.marca, f.concentracion as Concentracion);
      return !c?.igual || c.id !== f.id;
    });
    expect(fallos.map((f) => `${f.nombre} · ${f.marca} · ${f.concentracion}`)).toEqual([]);
  });

  it('la concentración dentro del nombre no estorba', () => {
    expect(primero('Sauvage Eau de Toilette', 'Dior', 'EDT')).toBe('Sauvage|Dior|EDT');
    expect(primero('Sauvage Eau de Parfum Dior', 'Christian Dior', 'EDP')).toBe('Sauvage|Dior|EDP');
    // «Le Parfum» no es la concentracion: es otra version.
    expect(primero('La Belle Le Parfum', 'Jean Paul Gaultier')).toMatch(/^La Belle Le Parfum\|/);
    expect(primero('SAUVAGE PARFUM', 'DIOR', 'PARFUM')).toBe('Sauvage|Dior|PARFUM');
  });

  it('tolera erratas y la marca escrita de otra manera', () => {
    expect(primero('Kamrah', 'Latafa')).toMatch(/^Khamrah\|Lattafa/);
    expect(primero('Bleu de Chanel', 'Chanel', 'EDP')).toBe('Bleu de Chanel|Chanel|EDP');
    expect(primero('9pm', 'Afnan')).toMatch(/^9 ?PM\|Afnan/i);
  });

  it('sin marca también busca', () => {
    expect(primero('Khamrah', null)).toMatch(/^Khamrah\|/);
  });

  it('no confunde un original con sus versiones', () => {
    expect(primero('Sauvage', 'Dior')).toMatch(/^Sauvage\|Dior/);
    expect(primero('Sauvage Elixir', 'Dior')).toMatch(/^Sauvage Elixir\|/);
    expect(primero('Eau Sauvage', 'Dior')).toMatch(/^Eau Sauvage\|/);
    expect(primero('Eros', 'Versace')).toMatch(/^Eros\|/);
    expect(primero('Eros Flame', 'Versace')).toMatch(/^Eros Flame\|/);
    expect(primero('Eros pour Femme', 'Versace')).toMatch(/^Eros pour Femme\|/i);
    expect(primero('Khamrah Qahwa', 'Lattafa')).toMatch(/^Khamrah Qahwa\|/);
    expect(primero('1 Million Elixir', 'Rabanne')).toMatch(/^1 Million Elixir\|/);
  });

  it('solo dice que es el mismo cuando lo es', () => {
    const iguales = (nombre: string, marca: string, c: Concentracion | null = null) =>
      buscar(nombre, marca, c).filter((x) => x.igual).map((x) => `${x.nombre} ${x.concentracion}`);
    expect(iguales('Sauvage', 'Dior', 'EDT')).toEqual(['Sauvage EDT']);
    expect(iguales('Eros Inexistente', 'Versace')).toEqual([]);
    expect(iguales('Sauvage', 'Zara')).toEqual([]);
  });

  it('nunca da más de tres, y nada si no se parece', () => {
    expect(buscar('Sauvage', 'Dior').length).toBeLessThanOrEqual(3);
    expect(buscar('Xyzzyx Qwerty', 'Nadie')).toEqual([]);
    expect(buscar('', 'Dior')).toEqual([]);
  });
});

describe('puntuar', () => {
  const ficha = (nombre: string, marca = 'Casa') => ({ id: '1', nombre, marca, concentracion: null });
  it('las cifras tienen que ser las mismas', () => {
    const p = (a: string, b: string) =>
      puntuar({ nombre: a, marca: 'Casa', concentracion: null }, ficha(b)).igual;
    expect(p('212', '212')).toBe(true);
    expect(p('212', '213')).toBe(false);
    expect(p('Bad Boy', 'Badboy')).toBe(true);
  });
  it('entiende las siglas de la marca', () => {
    expect(
      puntuar({ nombre: 'Y', marca: 'YSL', concentracion: null }, ficha('Y', 'Yves Saint Laurent')).igual,
    ).toBe(true);
  });
});
