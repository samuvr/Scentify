import { Stack } from 'expo-router';
import { OPCIONES_CABECERA } from '~/navegacion';

/** Pila propia de la pestaña: las pantallas que se abren desde Sugerir se apilan aquí. */
/** Al llegar desde otra pestaña, la portada queda debajo (botón atrás). */
export const unstable_settings = { anchor: 'index' };

export default function Pila() {
  return (
    <Stack screenOptions={OPCIONES_CABECERA}>
      <Stack.Screen name="index" options={{ title: 'Sugerir', headerLargeTitle: true }} />
    </Stack>
  );
}
