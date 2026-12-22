/**
 * El tutorial: sale la primera vez que se entra y se puede repasar desde
 * Tú → Cómo funciona. Terminarlo o saltarlo lo apunta en la cuenta, asi que
 * no vuelve a salir solo ni aqui ni en la web.
 */
import { Ionicons } from '@expo/vector-icons';
import { router } from 'expo-router';
import { useState, type ComponentProps } from 'react';
import { StyleSheet, View } from 'react-native';
import { api } from '~/api/cliente';
import { Boton, Pantalla, Parrafo, Titulo } from '~/componentes/ui';
import { color, espacio } from '~/tema';

interface Paso {
  icono: ComponentProps<typeof Ionicons>['name'];
  titulo: string;
  texto: string;
  puntos: string[];
}

const PASOS: Paso[] = [
  {
    icono: 'sparkles-outline',
    titulo: 'Te damos la bienvenida',
    texto: 'Tu colección de perfumes, y qué ponerte cada día según el tiempo y el plan.',
    puntos: [
      'Guardas los perfumes que tienes.',
      'Apuntas cuál te pones, en un toque.',
      'Te sugiere el que mejor encaja hoy.',
    ],
  },
  {
    icono: 'albums-outline',
    titulo: 'Llena tu colección',
    texto: 'En «Colección» añades tus frascos y decants.',
    puntos: [
      'Búscalo por el nombre: si está en el catálogo, la ficha se rellena sola.',
      '¿Tienes muchos? Puedes dar de alta varios a la vez.',
      'Marca para qué estación, momento y contexto te gusta cada uno: de ahí salen las sugerencias.',
    ],
  },
  {
    icono: 'today-outline',
    titulo: 'Apunta lo que llevas',
    texto: 'En «Hoy» registras el perfume que te has puesto.',
    puntos: [
      'Los que más usas salen a mano: un toque y listo.',
      'Por la noche, di qué tal te ha ido y cuánto te ha durado.',
      'Funciona sin conexión: se envía al volver la cobertura.',
    ],
  },
  {
    icono: 'bulb-outline',
    titulo: 'Deja que te sugiera',
    texto: '«Sugerir» elige entre los tuyos según el tiempo, la hora y a dónde vas.',
    puntos: [
      'Da prioridad a los que hace más que no te pones.',
      '¿No te apetece? Pide otro.',
      'La ubicación y tus contextos se ajustan en «Tú».',
    ],
  },
  {
    icono: 'heart-outline',
    titulo: 'Compra con cabeza',
    texto: 'En «Wishlist» guardas lo que quieres y evalúas si te aporta algo nuevo.',
    puntos: [
      'En «Tú» tienes tus estadísticas y el modo viaje.',
      'También el recordatorio diario, si quieres que te avise.',
      'Este tutorial sigue ahí, en «Cómo funciona».',
    ],
  },
];

export default function Bienvenida() {
  const [indice, setIndice] = useState(0);
  const paso = PASOS[indice]!;
  const ultimo = indice === PASOS.length - 1;

  function terminar() {
    // Sin red no pasa nada: volvera a salir la proxima vez que se entre.
    void api('POST', '/yo/tutorial').catch(() => undefined);
    if (router.canGoBack()) router.back();
    else router.replace('/');
  }

  return (
    <Pantalla
      bordes={['top', 'bottom']}
      pie={
        <View style={{ gap: espacio.s }}>
          <Boton
            titulo={ultimo ? 'Empezar' : 'Siguiente'}
            alPulsar={() => (ultimo ? terminar() : setIndice(indice + 1))}
          />
          <View style={estilos.fila}>
            <Boton
              titulo="Atrás"
              variante="fantasma"
              desactivado={indice === 0}
              alPulsar={() => setIndice(indice - 1)}
              style={{ flex: 1 }}
            />
            {ultimo ? null : <Boton titulo="Saltar" variante="fantasma" alPulsar={terminar} style={{ flex: 1 }} />}
          </View>
        </View>
      }
    >
      <Parrafo tenue>
        {indice + 1} de {PASOS.length}
      </Parrafo>
      <Ionicons name={paso.icono} size={56} color={color.acento} />
      <View style={{ gap: espacio.m }}>
        <Titulo>{paso.titulo}</Titulo>
        <Parrafo>{paso.texto}</Parrafo>
      </View>
      <View style={{ gap: espacio.m }}>
        {paso.puntos.map((punto) => (
          <View key={punto} style={estilos.punto}>
            <Parrafo tenue>{punto}</Parrafo>
          </View>
        ))}
      </View>
    </Pantalla>
  );
}

const estilos = StyleSheet.create({
  fila: { flexDirection: 'row' },
  punto: { borderLeftWidth: 2, borderLeftColor: color.acento, paddingLeft: espacio.m },
});
