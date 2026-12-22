/**
 * «Buscar información con IA»: primero mira si el perfume ya está en el
 * catálogo y, si no, lo busca en internet y rellena el formulario.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { activateKeepAwakeAsync, deactivateKeepAwake } from 'expo-keep-awake';
import { useEffect, useRef, useState } from 'react';
import { Text, View } from 'react-native';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Tarjeta } from '~/componentes/ui';
import { color, espacio, texto } from '~/tema';
import { Candidatos } from './Candidatos';
import {
  buscarCandidatos,
  buscarFicha,
  mensajeDeFallo,
  permitirIa,
  type Candidato,
  type FichaDePrompt,
} from './datos';

/** Con esto se sabe si lo escrito sigue siendo lo que se buscó o se descartó. */
export const claveDePerfume = (nombre: string, marca: string, concentracion: string | null) =>
  JSON.stringify([nombre.trim(), marca.trim(), concentracion || null]);

export function BuscarInfoIa({
  nombre,
  marca,
  concentracion,
  deFoto,
  sinCatalogo,
  ocupado,
  elegir,
  aplicar,
  verMio,
}: {
  nombre: string;
  marca: string;
  concentracion: string | null;
  deFoto: boolean;
  /** Ya se han visto sus candidatos, o se rehace una ficha que ya existe: directo a internet. */
  sinCatalogo: boolean;
  ocupado: boolean;
  elegir: (c: Candidato) => void;
  aplicar: (ficha: FichaDePrompt, llamadaId: string) => void;
  verMio?: (perfumeId: string) => void;
}) {
  const [estado, setEstado] = useState<'nada' | 'catalogo' | 'internet'>('nada');
  const [error, setError] = useState<string | null>(null);
  const [candidatos, setCandidatos] = useState<Candidato[]>([]);
  const listo = nombre.trim() !== '' && marca.trim() !== '';
  const clave = claveDePerfume(nombre, marca, concentracion);

  // La búsqueda dura minutos: al volver se aplica con lo que haya entonces en
  // pantalla, no con lo que había al pulsar.
  const ahora = useRef({ clave, aplicar, vivo: true });
  ahora.current.clave = clave;
  ahora.current.aplicar = aplicar;
  useEffect(() => {
    const actual = ahora.current;
    actual.vivo = true;
    return () => {
      actual.vivo = false;
    };
  }, []);

  // Con la pantalla bloqueada, el sistema cortaría la búsqueda a medias.
  const buscando = estado === 'internet';
  useEffect(() => {
    if (!buscando) return;
    void activateKeepAwakeAsync('ia').catch(() => undefined);
    return () => void deactivateKeepAwake('ia').catch(() => undefined);
  }, [buscando]);

  // Lo que se ofrecía era para lo que ponía antes.
  useEffect(() => setCandidatos([]), [clave]);

  async function buscar(mirarCatalogo: boolean) {
    if (!(await permitirIa())) return;
    const perfume = { nombre: nombre.trim(), marca: marca.trim(), concentracion: concentracion || null };
    setError(null);
    setCandidatos([]);
    try {
      if (mirarCatalogo) {
        setEstado('catalogo');
        const encontrados = await buscarCandidatos(perfume);
        if (ahora.current.clave !== clave) return;
        if (encontrados.length > 0) {
          setCandidatos(encontrados);
          return;
        }
      }
      setEstado('internet');
      const { ficha, llamadaId } = await buscarFicha(perfume, deFoto ? 'FOTO' : 'FORMULARIO');
      if (!ahora.current.vivo) return;
      if (ahora.current.clave !== clave) {
        setError('Has cambiado el perfume mientras buscaba, así que no lo he rellenado. Vuelve a buscar.');
        return;
      }
      ahora.current.aplicar(ficha, llamadaId);
      haptico.exito();
    } catch (e) {
      if (!ahora.current.vivo) return;
      haptico.error();
      setError(mensajeDeFallo(e));
    } finally {
      setEstado('nada');
    }
  }

  return (
    <View style={{ gap: espacio.s }}>
      {candidatos.length > 0 ? (
        <Tarjeta style={{ gap: espacio.m }}>
          <Text style={[texto.cuerpo, { fontWeight: '600' }]}>Puede que ya esté en Scentify</Text>
          <Candidatos candidatos={candidatos} ocupado={ocupado} elegir={elegir} verMio={verMio} />
          <Boton titulo="No es ninguno: buscar en internet" alPulsar={() => void buscar(false)} />
        </Tarjeta>
      ) : (
        <Boton
          titulo="Buscar información con IA"
          cargando={estado !== 'nada'}
          desactivado={!listo}
          icono={<Ionicons name="sparkles-outline" size={18} color={color.sobreAcento} />}
          alPulsar={() => void buscar(!sinCatalogo)}
        />
      )}
      <Text accessibilityLiveRegion="polite" style={texto.tenue}>
        {estado === 'internet'
          ? 'Buscando en internet… Puede tardar uno o dos minutos. No salgas de la app.'
          : estado === 'catalogo'
            ? 'Mirando en Scentify…'
            : listo
              ? 'Busca notas, año y familias. Lo revisas antes de guardar.'
              : 'Escribe antes el nombre y la marca.'}
      </Text>
      {error ? <Aviso tipo="error">{error}</Aviso> : null}
    </View>
  );
}
