/**
 * Seccion 5 — Lectura de una ficha de Fragrantica.
 *
 * Esto es un parser, no un scraper: no recorre el sitio, no sigue enlaces y no
 * se dispara solo. Recibe el HTML de UNA ficha que el usuario ha pedido, o el
 * texto que ha copiado del navegador cuando la peticion falla, y saca de ahi lo
 * que se enseña como apoyo visual al categorizar.
 *
 * Los votos NO se persisten (5.3): salen de aqui, se pintan junto a cada
 * casilla y se descartan al guardar. Ninguna logica de negocio depende de ellos.
 *
 * El parser es deliberadamente tolerante. El bloque se renderiza distinto
 * segun haya muchos votos o pocos, y en la ficha conviven el numero visible y
 * el `style="width:X%"` de la barra: se extraen los dos y se usa el que haya.
 */
import { MAXIMO_PARECIDOS, type Parecido } from './parecidos';
import type { Estacion, Momento } from './tipos';

export interface VotoEje {
  /** Numero de votos, si la ficha lo enseña. */
  votos: number | null;
  /** Anchura de la barra en porcentaje, si esta en el `style`. */
  anchura: number | null;
  /** Normalizado sobre el total del eje, que es lo que se pinta. */
  pct: number;
}

export interface PiramideNotas {
  salida: string[];
  corazon: string[];
  fondo: string[];
}

export interface FichaFragrantica {
  estaciones: Record<Estacion, VotoEje> | null;
  momentos: Record<Momento, VotoEje> | null;
  notas: PiramideNotas;
  marca: string | null;
  anio: number | null;
  acordes: string[];
  /** Los primeros de «Esta fragancia me recuerda a», en el orden de la ficha. */
  parecidos: Parecido[];
}

/** Etiquetas de cada eje, en ingles y en español. */
const ETIQUETAS_ESTACION: Record<Estacion, string[]> = {
  INVIERNO: ['winter', 'invierno'],
  PRIMAVERA: ['spring', 'primavera'],
  VERANO: ['summer', 'verano'],
  OTONO: ['fall', 'autumn', 'otoño', 'otono'],
};

const ETIQUETAS_MOMENTO: Record<Momento, string[]> = {
  DIA: ['day', 'daytime', 'día', 'dia'],
  NOCHE: ['night', 'nighttime', 'noche'],
};

/**
 * Rotulos de la piramide. La ficha en español titula los niveles "Notas de
 * Salida", "Corazón" y "Base" a secas; la inglesa, "Top/Middle/Base Notes".
 * Los mas largos van primero para que "Notas de Corazón" gane a "Corazón".
 */
const ETIQUETAS_NIVEL: Record<keyof PiramideNotas, string[]> = {
  salida: ['notas de salida', 'notas de cabeza', 'top notes', 'salida'],
  corazon: [
    'notas de corazón',
    'notas de corazon',
    'middle notes',
    'heart notes',
    'corazón',
    'corazon',
  ],
  fondo: ['notas de fondo', 'notas de base', 'base notes', 'fondo', 'base'],
};

/**
 * El bloque de votos de estacion y momento.
 *
 * Buscar las etiquetas por toda la fuente es peligroso en el texto pegado: una
 * ficha real traia el titular "9 PM NIGHT OUT Afnan" entre las noticias del
 * pie, y de ahi salia "night" con un 9 al lado, que ganaba a los 3.300 votos
 * reales de noche y dejaba el eje en 100 % dia. Acotar al bloque es lo mismo
 * que ya se hace con la piramide y su contenedor.
 */
const INICIO_VOTOS = ['cuándo usarlo', 'cuando usarlo', 'when to wear'];

/** Lo que Fragrantica pinta justo despues del bloque de votos. */
const FIN_VOTOS = [
  'calificación',
  'calificacion',
  'rating',
  'reseñas',
  'resenas',
  'reviews',
  'composición de la fragancia',
  'composicion de la fragancia',
  'pirámide del perfume',
  'piramide del perfume',
  'fragrance pyramid',
  'votar por ingredientes',
  'vote for ingredients',
];

/** La piramide estructurada vive en este contenedor. */
const ANCLA_PIRAMIDE = 'id="pyramid"';

/**
 * Donde termina la piramide: lo que Fragrantica pinta justo despues. Los dos
 * primeros son los de la ficha actual; el resto cubren maquetaciones antiguas
 * y el texto pegado a mano, donde no hay contenedor que acote nada.
 */
const FIN_PIRAMIDE = [
  'votar por ingredientes',
  'vote for ingredients',
  'califica solamente',
  'rate only',
  'when to wear',
  'cuándo usarlo',
  'cuando usarlo',
  'main accords',
  'acordes principales',
  'longevity',
  'duración',
  'sillage',
  'estela',
  'reviews',
  'opiniones',
];

/**
 * Rotulos de las secciones vecinas. Sirven de tope: cuando aparece uno, el
 * bloque que se estaba leyendo ha terminado.
 */
const ROTULOS_SECCION = [
  // El enlace que Fragrantica pone justo debajo de los acordes.
  'buscar por acordes',
  'search by accords',
  'cuándo usarlo',
  'cuando usarlo',
  'when to wear',
  'pirámide del perfume',
  'piramide del perfume',
  'fragrance pyramid',
  'composición de la fragancia',
  'composicion de la fragancia',
  'votar por ingredientes',
  'vote for ingredients',
  'longevidad',
  'longevity',
  'estela',
  'sillage',
];

/** Rotulos del propio bloque que no son notas. */
const RUIDO_PIRAMIDE = [
  'composición de la fragancia',
  'composicion de la fragancia',
  'pirámide del perfume',
  'piramide del perfume',
  'fragrance pyramid',
  'mostrar votos',
  'ocultar votos',
  'mostrar etiquetas',
  'ocultar etiquetas',
  'show votes',
  'hide votes',
];

/** Donde termina la piramide: lo que Fragrantica pinta justo despues. */
const MARCADORES_FIN_PIRAMIDE = [
  'when to wear',
  'cuándo usarlo',
  'cuando usarlo',
  'main accords',
  'acordes principales',
  'longevity',
  'duración',
  'sillage',
  'estela',
  'reviews',
  'opiniones',
];

/** Ventana, en caracteres, en la que se busca el dato asociado a una etiqueta. */
const VENTANA = 700;

const escapar = (texto: string) => texto.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');

/**
 * Posiciones donde aparece una etiqueta como palabra suelta, no como parte de
 * otra ("day" no debe casar dentro de "Monday" ni de "everyday").
 */
function posicionesDe(fuente: string, etiqueta: string): number[] {
  const patron = new RegExp(`(^|[^\\p{L}])${escapar(etiqueta)}([^\\p{L}]|$)`, 'giu');
  const encontradas: number[] = [];
  for (const coincidencia of fuente.matchAll(patron)) {
    if (coincidencia.index !== undefined) encontradas.push(coincidencia.index);
  }
  return encontradas;
}

const pareceHtml = (fuente: string) => /<[a-z!/]/i.test(fuente);

/**
 * El numero visible de votos.
 *
 * En HTML solo se acepta un nodo de texto que sea exactamente un numero. El
 * barrido suelto se reserva al texto pegado: en una pagina real hay digitos por
 * todas partes (`class="cell small-9"`, `background: #cc9966`) y confundirlos
 * con votos es peor que no encontrar ninguno.
 */
/**
 * Convierte el recuento tal y como lo escribe la ficha.
 *
 * Fragrantica abrevia: "2.8k" son 2800 y "140K" son 140000. Tambien aparecen
 * exactos con separador de millar ("140,437"). Un numero sin sufijo y con coma
 * seguida de exactamente tres digitos es un millar; con una o dos cifras
 * detras, un decimal.
 */
function aNumero(texto: string, sufijo: string | undefined): number | null {
  const esMillar = /^\d{1,3}(,\d{3})+$/.test(texto);
  const limpio = esMillar ? texto.replace(/,/g, '') : texto.replace(',', '.');
  const valor = Number(limpio);
  if (!Number.isFinite(valor)) return null;

  const factor = sufijo?.toLowerCase() === 'k' ? 1000 : sufijo?.toLowerCase() === 'm' ? 1e6 : 1;
  return Math.round(valor * factor);
}

const NUMERO = String.raw`(\d{1,3}(?:,\d{3})+|\d+(?:[.,]\d+)?)\s*([kKmM])?`;

/**
 * Posiciones donde la etiqueta aparece como NODO DE TEXTO completo.
 *
 * Es lo que hace falta para los rotulos: "base" suelto casa dentro de clases
 * como `text-base`, y eso cortaba la seccion de corazon antes de tiempo.
 */
function posicionesDeNodo(fuente: string, etiqueta: string): number[] {
  const patron = new RegExp(`>(\\s*)${escapar(etiqueta)}\\s*<`, 'giu');
  const encontradas: number[] = [];
  for (const coincidencia of fuente.matchAll(patron)) {
    if (coincidencia.index === undefined) continue;
    // Se apunta al inicio de la etiqueta, no al '>' que la precede.
    encontradas.push(coincidencia.index + 1 + (coincidencia[1]?.length ?? 0));
  }
  return encontradas;
}

/**
 * Posiciones de un rotulo. En HTML se prefiere el nodo de texto exacto, que es
 * como se maquetan de verdad; si no aparece asi, se cae a la busqueda suelta
 * para no perder maquetaciones raras ni el texto pegado.
 */
function posicionesDeRotulo(fuente: string, etiqueta: string, esHtml: boolean): number[] {
  if (!esHtml) return posicionesDe(fuente, etiqueta);
  const comoNodo = posicionesDeNodo(fuente, etiqueta);
  return comoNodo.length > 0 ? comoNodo : posicionesDe(fuente, etiqueta);
}

function primerNumero(fragmento: string, esHtml: boolean): number | null {
  const enNodo = fragmento.match(new RegExp(`>\\s*${NUMERO}\\s*<`));
  if (enNodo?.[1]) return aNumero(enNodo[1], enNodo[2]);
  if (esHtml) return null;
  const suelto = fragmento.match(new RegExp(`(^|[^\\d%.,])${NUMERO}(?![\\d%.,])`));
  return suelto?.[2] ? aNumero(suelto[2], suelto[3]) : null;
}

/**
 * La anchura de la barra.
 *
 * La barra vive dentro de un contenedor que casi siempre lleva `width: 100%`,
 * asi que quedarse con la primera anchura daria 100 en todas las estaciones.
 * La barra de verdad es la que ademas pinta un `background`.
 */
function primeraAnchura(fragmento: string): number | null {
  const anchuraDe = (estilo: string) => estilo.match(/width:\s*([\d.]+)\s*%/i)?.[1];

  const estilos = [...fragmento.matchAll(/style\s*=\s*["']([^"']*)["']/gi)].map((m) => m[1] ?? '');
  const barra = estilos.find((e) => anchuraDe(e) && /background/i.test(e));
  const cualquiera = barra ?? estilos.find((e) => anchuraDe(e));
  if (cualquiera) return Number(anchuraDe(cualquiera));

  const suelta = fragmento.match(/width:\s*([\d.]+)\s*%/i);
  return suelta?.[1] ? Number(suelta[1]) : null;
}

/**
 * Dato crudo de una etiqueta: se mira primero por delante (lo habitual: la
 * barra va detras del nombre) y luego por detras, porque hay maquetaciones
 * donde el nombre va a la derecha de la barra.
 */
function datoDe(
  fuente: string,
  etiquetas: string[],
  esHtml: boolean,
): { votos: number | null; anchura: number | null } {
  const sinAnchuras = (t: string) => t.replace(/width:\s*[\d.]+\s*%/gi, '');

  for (const etiqueta of etiquetas) {
    for (const posicion of posicionesDeRotulo(fuente, etiqueta, esHtml)) {
      const despues = fuente.slice(posicion, posicion + VENTANA);
      const antes = fuente.slice(Math.max(0, posicion - VENTANA), posicion);
      const anchura = primeraAnchura(despues) ?? primeraAnchura(antes);
      const votos =
        primerNumero(sinAnchuras(despues), esHtml) ?? primerNumero(sinAnchuras(antes), esHtml);
      if (anchura !== null || votos !== null) return { votos, anchura };
    }
  }
  return { votos: null, anchura: null };
}

/**
 * Recorta la fuente al bloque de votos. Si no se encuentra el rotulo de
 * apertura se devuelve la fuente entera, que es el comportamiento de siempre.
 */
function bloqueDeVotos(fuente: string, esHtml: boolean): string {
  const inicio = INICIO_VOTOS.flatMap((rotulo) =>
    posicionesDeRotulo(fuente, rotulo, esHtml),
  ).sort((a, b) => a - b)[0];
  if (inicio === undefined) return fuente;

  const resto = fuente.slice(inicio);
  const fin = FIN_VOTOS.flatMap((rotulo) => posicionesDeRotulo(resto, rotulo, esHtml))
    .filter((posicion) => posicion > 0)
    .sort((a, b) => a - b)[0];
  return fin === undefined ? resto : resto.slice(0, fin);
}

/**
 * El componente de Vue que pinta los votos de estacion y momento. En una
 * pagina ya pintada no queda: Vue lo sustituye por las barras.
 */
const VOTOS_SIN_PINTAR = /<seasons-rating-new\b/i;

/** Cuantas etiquetas de un eje han encontrado un recuento o una barra. */
function etiquetasConDato(eje: Record<string, VotoEje>): number {
  return Object.values(eje).filter((voto) => voto.votos !== null || voto.anchura !== null).length;
}

/** Normaliza un eje a porcentajes sobre su propio total (paso 4 de la 5.1). */
function normalizarEje<C extends string>(
  fuente: string,
  etiquetas: Record<C, string[]>,
  esHtml: boolean,
): Record<C, VotoEje> | null {
  const crudos = {} as Record<C, { votos: number | null; anchura: number | null }>;
  let hayAlgo = false;

  for (const clave of Object.keys(etiquetas) as C[]) {
    const dato = datoDe(fuente, etiquetas[clave], esHtml);
    crudos[clave] = dato;
    if (dato.votos !== null || dato.anchura !== null) hayAlgo = true;
  }
  if (!hayAlgo) return null;

  // Se prefiere el recuento de votos; si la ficha no lo enseña, la anchura.
  const hayVotos = (Object.values(crudos) as { votos: number | null }[]).some(
    (d) => d.votos !== null,
  );
  const valorDe = (dato: { votos: number | null; anchura: number | null }) =>
    (hayVotos ? dato.votos : dato.anchura) ?? 0;

  const total = (Object.values(crudos) as { votos: number | null; anchura: number | null }[]).reduce(
    (suma, dato) => suma + valorDe(dato),
    0,
  );

  const resultado = {} as Record<C, VotoEje>;
  for (const clave of Object.keys(etiquetas) as C[]) {
    const dato = crudos[clave];
    resultado[clave] = {
      votos: dato.votos,
      anchura: dato.anchura,
      pct: total > 0 ? Math.round((100 * valorDe(dato)) / total) : 0,
    };
  }
  return resultado;
}

/* --------------------------------------------------------- piramide de notas */

const RUIDO = new Set([
  'notes', 'note', 'notas', 'nota', 'and', 'y', 'perfume', 'fragrance', 'accords',
  'top', 'middle', 'heart', 'base', 'salida', 'corazon', 'corazón', 'fondo',
  'reviews', 'pyramid', 'piramide', 'pirámide',
]);

/**
 * Trocea un fragmento en textos candidatos. En HTML los nodos de texto ya
 * separan cada nota; en texto pegado hay que partir por lineas y comas, porque
 * ahi no hay etiquetas que lo hagan.
 */
function trocearTexto(fragmento: string, esHtml: boolean): string[] {
  if (esHtml) return limpiarTexto(fragmento).slice(1);
  return fragmento
    .split(/[\n;,]+/)
    .map((t) => t.trim())
    .filter(Boolean)
    .slice(1);
}

function limpiarTexto(html: string): string[] {
  return html
    .replace(/<script[\s\S]*?<\/script>/gi, ' ')
    .replace(/<style[\s\S]*?<\/style>/gi, ' ')
    .split(/<[^>]*>/)
    .map((t) => t.replace(/&amp;/g, '&').replace(/&nbsp;/g, ' ').trim())
    .filter(Boolean);
}

function esNombreDeNota(texto: string): boolean {
  if (texto.length < 2 || texto.length > 40) return false;
  // El corte entre niveles puede partir una etiqueta por la mitad ("<h4").
  if (texto.includes('<') || texto.includes('>')) return false;
  if (/^[\d\s.,%|·-]+$/.test(texto)) return false;
  if (RUIDO.has(texto.toLowerCase())) return false;
  return /\p{L}/u.test(texto);
}

/**
 * Region donde buscar la piramide.
 *
 * Importa acotarla: el rotulo "Notas de Salida" aparece tambien en el
 * `<meta description>` y en la prosa del resumen, mucho antes que la piramide
 * de verdad, y cortar desde ahi se traga media pagina (el menu de idiomas
 * incluido, que fue justo lo que pasaba).
 */
function regionPiramide(fuente: string): { inicio: number; fin: number } {
  const ancla = fuente.indexOf(ANCLA_PIRAMIDE);
  if (ancla < 0) return { inicio: 0, fin: fuente.length };

  const cierres = FIN_PIRAMIDE.flatMap((marcador) =>
    posicionesDe(fuente, marcador).filter((p) => p > ancla),
  ).sort((a, b) => a - b);

  return { inicio: ancla, fin: Math.min(cierres[0] ?? fuente.length, ancla + 20000) };
}

function esRuidoDePiramide(texto: string): boolean {
  const clave = texto.toLowerCase();
  return (
    RUIDO_PIRAMIDE.includes(clave) ||
    Object.values(ETIQUETAS_NIVEL).some((etiquetas) => etiquetas.includes(clave))
  );
}

const piramideVacia = (p: PiramideNotas) =>
  p.salida.length === 0 && p.corazon.length === 0 && p.fondo.length === 0;

/**
 * Dos caminos, y el orden depende de lo que se reciba.
 *
 * En HTML manda el bloque estructurado, que es como se renderiza la ficha.
 * En texto pegado manda la prosa del resumen: ahi no hay etiquetas que separen
 * una nota de la siguiente, y trocear por comas convierte "a, b y c" en dos
 * notas en vez de tres.
 */
function extraerPiramide(fuente: string): PiramideNotas {
  const esHtml = pareceHtml(fuente);
  const primero = esHtml ? piramideEstructurada(fuente) : piramideEnProsa(fuente);
  if (!piramideVacia(primero)) return primero;
  return esHtml ? piramideEnProsa(fuente) : piramideEstructurada(fuente);
}

function piramideEstructurada(fuente: string): PiramideNotas {
  const { inicio, fin } = regionPiramide(fuente);
  const region = fuente.slice(inicio, fin);
  const esHtml = pareceHtml(region);

  const niveles = Object.keys(ETIQUETAS_NIVEL) as (keyof PiramideNotas)[];
  const cortes = niveles
    .map((nivel) => {
      // En HTML, solo como nodo de texto: buscado a pelo, «base» casa con la
      // clase `text-base` y se inventa un nivel de fondo que no existe.
      const posiciones = ETIQUETAS_NIVEL[nivel]
        .flatMap((etiqueta) =>
          esHtml ? posicionesDeNodo(region, etiqueta) : posicionesDe(region, etiqueta),
        )
        .sort((a, b) => a - b);
      return { nivel, inicio: posiciones[0] ?? -1 };
    })
    .filter((c) => c.inicio >= 0)
    .sort((a, b) => a.inicio - b.inicio);

  const piramide: PiramideNotas = { salida: [], corazon: [], fondo: [] };

  // Ficha sin piramide: Fragrantica enseña las notas en un solo bloque, sin
  // «Salida/Corazón/Base». Van todas a corazon, que es el nivel que no presume
  // nada de cuando se huelen y el que la base de datos admite.
  if (cortes.length === 0) {
    piramide.corazon = notasSinNiveles(fuente);
    return piramide;
  }

  cortes.forEach((corte, i) => {
    // La frontera de verdad es el nivel siguiente. Para el ultimo nivel, que no
    // tiene ninguno detras, vale el primer bloque que venga despues; y como
    // ultimo recurso un tope holgado, porque entre una nota y la siguiente hay
    // imagenes y SVG que ocupan miles de caracteres.
    const siguienteBloque = FIN_PIRAMIDE.flatMap((marcador) =>
      posicionesDe(region, marcador).filter((pos) => pos > corte.inicio),
    ).sort((a, b) => a - b)[0];

    const final = Math.min(
      cortes[i + 1]?.inicio ?? Number.POSITIVE_INFINITY,
      siguienteBloque ?? Number.POSITIVE_INFINITY,
      corte.inicio + 20000,
      region.length,
    );
    const trozo = region.slice(corte.inicio, final);
    const nombres = trocearTexto(trozo, esHtml).filter(
      (t) => esNombreDeNota(t) && !esRuidoDePiramide(t),
    );
    piramide[corte.nivel] = [...new Set(nombres)];
  });

  return piramide;
}

/** Rotulos que abren el bloque de notas en el texto pegado, sin contenedor. */
const INICIO_PIRAMIDE_TEXTO = [
  'composición de la fragancia',
  'composicion de la fragancia',
  'pirámide del perfume',
  'piramide del perfume',
  'fragrance pyramid',
  'perfume pyramid',
];

/**
 * Las notas de una ficha que no las reparte por niveles.
 *
 * En HTML hace falta el contenedor de la piramide: sin el no hay forma de
 * saber donde empiezan las notas y se colaria la pagina entera. Dentro, cada
 * nota es un enlace a su pagina (`/notas/...`, `/notes/...`); si la maqueta
 * cambia y no los hay, valen los nodos de texto que no son rotulos.
 */
function notasSinNiveles(fuente: string): string[] {
  const esHtml = pareceHtml(fuente);
  let trozo: string;

  if (esHtml) {
    if (!fuente.includes(ANCLA_PIRAMIDE)) return [];
    const { inicio, fin } = regionPiramide(fuente);
    trozo = fuente.slice(inicio, fin);
  } else {
    const inicio = INICIO_PIRAMIDE_TEXTO.flatMap((r) => posicionesDe(fuente, r)).sort(
      (a, b) => a - b,
    )[0];
    if (inicio === undefined) return [];
    const resto = fuente.slice(inicio);
    const fin = FIN_PIRAMIDE.flatMap((m) => posicionesDe(resto, m))
      .filter((p) => p > 0)
      .sort((a, b) => a - b)[0];
    trozo = resto.slice(0, Math.min(fin ?? resto.length, 5000));
  }

  const valida = (t: string) => esNombreDeNota(t) && !esRuidoDePiramide(t);

  if (esHtml) {
    const enlaces = [
      ...trozo.matchAll(/<a\b[^>]*href=["'][^"']*\/(?:notas|notes)\/[^"']*["'][^>]*>([\s\S]*?)<\/a>/gi),
    ]
      .map((m) => limpiarTexto(m[1] ?? '').join(' ').trim())
      .filter(valida);
    if (enlaces.length > 0) return [...new Set(enlaces)];
    return [...new Set(limpiarTexto(trozo).filter(valida))];
  }

  return [
    ...new Set(
      trozo
        .split(/[\n;,]+/)
        .map((t) => t.trim())
        .filter(valida),
    ),
  ];
}

/**
 * Segundo camino: la frase del resumen.
 *
 *   "Las Notas de Salida son bergamota, pimienta rosa y jazmín; las Notas de
 *    Corazón son lavanda...; las Notas de Fondo son ámbar, cedro y ládano."
 *
 * Es lo que hay cuando el usuario pega texto en vez de HTML (fallback de 5.2).
 */
function piramideEnProsa(fuente: string): PiramideNotas {
  const texto = pareceHtml(fuente) ? limpiarTexto(fuente).join(' ') : fuente;
  const piramide: PiramideNotas = { salida: [], corazon: [], fondo: [] };

  const patrones: Record<keyof PiramideNotas, RegExp> = {
    salida: /notas? de (?:salida|cabeza)\s+(?:son|es)\s+([^;.]+)/i,
    corazon: /notas? de coraz[oó]n\s+(?:son|es)\s+([^;.]+)/i,
    fondo: /notas? de (?:fondo|base)\s+(?:son|es)\s+([^;.]+)/i,
  };

  for (const [nivel, patron] of Object.entries(patrones) as [keyof PiramideNotas, RegExp][]) {
    const encontrado = texto.match(patron)?.[1];
    if (encontrado) piramide[nivel] = listaDeNotas(encontrado);
  }

  // Ficha sin piramide: el resumen no habla de niveles, solo de «las notas».
  //   "Las notas de la fragancia son pistacho, caramelo salado y vainilla."
  if (piramideVacia(piramide)) {
    const plana = texto.match(
      /\bnotas?(?: (?:olfativas|principales|de (?:la|esta) fragancia|del perfume))?\s+(?:son|es|incluyen|incluye)\s+([^;.]+)/i,
    )?.[1];
    if (plana) piramide.corazon = listaDeNotas(plana);
  }

  return piramide;
}

/** "a, b y c" -> tres notas. El parentesis de "cempasúchil (tagete, clavelón)" se respeta. */
function listaDeNotas(frase: string): string[] {
  return frase
    .split(/,(?![^(]*\))|\s+(?:y|e|and)\s+(?![^(]*\))/)
    .map((t) => t.trim())
    .filter(esNombreDeNota);
}

/* -------------------------------------------------------- marca, año, acordes */

function extraerMarca(html: string): string | null {
  const itemprop = html.match(/itemprop=["']brand["'][^>]*>\s*(?:<[^>]*>\s*)*([^<]{2,60})/i);
  if (itemprop?.[1]) return itemprop[1].trim();
  const titulo = html.match(/<title>\s*([^<]*?)\s+(?:by|de)\s+([^<|]{2,60})/i);
  return titulo?.[2]?.trim() ?? null;
}

function extraerAnio(fuente: string): number | null {
  // La ficha española dice "se lanzó en 2022"; la inglesa, "was launched in".
  const lanzamiento = fuente.match(
    /(?:launched in|was launched in|se lanz[oó] en|lanzado en|del año)\s*(\d{4})/i,
  );
  const anio = lanzamiento?.[1] ?? fuente.match(/\b(19\d{2}|20[0-4]\d)\b/)?.[1];
  if (!anio) return null;
  const numero = Number(anio);
  return numero >= 1700 && numero <= new Date().getFullYear() + 1 ? numero : null;
}

/**
 * Acordes principales.
 *
 * Van bajo un rotulo "acordes principales" y despues, cada uno en su propio
 * nodo de texto junto a la barra de color. Se cortan al primer texto que ya no
 * parece un acorde para no arrastrar lo que venga debajo.
 */
function extraerAcordes(fuente: string): string[] {
  const rotulos = ['acordes principales', 'main accords'];
  const inicio = rotulos
    .flatMap((rotulo) => posicionesDeRotulo(fuente, rotulo, pareceHtml(fuente)))
    .sort((a, b) => a - b)[0];
  if (inicio === undefined) return [];

  const trozo = fuente.slice(inicio, inicio + 4000);
  const candidatos = trocearTexto(trozo, pareceHtml(trozo));

  const acordes: string[] = [];
  for (const texto of candidatos) {
    const clave = texto.toLowerCase();
    if (rotulos.includes(clave)) continue;
    // El rotulo de la seccion siguiente cierra la lista.
    if (ROTULOS_SECCION.includes(clave)) break;
    // Un acorde es una o dos palabras; en cuanto aparece una frase, se acabo.
    if (!esNombreDeNota(texto) || texto.split(/\s+/).length > 3) break;
    acordes.push(texto);
    if (acordes.length >= 12) break;
  }
  return [...new Set(acordes)];
}

/* ----------------------------------------- esta fragancia me recuerda a */

const INICIO_PARECIDOS = [
  'esta fragancia me recuerda a',
  'este perfume me recuerda a',
  'this perfume reminds me of',
  'this fragrance reminds me of',
];

/**
 * Lo que puede venir detras del bloque. Solo importa si trae menos de tres
 * perfumes: con tres ya se ha parado. Se comparan contra el principio de cada
 * linea, asi que «Reseñas (208)» cuenta como «reseñas».
 */
const FIN_PARECIDOS = [
  'a los usuarios que les gusta esta fragancia',
  'people who like this also like',
  'encuentra más recomendaciones',
  'find more recommendations',
  'agrega tu reseña',
  'add your review',
  'reseñas',
  'reviews',
  'colecciones',
  'diseñador',
  'designer',
  'fotos de fragram',
  'fragram photos',
  'composición de la fragancia',
  'pirámide del perfume',
  'fragrance pyramid',
  'votar por ingredientes',
  'vote for ingredients',
  'cuándo usarlo',
  'when to wear',
  'valoraciones de usuarios',
  'perfume rating',
  'fragancias que he visto recientemente',
];

/** Botones y rotulos de las tarjetas que no son ni nombre ni voto. */
const RUIDO_PARECIDOS = new Set([
  'comparar',
  'compare',
  'votar',
  'vote',
  'ver más',
  'ver todo',
  'mostrar más',
  'show more',
  'see all',
  'me gusta',
  'no me gusta',
  'like',
  'dislike',
]);

/** Por si el bloque no cierra con nada conocido: veinte tarjetas sobran. */
const LINEAS_MAXIMAS_PARECIDOS = 200;

const NUMERO_GLOBAL = new RegExp(NUMERO, 'g');

/** La fuente partida en lineas de texto, sea HTML o texto pegado. */
function lineasDeTexto(fuente: string): string[] {
  const lineas = pareceHtml(fuente) ? limpiarTexto(fuente) : fuente.split(/\r?\n/);
  return lineas.map((l) => l.replace(/\s+/g, ' ').trim()).filter(Boolean);
}

/**
 * Lee las tarjetas de un bloque. Cada una es la marca, el nombre y los dos
 * recuentos, a favor y en contra, en ese orden:
 *
 *   Versace / Eros / 1.2k / 87
 *
 * Los votos se cierran al llegar el texto de la tarjeta siguiente, y son los
 * dos ULTIMOS numeros: hay perfumes que se llaman con un numero («212», «28»),
 * y ese va delante, con el nombre. De lo que queda delante valen las dos
 * ultimas lineas, marca y nombre: lo anterior es algun rotulo suelto, y
 * arrastrarlo daria un nombre largo que la validacion rechazaria.
 */
function tarjetasDeParecidos(lineas: string[]): Parecido[] {
  const parecidos: Parecido[] = [];
  let textos: string[] = [];
  let numeros: { crudo: string; valor: number }[] = [];

  const cerrar = () => {
    if (textos.length > 0 && numeros.length >= 2) {
      const [positivos, negativos] = numeros.slice(-2).map((n) => n.valor) as [number, number];
      const partes = [...textos, ...numeros.slice(0, -2).map((n) => n.crudo)].slice(-2);
      parecidos.push({
        nombre: partes.at(-1)!,
        marca: partes.length > 1 ? partes[0]! : null,
        positivos,
        negativos,
      });
      textos = [];
    } else if (numeros.length === 1 && textos.length > 0) {
      // Un numero suelto entre textos no es un voto: es parte del nombre.
      textos.push(numeros[0]!.crudo);
    }
    numeros = [];
  };

  for (const linea of lineas.slice(0, LINEAS_MAXIMAS_PARECIDOS)) {
    const clave = linea.toLowerCase();
    if (FIN_PARECIDOS.some((fin) => clave.startsWith(fin))) break;

    // Porcentajes, iconos y botones: ni nombre ni voto.
    if (linea.includes('%') || !/[\p{L}\d]/u.test(linea) || RUIDO_PARECIDOS.has(clave)) continue;

    // Solo cifras, con algun icono alrededor: votos. Cubre tambien los dos
    // recuentos en una misma linea («👍 1.2k 👎 87»).
    if (!/\p{L}/u.test(linea.replace(NUMERO_GLOBAL, ''))) {
      for (const [crudo, cifra, sufijo] of linea.matchAll(NUMERO_GLOBAL)) {
        const valor = aNumero(cifra!, sufijo);
        if (valor !== null) numeros.push({ crudo: crudo.trim(), valor });
      }
      continue;
    }
    // Una frase no es un nombre: es la explicacion del bloque o lo que venga.
    if (linea.length > 80) continue;

    if (numeros.length > 0) cerrar();
    if (parecidos.length >= MAXIMO_PARECIDOS) return parecidos;
    textos.push(linea);
  }
  cerrar();
  return parecidos.slice(0, MAXIMO_PARECIDOS);
}

/**
 * «Esta fragancia me recuerda a»: los perfumes que los usuarios han votado
 * como parecidos, con sus votos a favor y en contra.
 *
 * Fragrantica lo pinta en el navegador, despues de cargar la pagina, asi que
 * la peticion del servidor no suele traerlo; el texto que manda el boton
 * «Enviar a Scentify», o el que se pega, si. Por eso se lee por lineas de
 * texto, que es lo que tienen en comun las dos fuentes.
 *
 * Si el rotulo sale mas de una vez (un indice, un enlace), vale el primero que
 * traiga tarjetas.
 */
function extraerParecidos(fuente: string): Parecido[] {
  const lineas = lineasDeTexto(fuente);
  for (let i = 0; i < lineas.length; i++) {
    const clave = lineas[i]!.toLowerCase();
    if (!INICIO_PARECIDOS.some((inicio) => clave.startsWith(inicio))) continue;
    const parecidos = tarjetasDeParecidos(lineas.slice(i + 1));
    if (parecidos.length > 0) return parecidos;
  }
  return [];
}

/* ------------------------------------------------------------------ entrada */

/**
 * Lee una ficha completa. Sirve igual para el HTML descargado por el servidor
 * y para el texto que el usuario pega cuando la peticion falla: el segundo
 * fallback de la 5.2 usa las mismas reglas.
 */
export function leerFichaFragrantica(fuente: string): FichaFragrantica {
  const esHtml = pareceHtml(fuente);
  const votos = bloqueDeVotos(fuente, esHtml);
  /**
   * Si el recorte no da nada —una maquetacion sin el rotulo esperado, o un
   * pegado que empieza ya dentro del bloque— se vuelve a intentar con la
   * fuente entera, que es como se comportaba antes.
   *
   * En HTML, el respaldo tiene que encontrar dato en dos etiquetas por lo
   * menos. Una ficha con votos los pinta todos; uno solo es un numero suelto
   * que ha caido cerca, como la nota «4.34» de la valoracion justo detras de
   * «Noche», y daba un 100 % de noche rotundo y falso.
   */
  const respaldo = <C extends string>(etiquetas: Record<C, string[]>) => {
    if (votos === fuente) return null;
    const eje = normalizarEje(fuente, etiquetas, esHtml);
    return eje && (!esHtml || etiquetasConDato(eje) >= 2) ? eje : null;
  };
  /**
   * El componente de los votos sin pintar: el HTML tal como lo sirve el
   * servidor, o una pagina capturada antes de que Vue lo montase. Ahi no hay
   * votos que leer, y lo que hubiera cerca de «fall» o de «night» seria un
   * numero de una reseña.
   */
  const sinPintar = esHtml && VOTOS_SIN_PINTAR.test(fuente);
  const eje = <C extends string>(etiquetas: Record<C, string[]>) =>
    sinPintar ? null : (normalizarEje(votos, etiquetas, esHtml) ?? respaldo(etiquetas));

  return {
    estaciones: eje(ETIQUETAS_ESTACION),
    momentos: eje(ETIQUETAS_MOMENTO),
    notas: extraerPiramide(fuente),
    marca: extraerMarca(fuente),
    anio: extraerAnio(fuente),
    acordes: extraerAcordes(fuente),
    parecidos: extraerParecidos(fuente),
  };
}

/**
 * Marca y nombre sacados de la propia URL.
 *
 * Las fichas siguen siempre el patron /perfume/<Marca>/<Nombre>-<id>.html, con
 * guiones por espacios:
 *
 *   /perfume/Lattafa-Perfumes/Fakhar-Black-70465.html
 *   -> { marca: 'Lattafa Perfumes', nombre: 'Fakhar Black' }
 *
 * Con esto, compartir la ficha desde el movil deja el paso 1 del alta relleno
 * sin escribir nada, y sin depender de que la lectura de la pagina funcione:
 * la URL la tenemos siempre, aunque Cloudflare bloquee la peticion.
 *
 * Es una conveniencia, no una fuente de verdad: el usuario ve los dos campos
 * y los corrige si la URL trae el nombre abreviado o de otra forma.
 */
export function datosDeUrlFragrantica(url: string): { marca: string; nombre: string } | null {
  if (!esUrlDeFichaValida(url)) return null;

  let ruta: string;
  try {
    ruta = new URL(url).pathname;
  } catch {
    return null;
  }

  // ['', 'perfume', '<Marca>', '<Nombre>-<id>.html']
  const partes = ruta.split('/').filter(Boolean);
  if (partes.length < 3) return null;

  const marca = aTexto(partes[1]);
  // El id numerico del final es lo que distingue una ficha de cualquier otra
  // pagina bajo /perfume/, asi que si no esta, no es una ficha.
  const conId = partes[2]?.match(/^(.+)-\d+\.html$/i);
  if (!conId?.[1]) return null;
  const nombre = aTexto(conId[1]);

  return marca && nombre ? { marca, nombre } : null;
}

/**
 * La primera URL de ficha que haya en unos textos: lo compartido desde el
 * movil, o lo pegado en el alta, que a veces trae el titulo delante.
 */
export function urlDeFichaEn(textos: (string | undefined)[]): string | null {
  for (const texto of textos) {
    if (!texto) continue;
    for (const candidata of texto.match(/https?:\/\/\S+/g) ?? [texto.trim()]) {
      // Chrome a veces arrastra un parentesis o una coma al final del enlace.
      const limpia = candidata.replace(/[).,;]+$/, '');
      if (esUrlDeFichaValida(limpia)) return limpia;
    }
  }
  return null;
}

/**
 * El numero de la ficha, el del final de la URL: `.../Fakhar-Black-70465.html`
 * -> '70465'. Es el mismo en fragrantica.es y en fragrantica.com, asi que sirve
 * para reconocer un perfume aunque se haya guardado con el otro dominio.
 */
export function idDeFichaFragrantica(url: string): string | null {
  if (!esUrlDeFichaValida(url)) return null;
  try {
    return new URL(url).pathname.match(/-(\d+)\.html$/i)?.[1] ?? null;
  } catch {
    return null;
  }
}

/**
 * La foto del frasco, a partir de la URL de la ficha. Fragrantica la sirve en
 * una direccion fija con el mismo numero que la ficha, asi que no hace falta
 * leer la pagina ni guardar nada: vale para todo lo que ya tenga URL.
 *
 *   - `grande`: la de la cabecera de la ficha, 375x500.
 *   - `miniatura`: la de «Esta fragancia me recuerda a», para las listas.
 *
 * Sin URL de ficha, `null`: la pantalla pinta su hueco.
 */
export function fotoDelFrasco(
  url: string | null | undefined,
  tamano: 'grande' | 'miniatura',
): string | null {
  const id = url ? idDeFichaFragrantica(url) : null;
  if (!id) return null;
  return tamano === 'grande'
    ? `https://fimgs.net/mdimg/perfume-thumbs/375x500.${id}.jpg`
    : `https://fimgs.net/mdimg/perfume/m.${id}.jpg`;
}

/**
 * Para un perfume sin URL guardada: una busqueda web acotada a Fragrantica,
 * que lleva a su ficha en un toque.
 */
export function busquedaEnFragrantica(nombre: string, marca: string): string {
  const consulta = `site:fragrantica.es ${marca} ${nombre}`.replace(/\s+/g, ' ').trim();
  return `https://www.google.com/search?q=${encodeURIComponent(consulta)}`;
}

function aTexto(segmento: string | undefined): string {
  return decodeURIComponent(segmento ?? '')
    .replace(/-/g, ' ')
    .replace(/\s+/g, ' ')
    .trim();
}

/** Solo se aceptan URLs de ficha de Fragrantica; nada de recorrer el sitio. */
export function esUrlDeFichaValida(url: string): boolean {
  try {
    const analizada = new URL(url);
    // El dominio registrable tiene que ser fragrantica.<tld>, no basta con que
    // "fragrantica" aparezca: fragrantica.com.loquesea.example no vale.
    const etiquetasDominio = analizada.hostname.toLowerCase().split('.');
    const registrable = etiquetasDominio.at(-2);

    // La ruta, entera: /perfume/<Marca>/<Nombre>-<id>.html. Con solo exigir
    // «/perfume/» pasaban el indice o una noticia, y cada una es una lectura
    // de ZenRows cobrada para nada. Sin puerto ni credenciales en la URL.
    return (
      analizada.protocol === 'https:' &&
      analizada.port === '' &&
      !analizada.username &&
      !analizada.password &&
      etiquetasDominio.length >= 2 &&
      registrable === 'fragrantica' &&
      /^\/perfume\/[^/]+\/[^/]+-\d+\.html$/i.test(analizada.pathname)
    );
  } catch {
    return false;
  }
}
