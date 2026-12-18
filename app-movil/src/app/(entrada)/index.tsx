/** Entrar con correo y contraseña. */
import { Link } from 'expo-router';
import { useRef, useState, type ComponentRef } from 'react';
import { KeyboardAvoidingView, StyleSheet, Text, TextInput, View } from 'react-native';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Campo, Pantalla, Parrafo } from '~/componentes/ui';
import { useSesion } from '~/sesion/sesion';
import { color, espacio, fuente } from '~/tema';

export default function Entrar() {
  const { entrar, estado } = useSesion();
  const caducada = estado.fase === 'fuera' && estado.motivo === 'caducada';
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState<string | null>(null);
  const [enviando, setEnviando] = useState(false);
  const refPassword = useRef<ComponentRef<typeof TextInput>>(null);

  async function enviar() {
    if (enviando) return;
    if (!email.trim() || !password) {
      setError('Escribe tu correo y tu contraseña.');
      return;
    }
    setEnviando(true);
    setError(null);
    try {
      await entrar(email.trim(), password);
      haptico.exito();
    } catch (e) {
      haptico.error();
      setError(e instanceof Error ? e.message : 'No se ha podido entrar.');
    } finally {
      setEnviando(false);
    }
  }

  return (
    <KeyboardAvoidingView style={{ flex: 1 }} behavior="padding">
      <Pantalla bordes={['top', 'bottom']}>
        <View style={estilos.cabecera}>
          <Text style={estilos.marca}>Scentify</Text>
          <Parrafo tenue>Tu colección de perfumes</Parrafo>
        </View>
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
            etiqueta="Contraseña"
            value={password}
            onChangeText={setPassword}
            secureTextEntry
            autoComplete="current-password"
            textContentType="password"
            returnKeyType="go"
            onSubmitEditing={() => void enviar()}
          />
          {caducada && !error ? (
            <Aviso tipo="info">
              Tu sesión ha caducado o se ha cerrado desde otro dispositivo. Vuelve a entrar.
            </Aviso>
          ) : null}
          {error ? <Aviso tipo="error">{error}</Aviso> : null}
          <Boton titulo="Entrar" alPulsar={enviar} cargando={enviando} />
          <Link href={{ pathname: '/recuperar', params: email.trim() ? { email: email.trim() } : {} }} asChild>
            <Text style={estilos.enlace} accessibilityRole="link">
              ¿Has olvidado la contraseña?
            </Text>
          </Link>
        </View>
        <Link href="/registro" asChild>
          <Text style={estilos.enlace} accessibilityRole="link">
            ¿Te han invitado? Crea tu cuenta
          </Text>
        </Link>
      </Pantalla>
    </KeyboardAvoidingView>
  );
}

const estilos = StyleSheet.create({
  cabecera: { alignItems: 'center', gap: espacio.s, paddingTop: espacio.xxl * 2 },
  marca: { fontFamily: fuente.display, fontSize: 48, lineHeight: 56, color: color.acento },
  enlace: { color: color.acento, textAlign: 'center', fontSize: 16, padding: espacio.m },
});
