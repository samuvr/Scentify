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
import { View } from 'react-native';
import { SafeAreaProvider } from 'react-native-safe-area-context';
import { useAvisos } from '~/avisos/avisos';
import { usePermisosAlEntrar } from '~/avisos/PermisosAlEntrar';
import { vigilarCola } from '~/datos/cola';
import { clienteConsultas, OPCIONES_PERSISTENCIA, vigilarPrimerPlano } from '~/datos/consultas';
import { ProveedorSesion, useSesion } from '~/sesion/sesion';
import { OPCIONES_CABECERA } from '~/navegacion';
import { color } from '~/tema';

void SplashScreen.preventAutoHideAsync();

/** `listo`: las fuentes han cargado (o fallado). Mientras, sesion y cache ya van leyendose. */
function Navegacion({ listo }: { listo: boolean }) {
  const { estado } = useSesion();
  const cargando = !listo || estado.fase === 'cargando';
  const dentro = !cargando && estado.fase === 'dentro';
  useAvisos(dentro);
  useEffect(() => (dentro ? vigilarCola() : undefined), [dentro]);
  useEffect(() => {
    if (!cargando) void SplashScreen.hideAsync();
  }, [cargando]);
  const tutorial = listo && estado.fase === 'dentro' && estado.tutorial;
  useEffect(() => {
    if (tutorial) router.push('/bienvenida');
  }, [tutorial]);
  usePermisosAlEntrar(dentro, Boolean(tutorial));
  if (cargando) return null;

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
  return (
    <View style={{ flex: 1, backgroundColor: color.fondo }}>
      <SafeAreaProvider>
        <PersistQueryClientProvider client={clienteConsultas} persistOptions={OPCIONES_PERSISTENCIA}>
          <ProveedorSesion>
            <StatusBar style="light" />
            {/* Si la fuente no carga se sigue con la del sistema: sin esto la
                pantalla de inicio no se ocultaria nunca. */}
            <Navegacion listo={fuentes || Boolean(errorFuentes)} />
          </ProveedorSesion>
        </PersistQueryClientProvider>
      </SafeAreaProvider>
    </View>
  );
}
