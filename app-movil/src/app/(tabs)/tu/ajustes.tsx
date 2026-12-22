/**
 * Contextos: para qué sirven, en qué momentos existe cada uno y cuánto se usa
 * (con lo real de los últimos 90 días al lado, si el análisis está en la
 * cache). Los umbrales de temperatura no salen: los fija quien administra.
 */
import { router } from 'expo-router';
import { useState } from 'react';
import { Text, View } from 'react-native';
import { formatearFrecuencia } from '@/dominio/contextos';
import {
  COMO_SE_CALCULAN_CONTEXTOS,
  PARA_QUE_CONTEXTOS,
  type BloqueDeAyuda,
} from '@/dominio/explicar-contextos';
import { esSinConexion } from '~/api/cliente';
import { Aviso, Cargando, ErrorConReintento, Vacio } from '~/componentes/ui';
import { useAjustes, useAnalisis, useRefresco } from '~/pantallas/tu/datos';
import { Fila, Grupo, Lienzo } from '~/pantallas/tu/piezas';
import { resumenMomentos } from '~/pantallas/tu/textos';
import { espacio, texto } from '~/tema';

export default function Ajustes() {
  const ajustes = useAjustes();
  // Solo para la frecuencia real; si no esta, las filas salen sin ella.
  const analisis = useAnalisis();
  const [verCalculo, setVerCalculo] = useState(false);
  const { refrescando, alRefrescar } = useRefresco(ajustes.refetch, analisis.refetch);
  const datos = ajustes.data;

  if (!datos) {
    return (
      <Lienzo>
        {ajustes.isError ? (
          <ErrorConReintento error={ajustes.error} alReintentar={() => void ajustes.refetch()} />
        ) : (
          <Cargando />
        )}
      </Lienzo>
    );
  }

  const real = new Map(analisis.data?.reparto.contextos.map((c) => [c.id, c.real]) ?? []);
  const contextos = datos.contextos.filter((c) => !c.archivado);

  return (
    <Lienzo alRefrescar={alRefrescar} refrescando={refrescando}>
      {ajustes.isError && esSinConexion(ajustes.error) ? (
        <Aviso>Sin conexión: son los ajustes de la última vez.</Aviso>
      ) : null}

      <View style={{ gap: espacio.m }}>
        {PARA_QUE_CONTEXTOS.map((b) => (
          <Explicacion key={b.titulo} {...b} />
        ))}
      </View>

      {contextos.length === 0 ? (
        <Vacio titulo="Sin contextos" texto="No tienes contextos creados." />
      ) : (
        <View style={{ gap: espacio.s }}>
          <Grupo titulo="Tus contextos">
            {contextos.map((c) => {
              const deVerdad = real.get(c.id);
              const partes = [
                resumenMomentos(c),
                c.usosSemana === null ? 'sin frecuencia' : `${formatearFrecuencia(c.usosSemana)}/semana`,
                !c.atemporal && c.momentos.length === 2 ? `${c.pctNoche} % de noche` : null,
              ].filter(Boolean);
              return (
                <Fila
                  key={c.id}
                  titulo={c.nombre}
                  subtitulo={`${partes.join(' · ')}${deVerdad ? `\nReal: ${formatearFrecuencia(deVerdad.usosSemana)}/semana` : ''}`}
                  alPulsar={() => router.push({ pathname: '/tu/contexto', params: { id: c.id } })}
                />
              );
            })}
          </Grupo>
        </View>
      )}

      <Grupo>
        <Fila
          titulo="Qué es cada cosa y cómo se calcula"
          accesorio="nada"
          valor={verCalculo ? 'Ocultar' : 'Ver'}
          alPulsar={() => setVerCalculo((v) => !v)}
        />
      </Grupo>
      {verCalculo ? (
        <View style={{ gap: espacio.m }}>
          {COMO_SE_CALCULAN_CONTEXTOS.map((b) => (
            <Explicacion key={b.titulo} {...b} />
          ))}
        </View>
      ) : null}
    </Lienzo>
  );
}

function Explicacion({ titulo, texto: cuerpo }: BloqueDeAyuda) {
  return (
    <View style={{ gap: 2 }}>
      <Text style={[texto.cuerpo, { fontWeight: '600' }]}>{titulo}</Text>
      <Text style={[texto.tenue, { lineHeight: 21 }]}>{cuerpo}</Text>
    </View>
  );
}
