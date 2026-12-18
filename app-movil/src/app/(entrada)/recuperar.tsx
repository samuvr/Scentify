/**
 * «¿Has olvidado la contraseña?»: pide el correo y el servidor manda un
 * enlace. La contraseña nueva se elige en la web, desde ese enlace; aqui solo
 * se explica. La respuesta es la misma haya o no cuenta con ese correo.
 */
import { router, useLocalSearchParams } from 'expo-router';
import { useHeaderHeight } from 'expo-router/react-navigation';
import { useState } from 'react';
import { KeyboardAvoidingView, View } from 'react-native';
import { api, ErrorApi } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Campo, Pantalla, Parrafo } from '~/componentes/ui';
import { espacio } from '~/tema';

function espera(segundos: number): string {
  if (segundos < 90) return 'en un minuto';
  return `dentro de ${Math.ceil(segundos / 60)} minutos`;
}

export default function Recuperar() {
  const params = useLocalSearchParams<{ email?: string }>();
  // El KeyboardAvoidingView mide su posicion respecto a su padre, no a la
  // ventana: sin restar la cabecera nativa se queda corto y el boton queda
  // bajo el teclado.
  const alturaCabecera = useHeaderHeight();
  const [email, setEmail] = useState(params.email ?? '');
  const [error, setError] = useState<string | null>(null);
  const [mensaje, setMensaje] = useState<string | null>(null);
  const [enviando, setEnviando] = useState(false);

  async function enviar() {
    if (enviando) return;
    if (!email.trim()) {
      setError('Escribe el correo de tu cuenta.');
      return;
    }
    setEnviando(true);
    setError(null);
    try {
      const respuesta = await api<{ mensaje: string }>('POST', '/recuperar', { email: email.trim() });
      haptico.exito();
      setMensaje(respuesta.mensaje);
    } catch (e) {
      haptico.error();
      if (e instanceof ErrorApi && e.codigo === 'DEMASIADOS_INTENTOS') {
        // El limite puede ser de casi una hora: se dice cuanto, y que el
        // ultimo enlace que haya llegado sigue valiendo.
        const s = typeof e.extra.reintentarEn === 'number' ? e.extra.reintentarEn : null;
        setError(
          s
            ? `Ya se han pedido varios enlaces para este correo. Usa el del último correo que te haya llegado (vale una hora) o vuelve a probar ${espera(s)}.`
            : e.message,
        );
      } else {
        setError(e instanceof Error ? e.message : 'No se ha podido enviar. Inténtalo otra vez.');
      }
    } finally {
      setEnviando(false);
    }
  }

  return (
    <KeyboardAvoidingView style={{ flex: 1 }} behavior="padding" keyboardVerticalOffset={alturaCabecera}>
      <Pantalla bordes={['bottom']}>
        <View style={{ gap: espacio.l }}>
          {mensaje ? (
            <>
              <Aviso tipo="hecho">{mensaje}</Aviso>
              <Parrafo tenue>
                Abre el enlace del correo, elige la contraseña nueva en la web y vuelve aquí para
                entrar con ella. Al cambiarla se cierra la sesión en todos tus dispositivos.
              </Parrafo>
              <Boton titulo="Volver a entrar" alPulsar={() => router.back()} />
            </>
          ) : (
            <>
              <Parrafo tenue>
                Escribe el correo de tu cuenta y te mandaremos un enlace. La contraseña nueva se
                elige en la web, desde ese enlace; después entras aquí con ella.
              </Parrafo>
              <Campo
                etiqueta="Correo"
                value={email}
                onChangeText={setEmail}
                autoCapitalize="none"
                autoComplete="email"
                keyboardType="email-address"
                textContentType="username"
                returnKeyType="send"
                onSubmitEditing={() => void enviar()}
              />
              {error ? <Aviso tipo="error">{error}</Aviso> : null}
              <Boton titulo="Mandarme el enlace" alPulsar={enviar} cargando={enviando} />
            </>
          )}
        </View>
      </Pantalla>
    </KeyboardAvoidingView>
  );
}
