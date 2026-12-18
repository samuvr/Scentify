/**
 * Lo que vive en el movil y no en el servidor: el permiso de ubicacion y la
 * ubicacion guardada, el permiso de avisos. Se relee cada vez que la pantalla
 * vuelve a primer plano (el usuario puede haberlo cambiado en Ajustes).
 */
import * as WebBrowser from 'expo-web-browser';
import { color } from '~/tema';
import { useFocusEffect } from 'expo-router';
import { useCallback, useEffect, useState } from 'react';
import { AppState, Linking, Platform } from 'react-native';
import { urlAbsoluta } from '~/api/cliente';
import { avisosPermitidos } from '~/avisos/avisos';
import { estadoPermiso, ubicacionGuardada, type EstadoPermiso, type UbicacionGuardada } from '~/ubicacion/ubicacion';
import { avisarConAlerta } from './acciones';

export interface EstadoUbicacion {
  permiso: EstadoPermiso | 'no-disponible';
  guardada: UbicacionGuardada | null;
}

async function leerUbicacion(): Promise<EstadoUbicacion> {
  const guardada = await ubicacionGuardada().catch(() => null);
  try {
    return { permiso: await estadoPermiso(), guardada };
  } catch {
    return { permiso: 'no-disponible', guardada };
  }
}

/** Se relee al enfocar la pantalla y al volver a la app. */
function useReleer(leer: () => void) {
  useFocusEffect(
    useCallback(() => {
      leer();
    }, [leer]),
  );
  useEffect(() => {
    const sub = AppState.addEventListener('change', (e) => {
      if (e === 'active') leer();
    });
    return () => sub.remove();
  }, [leer]);
}

export function useUbicacionLocal() {
  const [estado, setEstado] = useState<EstadoUbicacion | null>(null);
  const leer = useCallback(() => {
    void leerUbicacion().then(setEstado);
  }, []);
  useReleer(leer);
  return { estado, releer: leer };
}

export function useAvisosPermitidos() {
  const [permitidos, setPermitidos] = useState<boolean | null>(null);
  const leer = useCallback(() => {
    void avisosPermitidos()
      .catch(() => false)
      .then(setPermitidos);
  }, []);
  useReleer(leer);
  return { permitidos, releer: leer };
}

/** «El Campello» / «Ubicación del móvil» / … en una palabra para el indice. */
export function resumenUbicacion(e: EstadoUbicacion | null, modo?: 'auto' | 'fija'): string | null {
  if (modo === 'fija') return 'Fija';
  if (!e) return null;
  if (e.guardada?.origen === 'ciudad') return e.guardada.etiqueta ?? 'Ciudad elegida';
  if (e.permiso === 'concedido') return 'Del móvil';
  return 'Por la conexión';
}

/** Abre los ajustes del sistema de esta app (para dar un permiso denegado). */
export function abrirAjustesDelSistema() {
  if (Platform.OS === 'web') {
    avisarConAlerta('Desde el navegador', 'El permiso se cambia en los ajustes del navegador para este sitio.');
    return;
  }
  void Linking.openSettings().catch(() =>
    avisarConAlerta('No se han podido abrir los ajustes', 'Ábrelos tú: Ajustes → Scentify.'),
  );
}

/** La politica de privacidad del servidor, en el navegador del sistema. */
export function abrirPrivacidad() {
  const url = urlAbsoluta('/privacidad');
  if (!url || url.startsWith('/')) {
    avisarConAlerta('No se puede abrir ahora', 'Falta la dirección del servidor.');
    return;
  }
  // Dentro de la app (SFSafariViewController / Custom Tabs), sin salir a otro navegador.
  void WebBrowser.openBrowserAsync(url, { controlsColor: color.acento, toolbarColor: color.fondo })
    .catch(() => Linking.openURL(url))
    .catch(() => avisarConAlerta('No se ha podido abrir la política de privacidad', url));
}
