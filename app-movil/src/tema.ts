/**
 * La misma identidad que la web (tailwind.config.ts de la raiz): oscuro
 * calido, un solo acento ambar, canto vivo (sin esquinas redondeadas) y la
 * Fraunces solo para titulos y nombres de perfume.
 */
export const color = {
  fondo: '#14110e',
  superficie: '#1c1814',
  superficieAlta: '#29231d',
  borde: '#3d342b',
  /** Contorno de lo que se pulsa o se rellena: 3:1 sobre `superficie`. */
  bordeControl: '#7a6b5d',
  texto: '#f3ece3',
  textoTenue: '#a89b8c',
  acento: '#d6a45e',
  acentoTenue: '#e6bb7c',
  /** Texto sobre el acento. */
  sobreAcento: '#14110e',
  /** Escala de idoneidad: siempre con su etiqueta en texto. */
  idTotal: '#86c77f',
  idAlta: '#c2d17a',
  idParcial: '#e89a4f',
  idNula: '#ec7a66',
} as const;

export const espacio = { xs: 4, s: 8, m: 12, l: 16, xl: 24, xxl: 32 } as const;

/** Area tactil minima (Apple 44, Material 48). */
export const TACTIL = 48;

export const fuente = {
  display: 'Fraunces_600SemiBold',
  displayNormal: 'Fraunces_400Regular',
} as const;

export const texto = {
  titulo: { fontFamily: fuente.display, fontSize: 30, lineHeight: 36, color: color.texto },
  subtitulo: { fontFamily: fuente.display, fontSize: 21, lineHeight: 27, color: color.texto },
  cuerpo: { fontSize: 16, lineHeight: 22, color: color.texto },
  tenue: { fontSize: 14, lineHeight: 20, color: color.textoTenue },
  etiqueta: {
    fontSize: 12,
    lineHeight: 16,
    color: color.textoTenue,
    letterSpacing: 0.8,
    textTransform: 'uppercase' as const,
    fontWeight: '600' as const,
  },
} as const;
