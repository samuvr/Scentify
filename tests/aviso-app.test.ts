import { describe, expect, it } from 'vitest';
import {
  categoriaDelAviso,
  enTrozos,
  esTokenExpo,
  mensajeExpo,
  tokenMuerto,
} from '@/dominio/aviso-app';
import { decidirAviso, type PlantillaUso } from '@/dominio/aviso-diario';

const HOY = '2026-12-18';
const ayer: PlantillaUso = {
  perfumeId: 'p-1',
  nombre: 'Asad',
  momento: 'DIA',
  contextoId: 'c-1',
  contexto: 'Oficina',
  sprays: 4,
};
const habitual: PlantillaUso = { ...ayer, perfumeId: 'p-2', nombre: 'Khamrah' };

describe('aviso en la app nativa', () => {
  it('reconoce los tokens de Expo y nada más', () => {
    expect(esTokenExpo('ExponentPushToken[xxxxxxxxxxxxxxxxxxxxxx]')).toBe(true);
    expect(esTokenExpo('ExpoPushToken[AbC_123-xyzAbC_123-xyz]')).toBe(true);
    expect(esTokenExpo('ExponentPushToken[]')).toBe(false);
    expect(esTokenExpo('ExponentPushToken[abc] ')).toBe(false);
    expect(esTokenExpo('fcm:abcdef')).toBe(false);
    expect(esTokenExpo(`ExponentPushToken[${'a'.repeat(101)}]`)).toBe(false);
  });

  it('la categoría dice qué botones lleva el aviso', () => {
    const aviso = (a: PlantillaUso | null, h: PlantillaUso | null) =>
      decidirAviso({ hoy: HOY, usosDeHoy: [], ayer: a, habitual: h, preguntarCierre: true })!;
    expect(categoriaDelAviso(aviso(ayer, habitual))).toBe('registrar-repetir-habitual');
    expect(categoriaDelAviso(aviso(ayer, null))).toBe('registrar-repetir');
    expect(categoriaDelAviso(aviso(null, habitual))).toBe('registrar-habitual');
    expect(categoriaDelAviso(aviso(null, null))).toBe('registrar');
    // El mismo perfume ayer y de siempre: un solo boton.
    expect(categoriaDelAviso(aviso(ayer, ayer))).toBe('registrar-repetir');

    const sinCerrar = (duracion: 'DE_4_6H' | null) =>
      decidirAviso({
        hoy: HOY,
        usosDeHoy: [{ id: 'u', nombre: 'Asad', valoracionDia: null, duracionPercibida: duracion }],
        ayer: null,
        habitual: null,
        preguntarCierre: true,
      })!;
    expect(categoriaDelAviso(sinCerrar(null))).toBe('cerrar-duracion');
    expect(categoriaDelAviso(sinCerrar('DE_4_6H'))).toBe('cerrar');
  });

  it('el mensaje lleva el aviso entero en data, con los ids de los botones', () => {
    const aviso = decidirAviso({ hoy: HOY, usosDeHoy: [], ayer, habitual, preguntarCierre: true })!;
    const m = mensajeExpo({ token: 'ExponentPushToken[aaaaaaaaaaaaaaaa]', canal: 'recordatorio-2' }, aviso);
    expect(m).toMatchObject({
      to: 'ExponentPushToken[aaaaaaaaaaaaaaaa]',
      title: '¿Qué te has puesto hoy?',
      sound: 'default',
      channelId: 'recordatorio-2',
      categoryId: 'registrar-repetir-habitual',
      ttl: 86400,
      data: { tipo: 'registrar', url: '/', urlSinAcciones: '/?toque=ayer' },
    });
    expect(m.data.acciones.map((a) => a.id)).toEqual(['repetir', 'habitual']);
    expect(m.data.acciones[0]!.registrar).toMatchObject({ perfumeId: 'p-1', fecha: HOY });
  });

  it('una versión de la app que no dice su canal sigue recibiendo por el anterior', () => {
    const aviso = decidirAviso({ hoy: HOY, usosDeHoy: [], ayer, habitual, preguntarCierre: true })!;
    const m = mensajeExpo({ token: 'ExponentPushToken[aaaaaaaaaaaaaaaa]', canal: null }, aviso);
    expect(m.channelId).toBe('recordatorio');
  });

  it('solo DeviceNotRegistered borra el token', () => {
    expect(tokenMuerto({ status: 'error', details: { error: 'DeviceNotRegistered' } })).toBe(true);
    expect(tokenMuerto({ status: 'error', details: { error: 'MessageRateExceeded' } })).toBe(false);
    expect(tokenMuerto({ status: 'ok' })).toBe(false);
  });

  it('parte en trozos de cien', () => {
    const lista = Array.from({ length: 250 }, (_, i) => i);
    expect(enTrozos(lista).map((t) => t.length)).toEqual([100, 100, 50]);
    expect(enTrozos([])).toEqual([]);
  });
});
