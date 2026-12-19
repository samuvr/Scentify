import { Stack } from 'expo-router';
import { OPCIONES_CABECERA } from '~/navegacion';
import { HojaMenu } from '~/pantallas/coleccion/acciones';
import { color } from '~/tema';

/**
 * Otras pestañas abren `/coleccion/<id>` directamente: sin ancla, la pila se
 * crearia solo con la ficha y no habria vuelta a la lista.
 */
export const unstable_settings = { anchor: 'index' };

/**
 * Pila propia de la pestaña: la lista con titulo grande y busqueda en la
 * cabecera; la ficha y el catalogo se apilan; los filtros suben como hoja; el
 * alta, la edicion y «Varios a la vez» se abren como modal (son tareas que se
 * terminan o se cancelan).
 */
export default function Pila() {
  return (
    <>
      <Stack screenOptions={OPCIONES_CABECERA}>
        <Stack.Screen name="index" options={{ title: 'Colección', headerLargeTitle: true }} />
        <Stack.Screen name="[id]" options={{ title: '' }} />
        <Stack.Screen name="catalogo" options={{ title: 'Catálogo', headerLargeTitle: true }} />
        <Stack.Screen
          name="filtros"
          options={{
            presentation: 'formSheet',
            title: 'Filtros y orden',
            sheetGrabberVisible: true,
            sheetAllowedDetents: [0.7, 1],
            contentStyle: { backgroundColor: color.fondo },
          }}
        />
        <Stack.Screen name="nuevo" options={{ presentation: 'modal', title: 'Añadir perfume' }} />
        <Stack.Screen name="editar/[id]" options={{ presentation: 'modal', title: 'Editar' }} />
        <Stack.Screen name="varios" options={{ presentation: 'modal', title: 'Varios a la vez' }} />
      </Stack>
      {/* Una sola hoja de menus para toda la pila (fuera de iOS): montada en
          cada pantalla, las de debajo tambien la abririan a la vez. */}
      <HojaMenu />
    </>
  );
}
