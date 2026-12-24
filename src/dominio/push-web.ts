/**
 * El `endpoint` de una suscripcion de avisos lo manda el navegador, y el
 * servidor escribe ahi. Solo vale una direccion https publica: nada de IP,
 * nombres internos, puertos raros ni credenciales.
 *
 * No es una lista de servicios conocidos (Google, Mozilla, Apple, Microsoft) a
 * proposito: los hosts cambian, y faltar uno dejaria sin avisos a quien use
 * ese navegador.
 */
export function esEndpointDePush(texto: string): boolean {
  let url: URL;
  try {
    url = new URL(texto);
  } catch {
    return false;
  }
  if (url.protocol !== 'https:' || url.port || url.username || url.password) return false;
  // `URL` ya deja las IPv4 raras (2130706433, 0x7f.1) en su forma de siempre;
  // ni esas ni las IPv6 acaban en un dominio de letras.
  const host = url.hostname.replace(/\.$/, '');
  if (!/\.([a-z]{2,}|xn--[a-z0-9-]+)$/.test(host)) return false;
  return !/\.(localhost|local|internal|lan|home|test|invalid)$/.test(host);
}
