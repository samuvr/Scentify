/** Lo que se acepta de fuera antes de tocar la base. */
import { describe, expect, it } from 'vitest';
import { esquemaDeseo, esquemaFecha, esquemaPerfume } from '@/dominio/esquemas';

const ID = '00000000-0000-4000-8000-000000000001';
const perfume = {
  nombre: 'Asad', marca: 'Lattafa', estado: 'LO_TENGO', notas: [], familiaIds: [], contextoIds: [ID],
  estaciones: ['INVIERNO'], momentos: ['NOCHE'],
};

describe('esquemas de entrada', () => {
  it('la fecha tiene que existir', () => {
    expect(esquemaFecha.safeParse('2024-02-29').success).toBe(true);
    expect(esquemaFecha.safeParse('2026-02-30').success).toBe(false);
  });

  it('un enlace que no es web se descarta sin bloquear el guardado', () => {
    const con = (fragranticaUrl: unknown) => esquemaPerfume.parse({ ...perfume, fragranticaUrl }).fragranticaUrl;
    expect(con('javascript:alert(1)')).toBeNull();
    expect(con('https://www.fragrantica.es/x')).toBe('https://www.fragrantica.es/x');
    expect(con(undefined)).toBeUndefined();
    expect(esquemaDeseo.parse({ fichaId: ID, prioridad: 'LO_QUIERO', fragranticaUrl: 'data:text/html,x' }).fragranticaUrl).toBeNull();
  });

  it('los números que no caben en la base se rechazan con su motivo', () => {
    expect(esquemaPerfume.safeParse({ ...perfume, volumenMl: 3_000_000_000 }).success).toBe(false);
    expect(esquemaDeseo.safeParse({ fichaId: ID, prioridad: 'LO_QUIERO', precioObjetivo: 1e9 }).success).toBe(false);
  });
});
