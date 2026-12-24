import { beforeAll, describe, expect, it } from 'vitest';
import { cargar } from './entorno-app';

describe('caché guardada en el móvil', () => {
  let p: any;
  const AHORA = Date.UTC(2026, 0, 20);
  const guarda = (queryKey: unknown[], dias = 0) =>
    p.seGuardaEnElMovil({ queryKey, state: { dataUpdatedAt: AHORA - dias * 86_400_000 } }, AHORA);
  beforeAll(async () => {
    p = await cargar('~/datos/persistencia');
  });

  it('guarda lo que se ve sin red, hasta una semana', () => {
    expect(guarda(['hoy'], 6)).toBe(true);
    expect(guarda(['hoy'], 8)).toBe(false);
    expect(guarda(['perfumes', { tipo: 'frascos', q: undefined }])).toBe(true);
  });

  it('no guarda búsquedas ni cálculos del momento', () => {
    expect(guarda(['perfumes', { q: 'asad' }])).toBe(false);
    for (const k of ['catalogo', 'idoneidad', 'evaluar', 'viaje']) expect(guarda([k, 'x'])).toBe(false);
  });
});
