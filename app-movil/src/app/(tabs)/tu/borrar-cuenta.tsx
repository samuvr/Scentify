/**
 * Hoja para borrar la cuenta (`DELETE /yo`): pide la contraseña (o el correo,
 * si solo entra con Google) y una confirmación explícita. Con otra (403) la sesión sigue y se
 * dice en el campo; tras muchos fallos (429) se dice cuánto esperar. Al
 * terminar no queda nada de la cuenta en el móvil.
 */
import { router } from 'expo-router';
import { useState } from 'react';
import { View } from 'react-native';
import { api, ErrorApi } from '~/api/cliente';
import { CabeceraHoja } from '~/componentes/CabeceraHoja';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Campo, Parrafo } from '~/componentes/ui';
import { useSesion } from '~/sesion/sesion';
import { confirmar } from '~/pantallas/tu/acciones';
import { useYo } from '~/pantallas/tu/datos';
import { FilaSwitch, Grupo, Lienzo, TextoCabecera } from '~/pantallas/tu/piezas';
import { espacio } from '~/tema';

function espera(segundos: number): string {
  if (segundos < 90) return 'en un minuto';
  return `dentro de ${Math.ceil(segundos / 60)} minutos`;
}

export default function BorrarCuenta() {
  const { olvidarTodo } = useSesion();
  // Sin saberlo aun (o con un servidor anterior), la contraseña.
  const conCorreo = useYo().data?.tieneContrasena === false;
  const [confirmacion, setConfirmacion] = useState('');
  const [entiendo, setEntiendo] = useState(false);
  const [borrando, setBorrando] = useState(false);
  const [errorClave, setErrorClave] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);

  const listo = confirmacion.length > 0 && entiendo && !borrando;

  async function borrar() {
    if (!listo) return;
    const si = await confirmar(
      '¿Borrar tu cuenta?',
      'Se borra todo lo tuyo y no se puede deshacer.',
      'Borrar la cuenta',
    );
    if (!si) return;
    setBorrando(true);
    setError(null);
    setErrorClave(null);
    try {
      await api('DELETE', '/yo', conCorreo ? { email: confirmacion } : { password: confirmacion });
      haptico.exito();
      // El servidor ya no tiene nada: fuera token, cache y cola. La app vuelve a la entrada.
      await olvidarTodo();
    } catch (e) {
      haptico.error();
      if (e instanceof ErrorApi && e.estado === 403) {
        setErrorClave(e.message);
      } else if (e instanceof ErrorApi && e.codigo === 'DEMASIADOS_INTENTOS') {
        const s = typeof e.extra.reintentarEn === 'number' ? e.extra.reintentarEn : null;
        setError(s ? `Demasiados intentos. Vuelve a probar ${espera(s)}.` : e.message);
      } else {
        setError(e instanceof Error ? e.message : 'No se ha podido borrar la cuenta.');
      }
      setBorrando(false);
    }
  }

  return (
    <>
      <CabeceraHoja
        titulo="Borrar la cuenta"
        izquierda={<TextoCabecera titulo="Cancelar" alPulsar={() => router.back()} />}
      />
      <Lienzo>
        <Parrafo tenue>
          Se borra todo lo tuyo: la colección con sus fotos, los registros, la wishlist, los ajustes y las sesiones
          abiertas en la app. Las fichas del catálogo que diste de alta y tiene alguien más se quedan, sin tu nombre. Si
          quieres guardar una copia, descárgala antes desde «Tus datos».
        </Parrafo>

        {error ? <Aviso tipo="error">{error}</Aviso> : null}

        <Campo
          etiqueta={conCorreo ? 'Escribe tu correo para confirmar' : 'Tu contraseña'}
          value={confirmacion}
          onChangeText={(t) => {
            setConfirmacion(t);
            setErrorClave(null);
          }}
          secureTextEntry={!conCorreo}
          keyboardType={conCorreo ? 'email-address' : 'default'}
          autoCapitalize="none"
          autoCorrect={false}
          autoComplete={conCorreo ? 'off' : 'current-password'}
          textContentType={conCorreo ? 'none' : 'password'}
          returnKeyType="done"
          error={errorClave}
        />

        <Grupo>
          <FilaSwitch
            titulo="Entiendo que se borra todo y que no se puede deshacer."
            valor={entiendo}
            alCambiar={setEntiendo}
          />
        </Grupo>

        <View style={{ gap: espacio.m }}>
          <Boton
            titulo={borrando ? 'Borrando…' : 'Borrar mi cuenta'}
            variante="peligro"
            cargando={borrando}
            desactivado={!listo}
            alPulsar={() => void borrar()}
          />
          <Boton titulo="Descargar mis datos antes" variante="fantasma" alPulsar={() => router.push('/tu/datos')} />
        </View>
      </Lienzo>
    </>
  );
}
