/**
 * Pagina publica de borrado de cuenta: Google Play exige una direccion que
 * explique como pedirlo sin tener la app instalada. El borrado en si esta en
 * Mas → Tu cuenta (y en la app), con la contraseña.
 */
import Link from 'next/link';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Borrar la cuenta' };

export default async function PaginaBorrarCuenta({
  searchParams,
}: {
  searchParams: Promise<Record<string, string | undefined>>;
}) {
  const { hecho } = await searchParams;
  if (hecho) {
    return (
      <div className="space-y-4">
        <h1 className="titulo">Cuenta borrada</h1>
        <p className="aviso-hecho" role="status">
          Tu cuenta y todos tus datos se han borrado.
        </p>
        <p className="text-sm text-texto-tenue">
          Si tenías la app abierta en otro móvil, se cerrará la sesión la próxima vez que la uses.
        </p>
        <Link href="/login" className="boton-secundario w-full">
          Ir al inicio
        </Link>
      </div>
    );
  }

  const contacto = process.env.SCENTIFY_CONTACTO?.trim();
  return (
    <div className="space-y-5 text-sm leading-relaxed">
      <h1 className="titulo">Borrar tu cuenta de Scentify</h1>
      <section className="tarjeta space-y-2">
        <h2 className="font-semibold">Qué se borra</h2>
        <p>
          Todo lo tuyo: la cuenta, la colección con sus fotos, los registros, la wishlist, los
          ajustes, las sesiones abiertas en la app y los avisos. Las fichas del catálogo que diste
          de alta y también tienen otras personas se quedan, sin tu nombre. El borrado es inmediato
          y no se puede deshacer.
        </p>
        <p className="text-texto-tenue">
          Las copias de seguridad que se hacen antes de cada actualización de la base de datos
          (se guardan las tres últimas, solo para recuperar la app si algo sale mal) pueden
          conservar tus datos hasta que se sustituyan por otras más nuevas.
        </p>
      </section>
      <section className="tarjeta space-y-2">
        <h2 className="font-semibold">Cómo</h2>
        <ol className="list-decimal space-y-1 pl-5">
          <li>
            En la app: <strong>Tú → Cuenta → Borrar la cuenta</strong>.
          </li>
          <li>
            En la web: inicia sesión y ve a <strong>Más → Tu cuenta → Borrar la cuenta</strong>.
          </li>
        </ol>
        <p>Te pedirá la contraseña para confirmar (o tu correo, si entras con Google).</p>
        <Link href="/mas/cuenta" className="boton-primario w-full">
          Iniciar sesión y borrar
        </Link>
      </section>
      <p className="text-texto-tenue">
        ¿No puedes entrar?{' '}
        {contacto ? (
          <>
            Escribe a{' '}
            <a href={`mailto:${contacto}`} className="text-acento underline">
              {contacto}
            </a>{' '}
            desde el correo de la cuenta y la borraremos en un plazo máximo de 30 días.
          </>
        ) : (
          <>
            Escribe al correo de contacto de la ficha de la app en la tienda, desde el correo de la
            cuenta, y la borraremos en un plazo máximo de 30 días.
          </>
        )}{' '}
        Más detalles en la{' '}
        <Link href="/privacidad" className="text-acento underline">
          política de privacidad
        </Link>
        .
      </p>
    </div>
  );
}
