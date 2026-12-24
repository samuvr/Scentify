/**
 * Raiz: fuentes, cache persistente, sesion y la pila principal. Con sesion se
 * ve la app (pestañas y lo que se abre encima); sin ella, la entrada.
 */
// Cada variante por su ruta: desde la raíz del paquete se empaquetan las 18.
import { Fraunces_400Regular } from '@expo-google-fonts/fraunces/400Regular';
import { Fraunces_600SemiBold } from '@expo-google-fonts/fraunces/600SemiBold';
import { useFonts } from '@expo-google-fonts/fraunces/useFonts';
import { PersistQueryClientProvider } from '@tanstack/react-query-persist-client';
import { router, Stack } from 'expo-router';
import * as SplashScreen from 'expo-splash-screen';
import { StatusBar } from 'expo-status-bar';
import { useEffect } from 'react';
import { GestureHandlerRootView } from 'react-native-gesture-handler';
import { SafeAreaProvider } from 'react-native-safe-area-context';
import { useAvisos } from '~/avisos/avisos';
import { usePermisosAlEntrar } from '~/avisos/PermisosAlEntrar';
import { vigilarCola } from '~/datos/cola';
import { clienteConsultas, OPCIONES_PERSISTENCIA, vigilarPrimerPlano } from '~/datos/consultas';
import { ProveedorSesion, useSesion } from '~/sesion/sesion';
import { OPCIONES_CABECERA } from '~/navegacion';
import { color } from '~/tema';

void SplashScreen.preventAutoHideAsync();

function Navegacion() {
  const { estado } = useSesion();
  const dentro = estado.fase === 'dentro';
  useAvisos(dentro);
  useEffect(() => (dentro ? vigilarCola() : undefined), [dentro]);
  useEffect(() => {
    if (estado.fase !== 'cargando') void SplashScreen.hideAsync();
  }, [estado.fase]);
  const tutorial = estado.fase === 'dentro' && estado.tutorial;
  useEffect(() => {
    if (tutorial) router.push('/bienvenida');
  }, [tutorial]);
  usePermisosAlEntrar(dentro, Boolean(tutorial));
  if (estado.fase === 'cargando') return null;

  return (
    <Stack screenOptions={{ ...OPCIONES_CABECERA, headerShown: false }}>
      <Stack.Protected guard={dentro}>
        <Stack.Screen name="(tabs)" />
        {/* Lo que se abre encima de las pestañas, como hoja. */}
        <Stack.Screen
          name="nuevo-uso"
          options={{ presentation: 'formSheet', headerShown: true, title: 'Registrar', sheetGrabberVisible: true }}
        />
        <Stack.Screen name="bienvenida" options={{ presentation: 'fullScreenModal', gestureEnabled: false }} />
      </Stack.Protected>
      <Stack.Protected guard={!dentro}>
        <Stack.Screen name="(entrada)" />
      </Stack.Protected>
    </Stack>
  );
}

export default function Raiz() {
  const [fuentes, errorFuentes] = useFonts({ Fraunces_400Regular, Fraunces_600SemiBold });
  useEffect(() => vigilarPrimerPlano(), []);
  // Si la fuente no carga se sigue con la del sistema: sin esto la pantalla
  // de inicio no se ocultaria nunca.
  if (!fuentes && !errorFuentes) return null;
  return (
    <GestureHandlerRootView style={{ flex: 1, backgroundColor: color.fondo }}>
      <SafeAreaProvider>
        <PersistQueryClientProvider client={clienteConsultas} persistOptions={OPCIONES_PERSISTENCIA}>
          <ProveedorSesion>
            <StatusBar style="light" />
            <Navegacion />
          </ProveedorSesion>
        </PersistQueryClientProvider>
      </SafeAreaProvider>
    </GestureHandlerRootView>
  );
}
