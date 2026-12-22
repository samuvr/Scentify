/**
 * «Hacer una foto»: la IA lee la etiqueta y se buscan en el catálogo los
 * perfumes que encajan. Si es uno de ellos se usa su ficha; si no, lo leído
 * pasa al formulario para corregirlo y buscarlo en internet.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { useState } from 'react';
import { Text, View } from 'react-native';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Tarjeta } from '~/componentes/ui';
import { elegirFotoParaIa, type Origen } from '~/pantallas/coleccion/foto';
import { color, espacio, texto } from '~/tema';
import { Candidatos } from './Candidatos';
import { leerFoto, mensajeDeFallo, permitirIa, type Candidato, type FotoLeida, type LecturaFoto } from './datos';

const CONFIANZA = { ALTA: 'alta', MEDIA: 'media', BAJA: 'baja' } as const;

export function FotoIa({
  ocupado,
  elegir,
  ninguno,
  verMio,
}: {
  ocupado: boolean;
  elegir: (c: Candidato) => void;
  /** No está en el catálogo: lo leído va al formulario. */
  ninguno: (lectura: LecturaFoto) => void;
  verMio?: (perfumeId: string) => void;
}) {
  const [leyendo, setLeyendo] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [leida, setLeida] = useState<FotoLeida | null>(null);
  const [descartados, setDescartados] = useState(false);

  async function hacer(origen: Origen) {
    if (!(await permitirIa())) return;
    setError(null);
    try {
      const foto = await elegirFotoParaIa(origen);
      if (!foto) return;
      setLeida(null);
      setDescartados(false);
      setLeyendo(true);
      const r = await leerFoto(foto);
      setLeida(r);
      haptico.exito();
      // Sin candidatos no hay nada que elegir: directo a corregirlo.
      if (r.candidatos.length === 0) ninguno(r.lectura);
    } catch (e) {
      haptico.error();
      setError(mensajeDeFallo(e));
    } finally {
      setLeyendo(false);
    }
  }

  const l = leida?.lectura;
  const pequeno = [texto.tenue, { fontSize: 13 }];
  return (
    <Tarjeta style={{ gap: espacio.m }}>
      {leyendo ? (
        <>
          <Boton titulo="Leyendo la etiqueta" variante="secundario" cargando alPulsar={() => undefined} />
          <Text accessibilityLiveRegion="polite" style={texto.tenue}>
            Leyendo la etiqueta…
          </Text>
        </>
      ) : (
        <View style={{ gap: espacio.s }}>
          <Boton
            titulo={leida ? 'Hacer otra foto' : 'Hacer una foto'}
            variante="secundario"
            icono={<Ionicons name="camera-outline" size={18} color={color.texto} />}
            alPulsar={() => void hacer('camara')}
          />
          <Boton
            titulo="Elegir de la galería"
            variante="fantasma"
            icono={<Ionicons name="images-outline" size={18} color={color.acento} />}
            alPulsar={() => void hacer('galeria')}
          />
        </View>
      )}
      {!leida && !error && !leyendo ? (
        <Text style={texto.tenue}>
          Del frasco o de la caja, con la etiqueta bien visible. La lee una IA (Claude, de Anthropic) y Scentify no la
          guarda.
        </Text>
      ) : null}
      {error ? <Aviso tipo="error">{error}</Aviso> : null}
      {l ? (
        <View style={{ gap: 2 }} accessibilityLiveRegion="polite">
          <Text style={texto.cuerpo}>
            <Text style={texto.tenue}>He leído: </Text>
            {[l.nombre, l.marca, l.concentracion].filter(Boolean).join(' · ') || 'nada claro'}
            <Text style={texto.tenue}> (confianza {CONFIANZA[l.confianza]})</Text>
          </Text>
          {l.texto ? <Text style={pequeno}>En la etiqueta: {l.texto}</Text> : null}
          {l.color ? <Text style={pequeno}>Color: {l.color}</Text> : null}
          {l.versionPorColor ? (
            <Text style={pequeno}>Por el color podría ser {l.versionPorColor}: compruébalo.</Text>
          ) : null}
        </View>
      ) : null}
      {leida && leida.candidatos.length > 0 && !descartados ? (
        <View style={{ gap: espacio.s }}>
          <Text style={[texto.cuerpo, { fontWeight: '600' }]}>¿Es alguno de estos?</Text>
          <Candidatos
            key={leida.llamadaId}
            candidatos={leida.candidatos}
            ocupado={ocupado}
            elegir={elegir}
            verMio={verMio}
          />
          <Boton
            titulo="No es ninguno"
            variante="fantasma"
            alPulsar={() => {
              setDescartados(true);
              ninguno(leida.lectura);
            }}
          />
        </View>
      ) : leida ? (
        <Text style={texto.tenue}>
          {descartados ? '' : 'No lo encuentro en Scentify. '}
          Corrige abajo lo que haga falta.
        </Text>
      ) : null}
    </Tarjeta>
  );
}
