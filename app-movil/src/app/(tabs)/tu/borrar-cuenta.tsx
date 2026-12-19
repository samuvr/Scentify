/**
 * Hoja para borrar la cuenta (`DELETE /yo`): pide la contraseña y una
 * confirmación explícita. Con otra contraseña (403) la sesión sigue y se
 * dice en el campo; tras muchos fallos (429) se dice cuánto esperar. Al
 * terminar no queda nada de la cuenta en el móvil.
 */
import { router, Stack } from 'expo-router';
import { useState } from 'react';
import { View } from 'react-native';
import { api, ErrorApi } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Campo, Parrafo } from '~/componentes/ui';
import { useSesion } from '~/sesion/sesion';
import { confirmar } from '~/pantallas/tu/acciones';
import { FilaSwitch, Grupo, Lienzo, TextoCabecera } from '~/pantallas/tu/piezas';
import { espacio } from '~/tema';

function espera(segundos: number): string {
  if (segundos < 90) return 'en un minuto';
  return `dentro de ${Math.ceil(segundos / 60)} minutos`;
}

export default function BorrarCuenta() {
  const { olvidarTodo } = useSesion();
  const [password, setPassword] = useState('');
  const [entiendo, setEntiendo] = useState(false);
  const [borrando, setBorrando] = useState(false);
  const [errorClave, setErrorClave] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);

  const listo = password.length > 0 && entiendo && !borrando;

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
      await api('DELETE', '/yo', { password });
      haptico.exito();
      // El servidor ya no tiene nada: fuera token, cache y cola. La app vuelve a la entrada.
      await olvidarTodo();
    } catch (e) {
      haptico.error();
      if (e instanceof ErrorApi && e.estado === 403) {
        setErrorClave('La contraseña no es correcta.');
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
      <Stack.Screen
        options={{ headerLeft: () => <TextoCabecera titulo="Cancelar" alPulsar={() => router.back()} /> }}
      />
      <Lienzo>
        <Parrafo tenue>
          Se borra todo lo tuyo: la colección con sus fotos, los registros, la wishlist, los ajustes y las sesiones
          abiertas en la app. Las fichas del catálogo que diste de alta y tiene alguien más se quedan, sin tu nombre. Si
          quieres guardar una copia, descárgala antes desde «Tus datos».
        </Parrafo>

        {error ? <Aviso tipo="error">{error}</Aviso> : null}

        <Campo
          etiqueta="Tu contraseña"
          value={password}
          onChangeText={(t) => {
            setPassword(t);
            setErrorClave(null);
          }}
          secureTextEntry
          autoCapitalize="none"
          autoCorrect={false}
          autoComplete="current-password"
          textContentType="password"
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
