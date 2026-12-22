/**
 * Tú: el indice de todo lo que no es el dia a dia, agrupado como los Ajustes
 * del sistema. Lo que cada fila resume (la hora del aviso, la ubicacion) sale
 * de la cache, asi que el indice aparece entero al instante.
 */
import { router } from 'expo-router';
import { haptico } from '~/componentes/hapticos';
import { useSiguiente } from '~/avisos/siguiente';
import { useSesion } from '~/sesion/sesion';
import { abrirMenu, avisarConAlerta } from '~/pantallas/tu/acciones';
import { useAjustes, useYo } from '~/pantallas/tu/datos';
import { abrirPrivacidad, resumenUbicacion, useUbicacionLocal } from '~/pantallas/tu/local';
import { horaYMinuto } from '~/pantallas/tu/FilaHora';
import { Fila, Grupo, Lienzo } from '~/pantallas/tu/piezas';
import { horaLegible } from '~/pantallas/tu/textos';

export default function Tu() {
  const yo = useYo();
  const ajustes = useAjustes();
  const { estado: ubicacion } = useUbicacionLocal();
  const { salir } = useSesion();
  const recordatorio = ajustes.data?.recordatorio;
  const { ajuste: siguiente } = useSiguiente();
  const horas = [
    siguiente?.activo ? horaYMinuto(siguiente.hora, siguiente.minuto) : null,
    recordatorio?.activo ? horaLegible(recordatorio.hora) : null,
  ].filter(Boolean);

  function cerrarSesion() {
    abrirMenu({
      titulo: '¿Cerrar la sesión en este móvil?',
      mensaje: 'Lo que tengas pendiente de enviar sin conexión se perderá.',
      opciones: [
        {
          texto: 'Cerrar sesión',
          destructiva: true,
          accion: () => {
            haptico.exito();
            void salir().catch(() => avisarConAlerta('No se ha podido cerrar la sesión'));
          },
        },
      ],
    });
  }

  return (
    <Lienzo>
      <Grupo>
        <Fila
          icono="person-circle-outline"
          titulo={yo.data?.email ?? 'Tu cuenta'}
          subtitulo="Cuenta, privacidad y borrar la cuenta"
          alPulsar={() => router.push('/tu/cuenta')}
        />
      </Grupo>

      <Grupo titulo="Tu colección en números">
        <Fila
          icono="stats-chart-outline"
          titulo="Estadísticas"
          subtitulo="Qué te pones, cuándo y cuánto aciertas"
          alPulsar={() => router.push('/tu/estadisticas')}
        />
        <Fila
          icono="grid-outline"
          titulo="Análisis"
          subtitulo="Huecos que no cubres y dónde vas más cojo"
          alPulsar={() => router.push('/tu/analisis')}
        />
        <Fila
          icono="airplane-outline"
          titulo="Modo viaje"
          subtitulo="El set mínimo de frascos para lo que viene"
          alPulsar={() => router.push('/tu/viaje')}
        />
      </Grupo>

      <Grupo titulo="Ajustes">
        <Fila
          icono="briefcase-outline"
          titulo="Contextos"
          subtitulo="Tus ocasiones y cuánto usas cada una"
          alPulsar={() => router.push('/tu/ajustes')}
        />
        <Fila
          icono="notifications-outline"
          titulo="Recordatorios"
          valor={recordatorio && siguiente ? horas.join(' · ') || 'Desactivados' : null}
          alPulsar={() => router.push('/tu/recordatorio')}
        />
        <Fila
          icono="location-outline"
          titulo="Ubicación"
          valor={resumenUbicacion(ubicacion, ajustes.data?.modoUbicacion)}
          alPulsar={() => router.push('/tu/ubicacion')}
        />
      </Grupo>

      <Grupo titulo="Ayuda, datos y privacidad">
        <Fila
          icono="help-circle-outline"
          titulo="Cómo funciona"
          subtitulo="El tutorial del primer día"
          alPulsar={() => router.push('/bienvenida')}
        />
        <Fila
          icono="download-outline"
          titulo="Tus datos"
          subtitulo="La colección y los usos en CSV, y el JSON para IA"
          alPulsar={() => router.push('/tu/datos')}
        />
        <Fila icono="shield-checkmark-outline" titulo="Política de privacidad" accesorio="externo" alPulsar={abrirPrivacidad} />
      </Grupo>

      <Grupo>
        <Fila icono="log-out-outline" titulo="Cerrar sesión" destructiva accesorio="nada" alPulsar={cerrarSesion} />
      </Grupo>
    </Lienzo>
  );
}
