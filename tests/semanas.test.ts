import { describe, expect, it } from 'vitest';
import { lunesDe, rellenarSemanas } from '@/dominio/semanas';

describe('semanas del panel', () => {
  it('la semana empieza en lunes, también vista desde el domingo', () => {
    expect(lunesDe('2026-12-21')).toBe('2026-12-21');
    expect(lunesDe('2026-12-27')).toBe('2026-12-21');
    expect(lunesDe('2027-01-01')).toBe('2026-12-28');
  });

  it('rellena a cero las que faltan y descarta las de antes', () => {
    const datos = [
      { desde: '2026-11-02', total: 9 },
      { desde: '2026-12-14', total: 3 },
    ];
    expect(rellenarSemanas(datos, '2026-12-22', 3)).toEqual([
      { desde: '2026-12-07', total: 0 },
      { desde: '2026-12-14', total: 3 },
      { desde: '2026-12-21', total: 0 },
    ]);
  });
});
