# Scentify

Webapp personal de gestión de colección de perfumes. Una cuenta por persona, cada
una con su colección y registro libre (ver «Cuentas»); uso principal
desde el móvil, de pie, por la mañana, en menos de diez segundos.

La especificación funcional completa vive en [`spec-webapp-perfumes.md`](./spec-webapp-perfumes.md).
Este README documenta **la elección de stack** y cómo se sostiene contra las
restricciones de la sección 11.

---

## Stack

| Capa | Elección | Por qué en una línea |
|---|---|---|
| Framework | **Next.js 15** (App Router, TypeScript) | Un solo despliegue sirve UI y API; Server Actions evitan escribir una capa REST a mano. |
| UI | **React 19 + Tailwind CSS** | Tailwind es mobile-first por defecto: el estilo base *es* el de 390 px. |
| Base de datos | **PostgreSQL alojado en Neon** | Relacional de verdad, capa gratuita permanente, accesible desde el móvil fuera de casa. |
| Acceso a datos | **Drizzle ORM** | Esquema tipado en TypeScript y migraciones SQL versionadas en el repo, no mágicas. |
| Migraciones | **drizzle-kit** (`drizzle/*.sql` + `meta/_journal.json`) | Ficheros SQL numerados desde el primer commit, aplicables en cualquier entorno. |
| Validación | **Zod** | Un único esquema valida el formulario, la Server Action y la respuesta de la IA. |
| Offline | **Service Worker propio + IndexedDB** | Cola de usos offline con Background Sync; sin depender de plugins que envuelven el build. |
| Tiempo | **Open-Meteo** (`forecast` con `past_days`) | Gratuita, sin API key ni registro; una llamada al día, cacheada en servidor. |
| Tests | **Vitest** | Arranque inmediato, misma resolución de módulos y alias que la app. |
| Despliegue | **Vercel** (hobby) + **Neon** (free) | Coste cero real; `git push` despliega y las migraciones corren en el `buildCommand` de producción. |

### Justificación

La restricción que más condiciona la elección no es la PWA ni el precio, sino la
combinación de **persistencia relacional alojada** con **despliegue de coste cero**.
El modelo de datos de la sección 3 es relacional sin discusión: notas y familias son
N:M con orden, `uso` es una tabla de hechos que apunta a `perfume` y a `contexto`, y la
regla dura de *archivar en vez de borrar* existe precisamente porque hay integridad
referencial que proteger. Eso descarta cualquier variante de almacenamiento en el
navegador y también los *key-value* de borde. Postgres es la respuesta obvia, y entre
las capas gratuitas Neon es la que no caduca a los treinta días ni exige tarjeta:
0,5 GB de almacenamiento y una rama principal siempre disponible, que para una
colección personal de unos cientos de perfumes y unos pocos miles de registros de uso
sobra durante años. Su modo *serverless driver* sobre HTTP encaja con funciones sin
estado, que es exactamente lo que despliega Vercel en su plan hobby: el par
Vercel + Neon deja el coste en cero sin asteriscos y sin un servidor que mantener.
Next.js viene detrás de esa decisión: al colocar la lógica de idoneidad y de estación
efectiva en el servidor, junto a la base de datos, un mismo repositorio y un mismo
`git push` resuelven el despliegue entero. La alternativa seria era SvelteKit, más
ligero en bundle, y se descartó por peso de ecosistema, no por capacidad; Supabase se
descartó porque pausa los proyectos inactivos y aquí hay semanas de silencio entre un
viaje y otro.

Las otras dos restricciones se sostienen sobre decisiones más pequeñas pero
deliberadas. **Mobile-first a 390 px** no se delega en un framework de componentes:
Tailwind se usa con el *breakpoint* base como diseño real para móvil y `sm:`/`md:`
solo para ensanchar, de modo que es imposible escribir por accidente una pantalla de
escritorio que luego haya que apretar; las tablas anchas de la sección 8 se resuelven
con contenedores de scroll horizontal explícito en vez de con rejillas que colapsan mal.
Para la **PWA con cola offline** se escribe un service worker propio en lugar de usar
un plugin: la cola de la sección 11 no es un caché de lectura, es escritura diferida con
reintento, y necesita control fino sobre qué se encola (registros de uso), qué se sirve
desde caché (la colección y la última estación efectiva conocida) y qué falla limpiamente
(la vista previa de idoneidad, que por diseño nunca bloquea nada). Los usos pendientes se
guardan en IndexedDB y se reenvían con Background Sync, con reintento al volver la
conexión; el `id` del uso se genera como UUID en el cliente para que un reenvío duplicado
sea idempotente en el servidor. Esa misma lógica offline es la que obliga a que el cálculo
de idoneidad y el de estación efectiva sean **funciones puras sin dependencias de red ni
de base de datos** (`src/dominio/`): así corren igual en el servidor al guardar y en el
cliente al encolar sin conexión, y son testeables sin levantar nada, que es justo lo que
pide el último punto de la sección 11.

### Decisiones tomadas sobre puntos ambiguos de la especificación

Cuatro puntos de la especificación admitían más de una lectura y se resolvieron así:

1. **`uso.estacion_efectiva`.** La sección 7.1 devuelve un *conjunto* de hasta dos
   estaciones compatibles, pero la sección 3 la declara como enum único. Se guardan las
   dos cosas: `estaciones_efectivas` (array con todas las compatibles, que es lo que se usó
   para calcular) y `estacion_efectiva` (la dominante, la de la banda más cálida del rango,
   que es la que agrupa en las estadísticas de la sección 8).
2. **Registros con fecha pasada.** La estación efectiva se calcula con el tiempo real de
   ese día, no con el de hoy, usando el histórico de Open-Meteo. Cada día consultado se
   cachea por `(lat, lon, fecha)`.
3. **Sin bloque «Nunca los has usado».** Los perfumes sin ningún registro entran en la
   lista de recomendación como los que más tiempo llevan sin usar (van primeros, como dice
   la 7.2), con las mismas exigencias de idoneidad que el resto. La lista va de lo que hace
   más tiempo que no te pones a lo más reciente; a igualdad de tiempo, el orden se baraja
   con una semilla del día, así no sale siempre el primero por orden alfabético, pero
   tampoco cambia en cada recarga ni al pulsar «Otro».
4. **Botón «Otro».** El descarte se persiste en la tabla `recomendacion_descarte`
   (`user_id`, `perfume_id`, `fecha`), no en el navegador, para que sea coherente entre
   dispositivos y sobreviva a una recarga.

Y dos más, menores, que aparecieron al implementar:

5. **Qué estación usa el fallback sin conexión.** La estación real del mes
   (diciembre-febrero invierno, marzo-mayo primavera, junio-agosto verano,
   septiembre-noviembre otoño), no la regla de `entretiempo` de la sección 7.1: esa
   regla manda a otoño cualquier mes de julio a diciembre, y caer a «otoño» un 15 de
   julio sería absurdo. Hay un test que fija justo ese caso.
6. **«Los cinco umbrales» de la sección 7.1.** El algoritmo tiene cuatro cortes de
   temperatura (28, 24, 18, 13) que definen cinco bandas, más tres valores del ajuste
   por humedad (70 %, 24°, +2°). Los siete son configurables en la tabla `ajuste`, así
   que la cuenta salga como salga, no falta ninguno. Dime si por «cinco umbrales»
   entendías otra cosa.

7. **La importación CSV, la copia JSON y la hoja Excel se retiraron** al preparar las
   apps nativas: los datos viven en la base (con una rama de Neon antes de cada
   migración) y las altas en lote irán por el prompt de varios perfumes. Se exporta la
   colección y los usos en CSV, y la colección en JSON para IA.

---

## Lenguaje visual

Oscuro cálido, un solo acento ámbar. La paleta sale de la propia
colección (oud, ámbar, cuero) y no de una terminal: fondo casi negro con un punto de
marrón, superficies en la misma familia y el ámbar `#d6a45e` como único acento.
La web lleva formas de iOS porque es la forma de usar Scentify en un iPhone: barra de
pestañas flotante, listas agrupadas, hojas que suben desde abajo y esquinas redondeadas
(los radios están en `tailwind.config.ts`). La app móvil conserva el canto vivo.

- **La navegación es la de la app.** Las mismas cinco pestañas (Hoy · Sugerir · Colección ·
  Wishlist · Tú); cada una recuerda dónde estaba, y volver a tocar la activa lleva a su
  portada. El mapa está en `src/dominio/pestanas.ts` y lo que toca el historial del
  navegador, en `src/cliente/historial.ts`. Las altas y ediciones tapan la barra y se
  cierran con la X. Las rutas no han cambiado: Wishlist sigue en `/mas/wishlist` y Tú en `/mas`.
- **Tras cambiar datos con `fetch`, `router.refresh()`.** El cliente guarda las pantallas un
  minuto (`staleTimes`) para que cambiar de pestaña sea inmediato.
- **El acento significa algo.** Marca la acción principal, lo que está seleccionado
  y, en los gráficos, el dato que domina. En un control segmentado lo elegido va en claro. Fuera de eso no aparece.
- **La idoneidad lleva color** (sección 6.2): verde, verde claro, ámbar y rojo, siempre
  con su etiqueta en texto. En el desglose por eje, el que falla va en rojo y negrita,
  porque es el que hay que ver.
- **Dos familias de piezas que no se mezclan.** Lo que se pulsa (`.opcion`, `.chip`)
  lleva contorno y área táctil completa, y al estar elegido se rellena de ámbar; el
  estado se lee de `aria-pressed` (o `data-activo`), así que estilo y accesibilidad no
  se separan. Lo que solo informa (`.etiqueta`) es texto sobre un fondo tintado, sin
  borde, para que no parezca un botón.
- **Dos voces tipográficas.** Fraunces, servida con `next/font` desde el propio dominio
  (también offline), para títulos y nombres de perfume; la del sistema para todo lo
  demás. Los encabezados de sección van pequeños y en gris (`.subtitulo`).
- **Los estados** (`aviso-error`, `aviso-atencion`, `aviso-hecho`) llevan el tono
  semántico en el fondo y el contraste en el texto.

El contraste de cada tono de texto está comprobado contra `superficie-alta`, el fondo
más claro sobre el que se escribe: el más bajo, `id-nula`, da 5.6:1, por encima del AA
de 4.5. El botón deshabilitado se vacía y queda solo el contorno, y el hover se aplica
con `:not(:disabled)` para que un botón deshabilitado no vuelva a rellenarse con el
cursor encima.

**El registro de un toque.** Los accesos rápidos de «Hoy» registran directamente, con
el momento que toca por la hora (noche a partir de las 18:00), el contexto habitual de
ese momento en ese tipo de día (laborable o fin de semana) y la media de sprays del
perfume. Un aviso flotante ofrece «Deshacer» y «Ajustar» durante ocho segundos. El
formulario completo sigue ahí para buscar un perfume o cambiar algo, con la fecha
plegada y el botón de registrar fijo al pie de la hoja.

## Estado del proyecto

MVP y fase 2 completos.

| Bloque | Estado |
|---|---|
| Esquema, migraciones y semillas (secc. 3 y 11) | Hecho |
| Idoneidad, estación efectiva y recomendación (secc. 6.2, 7.1, 7.2) | Hecho, con tests |
| Colección: listado, filtros, ficha y alta en pasos (secc. 4) | Hecho |
| Alta de fichas con IA (prompt) y «Me recuerda a» (sustituye a la secc. 5) | Hecho, con tests |
| Registro diario (secc. 6) | Hecho |
| Estadísticas (secc. 8) | Hecho, con tests |
| Exportar colección y usos en CSV, y JSON para IA (secc. 9) | Hecho, con tests |
| PWA: manifest, service worker, cola offline (secc. 11) | Hecho |
| Detección de huecos (secc. 10.1) | Hecho, con tests |
| Solapamiento en wishlist (secc. 10.2) | Hecho, con tests |
| Modo viaje (secc. 10.3) | Hecho, con tests |
| Recordatorio diario (secc. 10.4) | Hecho, con tests |
| Cuentas con registro libre, con correo o con Google | Hecho, con tests |
| Tutorial en el primer inicio de sesión | Hecho |
| Panel de administración: usuarios, actividad y fichas pendientes | Hecho, con tests |
| Fichas de perfume compartidas entre cuentas | Hecho, con tests |

---

## Puesta en marcha

```bash
npm install
cp .env.example .env            # y rellena DATABASE_URL, AUTH_SECRET y SCENTIFY_USER_PASSWORD
npm run db:migrate              # aplica drizzle/*.sql en orden
npm run db:seed                 # usuario, contextos y umbrales por defecto
npm run dev                     # http://localhost:3000
npm test                        # tests de dominio
```

Todos los scripts leen `.env`, no solo `next dev`: `src/db/entorno.ts` carga el fichero
con el mismo cargador que usa Next, y lo importan `db:migrate`, `db:seed`,
`drizzle.config.ts` y los tests. Así no hay que exportar nada en el terminal, que además
es lo único que funciona igual en Windows, macOS y Linux.

En `.env` hacen falta tres cosas para arrancar. `DATABASE_URL` es la cadena de Neon —la
directa, sin `-pooler`, que sirve igual para migrar, sembrar y servir la app—.
`AUTH_SECRET` es cualquier cadena larga y aleatoria. `SCENTIFY_USER_PASSWORD` fija la
contraseña del primer usuario, el tuyo: **sin ella el usuario se crea sin acceso posible**. El
correo de `SCENTIFY_USER_EMAIL` se guarda siempre en minúsculas, porque así es como lo
busca el login.

Para incluir los tests de integración hace falta una base de datos de usar y tirar; sin
`DATABASE_URL` se saltan solos y `npm test` sigue siendo instantáneo:

```bash
createdb scentify_test
DATABASE_URL=postgresql://…/scentify_test SCENTIFY_DB_DRIVER=tcp npm run db:migrate
DATABASE_URL=postgresql://…/scentify_test SCENTIFY_DB_DRIVER=tcp npm run db:seed
DATABASE_URL=postgresql://…/scentify_test SCENTIFY_DB_DRIVER=tcp npm test
```

No hay `npm run lint`: `next lint` está retirado desde Next 15.5 y no se ha sustituido
todavía por una configuración de ESLint propia. La comprobación estática es
`npm run typecheck`.

## Despliegue en Vercel

```
Neon (base) → variables en Vercel → importar el repo → sembrar el usuario
```

1. **Base de datos.** En [neon.com](https://neon.com), proyecto nuevo y copiar la cadena
   de conexión **directa** (la que no lleva `-pooler`). Sirve igual para migrar, sembrar
   y servir.
2. **Importar el repositorio** en [vercel.com](https://vercel.com). Detecta Next.js solo;
   no hay que tocar el framework ni el directorio de salida.
3. **Variables de entorno**, antes del primer despliegue. `DATABASE_URL` y `AUTH_SECRET`
   son las únicas imprescindibles. Si se añaden después, hay que volver a desplegar.
4. **Desplegar.** El `buildCommand` de `vercel.json` compila y después aplica las
   migraciones, así que cada despliegue de producción deja la base al día antes de
   publicarse, y un código que no compila no la toca. Un fallo de conexión rompe el build en vez de publicar una app sin tablas, que es lo que se quiere.

   **Copia antes de migrar.** Si el despliegue trae migraciones nuevas y están
   `NEON_API_KEY` y `NEON_PROJECT_ID`, `src/db/migrate.ts` crea antes una rama de Neon
   `antes-de-<migración>-<fecha>` con la base tal como estaba, y conserva las tres
   últimas. Si la rama no se puede crear, no migra y el build falla: la versión
   publicada sigue sirviendo. Para volver atrás, en la consola de Neon se restaura la
   rama principal desde esa rama. Sin las variables solo lo avisa en el log.

   **Región.** `vercel.json` fija las funciones en `fra1` (Frankfurt), junto a una base
   de Neon en `eu-central-1`. Cada pantalla encadena varias consultas, y con la función
   en EE. UU. y la base en Europa cada una cruza el Atlántico. **Si tu proyecto de Neon
   está en otra región, cambia `regions`** a la de Vercel más cercana.

   **Las previews no migran.** Cada PR tiene su despliegue de preview, y si comparte
   `DATABASE_URL` con producción migraría la base real antes de fusionar, con la versión
   publicada todavía en el código viejo. `src/db/migrate.ts` solo migra cuando
   `VERCEL_ENV` es `production`. Si las previews tienen base propia (una rama de Neon,
   por ejemplo con la integración de Neon para Vercel), pon
   `SCENTIFY_MIGRAR_EN_PREVIEW=1` en el entorno Preview y migrarán también.
5. **Sembrar el usuario**, una sola vez, desde local apuntando a Neon:

   ```bash
   DATABASE_URL="<la cadena de Neon>"    SCENTIFY_USER_EMAIL="tu@correo.com"    SCENTIFY_USER_PASSWORD="tu contraseña"    npm run db:seed
   ```

   En Windows esa sintaxis no funciona: pon las tres variables en tu `.env` local,
   con `DATABASE_URL` apuntando a Neon, y ejecuta `npm run db:seed` a secas.

   No va en el build a propósito: metería la contraseña en las variables del proyecto
   sin necesidad, y solo hace falta una vez. Es idempotente, y repetirla es además la
   forma de **cambiar la contraseña**: si se da `SCENTIFY_USER_PASSWORD` se actualiza,
   y si no se da se conserva la que hubiera. La salida dice siempre en qué estado
   queda el acceso, leyéndolo de la base.

Para que salga «Continuar con Google» hacen falta `GOOGLE_CLIENT_ID` y
`GOOGLE_CLIENT_SECRET` (ver «Entrar con Google»). Sin ellas el botón no aparece y se
entra con correo y contraseña.

Para ver el panel de administración hace falta `SCENTIFY_ADMINS` con tu id de usuario
(ver «Panel de administración y fotos de ficha»). Sin ella `/admin` no existe para nadie.

Para el recordatorio diario hacen falta además `VAPID_PUBLIC_KEY`,
`VAPID_PRIVATE_KEY`, `NEXT_PUBLIC_VAPID_PUBLIC_KEY`, `VAPID_SUBJECT` y `CRON_SECRET`
(ver «El recordatorio diario»). Sin ellas el resto de la app funciona igual.

Para que «¿Has olvidado la contraseña?» mande correos hacen falta `RESEND_API_KEY`,
`SCENTIFY_CORREO_REMITENTE` y, en producción, `SCENTIFY_URL` (ver «Contraseña
olvidada»).

## Estructura

```
drizzle/            Migraciones SQL versionadas + journal
public/             Manifest, service worker e iconos de la PWA
src/app/            Pantallas (App Router), acciones de servidor y API
src/cliente/        Cola offline en IndexedDB
src/componentes/    Componentes compartidos
src/db/             Esquema Drizzle, migración y semillas
src/dominio/        Lógica pura: idoneidad, estación, recomendación, CSV,
                    prompts para la IA, estadísticas, huecos,
                    solapamiento y cobertura del modo viaje
src/servicios/      Acceso a datos, auth, clima, exportación
tests/              Tests de dominio; tests/integracion/ contra PostgreSQL
```

### Cuentas

Cada cuenta tiene su propia colección, sus usos, su wishlist y sus contextos,
y nadie ve los de nadie. Lo que sí es común son las **fichas** de los perfumes (ver
«Fichas compartidas»), el vocabulario de notas y familias y los umbrales de temperatura,
que solo cambia quien administra en `/admin/umbrales` (tabla `ajuste_global`; mientras
no se guarden, valen los del código).

El registro está en `/registro` y es **libre**: con correo y contraseña o con Google.
Al crear la cuenta se siembran los seis contextos —lo mismo
que hace `db:seed` contigo— y se entra directamente. Lo único que lo frena es el límite
por IP (ver «Límite de intentos»).

La primera vez que alguien entra ve el **tutorial** (`/bienvenida`), cinco pasos que se
pueden saltar. Se recuerda en `usuario.tutorial_visto_en` y se puede repasar en Tú →
«Cómo funciona» (en la app, Tú → «Cómo funciona»). Las cuentas anteriores al tutorial
constan como que ya lo han visto.

Cada sección va con una captura (`public/tutorial` en la web, `app-movil/assets/tutorial`
en la app) y, debajo, la barra inferior con su icono marcado, que se pinta con código. Si
una de esas pantallas cambia mucho, hay que repetir su captura: 390 px de ancho a 2x, con
una colección de ejemplo y sin la barra inferior.

### Entrar con Google

Un solo cliente de Google sirve para la web y para la app:

1. En [Google Cloud Console](https://console.cloud.google.com), configura la pantalla de
   consentimiento (externa, ámbitos `openid` y `email`) y **publícala**: en modo prueba
   solo entran los usuarios de prueba.
2. Crea un «ID de cliente de OAuth» de tipo **Aplicación web** con este URI de
   redirección autorizado: `<SCENTIFY_URL>/api/auth/google/callback`. Para probar en
   local, añade también `http://localhost:3000/api/auth/google/callback`.
3. En Vercel, añade `GOOGLE_CLIENT_ID` y `GOOGLE_CLIENT_SECRET`, comprueba que
   `SCENTIFY_URL` es la misma dirección del paso 2 y vuelve a desplegar.

De Google solo se guardan el identificador de la cuenta y el correo. Si ya había una
cuenta con ese correo:

- Si Google responde de ese correo (Gmail o Google Workspace), se entra en ella. Como al
  registrarse no se comprueba el correo, cualquiera pudo crearla con uno ajeno: si nunca
  se había comprobado, se anula su contraseña y se cierran sus sesiones. Se puede poner
  otra con «¿Has olvidado la contraseña?».
- Si no (una cuenta de Google con un correo de otro proveedor), se pide entrar con la
  contraseña.

La app abre el navegador del sistema y vuelve por `scentify://google` con un código de
dos minutos que solo sirve junto a un secreto que no ha salido del móvil. Apple exige
ofrecer también una opción como Sign in with Apple si la app de iOS tiene Google.

### Contraseña olvidada

En `/login` (y en la entrada de la app) está «¿Has olvidado la contraseña?». Pide
el correo y, si hay cuenta, manda un enlace a `/restablecer?token=…` que caduca en
una hora y sirve una vez. La respuesta es la misma haya o no cuenta. Al cambiarla
se cierran todas las sesiones de esa cuenta, en la web y en la app. Los detalles
(límites, códigos de error) están en `docs/api-v1.md`.

Los correos salen por la API HTTP de [Resend](https://resend.com):

- `RESEND_API_KEY`: la clave de la API de Resend.
- `SCENTIFY_CORREO_REMITENTE`: el remitente, de un dominio verificado en Resend
  (`Scentify <hola@tu-dominio.com>`).
- `SCENTIFY_URL`: la URL pública de la web, sin barra final
  (`https://<tu-app>.vercel.app`). Es la base de los enlaces del correo. **En
  producción es obligatoria**: sin ella no se manda el enlace (queda el error en el
  log), porque sacar la base de la petición (`Host`, `Origin`) dejaría a cualquiera
  hacer que el correo de otro llevase el token a su dominio. En desarrollo, sin ella
  se usa el origen de la petición.

Sin las dos primeras, en desarrollo el correo se escribe en la consola del servidor
(con el enlace, para seguirlo a mano) y en producción el envío falla y queda en el
log; quien lo pide ve el mismo mensaje de siempre. El cron diario borra los enlaces
caducados.

Con la app de un solo usuario no importaba que una consulta se fiara del id que
mandaba el cliente. Con varias cuentas sí, y se ha cerrado: registrar un uso, dar de
alta o editar un perfume, editar un deseo y borrar una
suscripción de avisos comprueban que los perfumes, contextos y deseos que llegan son
de la cuenta de la sesión. `tests/integracion/registro.test.ts` lo fija con dos
cuentas reales.

### Fichas compartidas

Un perfume se da de alta **una sola vez** para todo el grupo. Un perfume de tu
colección son dos cosas:

| Ficha: común a todos | Frasco: solo tuyo |
|---|---|
| Nombre, marca, concentración, año | Lo tengo / lo tuve, archivado |
| «Me recuerda a» (y la URL de Fragrantica de las antiguas) | Valoración, volumen, fecha de compra |
| Pirámide de notas y familias | Notas personales |
| | Estaciones, momentos y contextos |

Las estaciones, los momentos y los contextos son del frasco porque son tu opinión
de cuándo ponértelo, y son lo que mueve la recomendación: que a alguien un perfume
le parezca de invierno no te lo tiene que quitar a ti del verano.

- **Al dar de alta**, mientras escribes el nombre aparece «Ya está en Scentify» con
  las fichas que coinciden. «Usar esta ficha» rellena de golpe lo común y te lleva a
  lo tuyo, con las estaciones y los momentos de quien la dio de alta ya marcados
  como punto de partida. Si ya lo tienes, te lleva a tu frasco.
- **La ficha solo la edita quien administra** (`SCENTIFY_ADMINS`), desde su propio
  perfume o, la tenga o no, desde `/admin/fichas`. El cambio lo ven todos. Los demás
  editan solo su frasco: el servidor ignora lo que manden de la ficha.
- **Dar de alta a mano algo que ya existe**, sin elegirlo de la lista, lo engancha a la
  ficha que ya hay. Solo rellena lo que le falte, y solo si está por revisar: una ficha
  revisada o del catálogo precargado no la toca nadie más que quien administra.

La clave de una ficha es nombre + marca + concentración, sin distinguir tildes ni
mayúsculas. El EDT y el EDP de un mismo perfume son dos fichas, porque huelen
distinto.

La migración `0003_fichas_compartidas` convierte los perfumes que ya hubiera en
fichas + frascos sin perder nada: los ids de los perfumes no cambian, así que los
usos, los descartes y la wishlist siguen apuntando donde estaban.

### Panel de administración y fotos de ficha

`/admin` es para quien administra: los **ids de usuario** de `SCENTIFY_ADMINS`,
separados por comas (el tuyo es el de `SCENTIFY_USER_ID`). Para el resto la página no
existe. Va por id y no por correo porque los correos no se verifican al registrarse:
cualquiera podría crear una cuenta con el correo de un administrador.

- `/admin`: el panel. Lo pendiente (fichas por revisar y sin foto), usuarios registrados
  y activos, altas y usos por semana y hasta dónde llega la gente (añadir un perfume,
  apuntar un uso).
- `/admin/usuarios`: cada cuenta con su alta, su última actividad y cuántos perfumes y
  usos tiene. No enseña qué perfumes son ni sus notas.

«Activo» es quien ha abierto la web o la app. Se apunta en `usuario.ultima_actividad_en`,
como mucho una vez por hora; no hay analítica de terceros.

`/admin/fichas` tiene dos listas:

- **Nuevas**: las fichas dadas de alta a mano que nadie ha revisado, de la más
  reciente. «Revisada, a la siguiente» las va despachando.
- **Sin foto**: las que no tienen foto de catálogo, primero las que más gente tiene.

Un buscador encuentra cualquier otra ficha, revisada o no. En cada una se corrigen el
nombre, la marca, la concentración, el año, las notas y las familias, y se le pone, cambia o quita la **foto del catálogo**, que ven todos los
que tengan ese perfume. Se reduce en el navegador igual que la foto propia (JPEG de
600 px) y se guarda en `ficha.foto`; se sirve pública en `/api/fichas/:id/foto`. También se puede
**borrar para todos**: si alguien la tiene se avisa de cuántos frascos, cuentas y usos se
van con ella y hay que confirmarlo. Los deseos pendientes se quedan con su nombre y marca.

La foto que se enseña de un frasco va por este orden: **la propia → la de la ficha →
la de Fragrantica** (solo durante la beta; antes de publicar se quitan) → el hueco.

### Alta con IA

Con `SCENTIFY_IA=1` y las claves puestas, todas las cuentas ven dos cosas más, en la app
móvil y en la web, al añadir un perfume, en «Nueva fragancia», en «¿Merece la pena?» y en el perfume nuevo de la
wishlist (al editar, solo quien administra, que es quien puede cambiar la ficha). Con
`SCENTIFY_IA=admin` solo las ve quien administra. El prompt para copiar y pegar sigue
estando, y es lo único en «Varios a la vez».

- **Hacer una foto** (o elegirla de la galería): Claude Haiku lee marca, nombre y concentración, y se enseñan hasta
  tres fichas parecidas del catálogo, con su foto si la hay, y más versiones de la línea si
  se piden. La versión («Moi» en un «Yara») se busca también en el texto pequeño y, si la
  etiqueta no la dice, por el color del frasco, avisando. La foto (1.568 px) no se guarda.
- **Buscar información con IA**: mira primero el catálogo y, si no está, Haiku busca en
  Google a través de Serper (6 búsquedas), abre hasta 3 páginas y rellena el formulario.
  Nada se guarda hasta confirmarlo; la ficha nueva entra en «Fichas por revisar» con su
  resumen y sus fuentes.

`/admin/prueba-ia` enseña el acierto, el coste y el tiempo de cada llamada, la proyección
a 1.000 y 10.000 altas, el CSV y un comparador que genera la ficha de un perfume del
catálogo sin guardarla; con «Usar lo de la IA» se pasa a la ficha lo que se elija (notas,
año, familias, o resumen y fuentes). Cada llamada queda en la tabla `llamada_ia`, que también lleva el
tope diario; el día cambia a medianoche de Madrid. Son 30 fotos y 10 fichas por persona (600
y 300 quien administra) y **3 $ entre todos**, porque el registro es libre y sin un techo
común bastaría con crear cuentas para vaciar el saldo. Al borrar una cuenta sus llamadas se
quedan sin dueño, para que lo gastado siga contando.

El resumen y las fuentes de una ficha nueva los toma el servidor de la llamada registrada
(`procedenciaDeFicha`), nunca de lo que mande el navegador: esa ficha la ven todos.

El permiso está solo en `puedeUsarIa` (`src/servicios/ia/config.ts`) y los precios, en
`src/dominio/coste-ia.ts`. Para llevarlo a otra pantalla basta con pasar
`ia={await opcionesIa(userId)}` a `FormularioPerfume`. La app pregunta a `GET /api/v1/ia` y
usa `/api/v1/ia/*`: mismos servicios, permisos y topes (`src/servicios/ia/para-app.ts`). `/privacidad` cuenta que la foto y los
nombres de los contextos van a Anthropic, y las búsquedas, a Serper: si cambia, hay que
cambiarlo allí.

### Nueva fragancia

En Hoy (y en el calendario), «Nueva fragancia» abre `/nueva`: lo que te pones y aún
no está en tu colección, sea un frasco recién comprado o un decant, una muestra o un
probador. Es el alta de siempre, con la ficha por IA y frasco o decant a elegir
arriba; al guardar vuelves a registrar el uso con ese perfume ya elegido. Si al
buscar en Hoy no sale nada, «Es un frasco nuevo» y «Es un decant» llevan allí con
el nombre ya escrito. `/decant` y `/muestra` redirigen a `/nueva` con el decant
elegido.

### Límite de intentos

Entrar y borrar la cuenta frenan tras muchos fallos seguidos, y registrarse, tras 10
intentos por hora desde la misma IP (salgan bien o mal), en la web y en la API (`src/servicios/intentos.ts`, tabla `intento_fallido`; límites en
`docs/api-v1.md`). La IP sale de `x-real-ip` / `x-forwarded-for`, que en Vercel pone
el propio Vercel; sin ellas (en local), al entrar todas cuentan como la misma y el
registro no tiene freno. El registro no tiene tope global: cualquiera podría cerrarlo a
todos gastándolo a propósito desde unas pocas IP.

### Privacidad y borrado de cuenta

- `/privacidad`: la política de privacidad, pública. Si cambia lo que se guarda o con
  quién se comparte, hay que cambiarla a la vez que los cuestionarios de las tiendas.
- `/borrar-cuenta`: la página pública que pide Google Play para explicar cómo borrar
  la cuenta sin tener la app.
- **Tú → Tu cuenta** (y `DELETE /api/v1/yo` en la app): borra la cuenta tras pedir la
  contraseña (o el correo, si solo se entra con Google). Se va todo lo de la cuenta en una transacción; las fichas del catálogo
  que también tiene otra persona se quedan, sin autor.
- `SCENTIFY_CONTACTO`: el correo de contacto que enseñan las dos páginas públicas.
- `SCENTIFY_RESPONSABLE`: el nombre del responsable de los datos que pide el RGPD.
  Hay que ponerlo antes de publicar en las tiendas.
- Las coordenadas se redondean a dos decimales (~1 km) en el servidor, vengan de
  donde vengan (`redondearCoordenada` en `src/dominio/ubicacion.ts`): la política lo
  promete.
- «Cerrar sesión» en la web da de baja antes los avisos de ese navegador.

### El recordatorio diario

En la web va por Web Push; en la app nativa, el mismo aviso va por el servicio de
avisos de Expo (`src/servicios/push-app.ts`, ver «Avisos» en `docs/api-v1.md`). Para
la app no hace falta nada en el servidor: las credenciales de FCM y APNs se suben a
Expo. Solo si en Expo se activa el envío con autenticación hay que poner
`EXPO_ACCESS_TOKEN`.

La app tiene además «Qué me pongo a continuación»: lo programa el propio móvil a la hora
que se elija (`app-movil/src/avisos/siguiente.ts`), sin servidor, y abre Sugerir para hoy
o para mañana.

La sección 10.4 necesita tres cosas en producción, todas gratuitas:

1. Un par de claves VAPID (`npx web-push generate-vapid-keys`) en
   `VAPID_PUBLIC_KEY`, `VAPID_PRIVATE_KEY` y `NEXT_PUBLIC_VAPID_PUBLIC_KEY`.
2. Un `CRON_SECRET` cualquiera, que es lo que protege `/api/cron/recordatorio`.
3. El cron de `vercel.json`, **diario** (`0 20 * * *`). No es una preferencia: el plan
   Hobby de Vercel **rechaza el despliegue entero** si un cron correría más de una vez
   al día, con «Hobby accounts are limited to daily cron jobs». Un cron horario no es
   un aviso, es un despliegue que no sale.

Que sea diario basta porque el envío no exige que el cron caiga en la hora exacta: se
manda si la hora local ya ha pasado la configurada, y queda anotado en
`recordatorio_enviado` para no repetir. Las 20:00 UTC son las 21:00 en invierno y las
22:00 en verano, o sea nunca antes de las 21:00, que es la hora por defecto. Cambiar
`schedule` es cuestión de editar `vercel.json`, recordando que va en UTC.

El límite real está en una hora **más tardía** que el cron: ese día no saldría,
porque no hay otra pasada. Por eso la pantalla solo ofrece hasta las 21:00
(`HORA_MAXIMA_RECORDATORIO`), la última que la pasada alcanza todo el año, y una
hora más tardía guardada antes se trata como las 21:00. La hora y el «hoy» se miden
en la zona horaria del usuario, que se guarda con el ajuste. Para que la hora se
respete de verdad hace falta una pasada por hora. La alternativa gratuita ya está en
el repo: el workflow `.github/workflows/recordatorio-cada-hora.yml` llama a esa ruta
cada hora con `Authorization: Bearer <CRON_SECRET>`. Para activarlo:

1. En GitHub › Settings › Secrets and variables › Actions, los secretos
   `SCENTIFY_URL` (la URL pública) y `CRON_SECRET` (el mismo que en Vercel). Sin
   ellos el workflow termina sin hacer nada.
2. En Vercel, `SCENTIFY_CRON_CADA_HORA=1`: el tope sube a las 23:00 y el aviso sale
   a la hora local de cada uno, en cualquier zona (la app manda la del móvil).

El cron diario de `vercel.json` puede quedarse: la ruta es idempotente y una pasada
de más no manda nada dos veces.

### Zona horaria, cola offline y caché

- **«Hoy» es el del usuario.** El navegador deja su zona horaria en la cookie
  `scentify_zona` y el servidor calcula con ella la fecha y si es de día o de noche
  (`src/servicios/zona.ts`); sin cookie usa `x-vercel-ip-timezone` y, si no, Madrid.
  El registro rápido toma además la fecha del reloj del móvil al pulsar, así que una
  PWA abierta desde anoche no apunta el uso en el día anterior.
- **La cola offline nunca tira un uso por falta de sesión.** Un 401 se trata como la
  falta de red: el uso se queda en el móvil, el aviso pide volver a entrar y se envía
  solo al hacerlo. El service worker se registra desde el layout, en cualquier
  pantalla, y al abrir la app con conexión se vacía lo que quedara.
- **Las cachés del service worker no distinguen cuentas**, así que al llegar al login
  (tras cerrar sesión o con la sesión caducada) se borran las páginas y los datos
  guardados; los estáticos y la cola se quedan. Las exportaciones no se cachean
  nunca.

### Alta de fichas con IA

La app ya no lee Fragrantica: ni el servidor (antes, a través de ZenRows) ni el
navegador (el botón «Enviar a Scentify» y el Atajo de iOS). Las fichas nuevas se
rellenan con un **prompt que se copia a cualquier agente de IA** con búsqueda en
internet (ChatGPT, Claude, Gemini…), sin llamar a ninguna API
(`src/dominio/ficha-por-prompt.ts`):

- El paso 2 del alta, «Ficha con IA», enseña el prompt con el nombre y la marca, las
  familias por identificador y los contextos de la cuenta. El agente contesta con un
  bloque JSON de forma fija, que se pega de vuelta y rellena el formulario entero:
  año, concentración, pirámide, familias, estaciones, momento, contextos y «Me
  recuerda a». Todo pasa por la pantalla de revisión antes de guardarse.
- La respuesta se lee con manga ancha: el JSON se busca dentro de lo pegado, sobran
  claves, y lo que no encaja se descarta (y se dice) en vez de tirar la respuesta.
- **En el móvil, Compartir → Scentify**: en vez de copiar la respuesta, se comparte
  desde la app del agente. `/compartir` saca solo el JSON y abre el alta con él
  (`src/servicios/compartido.ts`); si no hay sesión, viaja por el login.
- Al editar, «Rehacer la ficha con IA» abre ese mismo paso.
- **Varios a la vez** (`/coleccion/varios`, botón «Varios» en Colección): se pega
  una lista, un perfume por línea (hasta 12 por tanda), y sale un solo prompt que
  pide una ficha por perfume. La revisión enseña una tarjeta por perfume para elegir
  frasco, decant, wishlist o nada, y retocar estaciones, momento y contextos; los que
  ya tienes salen avisados y fuera. Se guarda todo de una vez y cada perfume va por
  su cuenta: si uno falla, los demás se guardan. Compartida desde el móvil, la
  respuesta no cabe en una URL y llega por `sessionStorage`.
- Las familias salen de los acordes si la IA no da ninguna válida
  (`src/dominio/familias.ts`), comparando enteros y con alias: «cálido especiado»
  tiene familia propia y no marca además «Especiado».

**«Me recuerda a»** se guarda en `ficha.parecidos`, común a todas las cuentas. Los de
la IA no llevan votos; los de fichas antiguas traen los de Fragrantica y se siguen
enseñando con su porcentaje. Un alta que no los trae no borra los que hubiera, y lo
que llega se valida antes de guardarse (`src/dominio/parecidos.ts`).

De Fragrantica solo queda la URL guardada en las fichas antiguas
(`src/dominio/fragrantica.ts`): su número sirve para casar un deseo de la wishlist con su ficha y,
durante la beta cerrada, para enseñar la foto del frasco. No se hace ninguna
petición a su web desde el servidor.

### Sobre el modo viaje

Resolver «el set mínimo de frascos» es un problema de cobertura de conjuntos, NP-duro
en general. Aquí se resuelve de forma **exacta**, no con un voraz: seis contextos por
dos momentos son doce requisitos, o sea 4096 subconjuntos, y eso se recorre con
programación dinámica sobre máscaras de bits ramificando solo por el primer requisito
sin cubrir. Importa que sea exacto porque «llévate tres» cuando bastaban dos es justo
lo que no quieres al hacer la maleta. Por encima de veinte requisitos cae a voraz y lo
dice (`esOptimo: false`).

El viaje tiene fecha de ida y de vuelta, y los contextos se eligen por separado para el
día y para la noche (oficina de día y cena de noche no piden lo mismo). La estación se
calcula para cada día y cada momento con el tiempo del destino —previsión hasta 16 días,
calendario después—; si cambia a lo largo del viaje, cada tramo es un requisito aparte.
Se puede pedir un mínimo de frascos: si con menos ya se cubre todo, se completa con los
que más cubren por su cuenta y se marcan como refuerzo. El máximo manda sobre el mínimo.

### Sobre la lógica de dominio

Todo lo de `src/dominio/` son funciones puras: sin red, sin base de datos y sin reloj
implícito (la fecha entra por parámetro). Es lo que permite que el mismo cálculo corra en
el servidor al guardar un uso y en el cliente al encolarlo sin conexión, y que se pueda
probar sin levantar nada.
