/** Crear la cuenta con el codigo de invitacion (beta cerrada). */
import * as Linking from 'expo-linking';
import { useLocalSearchParams } from 'expo-router';
import { useState } from 'react';
import { KeyboardAvoidingView, Platform, Text, View } from 'react-native';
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

  async function enviar() {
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
          />
          <Campo
            etiqueta="Contraseña (8 caracteres o más)"
            value={password}
            onChangeText={setPassword}
            secureTextEntry
            autoComplete="new-password"
            textContentType="newPassword"
          />
          <Campo
            etiqueta="Código de invitación"
            value={codigo}
            onChangeText={setCodigo}
            autoCapitalize="none"
            autoCorrect={false}
          />
          {error ? <Aviso tipo="error">{error}</Aviso> : null}
          <Boton titulo="Crear cuenta" alPulsar={enviar} cargando={enviando} />
          <Parrafo tenue>
            Al crear la cuenta aceptas la{' '}
            <Text
              style={{ color: color.acento }}
              accessibilityRole="link"
              onPress={() => void Linking.openURL(`${URL_API}/privacidad`)}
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
