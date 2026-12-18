import { Stack } from 'expo-router';
import { OPCIONES_CABECERA } from '~/navegacion';

export default function Entrada() {
  return (
    <Stack screenOptions={OPCIONES_CABECERA}>
      <Stack.Screen name="index" options={{ headerShown: false }} />
      <Stack.Screen name="registro" options={{ title: 'Crear cuenta' }} />
      <Stack.Screen name="recuperar" options={{ title: 'Recuperar la contraseña' }} />
    </Stack>
  );
}
