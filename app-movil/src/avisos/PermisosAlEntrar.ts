/**
 * Los permisos que faltan se piden nada más abrir la app, ya dentro y con el
 * tutorial cerrado (si no, taparían la primera pantalla):
 *
 * 1. Ubicación. Concedida, el tiempo sale de la del móvil desde ese momento.
 * 2. Avisos. Concedidos, se ofrece ir a Recordatorios: sin activar alguno, el
 *    permiso no sirve de nada.
 *
 * Solo se piden si el sistema aún deja preguntar. Denegados del todo, se
 * cambian en los ajustes del móvil y cada pantalla dice cómo.
 */
import { router, usePathname } from 'expo-router';
import { useEffect, useRef } from 'react';
import { Alert, Platform } from 'react-native';
import { clienteConsultas } from '~/datos/consultas';
import { estadoPermiso, pedirAlAbrir } from '~/ubicacion/ubicacion';
import { pedirAvisosAlAbrir } from './avisos';

/** Un respiro para que se vea la app antes de la primera pregunta. */
const ESPERA_MS = 800;

async function pedirLosQueFalten() {
  if ((await estadoPermiso().catch(() => 'denegado')) === 'sin-preguntar') {
    await pedirAlAbrir(() => {
      for (const k of ['ajustes', 'hoy', 'recomendacion', 'viaje']) {
        void clienteConsultas.invalidateQueries({ queryKey: [k] });
      }
    }).catch(() => undefined);
  }
  if (await pedirAvisosAlAbrir().catch(() => false)) {
    Alert.alert(
      'Ya puedo avisarte',
      'Puedo recordarte que elijas qué te vas a poner y que apuntes lo que te has puesto, a la hora que tú digas. ¿Los configuras ahora?',
      [
        { text: 'Ahora no', style: 'cancel' },
        { text: 'Configurar', onPress: () => router.push('/tu/recordatorio', { withAnchor: true }) },
      ],
      { userInterfaceStyle: 'dark' },
    );
  }
}

export function usePermisosAlEntrar(dentro: boolean, conTutorial: boolean) {
  const ruta = usePathname();
  const enTutorial = ruta === '/bienvenida';
  const tutorialAbierto = useRef(false);
  const hecho = useRef(false);

  useEffect(() => {
    if (Platform.OS === 'web') return;
    if (!dentro) {
      hecho.current = false;
      tutorialAbierto.current = false;
      return;
    }
    if (enTutorial) tutorialAbierto.current = true;
    // Con tutorial pendiente, se espera a que se abra y se cierre.
    if (hecho.current || enTutorial || (conTutorial && !tutorialAbierto.current)) return;
    const espera = setTimeout(() => {
      hecho.current = true;
      void pedirLosQueFalten();
    }, ESPERA_MS);
    return () => clearTimeout(espera);
  }, [dentro, conTutorial, enTutorial]);
}
