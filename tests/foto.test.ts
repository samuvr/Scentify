import { describe, expect, it } from 'vitest';
import {
  decodificarFoto,
  fotoDeFicha,
  fotoDePerfume,
  urlDeFotoDeFicha,
  urlDeFotoPropia,
} from '@/dominio/foto';

const ID = '00000000-0000-4000-8000-000000000001';
const FICHA = '00000000-0000-4000-8000-0000000000f1';
const URL_FRAGRANTICA = 'https://www.fragrantica.es/perfume/Dior/Sauvage-31861.html';

describe('foto del frasco', () => {
  it('la propia manda sobre la de Fragrantica', () => {
    const editado = new Date('2026-12-01T10:00:00Z');
    expect(
      fotoDePerfume(
        {
          id: ID,
          tieneFoto: true,
          actualizadoEn: editado,
          fichaId: FICHA,
          fotoDeFichaEn: editado,
          fragranticaUrl: URL_FRAGRANTICA,
        },
        'miniatura',
      ),
    ).toBe(urlDeFotoPropia(ID, editado));
  });

  it('sin propia, la de la ficha antes que la de Fragrantica', () => {
    const puesta = new Date('2026-12-02T10:00:00Z');
    const foto = fotoDePerfume(
      {
        id: ID,
        tieneFoto: false,
        actualizadoEn: null,
        fichaId: FICHA,
        fotoDeFichaEn: puesta,
        fragranticaUrl: URL_FRAGRANTICA,
      },
      'grande',
      'app',
    );
    // La de la ficha es publica: la misma direccion para la web y la app.
    expect(foto).toBe(urlDeFotoDeFicha(FICHA, puesta));
    expect(foto).toBe(`/api/fichas/${FICHA}/foto?v=${puesta.getTime()}`);
    expect(fotoDeFicha({ id: FICHA, fotoEn: null, fragranticaUrl: null }, 'grande')).toBeNull();
  });

  it('sin propia ni de ficha, la de Fragrantica; sin ninguna, nada', () => {
    const base = { id: ID, tieneFoto: false, actualizadoEn: null, fichaId: FICHA, fotoDeFichaEn: null };
    expect(fotoDePerfume({ ...base, fragranticaUrl: URL_FRAGRANTICA }, 'grande')).toContain('31861');
    expect(fotoDePerfume({ ...base, fragranticaUrl: null }, 'grande')).toBeNull();
  });

  it('la direccion cambia al editar, para no servir la cacheada', () => {
    expect(urlDeFotoPropia(ID, new Date(1))).not.toBe(urlDeFotoPropia(ID, new Date(2)));
  });

  it('decodifica solo data URLs de imagen', () => {
    const foto = decodificarFoto('data:image/jpeg;base64,/9j/4AA=');
    expect(foto?.tipo).toBe('image/jpeg');
    expect(foto?.bytes[0]).toBe(0xff);
    expect(decodificarFoto('data:text/html;base64,PGI+')).toBeNull();
    expect(decodificarFoto('https://ejemplo.com/a.jpg')).toBeNull();
  });
});
