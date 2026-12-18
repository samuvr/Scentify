/**
 * Lo que queda de Fragrantica: reconocer la URL de una ficha ya guardada.
 *
 * La app ya no lee Fragrantica (ni el servidor ni el navegador): las fichas se
 * dan de alta con el prompt para un agente de IA. Pero muchas fichas del
 * catalogo se crearon antes con su URL, y de ella sale el numero de la ficha,
 * que sirve para casar perfumes al importar y, durante la beta, para enseñar
 * la foto del frasco. Nada de esto hace peticiones a Fragrantica.
 */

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

/** Solo se aceptan URLs de ficha de Fragrantica; nada de recorrer el sitio. */
export function esUrlDeFichaValida(url: string): boolean {
  try {
    const analizada = new URL(url);
    // El dominio registrable tiene que ser fragrantica.<tld>, no basta con que
    // "fragrantica" aparezca: fragrantica.com.loquesea.example no vale.
    const etiquetasDominio = analizada.hostname.toLowerCase().split('.');
    const registrable = etiquetasDominio.at(-2);

    // La ruta, entera: /perfume/<Marca>/<Nombre>-<id>.html. Con solo exigir
    // «/perfume/» pasaban el indice o una noticia. Sin puerto ni credenciales.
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
