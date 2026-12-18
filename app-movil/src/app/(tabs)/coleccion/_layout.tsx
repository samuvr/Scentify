import { Stack } from 'expo-router';
import { OPCIONES_CABECERA } from '~/navegacion';

/** Pila propia de la pestaña: las pantallas que se abren desde Colección se apilan aquí. */
export default function Pila() {
  return (
    <Stack screenOptions={OPCIONES_CABECERA}>
      <Stack.Screen name="index" options={{ title: 'Colección', headerLargeTitle: true }} />
    </Stack>
  );
}
