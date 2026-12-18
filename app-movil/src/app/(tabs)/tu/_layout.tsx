import { Stack } from 'expo-router';
import { OPCIONES_CABECERA } from '~/navegacion';
import { HojaMenu } from '~/pantallas/tu/acciones';
import { color } from '~/tema';

const HOJA = {
  presentation: 'formSheet' as const,
  sheetGrabberVisible: true,
  sheetAllowedDetents: [0.92],
  contentStyle: { backgroundColor: color.fondo },
};

/**
 * Pila propia de la pestaña, como los Ajustes del sistema: el indice con
 * titulo grande y cada apartado apilado. Editar los umbrales o un contexto y
 * borrar la cuenta suben como hoja: son tareas que se terminan o se cancelan.
 */
/** Al llegar desde otra pestaña, la portada queda debajo (botón atrás). */
export const unstable_settings = { anchor: 'index' };

export default function Pila() {
  return (
    <>
      <Stack screenOptions={OPCIONES_CABECERA}>
        <Stack.Screen name="index" options={{ title: 'Tú', headerLargeTitle: true }} />
        <Stack.Screen name="estadisticas" options={{ title: 'Estadísticas', headerLargeTitle: true }} />
        <Stack.Screen name="analisis" options={{ title: 'Análisis', headerLargeTitle: true }} />
        <Stack.Screen name="viaje" options={{ title: 'Modo viaje', headerLargeTitle: true }} />
        <Stack.Screen name="ajustes" options={{ title: 'Ajustes', headerLargeTitle: true }} />
        <Stack.Screen name="umbrales" options={{ ...HOJA, title: 'Umbrales de temperatura' }} />
        <Stack.Screen name="contexto" options={{ ...HOJA, title: 'Contexto' }} />
        <Stack.Screen name="recordatorio" options={{ title: 'Recordatorio', headerLargeTitle: true }} />
        <Stack.Screen name="ubicacion" options={{ title: 'Ubicación', headerLargeTitle: true }} />
        <Stack.Screen name="datos" options={{ title: 'Tus datos', headerLargeTitle: true }} />
        <Stack.Screen name="cuenta" options={{ title: 'Tu cuenta', headerLargeTitle: true }} />
        <Stack.Screen name="borrar-cuenta" options={{ ...HOJA, title: 'Borrar la cuenta' }} />
      </Stack>
      <HojaMenu />
    </>
  );
}
