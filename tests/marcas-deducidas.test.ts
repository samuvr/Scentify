import { describe, expect, it } from 'vitest';
import {
  deducirMarcas,
  parecidoOlfativo,
  VECINOS,
  type PerfumeConMarcas,
} from '@/dominio/marcas-deducidas';

const notas = (...n: string[]) => n.map((nombre) => ({ nombre }));

const perfume = (id: string, extra: Partial<PerfumeConMarcas>): PerfumeConMarcas => ({
  id,
  nombre: `Perfume ${id}`,
  familiaIds: [],
  notas: [],
  contextos: [],
  estaciones: [],
  momentos: [],
  ...extra,
});

describe('parecidoOlfativo', () => {
  it('va de 0 (nada en común) a 1 (lo mismo), sin mirar acentos ni mayúsculas', () => {
    const a = { familiaIds: ['citrica'], notas: notas('Limón', 'Ámbar') };
    expect(parecidoOlfativo(a, { familiaIds: ['citrica'], notas: notas('limon', 'ambar') })).toBe(1);
    expect(parecidoOlfativo(a, { familiaIds: ['oriental'], notas: notas('Oud') })).toBe(0);
  });

  it('sin familias en uno de los dos, cuentan solo las notas', () => {
    expect(
      parecidoOlfativo(
        { familiaIds: ['citrica'], notas: notas('Limón', 'Ámbar') },
        { familiaIds: [], notas: notas('Limón', 'Oud') },
      ),
    ).toBe(0.5);
  });

  it('sin nada que comparar es 0', () => {
    expect(parecidoOlfativo({ familiaIds: [], notas: [] }, { familiaIds: ['a'], notas: notas('b') })).toBe(0);
  });
});

describe('deducirMarcas', () => {
  const fresco = { familiaIds: ['citrica'], notas: notas('Limón') };

  it('supone lo mismo que los perfumes que se parecen, y dice cuáles son', () => {
    const r = deducirMarcas(fresco, [
      perfume('a', { ...fresco, contextos: ['oficina'], estaciones: ['VERANO'], momentos: ['DIA'] }),
      perfume('b', {
        familiaIds: ['oriental'],
        notas: notas('Oud'),
        contextos: ['cita'],
        estaciones: ['INVIERNO'],
        momentos: ['NOCHE'],
      }),
    ]);
    expect(r).toEqual({
      contextos: ['oficina'],
      estaciones: ['VERANO'],
      momentos: ['DIA'],
      segun: [{ id: 'a', nombre: 'Perfume a' }],
    });
  });

  it('se queda con lo que marcan al menos la mitad', () => {
    const r = deducirMarcas(fresco, [
      perfume('a', { ...fresco, contextos: ['oficina', 'casa'] }),
      perfume('b', { ...fresco, contextos: ['oficina'] }),
      perfume('c', { ...fresco, contextos: ['oficina', 'cita'] }),
    ]);
    expect(r.contextos).toEqual(['oficina']);
  });

  it('si nada se le parece, no supone nada', () => {
    const r = deducirMarcas(fresco, [perfume('a', { notas: notas('Oud'), contextos: ['cita'] })]);
    expect(r).toEqual({ contextos: [], estaciones: [], momentos: [], segun: [] });
  });

  it('mira como mucho los cinco más parecidos', () => {
    const r = deducirMarcas(
      fresco,
      Array.from({ length: 8 }, (_, i) => perfume(String(i), { ...fresco, contextos: ['x'] })),
    );
    expect(r.segun).toHaveLength(VECINOS);
  });
});
