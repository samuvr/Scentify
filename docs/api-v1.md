# API v1 de la app nativa

La app de Android/iOS habla con el mismo Next.js que sirve la web, por
`/api/v1`. Por debajo usa los mismos servicios (`src/servicios`), las mismas
reglas (`src/dominio`) y los mismos esquemas de validación
(`src/dominio/esquemas.ts`) que las server actions de la web. Así, la web y la
app ven siempre los mismos datos y calculan lo mismo.

Todo va en JSON (salvo la foto). Ninguna respuesta se cachea
(`cache-control: no-store`).

## Sesión

La app no usa la cookie de la web. Usa un token propio por dispositivo:

```http
POST /api/v1/sesion
{ "email": "…", "password": "…", "dispositivo": "iPhone de Ana" }

201 { "token": "sct_…", "caducaEn": "2027-06-16T…", "usuario": { "id", "email" } }
```

- Cada petición lleva el token en `Authorization: Bearer sct_…`. La app lo
  guarda en el llavero (SecureStore).
- En la base de datos solo se guarda su SHA-256. Si se pierde, se inicia
  sesión otra vez.
- Caduca a los **180 días sin usarse**: cada uso lo renueva (como mucho una
  vez al día). Si caduca o se revoca, la respuesta es 401 `NO_AUTENTICADO` y
  la app vuelve a la pantalla de entrada.
- `DELETE /api/v1/sesion` cierra la sesión de ese dispositivo.
  `DELETE /api/v1/sesion?todas=1` cierra la de todos. Las dos responden 204.
- El cron diario borra los tokens caducados.

`POST /api/v1/registro` crea la cuenta con
`{ email, password, codigo?, dispositivo? }` y responde lo mismo que el inicio de sesión
(201 con token). Hay dos casos de error:

- 409 `CONFLICTO` si el email ya tiene cuenta.
- 403 `REGISTRO_CERRADO` o `CODIGO_INVITACION`, según cómo esté configurado
  el registro.

`GET /api/v1/yo` → `{ id, email }`.

`DELETE /api/v1/yo` con `{ "password": "…" }` **borra la cuenta** y todo lo suyo
(colección, fotos, usos, wishlist, ajustes, sesiones y avisos) y responde 204. Con
otra contraseña, 403 `CREDENCIALES_INCORRECTAS`: la sesión sigue valiendo y la app
no debe echar al usuario. Apple y Google exigen que se pueda hacer desde la app; la
página pública que piden las tiendas es `/borrar-cuenta`, y la política de
privacidad, `/privacidad`.

## Cabeceras del móvil

| Cabecera | Ejemplo | Para qué |
| --- | --- | --- |
| `X-Zona-Horaria` | `Europe/Madrid` | Decide qué día es «hoy», el momento (día/noche) y la hora del recordatorio. Si falta o no es válida, se usa la zona de la IP (Vercel) y, si tampoco hay, la de por defecto. |
| `X-Ubicacion` | `40.42,-3.70,Madrid` | Ubicación aproximada para el tiempo (y, con él, la estación efectiva). El servidor la redondea a 2 decimales (~1 km) antes de usarla. La etiqueta es opcional y va codificada como URI. Tiene prioridad sobre la ubicación de la IP. |

La app manda las dos en cada petición. La ubicación es aproximada a propósito:
la app pide permiso de ubicación «aproximada», no «precisa».

## Errores

Todos los errores tienen la misma forma:

```json
{ "error": { "codigo": "DATOS_NO_VALIDOS", "mensaje": "La fecha va en AAAA-MM-DD.", "campo": "fecha" } }
```

`mensaje` ya está en español y se puede mostrar al usuario tal cual.

| Estado | `codigo` | Cuándo |
| --- | --- | --- |
| 400 | `DATOS_NO_VALIDOS` | El cuerpo o la consulta no cumplen el esquema (`campo` dice cuál), o el cuerpo no es JSON. |
| 401 | `NO_AUTENTICADO` / `CREDENCIALES_INCORRECTAS` | Falta el token o no vale, o el email y la contraseña no coinciden. |
| 403 | `REGISTRO_CERRADO` / `CODIGO_INVITACION` / `PROHIBIDO` | |
| 404 | `NO_ENCONTRADO` | No existe **o no es de esta cuenta**: nunca se distingue entre los dos casos. |
| 409 | `DUPLICADO` / `CONFLICTO` | En un perfume duplicado, la respuesta trae el `perfumeId` del que ya tienes. |
| 422 | `DATOS_NO_VALIDOS` | El formato es válido pero la regla de negocio no se cumple (p. ej., umbrales desordenados; `motivo` dice cuál). |
| 429 | `DEMASIADOS_INTENTOS` | Demasiados fallos seguidos al entrar, registrarse o confirmar con la contraseña. Trae `Retry-After` y `reintentarEn` (segundos). La app debe enseñar el mensaje, no reintentar sola. |
| 500 | `ERROR_INTERNO` | Se registra en el servidor; el mensaje es genérico. |

## Pantallas (lectura)

| Ruta | Devuelve |
| --- | --- |
| `GET /hoy` | La pantalla Hoy: `hoy`, `momento`, `estacion`, `contextos`, `coleccion`, `recientes`, `ayer`, `registrados`, `yaHoy`, `contextoPorMomento`, `sugerencias`. |
| `GET /recomendacion?momento&contextoId&estaciones=OTONO,INVIERNO&manana=1` | Sugerir: `recomendaciones`, `sinRecomendacion` (el motivo cuando no hay ninguna), el contexto elegido o habitual y las estaciones. |
| `GET /perfumes?tipo=frascos\|decants&q&estado&marca&familia&nota&contexto&estacion&momento&valoracion&archivados=1&orden=nombre\|marca\|ultimo-uso\|mas-usado&dir` | Colección: `perfumes` (con `fotoUrl`), y `archivadosQueCoinciden` cuando no sale nada. |
| `GET /perfumes/:id` | La ficha completa con `fotoUrl` y las `propuestas` (de archivar, etc.). |
| `GET /perfumes/:id/foto?v=` | La foto propia (imagen; se cachea un año, y la `v` cambia al subir otra). |
| `GET /api/fichas/:id/foto?v=` | La foto de la ficha del catálogo. **Pública**, sin token, y fuera de `/api/v1`: es la misma para la web y la app. |

`fotoUrl` sigue este orden: la propia del frasco (`/api/v1/perfumes/:id/foto`, con
token) → la de la ficha (`/api/fichas/:id/foto`, pública) → la de Fragrantica (URL
externa, solo durante la beta) → `null`, y la app pinta el hueco. Las dos primeras
son relativas al servidor.
| `GET /vocabulario` | `contextos`, `familias`, `notas`, `marcas`: los desplegables y autocompletados del alta. |
| `GET /catalogo?q=` · `GET /catalogo?id=` | Buscar en el catálogo común (con «ya lo tengo»), o una ficha entera para rellenar el alta. Cada ficha con su `fotoUrl` (la de la ficha o la de Fragrantica). |
| `GET /idoneidad?perfumeId&fecha&momento&contextoId&estacionesForzadas` | Vista previa de la idoneidad mientras se rellena un uso. |
| `GET /estadisticas?periodo=30d\|90d\|anio-en-curso\|365d\|personalizado&desde&hasta&momento&contexto` | `rango`, `estadisticas`, `propuestas`. |
| `GET /wishlist?orden=prioridad\|antiguedad` | `deseos` (con `notasFondo`) y `conseguidos`. |
| `GET /ajustes` | Umbrales, contextos (con uso semanal y % de noche) y recordatorio (con `horaMaxima`). |

## Escrituras

| Ruta | Cuerpo | Respuesta |
| --- | --- | --- |
| `POST /perfumes` | El mismo que el alta de la web, con `deseoId?` opcional. | 201 `{ id, deseoConvertido }`; 409 `DUPLICADO` (repetir con `confirmarDuplicado: true`). |
| `PUT /perfumes/:id` | La ficha entera (edición). | `{ id }` |
| `PATCH /perfumes/:id` | `{ estado?: LO_TENGO\|LO_TUVE, archivado?, decantGastado? }` | `{ id }`; 422 si `decantGastado` se aplica a algo que no es un decant. |
| `POST /perfumes/:id/marcas` | `{ eje, valor, accion: añadir\|quitar\|rechazar }` | 204 |
| `POST /perfumes/lote` | De 1 a 12 fichas (la respuesta del prompt de varios). | `{ resultados }`, uno por ficha. |
| `POST /perfumes/ya-tengo` | `[{ nombre, marca, concentracion }]` (las fichas del lote) | `{ perfumes }`: uno por ficha, en el mismo orden: `{ id, estado }` si ya la tengo, o `null`. |
| `POST /usos` | El uso, con `id` generado en el móvil (para que se pueda reintentar). | 201, o 200 si ese `id` ya existía. |
| `PATCH /usos/:id` | `{ sprays?, duracionPercibida?, valoracionDia?, comentario? }` | 204 |
| `PUT /usos/:id` | El uso entero (reemplaza al de ese día y momento). | 201 |
| `DELETE /usos/:id` | | 204 |
| `POST /descartes` | `{ perfumeId, para: hoy\|manana, contextoId?, momento? }` | 204 |
| `POST /wishlist` | `{ nombre, marca, prioridad, precioObjetivo?, notas?, notasFondo? }` | 201 `{ id, aviso? }` (`aviso` si se parece a algo que ya tienes). |
| `PUT /wishlist/:id` | Como el `POST`. | `{ id, aviso? }` |
| `DELETE /wishlist/:id` | | 204 |
| `PUT /ajustes/umbrales` | Los umbrales de temperatura. | 204; 422 con `motivo` si no están en orden. |
| `PUT /ajustes/contextos` | `[{ id, atemporal, momentos, usosSemana, pctNoche }]` | 204 |
| `PATCH /ajustes/recordatorio` | `{ activo?, hora?, cierre? }` | El recordatorio guardado, con la zona de la cabecera. |
| `PUT /push` | `{ token: "ExponentPushToken[…]", plataforma: ios\|android }` | 204. Mandarlo en cada arranque: el token puede cambiar, y de paso se guarda la zona del móvil para la hora del recordatorio. |
| `DELETE /push` | `{ token }` | 204. Al cerrar sesión no hace falta: el token se va con la sesión. |

## Avisos

El recordatorio diario llega a la app por el servicio de avisos de Expo (que
entrega por FCM y APNs). El token cuelga de la sesión del móvil: cerrar sesión, o
que caduque, lo da de baja; si el móvil entra con otra cuenta, pasa a la nueva.
Expo dice qué móviles ya no existen (al enviar o en el recibo, que se mira en la
pasada siguiente del cron) y esos tokens se borran.

El aviso lleva en `data` lo mismo que el de la web: `tipo` (`registrar`\|`cerrar`),
`url`, `urlSinAcciones` y `acciones`. Los botones se declaran en la app como
categorías de Expo; el `categoryId` dice cuál toca y cada botón usa el `id` de su
acción:

| `categoryId` | Botones (`id` de la acción) |
|---|---|
| `registrar` | — |
| `registrar-repetir` | `repetir` |
| `registrar-habitual` | `habitual` |
| `registrar-repetir-habitual` | `repetir`, `habitual` |
| `cerrar` | — |
| `cerrar-duracion` | `duracion-DE_4_6H`, `duracion-MAS_8H` |

Una acción con `registrar` se guarda con `POST /usos` (el `id` lo genera la app); una
con `completar`, con `PATCH /usos/:id` y su `duracionPercibida`. El canal de Android
es `recordatorio`.

## Pruebas

`tests/integracion/api-*.test.ts` llaman a los manejadores de las rutas
directamente, contra PostgreSQL, con dos cuentas para comprobar que una no
ve ni toca lo de la otra. Se saltan solas si no hay `DATABASE_URL`.

## Límite de intentos

`POST /sesion`, `POST /registro` y `DELETE /yo` apuntan cada intento antes de
comprobarlo (`src/servicios/intentos.ts`; así no se cuelan muchos a la vez) y,
pasado el límite, contestan 429 sin comprobar nada. Un intento rechazado no
alarga la espera.

| Qué | Clave | Límite |
| --- | --- | --- |
| Entrar | el correo **y** la IP | 10 fallos en 15 min (al acertar desde ahí se olvidan). Por correo solo no: cualquiera podría dejar fuera al dueño. |
| Entrar | la IP | 30 fallos en 15 min |
| Registrarse | la IP | 10 códigos malos o correos ya usados en 1 h |
| Registrarse | todos | 100 en 1 h, por si se prueba el código desde muchas IP |
| Borrar la cuenta | la cuenta | 5 contraseñas malas en 15 min |

Una IPv6 cuenta por su /64.

La web aplica lo mismo a sus formularios. El cron borra los fallos de más de
un día.

## Pendiente

- Calendario, huecos/reparto, viaje y evaluar compra: se añadirán cuando la
  app llegue a esas pantallas.
