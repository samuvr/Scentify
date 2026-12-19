/**
 * Ajustes (seccion 7.1): los umbrales de temperatura con los que se deduce la
 * estación y, por contexto, en qué momentos existe y cuánto se usa (con lo
 * real de los últimos 90 días al lado, si el análisis está en la cache).
 */
import { router } from 'expo-router';
import { View } from 'react-native';
import { formatearFrecuencia } from '@/dominio/contextos';
import { esSinConexion } from '~/api/cliente';
import { Aviso, Cargando, ErrorConReintento, Parrafo, Vacio } from '~/componentes/ui';
import { useAjustes, useAnalisis, useRefresco } from '~/pantallas/tu/datos';
import { Fila, Grupo, Lienzo } from '~/pantallas/tu/piezas';
import { decimal, resumenMomentos } from '~/pantallas/tu/textos';
import { espacio } from '~/tema';

export default function Ajustes() {
  const ajustes = useAjustes();
  // Solo para la frecuencia real; si no esta, las filas salen sin ella.
  const analisis = useAnalisis();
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

  const u = datos.umbrales;
  const real = new Map(analisis.data?.reparto.contextos.map((c) => [c.id, c.real]) ?? []);
  const contextos = datos.contextos.filter((c) => !c.archivado);

  return (
    <Lienzo alRefrescar={alRefrescar} refrescando={refrescando}>
      {ajustes.isError && esSinConexion(ajustes.error) ? (
        <Aviso>Sin conexión: son los ajustes de la última vez.</Aviso>
      ) : null}

      <Grupo
        titulo="Estación"
        pie="Los valores de partida son una propuesta, no una verdad. Muévelos cuando lleves un par de meses usando la app."
      >
        <Fila
          icono="thermometer-outline"
          titulo="Umbrales de temperatura"
          subtitulo={`Verano desde ${decimal(u.umbralVerano)} °C · invierno por debajo de ${decimal(u.umbralEntretiempoInvierno)} °C · bochorno con más del ${decimal(u.bochornoHumedadPct)} % de humedad`}
          alPulsar={() => router.push('/tu/umbrales')}
        />
      </Grupo>

      {contextos.length === 0 ? (
        <Vacio titulo="Sin contextos" texto="No tienes contextos creados." />
      ) : (
        <View style={{ gap: espacio.s }}>
          <Grupo titulo="Contextos">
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
          <Parrafo tenue style={{ fontSize: 13, lineHeight: 18, paddingHorizontal: espacio.xs }}>
            Cuántas veces a la semana usas cada uno y qué parte es de noche: es lo que pesa cada contexto en el reparto.
            Si un contexto solo existe de día o de noche (a la oficina se va de día), desmarca el otro momento y esa
            combinación desaparece del registro, la recomendación, los huecos, el reparto, el viaje y los filtros. Los
            atemporales, como el gimnasio, valen a cualquier hora y estación.
          </Parrafo>
        </View>
      )}
    </Lienzo>
  );
}
