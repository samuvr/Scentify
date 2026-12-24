/** «Continuar con Google», para entrar y para registrarse. Solo si el servidor lo tiene. */
import Ionicons from '@expo/vector-icons/Ionicons';
import { useQuery } from '@tanstack/react-query';
import { useState } from 'react';
import { View } from 'react-native';
import { get } from '~/api/cliente';
import { useSesion } from '~/sesion/sesion';
import { color, espacio } from '~/tema';
import { haptico } from './hapticos';
import { Aviso, Boton, Parrafo } from './ui';

export function BotonGoogle() {
  const { entrarConGoogle } = useSesion();
  const acceso = useQuery({ queryKey: ['acceso'], queryFn: () => get<{ google: boolean }>('/acceso') });
  const [entrando, setEntrando] = useState(false);
  const [error, setError] = useState<string | null>(null);

  if (!acceso.data?.google) return null;

  async function entrar() {
    if (entrando) return;
    setEntrando(true);
    setError(null);
    try {
      if (await entrarConGoogle()) haptico.exito();
    } catch (e) {
      haptico.error();
      setError(e instanceof Error ? e.message : 'No se ha podido entrar con Google.');
    } finally {
      setEntrando(false);
    }
  }

  return (
    <View style={{ gap: espacio.m }}>
      <Boton
        titulo="Continuar con Google"
        variante="secundario"
        cargando={entrando}
        icono={<Ionicons name="logo-google" size={18} color={color.texto} />}
        alPulsar={() => void entrar()}
      />
      {error ? <Aviso tipo="error">{error}</Aviso> : null}
      <Parrafo tenue style={{ textAlign: 'center' }}>
        o con tu correo
      </Parrafo>
    </View>
  );
}
