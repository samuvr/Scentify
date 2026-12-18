/**
 * Hoja de los umbrales de temperatura: siete numeros con pasos de medio
 * grado, validados como en el servidor antes de enviar (el orden importa).
 */
import { router, Stack, usePreventRemove } from 'expo-router';
import { useState } from 'react';
import { View } from 'react-native';
import { MENSAJE_UMBRALES, UMBRALES_POR_DEFECTO, validarUmbrales } from '@/dominio/estacion';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Cargando } from '~/componentes/ui';
import { confirmar, mensajeDeEscritura } from '~/pantallas/tu/acciones';
import { guardarUmbrales, useAjustes } from '~/pantallas/tu/datos';
import { FilaPasos, Grupo, Lienzo, TextoCabecera } from '~/pantallas/tu/piezas';
import { decimal } from '~/pantallas/tu/textos';
import type { UmbralesEstacion } from '~/pantallas/tu/tipos';
import { espacio } from '~/tema';

type Clave = keyof UmbralesEstacion;

const TEMPERATURA: { clave: Clave; titulo: string }[] = [
  { clave: 'umbralVerano', titulo: 'Solo verano a partir de' },
  { clave: 'umbralVeranoEntretiempo', titulo: 'Verano + entretiempo desde' },
  { clave: 'umbralEntretiempo', titulo: 'Solo entretiempo desde' },
  { clave: 'umbralEntretiempoInvierno', titulo: 'Entretiempo + invierno desde' },
];

const BOCHORNO: { clave: Clave; titulo: string; unidad: string; paso: number; min: number; max: number }[] = [
  { clave: 'bochornoHumedadPct', titulo: 'Humedad por encima de', unidad: ' %', paso: 5, min: 0, max: 100 },
  { clave: 'bochornoTemperaturaMin', titulo: 'Solo a partir de', unidad: ' °C', paso: 0.5, min: -30, max: 50 },
  { clave: 'bochornoIncremento', titulo: 'Suma', unidad: ' °C', paso: 0.5, min: 0, max: 10 },
];

export default function Umbrales() {
  const ajustes = useAjustes();
  if (!ajustes.data) return <Cargando />;
  return <Formulario inicial={ajustes.data.umbrales} />;
}

function Formulario({ inicial }: { inicial: UmbralesEstacion }) {
  const [u, setU] = useState<UmbralesEstacion>(inicial);
  const [guardando, setGuardando] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const cambiado = (Object.keys(u) as Clave[]).some((k) => u[k] !== inicial[k]);
  const validacion = validarUmbrales(u as unknown as Record<string, unknown>);
  const poner = (k: Clave, v: number | null) => {
    setError(null);
    setU((a) => ({ ...a, [k]: v ?? a[k] }));
  };

  // Con cambios se pregunta antes de cerrar, venga el cierre de «Cancelar»
  // o del botón (o gesto) atrás de Android.
  const [saliendo, setSaliendo] = useState(false);
  const desbloquear = usePreventRemove(cambiado && !saliendo, ({ repeat }) => {
    void confirmar('¿Descartar los cambios?', 'Los umbrales no se guardarán.', 'Descartar').then((si) => {
      if (!si) return;
      setSaliendo(true);
      repeat();
    });
  });

  function cancelar() {
    router.back();
  }

  async function guardar() {
    if (!validacion.ok) {
      haptico.error();
      setError(MENSAJE_UMBRALES[validacion.error]);
      return;
    }
    setGuardando(true);
    setError(null);
    try {
      await guardarUmbrales(validacion.umbrales);
      haptico.exito();
      // Ya guardado: se sale sin preguntar.
      setSaliendo(true);
      desbloquear();
      router.back();
    } catch (e) {
      haptico.error();
      setError(mensajeDeEscritura(e, 'No se han podido guardar.'));
    } finally {
      setGuardando(false);
    }
  }

  return (
    <>
      <Stack.Screen
        options={{
          // Con cambios sin guardar, la hoja no se cierra deslizando: hay que
          // pulsar Cancelar (que pregunta) o Guardar.
          gestureEnabled: (!cambiado || saliendo) && !guardando,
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
        {error ? <Aviso tipo="error">{error}</Aviso> : !validacion.ok && cambiado ? (
          <Aviso tipo="error">{MENSAJE_UMBRALES[validacion.error]}</Aviso>
        ) : null}

        <Grupo
          titulo="Temperatura"
          pie="De más calor a menos. Por debajo del último corte, solo invierno."
        >
          {TEMPERATURA.map(({ clave, titulo }) => (
            <FilaPasos
              key={clave}
              titulo={titulo}
              valor={u[clave]}
              mostrar={`${decimal(u[clave])} °C`}
              min={-30}
              max={50}
              paso={0.5}
              alCambiar={(v) => poner(clave, v)}
            />
          ))}
        </Grupo>

        <Grupo
          titulo="Bochorno"
          pie="En la costa, la humedad hace que el calor se note más: se suman unos grados a la temperatura."
        >
          {BOCHORNO.map(({ clave, titulo, unidad, paso, min, max }) => (
            <FilaPasos
              key={clave}
              titulo={titulo}
              valor={u[clave]}
              mostrar={`${decimal(u[clave])}${unidad}`}
              min={min}
              max={max}
              paso={paso}
              alCambiar={(v) => poner(clave, v)}
            />
          ))}
        </Grupo>

        <View style={{ gap: espacio.m }}>
          <Boton titulo="Guardar" cargando={guardando} desactivado={!cambiado} alPulsar={() => void guardar()} />
          <Boton
            titulo="Volver a los valores de partida"
            variante="fantasma"
            alPulsar={() => {
              setError(null);
              setU(UMBRALES_POR_DEFECTO);
            }}
          />
        </View>
      </Lienzo>
    </>
  );
}
