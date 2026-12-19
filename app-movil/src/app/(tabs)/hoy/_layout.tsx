import { Stack } from 'expo-router';
import { OPCIONES_CABECERA } from '~/navegacion';
import { color } from '~/tema';

/**
 * Pila propia de la pestaña: el calendario y sus dias se apilan con titulo
 * grande; editar un uso y «Nueva fragancia» suben como hoja.
 */
/** Al llegar desde otra pestaña, la portada queda debajo (botón atrás). */
export const unstable_settings = { anchor: 'index' };

export default function Pila() {
  return (
    <Stack screenOptions={OPCIONES_CABECERA}>
      <Stack.Screen name="index" options={{ title: 'Hoy', headerLargeTitle: true }} />
      <Stack.Screen name="calendario" options={{ title: 'Calendario', headerLargeTitle: true }} />
      <Stack.Screen name="dia/[fecha]" options={{ title: '' }} />
      <Stack.Screen
        name="uso/[id]"
        options={{
          presentation: 'formSheet',
          title: 'Editar registro',
          sheetGrabberVisible: true,
          sheetAllowedDetents: [0.75, 1],
          contentStyle: { backgroundColor: color.fondo },
        }}
      />
      <Stack.Screen
        name="nueva"
        options={{ presentation: 'modal', title: 'Nueva fragancia' }}
      />
    </Stack>
  );
}
