/**
 * Cerrar una hoja (registrar, editar, nueva fragancia). Si se abrio sin nada
 * debajo —desde un enlace o un aviso—, `back` no tendria adonde volver y la
 * hoja se quedaria abierta: entonces se va a Hoy.
 */
import { router } from 'expo-router';

export function cerrarHoja() {
  if (router.canGoBack()) router.back();
  else router.replace('/hoy');
}
