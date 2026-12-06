/**
 * El filete de color de la lista de la coleccion.
 *
 * Las familias sembradas se leen de las migraciones: si se anade una sin darle
 * tono, este test lo dice antes de que aparezcan filas sin color.
 */
import { readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { tonoDeFamilia, tonoDePerfume } from '@/componentes/tono-familia';

function familiasSembradas() {
  return ['drizzle/0001_semillas.sql', 'drizzle/0004_familias_frescas.sql'].flatMap((fichero) => {
    const sql = readFileSync(fichero, 'utf8');
    const inicio = sql.indexOf('INSERT INTO "familia"');
    const bloque = sql.slice(inicio, sql.indexOf('ON CONFLICT', inicio));
    return [...bloque.matchAll(/\('([a-z-]+)',\s*'([^']+)'\)/g)].map(([, slug, nombre]) => ({
      slug: slug!,
      nombre: nombre!,
    }));
  });
}

describe('tonoDeFamilia', () => {
  it('da tono a todas las familias sembradas', () => {
    const familias = familiasSembradas();
    expect(familias.length).toBeGreaterThan(20);
    for (const familia of familias) expect(tonoDeFamilia(familia), familia.slug).toMatch(/^#/);
  });

  it('da tono a las familias que llegan fuera de las migraciones', () => {
    for (const nombre of ['Avainillado', 'Lavanda', 'Herbal', 'Canela', 'Animálico']) {
      expect(tonoDeFamilia({ slug: nombre, nombre }), nombre).toMatch(/^#/);
    }
  });

  it('reconoce la familia por el nombre si el slug no dice nada', () => {
    expect(tonoDeFamilia({ slug: 'x1', nombre: 'Cálido especiado' })).toBe(
      tonoDeFamilia({ slug: 'calido-especiado', nombre: '' }),
    );
    expect(tonoDeFamilia({ slug: 'x2', nombre: 'Marino / Acuático' })).toBe(
      tonoDeFamilia({ slug: 'marino', nombre: '' }),
    );
  });

  it('no inventa tono para una familia desconocida', () => {
    expect(tonoDeFamilia({ slug: 'acuoso-raro', nombre: 'Acuoso raro' })).toBeNull();
    expect(tonoDeFamilia(null)).toBeNull();
  });
});

describe('tonoDePerfume', () => {
  it('usa la familia mas relevante', () => {
    const familias = [
      { slug: 'citrico', nombre: 'Cítrico' },
      { slug: 'amaderado', nombre: 'Amaderado' },
    ];
    expect(tonoDePerfume(familias)).toBe(tonoDeFamilia(familias[0]));
  });

  it('salta a la siguiente si la primera no tiene tono', () => {
    const familias = [
      { slug: 'desconocida', nombre: 'Desconocida' },
      { slug: 'amaderado', nombre: 'Amaderado' },
    ];
    expect(tonoDePerfume(familias)).toBe(tonoDeFamilia(familias[1]));
  });

  it('sin familias no hay filete', () => {
    expect(tonoDePerfume([])).toBeNull();
    expect(tonoDePerfume(null)).toBeNull();
  });
});
