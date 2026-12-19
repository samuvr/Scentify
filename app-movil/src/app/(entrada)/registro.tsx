/** Crear la cuenta con el codigo de invitacion (beta cerrada). */
import * as WebBrowser from 'expo-web-browser';
import * as Linking from 'expo-linking';
import { useLocalSearchParams } from 'expo-router';
import { useRef, useState, type ComponentRef } from 'react';
import { KeyboardAvoidingView, Platform, Text, TextInput, View } from 'react-native';
import { URL_API } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Campo, Pantalla, Parrafo } from '~/componentes/ui';
import { useSesion } from '~/sesion/sesion';
import { color, espacio } from '~/tema';

export default function Registro() {
  const { registrarse } = useSesion();
  const params = useLocalSearchParams<{ codigo?: string }>();
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [codigo, setCodigo] = useState(params.codigo ?? '');
  const [error, setError] = useState<string | null>(null);
  const [enviando, setEnviando] = useState(false);
  const refPassword = useRef<ComponentRef<typeof TextInput>>(null);
  const refCodigo = useRef<ComponentRef<typeof TextInput>>(null);

  async function enviar() {
    if (enviando) return;
    setEnviando(true);
    setError(null);
    try {
      await registrarse(email.trim(), password, codigo.trim());
      haptico.exito();
    } catch (e) {
      haptico.error();
      setError(e instanceof Error ? e.message : 'No se ha podido crear la cuenta.');
    } finally {
      setEnviando(false);
    }
  }

  return (
    <KeyboardAvoidingView style={{ flex: 1 }} behavior={Platform.OS === 'ios' ? 'padding' : undefined}>
      <Pantalla bordes={['bottom']}>
        <View style={{ gap: espacio.l }}>
          <Campo
            etiqueta="Correo"
            value={email}
            onChangeText={setEmail}
            autoCapitalize="none"
            autoComplete="email"
            keyboardType="email-address"
            textContentType="username"
            returnKeyType="next"
            submitBehavior="submit"
            onSubmitEditing={() => refPassword.current?.focus()}
          />
          <Campo
            ref={refPassword}
            etiqueta="Contraseña (8 caracteres o más)"
            value={password}
            onChangeText={setPassword}
            secureTextEntry
            autoComplete="new-password"
            textContentType="newPassword"
            returnKeyType="next"
            submitBehavior="submit"
            onSubmitEditing={() => refCodigo.current?.focus()}
          />
          <Campo
            ref={refCodigo}
            etiqueta="Código de invitación"
            value={codigo}
            onChangeText={setCodigo}
            autoCapitalize="none"
            autoCorrect={false}
            returnKeyType="go"
            onSubmitEditing={() => void enviar()}
          />
          {error ? <Aviso tipo="error">{error}</Aviso> : null}
          <Boton titulo="Crear cuenta" alPulsar={enviar} cargando={enviando} />
          <Parrafo tenue>
            Al crear la cuenta aceptas la{' '}
            <Text
              style={{ color: color.acento }}
              accessibilityRole="link"
              onPress={() =>
                void WebBrowser.openBrowserAsync(`${URL_API}/privacidad`, { controlsColor: color.acento }).catch(() =>
                  Linking.openURL(`${URL_API}/privacidad`),
                )
              }
            >
              política de privacidad
            </Text>
            .
          </Parrafo>
        </View>
      </Pantalla>
    </KeyboardAvoidingView>
  );
}
