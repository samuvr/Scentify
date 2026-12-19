/**
 * Seccion 7.1 — Ubicacion por usuario: fija o automatica por IP.
 */
import { describe, expect, it } from 'vitest';
import {
  interpretarAjusteUbicacion,
  redondearCoordenada,
  ubicacionDelMovil,
  ubicacionDesdeCabeceras,
} from '@/dominio/ubicacion';

const cabeceras = (valores: Record<string, string>) => (nombre: string) => valores[nombre] ?? null;

describe('interpretarAjusteUbicacion', () => {
  it('lee el modo automatico', () => {
    expect(interpretarAjusteUbicacion({ modo: 'auto' })).toEqual({ modo: 'auto' });
  });

  it('lee una ubicacion sin modo (filas antiguas) como fija', () => {
    expect(
      interpretarAjusteUbicacion({ lat: 38.4257, lon: -0.4009, etiqueta: 'El Campello, Alicante' }),
    ).toEqual({ modo: 'fija', lat: 38.43, lon: -0.4, etiqueta: 'El Campello, Alicante' });
  });

  it('redondea a ~1 km las fijas guardadas con mas decimales', () => {
    expect(interpretarAjusteUbicacion({ modo: 'fija', lat: 40.41651, lon: -3.70379 })).toMatchObject({
      lat: 40.42,
      lon: -3.7,
    });
  });

  it('descarta valores sin coordenadas', () => {
    expect(interpretarAjusteUbicacion(null)).toBeNull();
    expect(interpretarAjusteUbicacion({ etiqueta: 'Madrid' })).toBeNull();
    expect(interpretarAjusteUbicacion('Madrid')).toBeNull();
  });
});

describe('redondearCoordenada', () => {
  it('deja dos decimales', () => {
    expect(redondearCoordenada(38.43219)).toBe(38.43);
    expect(redondearCoordenada(-0.39871)).toBe(-0.4);
    expect(redondearCoordenada(0)).toBe(0);
  });
});

describe('ubicacionDesdeCabeceras', () => {
  it('saca coordenadas, ciudad y pais de las cabeceras de Vercel', () => {
    expect(
      ubicacionDesdeCabeceras(
        cabeceras({
          'x-vercel-ip-latitude': '40.4165',
          'x-vercel-ip-longitude': '-3.7026',
          'x-vercel-ip-city': 'Alcal%C3%A1%20de%20Henares',
          'x-vercel-ip-country': 'ES',
        }),
      ),
    ).toEqual({ lat: 40.42, lon: -3.7, etiqueta: 'Alcalá de Henares, España' });
  });

  it('sin ciudad ni pais, una etiqueta generica', () => {
    const u = ubicacionDesdeCabeceras(
      cabeceras({ 'x-vercel-ip-latitude': '0', 'x-vercel-ip-longitude': '0' }),
    );
    expect(u).toEqual({ lat: 0, lon: 0, etiqueta: 'Tu ubicación' });
  });

  it('null fuera de Vercel o con coordenadas invalidas', () => {
    expect(ubicacionDesdeCabeceras(cabeceras({}))).toBeNull();
    expect(
      ubicacionDesdeCabeceras(
        cabeceras({ 'x-vercel-ip-latitude': 'abc', 'x-vercel-ip-longitude': '1' }),
      ),
    ).toBeNull();
    expect(
      ubicacionDesdeCabeceras(
        cabeceras({ 'x-vercel-ip-latitude': '95', 'x-vercel-ip-longitude': '1' }),
      ),
    ).toBeNull();
  });
});

describe('ubicacionDelMovil', () => {
  it('redondea a unos 1 km y lee la etiqueta codificada', () => {
    expect(ubicacionDelMovil('38.43219,-0.39871,El%20Campello')).toEqual({
      lat: 38.43,
      lon: -0.4,
      etiqueta: 'El Campello',
    });
    expect(ubicacionDelMovil('40.4,-3.7')?.etiqueta).toBe('Tu ubicación');
  });

  it('lo que no son coordenadas, null', () => {
    expect(ubicacionDelMovil('')).toBeNull();
    expect(ubicacionDelMovil('abc,def')).toBeNull();
    expect(ubicacionDelMovil('95,0')).toBeNull();
    expect(ubicacionDelMovil('40')).toBeNull();
  });

  it('manda sobre la de la IP', () => {
    const cabeceras: Record<string, string> = {
      'x-ubicacion': '41.39,2.17,Barcelona',
      'x-vercel-ip-latitude': '40.41',
      'x-vercel-ip-longitude': '-3.70',
    };
    expect(ubicacionDesdeCabeceras((n) => cabeceras[n])?.etiqueta).toBe('Barcelona');
  });
});
