/**
 * Seccion 5 — Parser de fichas de Fragrantica.
 *
 * Las dos fichas de `tests/fixtures/` son fragmentos REALES de fragrantica.es,
 * recortados a los bloques que el parser mira. Una es un superventas con miles
 * de votos y la otra una novedad con pocos: la 5.3 pide probar las dos porque
 * el bloque se renderiza distinto.
 *
 * Los tests no tocan la red: leen los ficheros del repositorio.
 */
import { readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import {
  datosDeUrlFragrantica,
  esUrlDeFichaValida,
  fotoDelFrasco,
  leerFichaFragrantica,
  urlDeFichaEn,
} from '@/dominio/fragrantica';
import {
  FICHA_EN_INGLES,
  FICHA_SIN_PIRAMIDE,
  PAGINA_SIN_DATOS,
  TEXTO_PEGADO,
} from './fixtures/fragrantica';

const fixture = (nombre: string) =>
  readFileSync(new URL(`./fixtures/fragrantica-${nombre}.html`, import.meta.url), 'utf8');

/* --------------------------------------- ficha muy votada (superventas) */

describe('Club De Nuit Urban Elixir: miles de votos', () => {
  const ficha = leerFichaFragrantica(fixture('popular'));

  it('lee marca y año', () => {
    expect(ficha.marca).toBe('Armaf');
    // La ficha española dice "se lanzó en 2022", no "launched in".
    expect(ficha.anio).toBe(2022);
  });

  it('lee los diez acordes sin arrastrar el enlace que va debajo', () => {
    // Fragrantica cierra la lista con un enlace "Buscar por acordes" que no es
    // un acorde, y que se colaba como si lo fuera.
    expect(ficha.acordes).toEqual([
      'ámbar',
      'aromático',
      'cítrico',
      'fresco especiado',
      'almizclado',
      'amaderado',
      'lavanda',
      'especiado suave',
      'cálido especiado',
      'herbal',
    ]);
  });

  it('lee la pirámide completa, con los tres niveles', () => {
    expect(ficha.notas.salida).toEqual([
      'bergamota',
      'pimienta rosa',
      'jazmín',
      'flor de azahar del naranjo',
    ]);
    expect(ficha.notas.corazon).toEqual([
      'lavanda',
      'elemí',
      'geranio',
      'vetiver',
      'azafrán',
      // Con paréntesis y coma dentro: no se parte en dos notas.
      'cempasúchil (tagete, clavelón)',
    ]);
    expect(ficha.notas.fondo).toEqual(['ambroxan', 'ámbar', 'cedro', 'pachulí', 'ládano']);
  });

  it('entiende los recuentos abreviados: "2.8k" son 2800 votos', () => {
    expect(ficha.estaciones?.OTONO.votos).toBe(2800);
    expect(ficha.estaciones?.INVIERNO.votos).toBe(2300);
    expect(ficha.momentos?.DIA.votos).toBe(2800);
  });

  it('extrae también la anchura de la barra, no solo el número', () => {
    expect(ficha.estaciones?.PRIMAVERA.anchura).toBeCloseTo(100, 1);
    expect(ficha.estaciones?.OTONO.anchura).toBeCloseTo(96.4608, 3);
  });

  it('normaliza cada eje sobre su propio total', () => {
    const suma = (o: Record<string, { pct: number }> | null) =>
      Object.values(o ?? {}).reduce((s, v) => s + v.pct, 0);
    expect(suma(ficha.estaciones)).toBeGreaterThanOrEqual(99);
    expect(suma(ficha.estaciones)).toBeLessThanOrEqual(101);
    expect(suma(ficha.momentos)).toBe(100);
  });

  it('un superventas está repartido entre las cuatro estaciones', () => {
    // Es lo que hace útil ver los votos al categorizar: aquí no ayudan mucho,
    // y precisamente por eso manda lo que marque yo.
    const pcts = Object.values(ficha.estaciones ?? {}).map((v) => v.pct);
    expect(Math.max(...pcts) - Math.min(...pcts)).toBeLessThan(15);
  });
});

/* ------------------------------------------ ficha nueva con pocos votos */

describe('Nava Sol: novedad con pocos votos', () => {
  const ficha = leerFichaFragrantica(fixture('nicho'));

  it('lee marca y año', () => {
    expect(ficha.marca).toBe('Rayhaan');
    expect(ficha.anio).toBe(2026);
  });

  it('con pocos votos el número va sin abreviar', () => {
    expect(ficha.estaciones?.PRIMAVERA.votos).toBe(151);
    expect(ficha.estaciones?.INVIERNO.votos).toBe(85);
    expect(ficha.momentos?.NOCHE.votos).toBe(90);
  });

  it('lee la pirámide aunque tenga pocas notas por nivel', () => {
    expect(ficha.notas.salida).toEqual(['chicozapote', 'almizcle ambreta']);
    expect(ficha.notas.corazon).toEqual(['magnolia', 'violeta', 'sándalo']);
    expect(ficha.notas.fondo).toEqual(['almizcle', 'ámbar gris', 'cedro']);
  });

  it('lee los acordes', () => {
    expect(ficha.acordes).toEqual([
      'florales',
      'almizclado',
      'atalcado',
      'violeta',
      'amaderado',
      'afrutados',
      'cítrico',
      'ámbar',
      'dulce',
      'animálico',
    ]);
  });

  it('normaliza igual que la ficha muy votada', () => {
    const suma = Object.values(ficha.estaciones ?? {}).reduce((s, v) => s + v.pct, 0);
    expect(suma).toBe(100);
  });
});

/* ----------------------------------------------- otras maquetaciones */

describe('ficha en inglés (fragrantica.com)', () => {
  const ficha = leerFichaFragrantica(FICHA_EN_INGLES);

  it('reconoce los rótulos en inglés', () => {
    expect(ficha.estaciones?.INVIERNO.votos).toBe(268);
    expect(ficha.momentos?.NOCHE.votos).toBe(252);
    expect(ficha.notas.salida).toEqual(['Cinnamon', 'Nutmeg', 'Bergamot']);
    expect(ficha.notas.fondo).toEqual(['Vanilla', 'Tonka Bean', 'Benzoin', 'Myrrh']);
  });

  it('normaliza los votos sobre el total del eje', () => {
    // 268 + 119 + 42 + 228 = 657
    expect(ficha.estaciones?.INVIERNO.pct).toBe(41);
    expect(ficha.estaciones?.VERANO.pct).toBe(6);
  });
});

describe('ficha sin pirámide: las notas en un solo bloque', () => {
  const notas = ['pistacho', 'caramelo salado', 'vainilla'];

  it('lee las notas del HTML y las deja en corazón', () => {
    expect(leerFichaFragrantica(FICHA_SIN_PIRAMIDE).notas).toEqual({
      salida: [],
      corazon: notas,
      fondo: [],
    });
  });

  it('lee las notas del texto pegado del navegador', () => {
    const texto = [
      'Cheirosa 71 Sol de Janeiro',
      'Composición de la fragancia',
      'Pirámide del perfume',
      'Mostrar votos',
      'Ocultar etiquetas',
      ...notas,
      'Votar por ingredientes',
    ].join('\n');
    expect(leerFichaFragrantica(texto).notas).toEqual({ salida: [], corazon: notas, fondo: [] });
  });

  it('lee las notas de la descripción cuando no hay bloque', () => {
    const texto =
      'Cheirosa 71 de Sol de Janeiro es una fragancia para Mujeres. ' +
      'Las notas de la fragancia son pistacho, caramelo salado y vainilla.';
    expect(leerFichaFragrantica(texto).notas).toEqual({ salida: [], corazon: notas, fondo: [] });
  });
});

describe('fallback 1 de la 5.2: texto pegado del navegador', () => {
  const ficha = leerFichaFragrantica(TEXTO_PEGADO);

  it('lee los ejes sin una sola etiqueta HTML', () => {
    expect(ficha.estaciones?.INVIERNO.votos).toBe(268);
    expect(ficha.momentos?.NOCHE.votos).toBe(252);
    expect(ficha.estaciones?.INVIERNO.pct).toBe(41);
  });

  it('lee la pirámide de la frase en prosa del resumen', () => {
    expect(ficha.notas.salida).toEqual(['bergamota', 'pimienta rosa', 'jazmín']);
    expect(ficha.notas.fondo).toEqual(['ámbar', 'cedro', 'ládano']);
  });
});

/* ------------------------------------------------- cuando no hay datos */

describe('cuando no hay datos, no se inventa ninguno', () => {
  it('una página de Cloudflare no produce votos', () => {
    const ficha = leerFichaFragrantica(PAGINA_SIN_DATOS);
    expect(ficha.estaciones).toBeNull();
    expect(ficha.momentos).toBeNull();
    expect(ficha.notas).toEqual({ salida: [], corazon: [], fondo: [] });
  });

  it('una cadena vacía no revienta', () => {
    const ficha = leerFichaFragrantica('');
    expect(ficha.estaciones).toBeNull();
    expect(ficha.acordes).toEqual([]);
    expect(ficha.anio).toBeNull();
  });

  it('no confunde una etiqueta dentro de otra palabra', () => {
    // "Monday" contiene "day"; "everyday" también.
    const ficha = leerFichaFragrantica('<p>Perfect for Monday and everyday wear</p>');
    expect(ficha.momentos).toBeNull();
  });

  it('no toma por votos los números que hay sueltos en el marcado', () => {
    // Clases como `small-9` y colores como `#cc9966` están llenos de dígitos.
    const ficha = leerFichaFragrantica(
      '<div class="cell small-9"><span>invierno</span>' +
        '<div style="width: 50%; background: #cc9966;"></div></div>',
    );
    expect(ficha.estaciones?.INVIERNO.votos).toBeNull();
    expect(ficha.estaciones?.INVIERNO.anchura).toBe(50);
  });
});

/* ------------------------------------------- la seleccion que dice la app */

/**
 * Seleccion parcial: solo el tramo de los acordes a la piramide, sacado del
 * innerText real de la ficha renderizada en un navegador, no escrito a mano.
 * La pantalla pide la pagina entera porque es mas simple de explicar y no
 * depende de la maquetacion, pero quien recorte a mano tiene que obtener lo
 * mismo, y con los mismos porcentajes que la lectura automatica del HTML.
 */
describe('una seleccion parcial da lo mismo que la pagina entera', () => {
  const pegado = readFileSync(
    new URL('./fixtures/fragrantica-seleccion-recomendada.txt', import.meta.url),
    'utf8',
  );

  it('saca los diez acordes', () => {
    const ficha = leerFichaFragrantica(pegado);
    expect(ficha.acordes).toHaveLength(10);
    expect(ficha.acordes[0]).toBe('ámbar');
    expect(ficha.acordes.at(-1)).toBe('herbal');
  });

  it('saca los tres niveles de la pirámide', () => {
    const ficha = leerFichaFragrantica(pegado);
    expect(ficha.notas.salida).toEqual([
      'bergamota',
      'pimienta rosa',
      'jazmín',
      'flor de azahar del naranjo',
    ]);
    expect(ficha.notas.corazon).toContain('elemí');
    expect(ficha.notas.fondo).toEqual(['ambroxan', 'ámbar', 'cedro', 'pachulí', 'ládano']);
  });

  it('saca los votos de estación y momento', () => {
    const ficha = leerFichaFragrantica(pegado);
    expect(ficha.estaciones).not.toBeNull();
    expect(ficha.momentos).not.toBeNull();
    // Los mismos porcentajes que da la lectura automatica del HTML completo:
    // acotar la seleccion no cambia el resultado.
    expect(ficha.estaciones?.PRIMAVERA.pct).toBe(27);
    expect(ficha.momentos?.DIA.pct).toBe(51);
  });
});

/* ------------------------------ pegar la pagina entera, con todo su ruido */

/**
 * Ficha de Fakhar Black tal como la copia el usuario al seleccionar la pagina
 * entera: menus, botones, la lista de fotos, las resenias y los titulares de
 * noticias del pie. Es el innerText real de la pagina renderizada.
 *
 * Aqui vive la trampa que motivo el anclaje del bloque de votos: entre las
 * noticias hay un titular, "9 PM NIGHT OUT Afnan: Cuando la fruta se convierte
 * en gamuza al anochecer". Buscando "night" por toda la fuente se encontraba
 * ese 9 antes que los 3.300 votos reales de noche, y el eje quedaba en 100 %
 * dia y 0 % noche: un numero rotundo y falso. Con esta misma entrada el parser
 * anterior devolvia exactamente eso.
 */
describe('pegar la ficha entera no se deja enganiar por el resto de la pagina', () => {
  const pegado = readFileSync(
    new URL('./fixtures/fragrantica-pegado-ruidoso.txt', import.meta.url),
    'utf8',
  );

  it('el titular "9 PM NIGHT OUT" sigue ahi, o el test no probaria nada', () => {
    expect(pegado).toContain('9 PM NIGHT OUT');
  });

  it('los votos de momento salen del bloque de votos, no del titular', () => {
    const ficha = leerFichaFragrantica(pegado);
    // 5.5k de dia frente a 3.3k de noche.
    expect(ficha.momentos?.DIA.pct).toBe(63);
    expect(ficha.momentos?.NOCHE.pct).toBe(38);
  });

  it('las estaciones tambien', () => {
    const ficha = leerFichaFragrantica(pegado);
    expect(ficha.estaciones?.INVIERNO.pct).toBe(11);
    expect(ficha.estaciones?.PRIMAVERA.pct).toBe(33);
    expect(ficha.estaciones?.VERANO.pct).toBe(33);
    expect(ficha.estaciones?.OTONO.pct).toBe(23);
  });

  it('la piramide no se duplica aunque la pagina repita cada nota', () => {
    const ficha = leerFichaFragrantica(pegado);
    expect(ficha.notas.salida).toEqual(['manzana', 'bergamota', 'jengibre']);
    expect(ficha.notas.corazon).toEqual(['lavanda', 'salvia', 'bayas de enebro', 'geranio']);
    expect(ficha.notas.fondo).toEqual(['haba tonka', 'cedro', 'Amberwood', 'vetiver']);
  });

  it('los acordes se cortan en "Buscar por acordes"', () => {
    const ficha = leerFichaFragrantica(pegado);
    expect(ficha.acordes).toHaveLength(10);
    expect(ficha.acordes).not.toContain('La tengo');
  });
});

/* ---------------------------------------------------- validacion de URL */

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

/* ------------------------------------------ datos sacados de la propia URL */

/**
 * Las URLs de ficha llevan la marca y el nombre en la ruta:
 *   /perfume/Lattafa-Perfumes/Fakhar-Black-70465.html
 * Sirve para que "Compartir → Scentify" desde el movil deje el paso 1 relleno
 * sin escribir nada. Los tres ejemplos son URLs reales.
 */
describe('marca y nombre salen de la URL de la ficha', () => {
  it.each([
    [
      'https://www.fragrantica.es/perfume/Lattafa-Perfumes/Fakhar-Black-70465.html',
      { marca: 'Lattafa Perfumes', nombre: 'Fakhar Black' },
    ],
    [
      'https://www.fragrantica.es/perfume/Armaf/Club-De-Nuit-Urban-Elixir-77860.html',
      { marca: 'Armaf', nombre: 'Club De Nuit Urban Elixir' },
    ],
    [
      'https://www.fragrantica.es/perfume/Rayhaan/Nava-Sol-138578.html',
      { marca: 'Rayhaan', nombre: 'Nava Sol' },
    ],
    [
      'https://www.fragrantica.com/perfume/Christian-Dior/Sauvage-31861.html',
      { marca: 'Christian Dior', nombre: 'Sauvage' },
    ],
  ])('%s', (url, esperado) => {
    expect(datosDeUrlFragrantica(url)).toEqual(esperado);
  });

  it('devuelve null si la URL no es de una ficha', () => {
    expect(datosDeUrlFragrantica('https://www.fragrantica.es/news/algo.html')).toBeNull();
    expect(datosDeUrlFragrantica('https://ejemplo.com/perfume/A/B-1.html')).toBeNull();
    expect(datosDeUrlFragrantica('cualquier cosa')).toBeNull();
  });

  it('un nombre sin id no cuenta: la ruta tiene que ser la de una ficha', () => {
    expect(
      datosDeUrlFragrantica('https://www.fragrantica.es/perfume/Armaf/Club-De-Nuit.html'),
    ).toBeNull();
  });
});

describe('urlDeFichaEn: el enlace dentro de lo pegado o compartido', () => {
  const ficha = 'https://www.fragrantica.es/perfume/Armaf/Club-De-Nuit-Urban-Elixir-77860.html';

  it('acepta el enlace solo, con espacios alrededor', () => {
    expect(urlDeFichaEn([`  ${ficha}\n`])).toBe(ficha);
  });

  it('lo encuentra detras del titulo y sin la puntuacion que arrastra Chrome', () => {
    expect(urlDeFichaEn([`Club De Nuit Urban Elixir Armaf (${ficha}),`])).toBe(ficha);
  });

  it('mira los campos en orden y salta los vacios', () => {
    expect(urlDeFichaEn([undefined, '', 'sin enlace', ficha])).toBe(ficha);
  });

  it('devuelve null si no hay ficha: otra pagina de Fragrantica no vale', () => {
    expect(urlDeFichaEn(['https://www.fragrantica.es/news/algo.html'])).toBeNull();
    expect(urlDeFichaEn(['http://www.fragrantica.es/perfume/Armaf/Club-77860.html'])).toBeNull();
    expect(urlDeFichaEn(['Sauvage de Dior'])).toBeNull();
  });
});

/* --------------------------------- votos sin pintar: nada de inventarlos */

/**
 * Lo que sirve el servidor de Fragrantica: la piramide y los acordes vienen,
 * pero los votos son un componente de Vue vacio que solo se pinta en el
 * navegador. Se construye de la ficha real cambiando su bloque de votos por
 * ese componente, con una reseña al lado que nombra «otoño» y «night» junto a
 * un numero, que es el ruido que tiene la pagina de verdad.
 */
function conVotosSinPintar(html: string): string {
  const inicio = html.indexOf('<!-- bloque 3 -->');
  const fin = html.indexOf('<!-- bloque 4 -->');
  return (
    html.slice(0, inicio) +
    `<!-- bloque 3 -->
<div class="tw-rating-card-header"><span class="tw-rating-card-label">Cuándo usarlo</span></div>
<div class="p-2"><seasons-rating-new :perfume_id="77860" type-chart="small-chart" colors="retro"></seasons-rating-new></div>
<div class="reseña"><p>Lo llevo en otoño por la noche</p><span>9</span><p>night</p><span>9</span></div>
` +
    html.slice(fin)
  );
}

/** El mismo bloque de votos con sus rotulos pero sin recuentos ni barras. */
function conVotosEnEsqueleto(html: string): string {
  const inicio = html.indexOf('<!-- bloque 3 -->');
  const fin = html.indexOf('<!-- bloque 4 -->');
  const bloque = html
    .slice(inicio, fin)
    .replace(/\sstyle="[^"]*width:[^"]*"/g, '')
    .replace(/(tabular-nums"[^>]*>)[^<]*</g, '$1<');
  return html.slice(0, inicio) + bloque + html.slice(fin);
}

describe('los votos que no se han pintado no se inventan', () => {
  const real = leerFichaFragrantica(fixture('popular'));

  it('con el componente sin pintar no hay votos, pero si notas y acordes', () => {
    const ficha = leerFichaFragrantica(conVotosSinPintar(fixture('popular')));

    expect(ficha.estaciones).toBeNull();
    expect(ficha.momentos).toBeNull();
    expect(ficha.notas).toEqual(real.notas);
    expect(ficha.acordes).toEqual(real.acordes);
  });

  it('con los rotulos sin recuentos ni barras no sale un 100 % de noche', () => {
    const ficha = leerFichaFragrantica(conVotosEnEsqueleto(fixture('popular')));

    expect(ficha.estaciones).toBeNull();
    expect(ficha.momentos).toBeNull();
  });

  it('la ficha pintada sigue dando sus votos', () => {
    expect(real.estaciones?.INVIERNO.votos).toBe(2300);
    expect(real.momentos?.NOCHE.votos).toBe(2700);
  });
});

/* ------------------------------------------------------ foto del frasco */

describe('fotoDelFrasco', () => {
  it('da la misma foto que pinta la cabecera de la ficha real', () => {
    // La de tests/fixtures/fragrantica-popular.html, `itemprop="image"`.
    const url = 'https://www.fragrantica.es/perfume/Armaf/Club-De-Nuit-Urban-Elixir-77860.html';
    expect(fixture('popular')).toContain(fotoDelFrasco(url, 'grande'));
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
