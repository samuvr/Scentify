import { beforeAll, describe, expect, it } from 'vitest';
import { cargar } from './entorno-app';

describe('deslizar una fila de la wishlist', () => {
  let d: any;
  beforeAll(async () => {
    d = await cargar('~/componentes/deslizar');
  });

  it('no le quita el scroll a la lista ni el toque a la fila', () => {
    expect(d.empiezaADeslizar(-8, 0, false)).toBe(false);
    expect(d.empiezaADeslizar(-20, 15, false)).toBe(false);
    expect(d.empiezaADeslizar(-20, 5, false)).toBe(true);
  });

  it('cerrada solo se abre hacia la izquierda; abierta, solo se cierra', () => {
    expect(d.empiezaADeslizar(20, 0, false)).toBe(false);
    expect(d.empiezaADeslizar(20, 0, true)).toBe(true);
    expect(d.empiezaADeslizar(-20, 0, true)).toBe(false);
  });

  it('no pasa de sus topes', () => {
    expect(d.posicion(-100, false, 168)).toBe(-50);
    expect(d.posicion(-900, false, 168)).toBe(-168);
    expect(d.posicion(50, false, 168)).toBe(0);
    expect(d.posicion(100, true, 168)).toBe(-118);
  });

  it('al soltar decide por lo recorrido y por la velocidad', () => {
    expect(d.quedaAbierta(-60, 0, false)).toBe(false);
    expect(d.quedaAbierta(-90, 0, false)).toBe(true);
    expect(d.quedaAbierta(-40, -1, false)).toBe(true);
    expect(d.quedaAbierta(60, 0, true)).toBe(true);
    expect(d.quedaAbierta(90, 0, true)).toBe(false);
  });
});
