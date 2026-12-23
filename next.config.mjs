/** @type {import('next').NextConfig} */
const nextConfig = {
  reactStrictMode: true,
  experimental: {
    // Cambiar de pestaña y volver es instantaneo durante este rato, en vez de
    // pedir la pantalla cada vez. Lo que cambia datos ya refresca la cache.
    staleTimes: { dynamic: 60 },
  },
};

export default nextConfig;
