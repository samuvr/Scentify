# Scentify — app móvil (Expo)

App nativa de iOS y Android para la beta de amigos y familia. El servidor es
el mismo Next.js de la web: la app solo habla con `/api/v1` (ver
`../docs/api-v1.md`) con un token `sct_…` guardado en el llavero del sistema.
El plan completo está en `../docs/plan-apps-nativas.md`.

## Arranque

```sh
cd app-movil
npm install
cp .env.example .env    # EXPO_PUBLIC_API_URL = URL del despliegue (sin barra final)
npx expo start          # abre en un development build o en el simulador
```

- `npm run typecheck` — TypeScript estricto.
- `npx expo export --platform web` — comprueba que Metro resuelve todo. La
  vista web es solo para desarrollo (no sustituye a la web de Next).
- Para instalar módulos nativos usa `npx expo install <paquete>` (elige la
  versión que va con el SDK). Sin acceso a `api.expo.dev`, añade
  `EXPO_OFFLINE=1`.

## Estructura

| Carpeta | Qué hay |
|---|---|
| `src/app/` | Rutas de expo-router. `(entrada)`: login, registro y «¿Has olvidado la contraseña?» (pide el enlace; el cambio se hace en la web); `(tabs)`: Hoy · Sugerir · Colección · Wishlist · Tú, cada una con su pila; `nuevo-uso`: hoja para registrar. |
| `src/api/` | Cliente de `/api/v1`: cabeceras `X-Zona-Horaria` (la del móvil) y `X-Ubicacion` (aproximada, ~1 km), errores `ErrorApi`. |
| `src/sesion/` | Token en Keychain/Keystore y estado de la sesión. |
| `src/datos/` | TanStack Query con caché persistida (se abre al instante y sin red) y la cola de escrituras pendientes (registrar sin cobertura). |
| `src/ubicacion/` | Ubicación aproximada con permiso «cuando se usa»; si se niega, la ciudad que elija el usuario. |
| `src/avisos/` | Push de Expo: categorías con botones (repetir, lo de siempre, duración) que abren la app, guardan y llevan a Hoy con la confirmación. |
| `src/componentes/` | Piezas de UI con el tema de la web (`src/tema.ts`) y hápticos. |

La lógica de dominio pura se comparte con la web desde `../src/dominio`
(alias `@/dominio/*`; Metro vigila esa carpeta).

## Compilar y publicar (EAS)

`eas.json` trae tres perfiles:

| Perfil | Para qué |
|---|---|
| `development` | Build con `expo-dev-client` para desarrollar en un móvil de verdad (hace falta por los módulos nativos: no vale Expo Go). |
| `preview` | La beta de amigos y familia: distribución interna (APK en Android, ad hoc en iOS). El APK lleva solo los procesadores de los móviles (ARM): no vale para un emulador x86. |
| `production` | Tiendas (TestFlight / Google Play), con el número de build gestionado por EAS. |

Pendiente de la fase 0 (cuentas de Apple y Google):

1. ~~`npx eas-cli@latest init`~~ (hecho) — crea el proyecto y escribe `extra.eas.projectId`
   en `app.json`. Sin él los avisos no se registran (en desarrollo no pasa nada).
2. Cambiar `ios.bundleIdentifier` y `android.package` (ahora `app.scentify`,
   provisional) por los definitivos.
3. Subir la clave de APNs y la de FCM con `npx eas-cli@latest credentials`;
   el servidor manda los avisos por la API de Expo (`EXPO_ACCESS_TOKEN` en Vercel).
4. `EXPO_PUBLIC_API_URL` va en cada perfil de `eas.json` (la URL de
   producción; no es secreta).
5. `npx eas-cli@latest build --profile preview` y repartir el enlace; para las
   tiendas, `--profile production` y `eas submit`.

Los iconos (`assets/`) salen del de la web (`public/icono.svg`): el frasco con la S calada,
en ámbar sobre el fondo oscuro, con versión adaptativa y monocroma para Android y
la silueta blanca para la barra de estado.
