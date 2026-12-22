/** Entrar con correo y contraseña. */
import { Image } from 'expo-image';
import { Link } from 'expo-router';
import { useRef, useState, type ComponentRef } from 'react';
import { KeyboardAvoidingView, StyleSheet, Text, TextInput, View } from 'react-native';
import { BotonGoogle } from '~/componentes/BotonGoogle';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Campo, Pantalla, Parrafo } from '~/componentes/ui';
import { useSesion } from '~/sesion/sesion';
import { color, espacio } from '~/tema';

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
          <Image
            source={require('../../../assets/logo-nombre.png')}
            style={estilos.marca}
            contentFit="contain"
            accessible
            accessibilityRole="header"
            accessibilityLabel="Scentify"
          />
          <Parrafo tenue>Tu colección de perfumes</Parrafo>
        </View>
        <View style={{ gap: espacio.l }}>
          <BotonGoogle />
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
            ¿Aún no tienes cuenta? Créala
          </Text>
        </Link>
      </Pantalla>
    </KeyboardAvoidingView>
  );
}

const estilos = StyleSheet.create({
  cabecera: { alignItems: 'center', gap: espacio.s, paddingTop: espacio.xxl * 2 },
  marca: { width: 194, height: 64 },
  enlace: { color: color.acento, textAlign: 'center', fontSize: 16, padding: espacio.m },
});
