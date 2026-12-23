import type { Metadata, Viewport } from 'next';
import localFont from 'next/font/local';
import { HojaMenu } from '@/componentes/Menu';
import { Movimiento } from '@/componentes/Movimiento';
import { NavegacionInferior } from '@/componentes/NavegacionInferior';
import { SincronizadorOffline } from '@/componentes/SincronizadorOffline';
import './globals.css';

/**
 * Serif de display para titulos y nombres de perfume. Los ficheros van en el
 * repositorio (los mismos que sirve Google Fonts): al descargarlos en cada
 * compilacion, una respuesta rara de Google tumbaba la publicacion. Se sirven
 * desde el propio dominio, asi que funcionan tambien sin conexion.
 */
const fuenteDisplay = localFont({
  src: '../fuentes/fraunces-latin.woff2',
  weight: '500 600',
  display: 'swap',
  variable: '--fuente-display',
  adjustFontFallback: 'Times New Roman',
  declarations: [
    {
      prop: 'unicode-range',
      value:
        'U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD',
    },
  ],
});

/** Las letras de otras lenguas (Ł, ő, ş): solo se descarga si hace falta alguna. */
const fuenteDisplayExt = localFont({
  src: '../fuentes/fraunces-latin-ext.woff2',
  weight: '500 600',
  display: 'swap',
  variable: '--fuente-display-ext',
  preload: false,
  adjustFontFallback: false,
  declarations: [
    {
      prop: 'unicode-range',
      value:
        'U+0100-02BA, U+02BD-02C5, U+02C7-02CC, U+02CE-02D7, U+02DD-02FF, U+0304, U+0308, U+0329, U+1D00-1DBF, U+1E00-1E9F, U+1EF2-1EFF, U+2020, U+20A0-20AB, U+20AD-20C4, U+2113, U+2C60-2C7F, U+A720-A7FF',
    },
  ],
});

export const metadata: Metadata = {
  // Cada pantalla pone su nombre delante: con todas titulandose «Scentify», el
  // historial, el multitarea y el lector de pantalla no las distinguian.
  title: { default: 'Scentify', template: '%s · Scentify' },
  description: 'Mi colección de perfumes',
  manifest: '/manifest.webmanifest',
  icons: { icon: { url: '/favicon.svg', type: 'image/svg+xml' }, apple: '/icono-192.png' },
  appleWebApp: { capable: true, statusBarStyle: 'black-translucent', title: 'Scentify' },
};

export const viewport: Viewport = {
  themeColor: '#14110e',
  colorScheme: 'dark',
  width: 'device-width',
  initialScale: 1,
  // Sin maximumScale: bloquear el zoom rompe la accesibilidad.
  viewportFit: 'cover',
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="es" className={`${fuenteDisplay.variable} ${fuenteDisplayExt.variable}`}>
      {/*
        Las extensiones del navegador (gestores de color, traductores, lectores
        de contrasenas) anaden atributos al <body> antes de que React hidrate, y
        eso dispara un aviso de discrepancia que no viene de la app y que no se
        puede evitar desde aqui. Se silencia solo en este elemento: el aviso
        sigue activo para sus hijos, que es donde si importaria.
      */}
      <body className="min-h-dvh" suppressHydrationWarning>
        <SincronizadorOffline />
        <Movimiento>
          <main className="contenedor">{children}</main>
        </Movimiento>
        <NavegacionInferior />
        <HojaMenu />
      </body>
    </html>
  );
}
