# Scentify nativa: decisiones y plan

*Diciembre de 2026. Acordado antes de escribir código; sirve de referencia para todo
el trabajo de las apps de Android e iOS.*

## 1. Enfoque técnico

**App nativa con React Native (Expo), no Capacitor.** Es vital que se sienta como
una app de principio a fin: respuesta instantánea, gestos y transiciones nativas,
hápticos. Con Capacitor cada pantalla seguiría renderizándose en Vercel y
consultando Neon antes de pintarse, que es justo lo que delata una web. Hacer
Capacitor ahora y reescribir después sería pagar la interfaz dos veces.

- **Se reutiliza** `src/dominio` (~6.400 líneas de lógica pura en TypeScript:
  idoneidad, recomendación, estaciones, huecos, reparto, recategorización…).
- **Se queda en el servidor** `src/servicios` y la base de Neon. Next.js pasa a ser
  el backend: las server actions se exponen como API (`/api/v1/...`, validadas con
  zod).
- **Se reescribe** la interfaz, ya podada (ver sección 2).

Arquitectura de la app:

| Pieza | Elección |
|---|---|
| Navegación | Expo Router (pestañas y pilas nativas) |
| Datos | Caché local persistente con sincronización; la app pinta al instante y refresca detrás |
| Registro sin conexión | Cola local con id generado en el cliente (el servidor ya es idempotente) |
| Sesión | Token en el llavero del sistema (SecureStore), no cookie |
| Avisos | `expo-notifications` (APNs + FCM) desde el mismo cron de Vercel |
| Cámara y ubicación | `expo-image-picker`, `expo-location` |
| Compartir hacia la app | Extensión de compartir (iOS) e intent `SEND` (Android) |
| Compilar y subir | EAS Build / EAS Submit: iOS se compila en la nube |

## 2. Funcionalidades: qué se queda y qué se va

| # | Función | Decisión |
|---|---|---|
| 1 | Buscador y registro completo | Se queda |
| 2 | Accesos de un toque con Deshacer y Ajustar | Se queda |
| 3 | Tarjeta del uso con cierre del día | Se queda |
| 4 | «¿Se ha acabado?» del decant | Se queda |
| 5 | Idoneidad y promedios al elegir | Se queda |
| 6 | «Decant nuevo» | **Cambia** a «Nueva fragancia»: acceso directo al alta, donde se elige frasco o decant |
| 7–9 | Sugerir, planificar mañana, Me lo pongo / Otro | Se quedan |
| 10 | Lista Frascos / Decants | Se queda |
| 11 | Ficha del perfume | Se queda. «Me recuerda a» pasa a pedirse en el prompt; se conservan los ya guardados |
| 12 | Alta con lectura de Fragrantica | **Se elimina el scraper** (y ZenRows). El alta es por prompt (#14) |
| 13 | Catálogo común de fichas | Se queda |
| 14 | Alta por prompt | Se queda: **es la forma de alta**. Nuevo: prompt de **varios perfumes** pegando una lista |
| 15–17 | Foto propia, estados, propuestas de recategorización | Se quedan |
| 18 | Evaluar | Pasa **dentro de la Wishlist**, con el prompt en vez del enlace |
| 19 | Asistente | **Fuera** |
| 20 | Estadísticas | Se queda |
| 21 | Calendario | Se accede **desde Hoy** |
| 22 | Wishlist | Se queda |
| 23+24 | Huecos y Reparto | **Se fusionan** en una pantalla de análisis |
| 25 | Modo viaje | Se queda |
| 26 | Botón de Fragrantica, `/importar`, Atajo de iOS | **Fuera** |
| 27 | Compartir → Scentify | Se queda, **nativo**: sirve sobre todo para compartir la respuesta de la IA hacia la app |
| 28 | Configuración | Los contextos se quedan; los umbrales son comunes y se cambian en `/admin/umbrales`. **La ubicación pasa a ser automática** (ver abajo) |
| 29 | Recordatorio diario | Se queda, con push nativo |
| 30a | Exportar CSV de colección y usos | Se queda |
| 30b | Copia JSON y restaurar | Fuera |
| 30c | JSON para IA | Se queda |
| 30d | Hoja Excel | Fuera |
| 30e | Importar CSV | Fuera (lo sustituye el prompt de varios perfumes) |
| 31 | Aviso de copia de seguridad | Fuera |

### Ubicación automática (#28)

- El permiso se pide al abrir la app, ya con la sesión iniciada y el tutorial
  cerrado; después, el de avisos. (Al principio se pedía al llegar a Sugerir.)
- Concedido: se toma sola al abrir, solo «mientras se usa» y aproximada. Se
  reutiliza unas horas y se guarda redondeada (~1 km), sin historial.
- Denegado: se pregunta la ciudad una vez y se usa esa.
- La zona horaria del aviso diario la manda el móvil.

### Fotos y portal de revisión

- Para la beta cerrada se siguen usando las fotos de Fragrantica de los perfumes que
  ya las tienen. Antes de abrir al público hay que sustituirlas.
- Las fichas nuevas (dadas de alta por prompt) entran sin foto.
- **Portal de administración** (en la web, solo para administradores): lista de
  fichas nuevas y de fichas sin foto, para revisarlas y subirles foto. La foto se
  guarda **en la ficha del catálogo**, así la ven todos los que tengan ese perfume.
- Orden al enseñar la foto: la propia del frasco → la de la ficha → la de
  Fragrantica (solo beta) → hueco con diseño.
- Más adelante: buscar una forma más automatizada de conseguir las fotos.

### Navegación

| Pestaña | Contenido |
|---|---|
| **Hoy** | Registro (1–5), acceso al calendario (21), «Nueva fragancia» (6) |
| **Sugerir** | Recomendación, mañana, Me lo pongo / Otro (7–9) |
| **Colección** | Frascos / Decants, ficha, alta por prompt (frasco o decant), catálogo, foto, estados, propuestas (10–17); botón «+» |
| **Wishlist** | Deseos y solapamiento (22), «¿Merece la pena?» (18) |
| **Tú** | Estadísticas (20), análisis de la colección (23+24), modo viaje (25), ajustes (28–29), tus datos (30a, 30c), cuenta (privacidad, borrar cuenta, cerrar sesión) |

La web actual sigue funcionando hasta que la beta nativa esté probada. Después se
queda solo como backend, política de privacidad, página de borrado de cuenta y
portal de administración.

## 3. Requisitos de las tiendas

- **Borrado de cuenta dentro de la app** (Apple 5.1.1(v), Google Play) y una URL
  pública para pedirlo (Google). Las tablas ya borran en cascada.
- **Política de privacidad** en `/privacidad`, enlazada en la app y en las fichas
  de las tiendas: correo, usos, fotos, ubicación aproximada, Open-Meteo. Formularios
  «App Privacy» (Apple) y «Seguridad de los datos» (Google).
- Sin asistente ni IA en el servidor no hace falta consentimiento de IA de terceros.
- **Login**: correo y contraseña, y Google. Con Google, Apple exige ofrecer también una
  opción como Sign in with Apple: **pendiente antes de publicar en iOS**. Hace falta **recuperar contraseña** antes
  de abrir al público.
- **Cuenta de prueba** para la revisión de Apple y Google (con algún perfume
  ya dado de alta).
- **Cuentas de desarrollador**: Apple 99 $/año (particular o empresa con D-U-N-S;
  declaración de comerciante DSA en la UE). Google 25 $ una vez; una cuenta personal
  nueva necesita **prueba cerrada con ≥12 testers durante 14 días** antes de publicar.
- Antes de publicar: fotos de Fragrantica fuera, plan comercial de Open-Meteo,
  moderación si hay contenido compartido entre usuarios (Apple 1.2).

## 4. Fases

**Fase 0. Preparación (en paralelo, sin código)**: cuentas de desarrollador, cuenta
de Expo, identificador de la app, proyecto de Firebase (FCM) y clave APNs.

**Fase 1. Backend preparado para la app** (en este repo):
1. Quitar asistente, scraper de Fragrantica/ZenRows, botón e `/importar`, copia
   JSON, Excel, importación CSV y aviso de copia.
2. API `/api/v1` con autenticación por token, sobre los servicios actuales.
3. Prompt de varios perfumes; «me recuerda a» dentro del prompt.
4. Foto en la ficha del catálogo y portal de administración.
5. Tokens de push nativos y envío por Expo/FCM en el cron.
6. Borrado de cuenta y `/privacidad`.

**Fase 2. App Expo, primera beta cerrada**: las cinco pestañas con lo acordado,
caché local y cola sin conexión, ubicación automática, push, cámara, compartir hacia
la app, borrado de cuenta. TestFlight externo y prueba cerrada en Google Play desde
el primer día (para que corran los 14 días).

**Fase 3. Antes de publicar**: recuperar contraseña (hecho: falta configurar Resend), quitar fotos de Fragrantica,
cron por zonas horarias (cada hora), registro de errores (Sentry), fichas de las
tiendas.

**Fase 4. Público y creadores**: login social con Sign in with Apple, moderación,
registro libre (hecho), revisar planes de Neon y Vercel.

## 5. Quién hace qué

**Desde aquí (Claude)**: todo el código del backend y de la app Expo, configuración
de EAS, iconos y pantalla de arranque, migraciones, textos de permisos, política de
privacidad (borrador).

**El propietario**: alta en las cuentas (Apple, Google, Expo, Firebase), claves de
firma y APNs, fichas de las tiendas y capturas, cuestionarios de privacidad y edad,
cuenta de prueba para revisión, grupos de testers y pruebas en sus móviles. El Mac
solo hace falta para el simulador de iOS o si EAS no basta.
