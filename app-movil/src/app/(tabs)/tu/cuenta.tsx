/**
 * Tu cuenta: con qué correo entras, la privacidad, cerrar la sesión (en este
 * móvil o en todos) y borrar la cuenta, que Apple y Google exigen poder hacer
 * desde dentro de la app.
 */
import { router } from 'expo-router';
import { useRef, useState } from 'react';
import { api, esSinConexion } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { useSesion } from '~/sesion/sesion';
import { abrirMenu, avisarConAlerta } from '~/pantallas/tu/acciones';
import { useYo } from '~/pantallas/tu/datos';
import { abrirPrivacidad } from '~/pantallas/tu/local';
import { Fila, Grupo, Lienzo } from '~/pantallas/tu/piezas';

export default function Cuenta() {
  const yo = useYo();
  const { salir, olvidarTodo } = useSesion();
  // Cerrar todas las sesiones va por red: se ve que esta en marcha y no se
  // puede lanzar dos veces (con mala cobertura tarda segundos).
  const [cerrando, setCerrando] = useState(false);
  const cerrandoRef = useRef(false);

  function cerrarSesion() {
    abrirMenu({
      titulo: '¿Cerrar la sesión?',
      mensaje: 'Lo que tengas pendiente de enviar sin conexión se perderá.',
      opciones: [
        {
          texto: 'Cerrar sesión en este móvil',
          destructiva: true,
          accion: () => {
            haptico.exito();
            void salir().catch(() => avisarConAlerta('No se ha podido cerrar la sesión'));
          },
        },
        {
          texto: 'Cerrar sesión en todos los dispositivos',
          destructiva: true,
          accion: () => {
            if (cerrandoRef.current) return;
            cerrandoRef.current = true;
            setCerrando(true);
            void api('DELETE', '/sesion?todas=1')
              .then(async () => {
                haptico.exito();
                await olvidarTodo();
              })
              .catch((e: unknown) =>
                avisarConAlerta(
                  'No se han podido cerrar todas',
                  esSinConexion(e)
                    ? 'Sin conexión: hace falta red para cerrar las sesiones de los demás dispositivos.'
                    : e instanceof Error
                      ? e.message
                      : 'Inténtalo de nuevo.',
                ),
              )
              .finally(() => {
                cerrandoRef.current = false;
                setCerrando(false);
              });
          },
        },
      ],
    });
  }

  return (
    <Lienzo>
      <Grupo>
        <Fila icono="mail-outline" titulo="Entras con" valor={yo.data?.email ?? (yo.isError ? '—' : '…')} />
        {yo.data?.conGoogle ? <Fila icono="logo-google" titulo="Google" valor="Vinculado" /> : null}
      </Grupo>

      <Grupo titulo="Privacidad" pie="Qué datos guarda Scentify, para qué y con quién se comparten.">
        <Fila icono="shield-checkmark-outline" titulo="Política de privacidad" accesorio="externo" alPulsar={abrirPrivacidad} />
        <Fila icono="download-outline" titulo="Descargar tus datos" alPulsar={() => router.push('/tu/datos')} />
      </Grupo>

      <Grupo>
        <Fila
          icono="log-out-outline"
          titulo="Cerrar sesión"
          valor={cerrando ? 'Cerrando todas…' : null}
          desactivada={cerrando}
          destructiva
          accesorio="nada"
          alPulsar={cerrarSesion}
        />
      </Grupo>

      <Grupo
        titulo="Borrar la cuenta"
        pie="Se borra todo lo tuyo: la colección con sus fotos, los registros, la wishlist, los ajustes y las sesiones abiertas en la app. No se puede deshacer."
      >
        <Fila icono="trash-outline" titulo="Borrar mi cuenta" destructiva alPulsar={() => router.push('/tu/borrar-cuenta')} />
      </Grupo>
    </Lienzo>
  );
}
