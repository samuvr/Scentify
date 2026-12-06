/**
 * Casos sinteticos del parser.
 *
 * Las dos fichas de verdad viven en `fragrantica-popular.html` y
 * `fragrantica-nicho.html`, recortadas de fragrantica.es. Aqui solo queda lo
 * que esas dos no cubren: la maquetacion del sitio en ingles, el texto pegado
 * a mano del fallback de la 5.2, y una pagina sin datos.
 */

/**
 * Maquetacion del sitio en ingles, con los rotulos "Top/Middle/Base Notes" y
 * el recuento de votos sin abreviar.
 */
export const FICHA_EN_INGLES = `
<!doctype html>
<html>
<head><title>Khamrah by Lattafa Perfumes</title></head>
<body>
  <h1>Khamrah <span itemprop="brand">Lattafa Perfumes</span></h1>
  <p>Khamrah was launched in 2022.</p>

  <div class="accords">
    <div class="accord-bar" style="width: 100%; background: #6b3f1d">warm spicy</div>
    <div class="accord-bar" style="width: 88.4%; background: #b8860b">cinnamon</div>
    <div class="accord-bar" style="width: 71.2%; background: #8b4513">woody</div>
  </div>

  <div id="pyramid">
    <h4>Top Notes</h4>
    <div class="notes-box">
      <div><img src="cinnamon.jpg"><div>Cinnamon</div></div>
      <div><img src="nutmeg.jpg"><div>Nutmeg</div></div>
      <div><img src="bergamot.jpg"><div>Bergamot</div></div>
    </div>
    <h4>Middle Notes</h4>
    <div class="notes-box">
      <div><img src="dates.jpg"><div>Dates</div></div>
      <div><img src="praline.jpg"><div>Praline</div></div>
      <div><img src="tuberose.jpg"><div>Tuberose</div></div>
    </div>
    <h4>Base Notes</h4>
    <div class="notes-box">
      <div><img src="vanilla.jpg"><div>Vanilla</div></div>
      <div><img src="tonka.jpg"><div>Tonka Bean</div></div>
      <div><img src="benzoin.jpg"><div>Benzoin</div></div>
      <div><img src="myrrh.jpg"><div>Myrrh</div></div>
    </div>
  </div>

  <div class="when-to-wear">
    <h5>When to wear Khamrah</h5>
    <div class="voting-small-chart-size">
      <div class="cell"><span class="vote-button-legend">winter</span></div>
      <div class="cell"><div class="voting-small-chart-size" style="width: 100%">
        <div style="width: 92.4138%; background: #cc9966;"></div></div>
        <span class="vote-count">268</span>
      </div>
      <div class="cell"><span class="vote-button-legend">spring</span></div>
      <div class="cell"><div class="voting-small-chart-size" style="width: 100%">
        <div style="width: 41.0345%; background: #cc9966;"></div></div>
        <span class="vote-count">119</span>
      </div>
      <div class="cell"><span class="vote-button-legend">summer</span></div>
      <div class="cell"><div class="voting-small-chart-size" style="width: 100%">
        <div style="width: 14.4828%; background: #cc9966;"></div></div>
        <span class="vote-count">42</span>
      </div>
      <div class="cell"><span class="vote-button-legend">fall</span></div>
      <div class="cell"><div class="voting-small-chart-size" style="width: 100%">
        <div style="width: 78.6207%; background: #cc9966;"></div></div>
        <span class="vote-count">228</span>
      </div>
    </div>
    <div class="voting-small-chart-size">
      <div class="cell"><span class="vote-button-legend">day</span></div>
      <div class="cell"><div style="width: 38.0952%; background: #cc9966;"></div>
        <span class="vote-count">96</span>
      </div>
      <div class="cell"><span class="vote-button-legend">night</span></div>
      <div class="cell"><div style="width: 100%; background: #cc9966;"></div>
        <span class="vote-count">252</span>
      </div>
    </div>
  </div>
</body>
</html>
`;

/**
 * Lo que el usuario pega en el textarea cuando la peticion falla (fallback 1 de
 * la 5.2): texto plano copiado del navegador, sin una sola etiqueta HTML.
 * Incluye la frase del resumen, que es de donde salen las notas cuando no hay
 * bloque estructurado que leer.
 */
export const TEXTO_PEGADO = `
Club De Nuit Urban Elixir de Armaf se lanzó en 2022. Las Notas de Salida son
bergamota, pimienta rosa y jazmín; las Notas de Fondo son ámbar, cedro y ládano.

Cuándo usarlo
winter 268
spring 119
summer 42
fall 228
day 96
night 252
`;

/** Una pagina cualquiera que no es una ficha: el parser no debe inventarse nada. */
export const PAGINA_SIN_DATOS = `
<!doctype html>
<html><head><title>Error 403</title></head>
<body><h1>Attention Required</h1><p>Please enable cookies.</p></body></html>
`;

/*
 * «Esta fragancia me recuerda a». Ninguna de las capturas reales lo trae:
 * Fragrantica lo pinta en el navegador despues de cargar, y las dos fichas
 * HTML se recortaron del HTML del servidor. Estos bloques son SINTETICOS,
 * con la forma de las tarjetas vecinas («A los usuarios que les gusta…»):
 * la marca, el nombre y, debajo, los votos a favor y en contra.
 */

/** Tal y como sale en el texto de la pagina, con cuatro tarjetas. */
export const PARECIDOS_TEXTO = `Esta fragancia me recuerda a:
Armaf
Club de Nuit Intense Man
1.2k
87
Versace
Eros
640
112
Rasasi
Hawas for Him
95
41
Afnan
9pm
30
12
`;

/** El mismo bloque en HTML, con iconos y botones entre los recuentos. */
export const PARECIDOS_HTML = `
<!doctype html>
<html><head><title>Fakhar Black Lattafa Perfumes</title></head>
<body>
  <h3 class="text-lg font-semibold">Esta fragancia me recuerda a</h3>
  <div class="flex gap-4 overflow-x-auto">
    <div class="w-36 shrink-0">
      <a href="/perfume/Armaf/Club-de-Nuit-Intense-Man-34696.html">
        <img src="https://fimgs.net/mdimg/perfume/m.34696.jpg" alt="Club de Nuit Intense Man Armaf">
      </a>
      <span class="block text-xs">Armaf</span>
      <span class="block text-sm font-medium">Club de Nuit Intense Man</span>
      <div class="flex items-center justify-between">
        <button aria-label="Me recuerda"><svg viewBox="0 0 24 24"><path d="M1 21h4V9H1v12z"></path></svg></button>
        <span class="text-xs">1.2k</span>
        <button aria-label="No me recuerda"><svg viewBox="0 0 24 24"><path d="M15 3H6"></path></svg></button>
        <span class="text-xs">87</span>
      </div>
    </div>
    <div class="w-36 shrink-0">
      <a href="/perfume/Versace/Eros-16657.html"><img src="m.16657.jpg" alt="Eros Versace"></a>
      <span class="block text-xs">Versace</span>
      <span class="block text-sm font-medium">Eros</span>
      <div class="flex"><button><svg></svg></button><span>640</span><button><svg></svg></button><span>112</span></div>
    </div>
    <div class="w-36 shrink-0">
      <a href="/perfume/Rasasi/Hawas-for-Him-31455.html"><img src="m.31455.jpg" alt="Hawas for Him Rasasi"></a>
      <span class="block text-xs">Rasasi</span>
      <span class="block text-sm font-medium">Hawas for Him</span>
      <div class="flex"><button><svg></svg></button><span>95</span><button><svg></svg></button><span>41</span></div>
    </div>
  </div>
  <h3>A los usuarios que les gusta esta fragancia, también les gusta:</h3>
  <div><span>Versace</span><span>Eros</span><button>Comparar</button></div>
</body>
</html>
`;

/**
 * Ficha sin piramide (p. ej. Sol de Janeiro Cheirosa 71): Fragrantica enseña
 * las notas en un solo bloque, sin rotulos «Salida/Corazón/Base». Mismo
 * marcado que la piramide de la ficha actual, con las clases que llevan
 * «text-base», que no deben confundirse con el nivel de base.
 */
export const FICHA_SIN_PIRAMIDE = `
<!doctype html>
<html>
<head><title>Cheirosa 71 Sol de Janeiro perfume - una fragancia para Mujeres 2023</title></head>
<body>
<div class="mb-8" id="pyramid"><div class="flex items-center gap-4 mb-5"><span class="text-[10px] font-bold uppercase">Composición de la fragancia</span></div>
<div><div><span class="text-base">Pirámide del perfume</span></div><div><button type="button"><span>Mostrar votos</span></button><button type="button"><span>Ocultar etiquetas</span></button></div></div>
<div><div class="flex flex-wrap justify-center" style="gap: 0.75rem;">
<a href="https://www.fragrantica.es/notas/Pistacho-1179.html" class="flex flex-col text-base" style="opacity: 1;"><div><img loading="lazy" src="https://fimgs.net/mdimg/sastojci/t.1179.jpg" alt="pistacho" style="width: 5rem;"></div><span class="text-xs md:text-base"> pistacho </span></a>
<a href="https://www.fragrantica.es/notas/Caramelo-salado-1449.html" class="flex flex-col text-base" style="opacity: 0.9;"><div><img loading="lazy" src="https://fimgs.net/mdimg/sastojci/t.1449.jpg" alt="caramelo salado" style="width: 4rem;"></div><span class="text-xs md:text-base"> caramelo salado </span></a>
<a href="https://www.fragrantica.es/notas/Vainilla-2.html" class="flex flex-col text-base" style="opacity: 0.8;"><div><img loading="lazy" src="https://fimgs.net/mdimg/sastojci/t.2.jpg" alt="vainilla" style="width: 3.5rem;"></div><span class="text-xs md:text-base"> vainilla </span></a>
</div></div>
<div><button type="button"> Votar por ingredientes</button></div></div>
<div id="perfume-description-content" itemprop="description"><p><b>Cheirosa 71</b> de <b>Sol de Janeiro</b> es una fragancia de la familia olfativa Oriental Vainilla para Mujeres. <b>Cheirosa 71</b> se lanzó en 2023.</p></div>
</body>
</html>
`;
