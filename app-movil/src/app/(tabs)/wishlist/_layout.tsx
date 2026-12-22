import { Stack } from 'expo-router';
import { OPCIONES_CABECERA } from '~/navegacion';
import { HojaAcciones } from '~/pantallas/wishlist/acciones';
import { color } from '~/tema';

/**
 * Pila propia de la pestaña: la lista con titulo grande; «¿Merece la pena?»
 * se apila; el alta y la edicion de un deseo suben como hoja, y «Lo he
 * comprado» (el alta en la colección, una tarea que se termina o se cancela)
 * como modal.
 */
/**
 * Si se llega a la pestaña desde otra (p. ej. Análisis abre «Añadir deseo»),
 * la lista queda debajo: así «atrás» vuelve a ella y no a la hoja suelta.
 */
export const unstable_settings = { anchor: 'index' };

export default function Pila() {
  return (
    <>
      <Stack screenOptions={OPCIONES_CABECERA}>
        <Stack.Screen name="index" options={{ title: 'Wishlist', headerLargeTitle: true }} />
        <Stack.Screen name="evaluar" options={{ title: '¿Merece la pena?', headerLargeTitle: true }} />
        <Stack.Screen
          name="deseo"
          options={{
            presentation: 'formSheet',
            title: 'Añadir deseo',
            sheetGrabberVisible: true,
            sheetAllowedDetents: [0.92],
            contentStyle: { backgroundColor: color.fondo },
          }}
        />
        {/* El que se busca no está: se crea su ficha y se vuelve al deseo. */}
        <Stack.Screen name="ficha" options={{ presentation: 'modal', title: 'Perfume nuevo' }} />
        <Stack.Screen name="comprado" options={{ presentation: 'modal', title: 'Lo he comprado' }} />
      </Stack>
      <HojaAcciones />
    </>
  );
}
