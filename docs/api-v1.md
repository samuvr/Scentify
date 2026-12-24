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

201 { "token": "sct_…", "caducaEn": "2027-06-16T…", "usuario": { "id", "email", … } }
```

- Cada petición lleva el token en `Authorization: Bearer sct_…`. La app lo
  guarda en el llavero (SecureStore).
- En la base de datos solo se guarda su SHA-256. Si se pierde, se inicia
  sesión otra vez.
- Caduca a los **180 días sin usarse**: cada uso lo renueva (como mucho una
  vez al día). Si caduca o se revoca, la respuesta es 401 `NO_AUTENTICADO` y
  la app vuelve a la pantalla de entrada.
- `DELETE /api/v1/sesion` cierra la sesión de ese dispositivo.
  `DELETE /api/v1/sesion?todas=1` cierra la de todos: los demás móviles y los
  navegadores, con sus avisos. Las dos responden 204.
- El cron diario borra los tokens caducados.

`POST /api/v1/registro` crea la cuenta con `{ email, password, dispositivo? }` y
responde lo mismo que el inicio de sesión (201 con token). El registro es libre. Si el
email ya tiene cuenta, 409 `CONFLICTO`.

### Con Google

`GET /api/v1/acceso` → `{ google }` (público): si es `false`, el servidor no tiene
configurado Google y la app no enseña el botón.

1. La app genera un secreto aleatorio (`verificador`) y abre en el navegador del sistema
   `/api/auth/google?reto=<SHA-256 del verificador en base64url>`.
2. Al acabar, el servidor vuelve a `scentify://google?codigo=…` o, si no ha podido ser, a
   `scentify://google?error=` con `cancelado`, `correo` (ya hay una cuenta con ese correo:
   hay que entrar con la contraseña) o `error`.
3. La app canjea el código, que caduca a los dos minutos:

```http
POST /api/v1/sesion/google
{ "codigo": "…", "verificador": "…", "dispositivo": "iPhone de Ana" }

201 { "token": "sct_…", "caducaEn": "…", "usuario": { … }, "contrasenaAnulada": false }
```

`contrasenaAnulada` es `true` si la cuenta ya existía con un correo sin comprobar: por
seguridad se ha quitado su contraseña y se han cerrado sus otras sesiones. Un código
caducado o con otro verificador da 401 `CREDENCIALES_INCORRECTAS`.

### Contraseña olvidada

Las dos rutas son públicas (sin token).

```http
POST /api/v1/recuperar
{ "email": "ana@ejemplo.com" }

202 { "mensaje": "Si hay una cuenta con ese correo, te hemos mandado un enlace…" }
```

- Responde **202 con el mismo mensaje exista o no la cuenta**, y tarda lo mismo
  (hay un tiempo mínimo de respuesta de ~1 s): no sirve para saber quién tiene
  cuenta. Solo 400 `DATOS_NO_VALIDOS` si el correo está mal escrito y 429 al
  pasarse del límite (por correo, 3 a la hora y 10 al día; 10 por IP y hora), con `reintentarEn` en
  segundos. Como pedir uno anula el anterior, el último correo que haya llegado
  sigue valiendo mientras dure el límite de una hora: el mensaje del 429 lo
  recuerda (y con el del día avisa de que puede haber caducado).
- Si hay cuenta, le llega un correo con `{SCENTIFY_URL}/restablecer?token=…`
  (`SCENTIFY_URL` es obligatoria en producción; solo en desarrollo se usa el
  origen de la petición). El enlace caduca en una hora,
  sirve una sola vez y pedir otro anula el anterior. En la base solo queda el
  SHA-256 del token.
- El cambio se hace en la web, desde el enlace. La app solo pide el correo.

```http
POST /api/v1/restablecer
{ "token": "…", "password": "nueva contraseña" }

204
```

- La contraseña sigue la regla del registro (8 caracteres o más).
- Cierra **todas** las sesiones de la cuenta: las cookies de la web y los tokens
  de la app (con sus avisos). Tras el cambio, los tokens anteriores dan 401.
- Errores: 400 `DATOS_NO_VALIDOS` (contraseña corta, o `token`/`password` que no
  son texto), 400 `ENLACE_NO_VALIDO` (no existe, se anuló al pedir otro, vacío o
  demasiado largo), 410 `ENLACE_USADO`, 410 `ENLACE_CADUCADO` y 429
  `DEMASIADOS_INTENTOS`.
- Si el cambio falla a medias (la base), el enlace no queda gastado: se puede
  reintentar con el mismo.

`GET /api/v1/yo` → `{ id, email, tieneContrasena, conGoogle, tutorialVisto }`, lo mismo
que el `usuario` de las respuestas de inicio de sesión. Con `tutorialVisto: false` la app
enseña el tutorial; al acabarlo o saltarlo, `POST /api/v1/yo/tutorial` (204) lo apunta.

`DELETE /api/v1/yo` con `{ "password": "…" }` (o `{ "email": "…" }` con el correo de la
cuenta, si `tieneContrasena` es `false`) **borra la cuenta** y todo lo suyo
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
| 403 | `CREDENCIALES_INCORRECTAS` / `PROHIBIDO` | La contraseña (o el correo) con que se confirma el borrado de la cuenta no es la suya; o es algo que solo puede hacer quien administra. |
| 400 | `ENLACE_NO_VALIDO` | El enlace de restablecer la contraseña no existe o se ha anulado. |
| 404 | `NO_ENCONTRADO` | No existe **o no es de esta cuenta**: nunca se distingue entre los dos casos. |
| 409 | `DUPLICADO` / `CONFLICTO` | En un perfume duplicado, la respuesta trae el `perfumeId` del que ya tienes. |
| 410 | `ENLACE_USADO` / `ENLACE_CADUCADO` | El enlace de restablecer la contraseña ya se usó o pasó su hora. |
| 422 | `DATOS_NO_VALIDOS` | El formato es válido pero la regla de negocio no se cumple (p. ej., umbrales desordenados; `motivo` dice cuál). |
| 429 | `DEMASIADOS_INTENTOS` | Demasiados fallos seguidos al entrar o confirmar con la contraseña, o demasiados registros o demasiadas peticiones de enlace para cambiarla. Trae `Retry-After` y `reintentarEn` (segundos). La app debe enseñar el mensaje, no reintentar sola. |
| 429 | `TOPE_IA` | Se ha llegado al límite de IA de hoy: el de la cuenta, el de gasto entre todas o el de la conexión (120 fotos y 40 fichas al día por IP). El mensaje dice cuál. |
| 502, 503, 504 | `IA_NO_DISPONIBLE` | La IA no ha podido: apagada, fallo del proveedor o demasiado tiempo. |
| 500 | `ERROR_INTERNO` | Se registra en el servidor; el mensaje es genérico. |

## Pantallas (lectura)

| Ruta | Devuelve |
| --- | --- |
| `GET /hoy` | La pantalla Hoy: `hoy`, `momento`, `estacion`, `contextos`, `coleccion`, `recientes`, `ayer`, `registrados`, `yaHoy`, `contextoPorMomento`, `sugerencias`, `habitual` («lo de siempre», o `null`: `{ perfumeId, nombre, momento, contextoId, contexto, sprays }`). |
| `GET /recomendacion?momento&contextoId&estaciones=OTONO,INVIERNO&manana=1` | Sugerir: `recomendaciones` (cada `perfume` con su `fotoUrl`), `sinRecomendacion` (el motivo cuando no hay ninguna), el contexto elegido o habitual y las estaciones. |
| `GET /perfumes?tipo=frascos\|decants&q&estado&marca&familia&nota&contexto&estacion&momento&valoracion&archivados=1&orden=nombre\|marca\|ultimo-uso\|mas-usado&dir` | Colección: `perfumes` (con `fotoUrl`), y `archivadosQueCoinciden` cuando no sale nada. |
| `GET /perfumes/:id` | La ficha completa con `fotoUrl` las `propuestas` (de archivar, etc.) y `fichaEditable`: si la cuenta administra y puede cambiar lo común (nombre, marca, concentración, año, notas, familias). |
| `GET /perfumes/:id/foto?v=` | La foto propia (imagen; se cachea un año, y la `v` cambia al subir otra). |
| `GET /api/fichas/:id/foto?v=` | La foto de la ficha del catálogo. **Pública**, sin token, y fuera de `/api/v1`: es la misma para la web y la app. |
| `GET /vocabulario` | `contextos`, `familias`, `notas`, `marcas`: los desplegables y autocompletados del alta. |
| `GET /catalogo?q=` · `GET /catalogo?id=` | Buscar en el catálogo común (con «ya lo tengo»), o una ficha entera para rellenar el alta. Cada ficha con su `fotoUrl` (la de la ficha o la de Fragrantica). |
| `GET /ia` | Qué se enseña de la IA del alta: `{ ia: { foto, ficha } }`, o `{ ia: null }` si está apagada o no es para esta cuenta. |
| `GET /idoneidad?perfumeId&fecha&momento&contextoId&estacionesForzadas` | Vista previa de la idoneidad mientras se rellena un uso. |
| `GET /estadisticas?periodo=30d\|90d\|anio-en-curso\|365d\|personalizado&desde&hasta&momento&contexto` | `rango`, `estadisticas` (con `heatmap` como objeto `{ "AAAA-MM-DD": registros }`), `propuestas`. |
| `GET /wishlist?orden=prioridad\|antiguedad` | `deseos` y `conseguidos`. Cada deseo trae `fichaId` (su ficha del catálogo; `null` en uno antiguo que no encaja con ninguna), `fotoUrl`, `concentracion`, `contextoIds`, `notasFondo` (las de la ficha) y `valoracion` (`veredicto`, `titulo`, `resumen` y `parecidos` con `perfumeId` y `nombre`; `null` sin ficha). |
| `GET /ajustes` | Umbrales (los comunes, de lectura), contextos (con uso semanal y % de noche) y recordatorio (con `horaMaxima`). |
| `GET /calendario?mes=AAAA-MM` | El mes (por defecto, el de hoy en la zona del móvil): `mes`, `hoy`, `mesActual`, `anterior`, `siguiente`, `diaSemanaInicial` (huecos antes del día 1 con la semana en lunes: 0 = lunes … 6 = domingo), `dias` (cada uno `{ fecha, dia, usos, estado: REGISTRADO\|SIN_REGISTRO\|FUTURO, esHoy }`), `registrados` y `sinRegistro` (cuántos días de cada). Las semanas las monta la app. 400 si el mes no es válido. |
| `GET /calendario/:fecha` | Un día (`AAAA-MM-DD`): `fecha`, `hoy`, `esHoy`, `pasado` (ya ha llegado, se puede registrar), `anterior`, `siguiente` y `usos`, lo registrado ese día con la misma forma que la tarjeta de uso de la web (`id`, `perfumeId`, `nombre`, `marca`, `momento`, `contexto`, `sprays`, `duracionPercibida`, `valoracionDia`, `comentario`, `idoneidadPct`, `idoneidadDetalle`, `estacionEfectiva`, `estadoPerfume`), del más reciente al más antiguo. 400 si la fecha no es válida. |
| `GET /analisis` | Huecos y reparto juntos (sin parámetros; `X-Zona-Horaria` decide la ventana de un año de los huecos vividos y la de 90 días de la frecuencia real): `hoy`, `huecos` y `reparto`. `huecos`: `contextos` (`id`, `nombre`), `desde`, `porcentaje`, `cubiertas`, `totalCombinaciones`, `totalHuecos`, `coberturaReal` (% de los usos del último año en algo cubierto, o `null`), `cubresSinSaberlo` (propuestas de añadir con `cierra`, `nombreValor` y `explicacion`; se aplican con `POST /perfumes/:id/marcas`), `vividos` (con `usos`, de más a menos), `teoricos` (por contexto: `contextoId`, `nombre`, `huecos`), `totalTeoricos` y `frageles` (con `cuantos`). Cada combinación trae `contextoId`, `momento`, `estacion` (los dos `null` en un contexto atemporal), `nombreContexto`, `descripcion`, `etiqueta` y `textoWishlist`. `reparto`: `diasFrecuenciaReal`, `frascos`, `porReforzar`, `holgadas`, `equilibrado`, `sinFrecuencia` (`id`, `nombre`) y `contextos` (`id`, `nombre`, `atemporal`, `momentos`, `usosSemana`, `pctNoche`, `conNoche`, `real` { `usosSemana`, `pctNoche` } y `casillas`). Cada casilla trae `cuantos`, `esperado`, `cobertura`, `usosSemana`, `diasEntreUsos`, `nivel` (`vacia`\|`escasa`\|`normal`\|`holgada`\|`sin-uso`\|`sin-frecuencia`), `partes`, `descripcion`, `textoWishlist`, `rotacion` y `detalle`. |
| `GET /viaje?desde&hasta&dia=id,id&noche=id,id&minimo&tope&lat&lon&lugar` | Modo viaje, lo mismo que la web: `hoy`, `contextos` (con `atemporal` y `momentos`), `contextosDia`, `contextosNoche` (los que existen en ese momento), `desde`, `hasta` (si es anterior a `desde`, viaje de un día), `dias`, `diasCalculados` (máx. 60), `minimo`, `tope`, `destino` (`lat`/`lon` redondeadas a 2 decimales; sin `lat`/`lon`, casa), `tramos` (por momento, las estaciones distintas que salen), `diasDelViaje` (`[{ fecha, conPrevision, DIA, NOCHE }]`, cada uno con `estaciones`, `origen` y `explicacion`), `resumenTiempo` y `resultado` (`frascos` con `perfume`, `encaje`, `cubre`, `deRefuerzo`; `sinCubrir`, `esOptimo`, `faltanParaMinimo`). Sin contextos, `diasDelViaje` y `resultado` son `null` y no se consulta el tiempo. Un contexto que no es de la cuenta da 404. |
| `GET /viaje/lugares?q=` | Buscar el destino por su nombre (`q` de 2 a 100 caracteres): `lugares` (`[{ lat, lon, etiqueta }]`, coordenadas redondeadas). Es `[]` si no existe ningún sitio y `null` si no se ha podido buscar. |
| `GET /evaluar/ficha?id&contextos=uuid,uuid` | La valoración automática de una ficha, sin marcar nada: `valoracion` (lo mismo que `POST /evaluar`, más `supuesto`: `contextoIds`, `estaciones`, `momentos`, `contextosSegun` dicho\|parecidos\|nada, `segun` y `texto`) y `miFrascoId`. Sin `contextos`, se suponen los de tus perfumes más parecidos. 404 si la ficha no existe. |
| `GET /evaluar?deseoId` · `GET /evaluar?url&nombre&marca` | La llegada a «¿Merece la pena?»: `iniciales` (`nombre`, `marca`, `fragranticaUrl`; con `deseoId` salen del deseo), `deseo` (`id`, `nombre`, `marca`, `prioridad`, `fragranticaUrl`, `notasFondo`, o `null`), `miFrascoId` (si ya lo tienes), `ficha` (la del catálogo que encaja, con `fotoUrl`; `null` si ya lo tienes) y `sinFrecuencia` (ningún contexto tiene usos por semana: no se puede valorar). También admite `fichaId`, y devuelve `contextoIds` (los del deseo). 404 si el deseo no es de esta cuenta. |
| `GET /exportar/:que` (`que` = `coleccion` \| `usos` \| `ia`) | **No es JSON de la API**: el archivo tal cual, los mismos bytes que la descarga de la web, para pasarlo a la hoja de compartir. `coleccion` y `usos` son CSV (`text/csv; charset=utf-8`); `ia` es el JSON para adjuntar en un asistente (`application/json; charset=utf-8`). Lleva `Content-Disposition: attachment; filename="scentify-coleccion-AAAA-MM-DD.csv"` (o `scentify-usos-…csv`, `scentify-coleccion-ia-…json`), con el día de `X-Zona-Horaria`. Otro `que`, 404 `NO_ENCONTRADO`. |

`fotoUrl` sigue este orden: la propia del frasco (`/api/v1/perfumes/:id/foto`, con
token) → la de la ficha (`/api/fichas/:id/foto`, pública) → la de Fragrantica (URL
externa, solo durante la beta) → `null`, y la app pinta el hueco. Las dos primeras
son relativas al servidor.

## Escrituras

| Ruta | Cuerpo | Respuesta |
| --- | --- | --- |
| `POST /perfumes` | El mismo que el alta de la web, con `deseoId?` opcional. | 201 `{ id, deseoConvertido }`; 409 `DUPLICADO` (repetir con `confirmarDuplicado: true`). |
| `PUT /perfumes/:id` | La ficha entera (edición). Si `fichaEditable` es `false`, lo común se ignora y se guarda solo lo del frasco. | `{ id }` |
| `PATCH /perfumes/:id` | `{ estado?: LO_TENGO\|LO_TUVE, archivado?, decantGastado? }` | `{ id }`; 422 si `decantGastado` se aplica a algo que no es un decant. |
| `POST /perfumes/:id/marcas` | `{ eje, valor, accion: añadir\|quitar\|rechazar }` | 204 |
| `POST /perfumes/lote` | De 1 a 12 fichas (la respuesta del prompt de varios). | `{ resultados }`, uno por ficha. |
| `POST /perfumes/ya-tengo` | `[{ nombre, marca, concentracion }]` (las fichas del lote) | `{ perfumes }`: uno por ficha, en el mismo orden: `{ id, estado }` si ya la tengo, o `null`. |
| `POST /usos` | El uso, con `id` generado en el móvil (para que se pueda reintentar). | 201, o 200 si ese `id` ya existía. |
| `PATCH /usos/:id` | `{ sprays?, duracionPercibida?, valoracionDia?, comentario? }` | 204 |
| `PUT /usos/:id` | El uso entero (reemplaza al de ese día y momento). | 201 |
| `DELETE /usos/:id` | | 204 |
| `POST /descartes` | `{ perfumeId, para: hoy\|manana, contextoId?, momento? }` | 204 |
| `POST /catalogo` | La ficha: `{ nombre, marca, concentracion?, anioLanzamiento?, notas, familiaIds, estaciones, momentos }`. Para la wishlist, cuando lo que se busca no está. | 201 `{ ficha }`: la nueva, o la que ya hubiera igual. No la añade a la colección. |
| `POST /ia/foto` | `{ foto }`: JPEG como data URL, hasta 1.500.000 caracteres. No se guarda. | `{ llamadaId, lectura, candidatos }`, con latido (ver abajo) |
| `POST /ia/candidatos` | `{ nombre, marca, concentracion? }`. No llama a la IA ni gasta tope. | `{ candidatos }`: fichas parecidas del catálogo, con `igual`, `porColor?`, `miPerfumeId` y `fotoUrl`. |
| `POST /ia/ficha` | `{ nombre, marca, concentracion?, origen: FOTO\|FORMULARIO }`. Busca en internet; no guarda nada. | `{ llamadaId, ficha }`, con latido. El `llamadaId` se manda como `llamadaIaId` en `POST /perfumes`, `POST /catalogo` o la `ficha` de `POST /wishlist`: de ahí saca el servidor el resumen y las fuentes. |
| `POST /wishlist` | `{ fichaId, prioridad, precioObjetivo?, notas?, contextoIds? }`. En vez de `fichaId` admite `ficha` (como en `POST /catalogo`, la crea) y, de versiones anteriores de la app, `nombre`, `marca` y `notasFondo?`. | 201 `{ id, aviso, valoracion }` (`aviso` si se parece a algo que ya tienes); 409 `DUPLICADO` con `deseoId` si ya estaba. |
| `PUT /wishlist/:id` | Como el `POST`. | `{ id, aviso, valoracion }` |
| `DELETE /wishlist/:id` | | 204 |
| `POST /evaluar` | `{ nombre, marca, contextoIds, estaciones, momentos, notas: [{ nombre, nivel }], recuerdaA: [{ nombre, marca }] }`: lo marcado en «¿Merece la pena?». **No guarda nada**: es POST por el tamaño del cuerpo. | `evaluacion` (`veredicto`: merece\|aporta\|prescindible\|sin-datos, `veredictoPorCasillas`, `nota`, `casillas` con `antes`/`despues`/`valor`/`peso`/`competidores`, `contextosSinJuzgar`, `parecidos`), `titulo` y `resumen` (las frases que pinta la web), `nombres` (de cada contexto) y `recuento` (casillas por nivel). |
| `PUT /ajustes/umbrales` | Los umbrales de temperatura, comunes a todas las cuentas. Solo para quien administra. | 204; 403 si no administras; 422 con `motivo` si no están en orden. |
| `PUT /ajustes/contextos` | `[{ id, atemporal, momentos, usosSemana, pctNoche }]` | 204 |
| `PATCH /ajustes/recordatorio` | `{ activo?, hora?, cierre? }` | El recordatorio guardado, con la zona de la cabecera. |
| `PUT /push` | `{ token: "ExponentPushToken[…]", plataforma: ios\|android, canal? }` | 204. `canal` es el canal de Android que ha creado la app (`recordatorio-2`); sin él se usa `recordatorio`, el de las versiones anteriores. Mandarlo en cada arranque: el token puede cambiar, y de paso se guarda la zona del móvil para la hora del recordatorio. |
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
es el que diga la app en `PUT /push`: `recordatorio-2` (suena y vibra) o, si no dice
ninguno, `recordatorio`. Para cambiar el sonido o la vibración hace falta otro canal:
Android no deja tocarlos en uno ya creado.

### Respuestas con latido

`POST /ia/foto` y `POST /ia/ficha` pueden tardar más de 60 s, y iOS corta una petición que
pasa ese tiempo sin recibir nada. Contestan **200 enseguida**, mandan un espacio cada 5 s y
al final el JSON, que se lee igual (los espacios de delante no cuentan). Como el estado ya
ha salido, un fallo posterior llega **en el cuerpo de un 200** como `{ error: { codigo, mensaje } }`;
los de token, permiso o esquema siguen llegando con su estado. En la app, `apiLarga`.

## Pruebas

`tests/integracion/api-*.test.ts` llaman a los manejadores de las rutas
directamente, contra PostgreSQL, con dos cuentas para comprobar que una no
ve ni toca lo de la otra. Se saltan solas si no hay `DATABASE_URL`.

## Límite de intentos

`POST /sesion`, `POST /registro`, `POST /recuperar`, `POST /restablecer` y `DELETE /yo` apuntan cada intento antes de
comprobarlo (`src/servicios/intentos.ts`; así no se cuelan muchos a la vez) y,
pasado el límite, contestan 429 sin comprobar nada. Un intento rechazado no
alarga la espera.

| Qué | Clave | Límite |
| --- | --- | --- |
| Entrar | el correo **y** la IP | 10 fallos en 15 min (al acertar desde ahí se olvidan) |
| Entrar | la IP | 30 fallos en 15 min |
| Entrar | la cuenta, desde cualquier sitio | 50 fallos en 15 min. No se aplica desde un sitio donde el dueño entró bien en el último día: si no, cualquiera que sepa su correo podría dejarle fuera. |
| Registrarse | la IP | 10 registros en 1 h, salgan bien o mal. Sin tope global: cerraría el registro a todos. Con Google no cuenta. |
| Borrar la cuenta | la cuenta | 5 contraseñas malas en 15 min |
| Pedir el enlace (`/recuperar`) | el correo | 3 peticiones en 1 h, haya o no cuenta (cada una manda un correo: cuentan todas, no solo los fallos) |
| Pedir el enlace (`/recuperar`) | el correo | 10 peticiones en 24 h |
| Pedir el enlace (`/recuperar`) | la IP | 10 peticiones en 1 h |
| Usar el enlace (`/restablecer`) | la IP | 20 enlaces que no valen en 15 min |

Una IPv6 cuenta por su /64. Si algo falla en el servidor tras apuntar el intento,
no cuenta como fallo.

El catálogo y sus notas son comunes, así que lo que añade una cuenta también tiene tope:
200 fichas nuevas y 300 notas nuevas al día, y 90 notas por ficha. Pasado el tope, 422
`DATOS_NO_VALIDOS`. `GET /vocabulario` no trae las notas que ha escrito otra cuenta hasta
que salen en una ficha revisada.

La web aplica lo mismo a sus formularios. El cron borra los fallos de más de
un día.

## Pendiente

- El resumen de la evaluación y las descripciones del análisis vienen ya en
  español del servidor; si algún día hay más idiomas, la app tendrá que
  montarlas con los campos que las acompañan.
