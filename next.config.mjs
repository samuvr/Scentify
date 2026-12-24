/**
 * Lo que va en todas las respuestas: nadie mete la web en un marco (para que
 * se pulse sin saberlo), ni cambia la base de los enlaces ni a donde se mandan
 * los formularios. Sin `script-src`: Next necesita scripts en linea.
 */
const SEGURIDAD = [
  { key: 'X-Content-Type-Options', value: 'nosniff' },
  {
    key: 'Content-Security-Policy',
    value: "frame-ancestors 'none'; base-uri 'self'; object-src 'none'; form-action 'self'",
  },
];

/** @type {import('next').NextConfig} */
const nextConfig = {
  reactStrictMode: true,
  poweredByHeader: false,
  // La foto de una ficha trae su propia politica, mas estricta.
  headers: async () => [{ source: '/((?!api/fichas/).*)', headers: SEGURIDAD }],
  experimental: {
    // Cambiar de pestaña y volver es instantaneo durante este rato, en vez de
    // pedir la pantalla cada vez. Lo que cambia datos ya refresca la cache.
    staleTimes: { dynamic: 60 },
  },
};

export default nextConfig;
