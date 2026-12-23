import { describe, expect, it } from 'vitest';
import { buscarVuelta, conBarra, esTarea, PESTANAS, pestanaDe, urlParaRecordar } from '@/dominio/pestanas';

const ID = '11111111-1111-4111-8111-111111111111';
const OTRO = '22222222-2222-4222-8222-222222222222';
const pila = (...urls: string[]) =>
  urls.map((u) => (u.startsWith('*') ? { url: u.slice(1), raiz: true } : { url: u }));

describe('pestanaDe', () => {
  it('cada raiz es de su pestaña', () => {
    for (const { clave, raiz } of PESTANAS) expect(pestanaDe(raiz)).toBe(clave);
  });
  it.each([
    [`/coleccion/${ID}`, 'coleccion'],
    ['/evaluar', 'wishlist'],
    ['/mas/calendario/2026-01-01', 'hoy'],
    ['/nueva', 'hoy'],
    ['/estadisticas', 'tu'],
    ['/mas/huecos', 'tu'],
    ['/login', null],
  ])('%s → %s', (ruta, clave) => expect(pestanaDe(ruta)).toBe(clave));
});

describe('conBarra', () => {
  it('las tareas y lo de sin sesion no la llevan', () => {
    for (const r of ['/coleccion/nuevo', `/coleccion/${ID}/editar`, '/nueva', '/login', '/bienvenida'])
      expect(conBarra(r)).toBe(false);
    for (const r of ['/', `/coleccion/${ID}`, '/evaluar']) expect(conBarra(r)).toBe(true);
    expect(esTarea('/coleccion/varios')).toBe(true);
  });
});

describe('urlParaRecordar', () => {
  it('guarda los filtros y quita los avisos de un solo uso', () => {
    expect(urlParaRecordar('/coleccion', 'q=oud&guardado=1')).toBe('/coleccion?q=oud');
    expect(urlParaRecordar('/', 'toque=ayer')).toBe('/');
  });
});

describe('buscarVuelta', () => {
  it('vuelve a la pantalla anterior', () => {
    expect(buscarVuelta(pila('*/coleccion?q=oud', `/coleccion/${ID}`), 1)).toBe(0);
  });
  it('de una ficha a otra parecida, vuelve a la lista: son la misma pantalla', () => {
    expect(buscarVuelta(pila('*/coleccion', `/coleccion/${ID}`, `/coleccion/${OTRO}`), 2)).toBe(0);
  });
  it('se salta los formularios enviados', () => {
    expect(buscarVuelta(pila('*/coleccion', '/coleccion/nuevo', `/coleccion/${ID}`), 2)).toBe(0);
  });
  it('no pasa de donde se entro a la pestaña', () => {
    expect(buscarVuelta(pila('*/coleccion', '*/mas/huecos'), 1)).toBeNull();
  });
  it('sin historial propio, o tras el login, no hay a donde', () => {
    expect(buscarVuelta(pila(`/coleccion/${ID}`), 0)).toBeNull();
    expect(buscarVuelta(pila('/login', '/mas/huecos'), 1)).toBeNull();
  });
});
