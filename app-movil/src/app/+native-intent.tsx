/**
 * `scentify://google` es la vuelta de entrar con Google: la recoge
 * `sesion/google.ts`, no es una pantalla. En Android llega tambien al
 * enrutador, que sin esto enseñaria «no existe». Null: quedarse donde se esta.
 */
export function redirectSystemPath({ path, initial }: { path: string; initial: boolean }): string | null {
  if (/^(scentify:\/\/)?\/?google([?#/]|$)/.test(path)) return initial ? '/' : null;
  return path;
}
