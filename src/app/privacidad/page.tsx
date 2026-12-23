/**
 * Politica de privacidad. Publica: la enlazan la app, las fichas de las
 * tiendas y el formulario de borrado. Si cambia lo que se guarda o con quien
 * se comparte, hay que cambiar esto y los cuestionarios de Apple y Google.
 */
import Link from 'next/link';
import { Cabecera } from '@/componentes/Cabecera';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Privacidad' };

// Dinamica por `SCENTIFY_CONTACTO`: estatica, el correo quedaria fijado al
// compilar y cambiarlo en Vercel no haria nada hasta otro despliegue.
export const dynamic = 'force-dynamic';

const ACTUALIZADA = '22 de diciembre de 2026';

function Responsable() {
  const nombre = process.env.SCENTIFY_RESPONSABLE?.trim();
  return nombre ? (
    <>
      <strong>{nombre}</strong>, que desarrolla y mantiene Scentify
    </>
  ) : (
    <>quien desarrolla y mantiene Scentify, que figura como desarrollador en la tienda</>
  );
}

function Contacto() {
  const correo = process.env.SCENTIFY_CONTACTO?.trim();
  return correo ? (
    <a href={`mailto:${correo}`} className="text-acento underline">
      {correo}
    </a>
  ) : (
    <>el correo de contacto que aparece en la ficha de la app en la tienda</>
  );
}

export default function PaginaPrivacidad() {
  return (
    <article className="space-y-5 text-sm leading-relaxed">
      <Cabecera
        titulo="Política de privacidad"
        volver="/mas"
        descripcion={<>Última actualización: {ACTUALIZADA}</>}
      />

      <p>
        Scentify es una app para llevar tu colección de perfumes y decidir qué ponerte. Esta
        página explica qué datos guarda, para qué y con quién se comparten. En corto: solo lo que
        hace falta para que la app funcione, sin publicidad, sin rastreo y sin vender nada a nadie.
      </p>

      <section className="space-y-2">
        <h2 className="subtitulo">Quién es el responsable</h2>
        <p>
          El responsable de tus datos es <Responsable />. Puedes escribir a <Contacto /> para
          cualquier cosa relacionada con ellos.
        </p>
      </section>

      <section className="space-y-2">
        <h2 className="subtitulo">Qué se guarda</h2>
        <ul className="list-disc space-y-1 pl-5">
          <li>
            <strong>Tu cuenta</strong>: el correo y la contraseña, que se guarda cifrada con un
            algoritmo de un solo sentido (nadie puede leerla, tampoco quien administra la app). Si entras con Google, en vez de
            la contraseña, el identificador de tu cuenta de Google y su correo: ni tu nombre, ni
            tu foto, ni nada más de Google.
          </li>
          <li>
            <strong>Tu colección</strong>: los perfumes que tienes o tuviste, sus valoraciones,
            volumen, fecha de compra, notas personales, y cuándo y para qué te los pones (estaciones,
            momentos y contextos), y las fotos que hagas de tus frascos.
          </li>
          <li>
            <strong>Tus registros</strong>: qué te pusiste cada día, con el momento, el contexto, la
            duración, la valoración y el comentario que añadas.
          </li>
          <li>
            <strong>Tu wishlist</strong> y tus ajustes (contextos, el recordatorio diario y su
            hora).
          </li>
          <li>
            <strong>Ubicación aproximada</strong>: solo para saber qué tiempo hace y sugerirte un
            perfume adecuado. Siempre redondeada a unos 1 km: la del móvil, la que se deduce de tu
            conexión o la ciudad que elijas. Si fijas una ubicación en los ajustes, se guarda con
            tu cuenta (redondeada) hasta que la cambies. El destino de un viaje no se guarda: va en
            la dirección de la página mientras lo consultas. No se guarda un
            historial de dónde has estado: la del móvil se manda con cada consulta y lo único que
            queda es el tiempo de ese punto redondeado, sin relación con tu cuenta.
          </li>
          <li>
            <strong>Tus dispositivos</strong>: al iniciar sesión en la app, el nombre que dé el
            móvil (por ejemplo, «iPhone»), para que reconozcas tus sesiones; y, si activas los
            avisos, el identificador que da el sistema para enviarlos y la zona horaria del móvil.
            En la web, si activas los avisos, la suscripción que da el navegador para mandarlos.
          </li>
          <li>
            <strong>Tu actividad</strong>: cuándo creaste la cuenta, cuándo abriste la app por
            última vez (solo la fecha y la hora más reciente, no un historial) y si ya has visto
            el tutorial.
          </li>
          <li>
            <strong>Intentos de entrar</strong>: si te equivocas de contraseña, el correo que
            escribiste y la dirección IP desde la que se intentó; al crear una
            cuenta con correo, la IP; y, al entrar bien, el correo y la IP, para no bloquearte a ti si
            alguien prueba tu contraseña desde otro sitio. Sirve para frenar a quien prueba
            contraseñas a ciegas o crea cuentas en masa. Se borra solo en un día como mucho; al entrar bien se olvidan los
            fallos desde ese sitio, y al borrar la cuenta, todo lo de tu correo.
          </li>
          <li>
            <strong>Enlaces para cambiar la contraseña</strong>: si pides uno desde «¿Has olvidado
            la contraseña?», un resumen cifrado del enlace (no el enlace), cuándo caduca (en una
            hora) y si ya se usó. Las peticiones cuentan para el freno de intentos con el correo
            que escribiste y tu IP. Se borran al caducar, al pedir otro y al borrar la cuenta.
          </li>
          <li>
            <strong>Lo que pides a la IA</strong>: si haces una foto a un frasco para identificarlo
            o buscas su información con IA, qué perfume era, lo que respondió, cuándo y cuánto
            costó, para poner un límite diario y comprobar que acierta. Esa foto no se guarda. Al
            borrar la cuenta, esos apuntes se quedan sin nada que los relacione contigo.
          </li>
        </ul>
        <p>
          Las <strong>fichas del catálogo</strong> (nombre, marca, concentración, notas y familias
          de cada perfume) son comunes a todos los usuarios. Si das de alta un perfume nuevo, su
          ficha queda en el catálogo para los demás, sin tu nombre a la vista, y a partir de ahí
          solo la corrige quien administra la app.
        </p>
        <p>
          <strong>Quien administra la app</strong> ve un panel con cuántas cuentas hay y, de cada
          una, el correo, si entra con Google, cuándo se creó, cuándo se usó por última vez y
          cuántos perfumes y usos tiene. El panel no enseña qué perfumes son ni tus notas. También
          ve los perfumes que se han consultado a la IA, sin decir quién lo hizo.
        </p>
      </section>

      <section className="space-y-2">
        <h2 className="subtitulo">Para qué</h2>
        <p>
          Para enseñarte tu colección, sugerirte qué ponerte según el día, el tiempo y lo que sueles
          usar, sacar tus estadísticas, mandarte el recordatorio diario si lo activas, mandarte el
          enlace para cambiar la contraseña si lo pides (el único correo que se envía) proteger
          tu cuenta de quien prueba contraseñas y saber cuánta gente usa la app. Nada más. No se usa para publicidad ni para perfiles
          de ningún tipo.
        </p>
      </section>

      <section className="space-y-2">
        <h2 className="subtitulo">Con quién se comparte</h2>
        <p>Solo con los servicios que hacen funcionar la app, para eso y nada más:</p>
        <ul className="list-disc space-y-1 pl-5">
          <li>
            <strong>Vercel</strong> (alojamiento de la web y del servidor, que corre en Fráncfort)
            y <strong>Neon</strong> (base de datos).
          </li>
          <li>
            <strong>Google</strong>, si eliges «Continuar con Google»: sabe que entras en Scentify
            y nos confirma tu correo. No recibe nada de tu colección ni de lo que haces aquí.
          </li>
          <li>
            <strong>Open-Meteo</strong>, para el tiempo: recibe solo la posición redondeada, nunca
            tu cuenta. Si buscas una ciudad en los ajustes, recibe el texto que escribes.
          </li>
          <li>
            <strong>Expo</strong>, <strong>Google</strong> (Firebase Cloud Messaging) y{' '}
            <strong>Apple</strong> (APNs), si activas los avisos en la app: les llega el texto del
            aviso, que puede incluir el nombre de un perfume, para entregarlo en tu móvil.
          </li>
          <li>
            El servicio de avisos de tu navegador (de <strong>Google</strong>,{' '}
            <strong>Mozilla</strong>, <strong>Apple</strong> o <strong>Microsoft</strong>, según
            cuál uses), si activas los avisos en la web: le llega el aviso cifrado, que solo tu
            navegador puede leer.
          </li>
          <li>
            El servicio de envío de correo que esté configurado (hoy, <strong>Resend</strong>), si
            pides cambiar la contraseña: recibe tu correo y el mensaje con el enlace para
            mandártelo. Es el único correo que manda Scentify: no hay boletines ni publicidad.
          </li>
          <li>
            <strong>Anthropic</strong> (la IA Claude), solo si usas la foto o la búsqueda con IA:
            recibe la foto del frasco o el nombre del perfume y los nombres de tus contextos, para
            proponerte cuáles le van. No recibe tu correo ni quién eres. Procura que en la foto no
            salga nadie, y no pongas datos personales en los nombres de tus contextos.
          </li>
          <li>
            <strong>Serper</strong> (búsquedas en Google), solo si buscas la información de un
            perfume con IA: recibe lo que se busca sobre ese perfume, sin tu cuenta.
          </li>
          <li>
            Durante la beta, algunas fotos de perfumes se cargan directamente desde{' '}
            <strong>Fragrantica</strong>, que ve la petición de tu dispositivo como en cualquier
            web, sin saber desde qué página se hace.
          </li>
        </ul>
        <p>No hay anuncios, analítica de terceros ni venta de datos.</p>
      </section>

      <section className="space-y-2">
        <h2 className="subtitulo">Con qué base</h2>
        <p>
          Tu cuenta, tu colección y tus registros se tratan porque son necesarios para darte el
          servicio que pides al registrarte (art. 6.1.b del RGPD), y lo mismo la ubicación
          aproximada que se deduce de tu conexión, que hace falta para saber qué tiempo hace (la
          puedes sustituir por una ciudad fija en los ajustes). La ubicación del móvil y los avisos,
          solo con tu consentimiento: los activas tú y los puedes quitar cuando quieras desde los
          ajustes del móvil o de la app. Los intentos de entrar y la
          fecha de tu última actividad se guardan por interés legítimo (art. 6.1.f): proteger tu
          cuenta y saber si la app se usa. La IA solo interviene cuando la usas, para darte lo que
          le pides (art. 6.1.b), y el apunte de cada consulta se guarda por interés legítimo:
          controlar el gasto y corregir sus fallos.
        </p>
      </section>

      <section className="space-y-2">
        <h2 className="subtitulo">Cuánto tiempo</h2>
        <p>
          Mientras tengas la cuenta. Las sesiones de la app caducan solas tras 180 días sin usarla,
          y los avisos se dan de baja al cerrar sesión. Si borras la cuenta se borra todo, salvo las
          fichas del catálogo que también tienen otras personas y los apuntes de la IA, que se
          quedan sin autor.
        </p>
        <p>
          Antes de cada actualización de la base de datos se hace una copia de seguridad; se
          guardan las tres últimas y solo se usan para recuperar la app si algo sale mal. Un
          borrado reciente puede seguir en esas copias hasta que se sustituyan por otras más
          nuevas.
        </p>
      </section>

      <section className="space-y-2">
        <h2 className="subtitulo">Tus derechos</h2>
        <p>
          Puedes ver y corregir tus datos en la propia app, descargarlos en CSV desde{' '}
          <Link href="/mas/datos" className="text-acento underline">
            Datos
          </Link>{' '}
          y{' '}
          <Link href="/borrar-cuenta" className="text-acento underline">
            borrar tu cuenta
          </Link>{' '}
          cuando quieras, desde la app o desde la web. Para cualquier otra petición (acceso,
          oposición, limitación) escribe a <Contacto />. Si crees que no se han atendido tus
          derechos, puedes reclamar ante la Agencia Española de Protección de Datos (aepd.es).
        </p>
      </section>

      <section className="space-y-2">
        <h2 className="subtitulo">Menores</h2>
        <p>Scentify no está pensada para menores de 14 años.</p>
      </section>

      <section className="space-y-2">
        <h2 className="subtitulo">Cambios</h2>
        <p>
          Si cambia algo de lo que se guarda o con quién se comparte, se actualizará esta página y
          su fecha.
        </p>
      </section>
    </article>
  );
}
