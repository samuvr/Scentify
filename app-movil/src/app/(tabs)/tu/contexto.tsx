/**
 * Hoja de un contexto: en qué momentos existe, si es atemporal, cuántas
 * veces a la semana se usa y qué parte es de noche. Al lado, lo real de los
 * últimos 90 días (del análisis), para ver si te desvías.
 */
import { router, Stack, useLocalSearchParams, usePreventRemove } from 'expo-router';
import { useState } from 'react';
import { View } from 'react-native';
import { formatearFrecuencia, MAXIMO_USOS_SEMANA } from '@/dominio/contextos';
import type { Momento } from '@/dominio/tipos';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Cargando } from '~/componentes/ui';
import { confirmar, mensajeDeEscritura } from '~/pantallas/tu/acciones';
import { guardarContextos, useAjustes, useAnalisis } from '~/pantallas/tu/datos';
import { FilaPasos, FilaSwitch, Grupo, Lienzo, TextoCabecera } from '~/pantallas/tu/piezas';
import type { ContextoAjustes } from '~/pantallas/tu/tipos';
import { espacio } from '~/tema';

export default function Contexto() {
  const { id } = useLocalSearchParams<{ id?: string }>();
  const ajustes = useAjustes();
  const contexto = ajustes.data?.contextos.find((c) => c.id === id);
  if (!ajustes.data) return <Cargando />;
  if (!contexto) {
    return (
      <View style={{ padding: espacio.l, gap: espacio.m }}>
        <Aviso tipo="error">Ese contexto ya no existe.</Aviso>
        <Boton titulo="Cerrar" variante="secundario" alPulsar={() => router.back()} />
      </View>
    );
  }
  return <Formulario key={contexto.id} contexto={contexto} />;
}

function Formulario({ contexto }: { contexto: ContextoAjustes }) {
  const analisis = useAnalisis();
  const real = analisis.data?.reparto.contextos.find((c) => c.id === contexto.id)?.real;

  const momentosIniciales: Momento[] = contexto.momentos.length > 0 ? contexto.momentos : ['DIA', 'NOCHE'];
  const [momentos, setMomentos] = useState<Momento[]>(momentosIniciales);
  const [atemporal, setAtemporal] = useState(contexto.atemporal);
  const [usosSemana, setUsosSemana] = useState<number | null>(contexto.usosSemana);
  const [pctNoche, setPctNoche] = useState(contexto.pctNoche);
  const [guardando, setGuardando] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const cambiado =
    atemporal !== contexto.atemporal ||
    usosSemana !== contexto.usosSemana ||
    pctNoche !== contexto.pctNoche ||
    [...momentos].sort().join() !== [...momentosIniciales].sort().join();

  function alternarMomento(m: Momento, activo: boolean) {
    // Al menos un momento: el ultimo no se puede quitar (el interruptor se bloquea).
    setMomentos((a) => (activo ? (['DIA', 'NOCHE'] as Momento[]).filter((x) => x === m || a.includes(x)) : a.filter((x) => x !== m)));
  }

  // Con cambios se pregunta antes de cerrar, venga el cierre de «Cancelar»
  // o del botón (o gesto) atrás de Android.
  const [saliendo, setSaliendo] = useState(false);
  const desbloquear = usePreventRemove(cambiado && !saliendo, ({ repeat }) => {
    void confirmar('¿Descartar los cambios?', 'El contexto no se guardará.', 'Descartar').then((si) => {
      if (!si) return;
      setSaliendo(true);
      repeat();
    });
  });

  function cancelar() {
    router.back();
  }

  async function guardar() {
    setGuardando(true);
    setError(null);
    try {
      await guardarContextos([{ id: contexto.id, atemporal, momentos, usosSemana, pctNoche }]);
      haptico.exito();
      // Ya guardado: se sale sin preguntar.
      setSaliendo(true);
      desbloquear();
      router.back();
    } catch (e) {
      haptico.error();
      setError(mensajeDeEscritura(e, 'No se ha podido guardar.'));
    } finally {
      setGuardando(false);
    }
  }

  const conNoche = !atemporal && momentos.length === 2;
  // Lo real, redondeado al paso de cada fila, para copiarlo de un toque.
  const usosReales = real && real.usosSemana > 0 ? Math.min(MAXIMO_USOS_SEMANA, Math.max(0.5, Math.round(2 * real.usosSemana) / 2)) : null;
  const nocheReal = conNoche && real?.pctNoche != null ? 5 * Math.round(real.pctNoche / 5) : null;
  const yaEsLoReal = usosReales === usosSemana && (nocheReal === null || nocheReal === pctNoche);

  return (
    <>
      <Stack.Screen
        options={{
          // Con cambios sin guardar, la hoja no se cierra deslizando: hay que
          // pulsar Cancelar (que pregunta) o Guardar.
          gestureEnabled: (!cambiado || saliendo) && !guardando,
          title: contexto.nombre,
          headerLeft: () => <TextoCabecera titulo="Cancelar" alPulsar={cancelar} />,
          headerRight: () => (
            <TextoCabecera
              titulo={guardando ? 'Guardando…' : 'Guardar'}
              principal
              desactivado={guardando || !cambiado}
              alPulsar={() => void guardar()}
            />
          ),
        }}
      />
      <Lienzo>
        {error ? <Aviso tipo="error">{error}</Aviso> : null}

        <Grupo
          titulo="Cuándo existe"
          pie={
            atemporal
              ? 'Da igual la hora y la estación: solo miro si el perfume está marcado para este contexto.'
              : 'Si solo te pasa de día (como la oficina) o solo de noche, desmarca el otro: dejo de sugerirlo y de contarlo como un hueco.'
          }
        >
          <FilaSwitch
            titulo="Atemporal"
            subtitulo="Como el gimnasio: cualquier momento y estación"
            valor={atemporal}
            alCambiar={setAtemporal}
          />
          <FilaSwitch
            titulo="De día"
            valor={momentos.includes('DIA')}
            desactivado={atemporal || (momentos.length === 1 && momentos[0] === 'DIA')}
            alCambiar={(v) => alternarMomento('DIA', v)}
          />
          <FilaSwitch
            titulo="De noche"
            valor={momentos.includes('NOCHE')}
            desactivado={atemporal || (momentos.length === 1 && momentos[0] === 'NOCHE')}
            alCambiar={(v) => alternarMomento('NOCHE', v)}
          />
        </Grupo>

        <Grupo
          titulo="Cuánto lo usas"
          pie="Piensa en una semana normal: de lunes a viernes son 5, una vez cada dos semanas es 0,5. Cuanto más lo uses, más perfumes espero que tengas para él en el Reparto y en «¿Merece la pena?». «Real» es lo que dicen tus registros de los últimos 90 días."
        >
          <FilaPasos
            titulo="Veces por semana"
            subtitulo={real ? `Real: ${formatearFrecuencia(real.usosSemana)}` : null}
            valor={usosSemana}
            mostrar={usosSemana === null ? 'Sin decir' : formatearFrecuencia(usosSemana)}
            min={0}
            max={MAXIMO_USOS_SEMANA}
            paso={0.5}
            nulable
            alCambiar={setUsosSemana}
          />
          <FilaPasos
            titulo="De noche"
            subtitulo={
              conNoche
                ? `Real: ${real?.pctNoche != null ? `${real.pctNoche} %` : '—'}`
                : 'No cuenta: no tiene día y noche.'
            }
            valor={pctNoche}
            mostrar={`${pctNoche} %`}
            min={0}
            max={100}
            paso={5}
            alCambiar={(v) => setPctNoche(v ?? 0)}
          />
        </Grupo>

        {usosReales !== null && !yaEsLoReal ? (
          <Boton
            titulo={`Usar lo real: ${formatearFrecuencia(usosReales)}/semana${nocheReal !== null ? `, ${nocheReal} % de noche` : ''}`}
            variante="secundario"
            alPulsar={() => {
              haptico.seleccion();
              setUsosSemana(usosReales);
              if (nocheReal !== null) setPctNoche(nocheReal);
            }}
          />
        ) : null}

        <Boton titulo="Guardar" cargando={guardando} desactivado={!cambiado} alPulsar={() => void guardar()} />
      </Lienzo>
    </>
  );
}
