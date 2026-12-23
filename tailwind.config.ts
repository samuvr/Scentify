import type { Config } from 'tailwindcss';

/**
 * Mobile-first de verdad: el estilo base es el de 390 px y `sm:`/`md:` solo
 * ensanchan. No hay ningun breakpoint por debajo de 390.
 */
export default {
  content: ['./src/app/**/*.{ts,tsx}', './src/componentes/**/*.{ts,tsx}'],
  theme: {
    /**
     * Esquinas de iOS. La app de Android va a canto vivo; la web es lo que se
     * instala en los iPhone y sigue las formas de Apple: capsula en lo que
     * flota y se pulsa, y radios que crecen con el tamaño de la pieza.
     */
    borderRadius: {
      none: '0',
      sm: '0.375rem',
      DEFAULT: '0.5rem',
      md: '0.625rem',
      lg: '0.75rem',
      xl: '1rem',
      '2xl': '1.25rem',
      '3xl': '1.75rem',
      full: '9999px',
    },
    extend: {
      /**
       * Oscuro calido con un solo acento ambar: la paleta de lo que hay en la
       * coleccion (oud, ambar, cuero), no la de una terminal. Contraste de cada
       * tono de texto comprobado contra `superficie-alta`, que es el fondo mas
       * claro sobre el que se escribe: el mas bajo, `id-nula`, da 5.6:1, por
       * encima del AA de 4.5.
       */
      colors: {
        fondo: '#14110e',
        superficie: '#1c1814',
        'superficie-alta': '#29231d',
        borde: '#3d342b',
        /**
         * Contorno de lo que se pulsa o se rellena (campos, chips, opciones y
         * botones secundarios). `borde` sirve para separar tarjetas y filas,
         * pero sobre `superficie` da 1.45:1 y el contorno de un control pide
         * 3:1 (WCAG 1.4.11). Este da 3.4:1 sobre `superficie` y 3.0:1 sobre
         * `superficie-alta`.
         */
        'borde-control': '#7a6b5d',
        texto: '#f3ece3',
        'texto-tenue': '#a89b8c',
        /**
         * El acento marca la accion principal y lo que esta seleccionado, y en
         * los graficos, el dato que destaca. Fuera de eso, sobra.
         */
        acento: '#d6a45e',
        'acento-tenue': '#e6bb7c',
        /**
         * Escala de idoneidad de la seccion 6.2, con los tonos que pide la
         * spec: verde, verde claro, ambar y rojo. Es el unico sitio de la app
         * donde el color lleva informacion, y va siempre con su etiqueta en
         * texto para que no dependa solo del tono.
         */
        'id-total': '#86c77f',
        'id-alta': '#c2d17a',
        'id-parcial': '#e89a4f',
        'id-nula': '#ec7a66',
      },
      fontFamily: {
        sans: ['-apple-system', 'system-ui', 'ui-sans-serif', 'Segoe UI', 'Roboto', 'sans-serif'],
        // Solo para nombres de perfume y titulos: el caracter de la app.
        display: ['var(--fuente-display-ext)', 'var(--fuente-display)', 'Georgia', 'serif'],
      },
      spacing: {
        // Altura minima de area tactil comoda con el pulgar.
        tactil: '3rem',
      },
    },
  },
  plugins: [],
} satisfies Config;
