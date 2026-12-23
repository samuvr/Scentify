import type { Metadata, Viewport } from 'next';
import { Fraunces } from 'next/font/google';
import { HojaMenu } from '@/componentes/Menu';
import { Movimiento } from '@/componentes/Movimiento';
import { NavegacionInferior } from '@/componentes/NavegacionInferior';
import { SincronizadorOffline } from '@/componentes/SincronizadorOffline';
import './globals.css';

/**
 * Serif de display para titulos y nombres de perfume. next/font la descarga en
 * el build y la sirve desde el propio dominio, asi que tambien esta offline.
 */
const fuenteDisplay = Fraunces({
  subsets: ['latin'],
  weight: ['500', '600'],
  display: 'swap',
  variable: '--fuente-display',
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
    <html lang="es" className={fuenteDisplay.variable}>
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
