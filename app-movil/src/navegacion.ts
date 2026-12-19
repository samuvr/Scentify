import { color, fuente } from './tema';

/** Cabeceras nativas con la identidad de la app (titulo grande en iOS). */
export const OPCIONES_CABECERA = {
  headerStyle: { backgroundColor: color.fondo },
  headerTintColor: color.acento,
  headerTitleStyle: { fontFamily: fuente.display, color: color.texto },
  headerLargeTitleStyle: { fontFamily: fuente.display, color: color.texto },
  headerShadowVisible: false,
  contentStyle: { backgroundColor: color.fondo },
  headerBackButtonDisplayMode: 'minimal' as const,
};
