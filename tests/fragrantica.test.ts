/**
 * Lo que queda de Fragrantica: reconocer la URL de una ficha ya guardada, su
 * numero y la foto del frasco. No se lee nada de su web.
 */
import { describe, expect, it } from 'vitest';
import { esUrlDeFichaValida, fotoDelFrasco, idDeFichaFragrantica } from '@/dominio/fragrantica';

describe('solo se aceptan URLs de ficha', () => {
  it.each([
    ['https://www.fragrantica.com/perfume/Lattafa/Khamrah-77777.html', true],
    ['https://www.fragrantica.es/perfume/Armaf/Club-De-Nuit-Urban-Elixir-77860.html', true],
    ['https://www.fragrantica.com/news/algo.html', false],
    ['https://www.fragrantica.com/', false],
    ['http://www.fragrantica.com/perfume/x/y.html', false],
    ['https://fragrantica.com.ataque.example/perfume/x.html', false],
    ['no es una url', false],
    // Con «/perfume/» en la ruta no basta: tiene que ser la de una ficha.
    ['https://www.fragrantica.com/perfume/', false],
    ['https://www.fragrantica.com/perfume/Lattafa/', false],
    ['https://www.fragrantica.com/news/perfume/Lattafa/Khamrah-77777.html', false],
    ['https://www.fragrantica.com/perfume/Lattafa/Khamrah.html', false],
    ['https://www.fragrantica.com/perfume/Lattafa/Khamrah-77777.html?x=1#reviews', true],
    ['https://www.fragrantica.com:8443/perfume/Lattafa/Khamrah-77777.html', false],
    ['https://yo:clave@www.fragrantica.com/perfume/Lattafa/Khamrah-77777.html', false],
  ])('%s -> %s', (url, valida) => {
    expect(esUrlDeFichaValida(url)).toBe(valida);
  });
});

describe('reconocer la ficha de Fragrantica', () => {
  it('el número de la ficha es el mismo en .es y en .com, con o sin # detrás', () => {
    for (const url of [
      'https://www.fragrantica.es/perfume/Lattafa-Perfumes/Fakhar-Black-70465.html',
      'https://www.fragrantica.com/perfume/Lattafa-Perfumes/Fakhar-Black-70465.html#reviews',
      'https://fragrantica.es/perfume/Lattafa-Perfumes/Fakhar-Black-70465.html?x=1',
    ]) {
      expect(idDeFichaFragrantica(url)).toBe('70465');
    }
  });

  it.each([
    ['otro sitio', 'https://www.ejemplo.com/perfume/Lattafa-Perfumes/Fakhar-Black-70465.html'],
    ['sin número', 'https://www.fragrantica.es/perfume/Lattafa-Perfumes/'],
    ['sin https', 'http://www.fragrantica.es/perfume/Lattafa-Perfumes/Fakhar-Black-70465.html'],
    ['no es una URL', 'Fakhar Black'],
  ])('sin número de ficha: %s', (_etiqueta, url) => {
    expect(idDeFichaFragrantica(url)).toBeNull();
  });

});

describe('fotoDelFrasco', () => {
  it('da la foto de la cabecera de la ficha y la miniatura', () => {
    const url = 'https://www.fragrantica.es/perfume/Armaf/Club-De-Nuit-Urban-Elixir-77860.html';
    expect(fotoDelFrasco(url, 'grande')).toBe('https://fimgs.net/mdimg/perfume-thumbs/375x500.77860.jpg');
    expect(fotoDelFrasco(url, 'miniatura')).toBe('https://fimgs.net/mdimg/perfume/m.77860.jpg');
  });

  it('vale igual con fragrantica.com', () => {
    expect(
      fotoDelFrasco('https://www.fragrantica.com/perfume/Rayhaan/Nava-Sol-138578.html', 'grande'),
    ).toBe('https://fimgs.net/mdimg/perfume-thumbs/375x500.138578.jpg');
  });

  it('sin URL de ficha no hay foto', () => {
    expect(fotoDelFrasco(null, 'miniatura')).toBeNull();
    expect(fotoDelFrasco('', 'grande')).toBeNull();
    expect(fotoDelFrasco('https://www.fragrantica.es/noticias/algo.html', 'grande')).toBeNull();
  });
});
