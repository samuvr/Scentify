/**
 * El tutorial: sale la primera vez que se entra y se puede repasar desde
 * Tú → Cómo funciona. Terminarlo o saltarlo lo apunta en la cuenta, asi que
 * no vuelve a salir solo ni aqui ni en la web.
 */
import { Image } from 'expo-image';
import { router } from 'expo-router';
import { SymbolView, type SymbolViewProps } from 'expo-symbols';
import { useState } from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { api } from '~/api/cliente';
import { Boton, Pantalla, Parrafo, Titulo } from '~/componentes/ui';
import { color, espacio } from '~/tema';

/** La barra inferior, con los mismos iconos que `(tabs)/_layout.tsx` en cada sistema. */
const PESTANAS = [
  { clave: 'hoy', titulo: 'Hoy', sf: 'sun.max', sfActivo: 'sun.max.fill', md: 'today' },
  { clave: 'sugerir', titulo: 'Sugerir', sf: 'sparkles', sfActivo: 'sparkles', md: 'auto_awesome' },
  { clave: 'coleccion', titulo: 'Colección', sf: 'square.grid.2x2', sfActivo: 'square.grid.2x2.fill', md: 'grid_view' },
  { clave: 'wishlist', titulo: 'Wishlist', sf: 'heart', sfActivo: 'heart.fill', md: 'favorite' },
  { clave: 'tu', titulo: 'Tú', sf: 'person.crop.circle', sfActivo: 'person.crop.circle.fill', md: 'person' },
] as const;

interface Captura {
  /** 780 px de ancho (390 a 2x), con una coleccion de ejemplo. */
  imagen: number;
  /** Ancho entre alto. */
  proporcion: number;
  alt: string;
  pestana: (typeof PESTANAS)[number]['clave'];
}

interface Paso {
  titulo: string;
  texto: string;
  puntos: string[];
  captura?: Captura;
}

const PASOS: Paso[] = [
  {
    titulo: 'Te damos la bienvenida',
    texto: 'Scentify guarda los perfumes que tienes y te ayuda a decidir cuál ponerte cada día.',
    puntos: [
      'Ahora te enseñamos las cuatro secciones que más vas a usar y dónde está cada una.',
      'Si prefieres descubrirlo por tu cuenta, pulsa «Saltar». Puedes volver a verlo en «Tú → Cómo funciona».',
    ],
  },
  {
    titulo: 'Añade tus perfumes',
    texto: 'En «Colección» están los frascos y los decants que tienes.',
    puntos: [
      'Pulsa «+» y busca el perfume por su nombre. Si no está en el catálogo, lo añades en un minuto con ayuda de tu IA preferida: ChatGPT, Claude, Gemini…',
      'Si tienes muchos, elige «Varios a la vez» y añádelos todos de una.',
      'En cada uno marcas en qué estación, momento del día y ocasión te gusta llevarlo. Scentify se basa en eso para recomendarte.',
    ],
    captura: {
      imagen: require('../../assets/tutorial/coleccion.webp'),
      proporcion: 390 / 440,
      alt: 'La colección: la lista de perfumes, con el botón «+» para añadir arriba.',
      pestana: 'coleccion',
    },
  },
  {
    titulo: 'Apunta el que te pones',
    texto: 'En «Hoy» dices qué perfume llevas. Los que más usas salen a mano y se apuntan con un toque.',
    puntos: [
      'Se guarda en tu historial, así que siempre puedes ver qué día te pusiste cada perfume y para qué ocasión.',
      'Por la noche puedes añadir cuánto te ha durado y qué tal te ha ido.',
      'Al cabo de unas semanas ya se ve cuáles usas de verdad y cuáles tienes olvidados.',
    ],
    captura: {
      imagen: require('../../assets/tutorial/hoy.webp'),
      proporcion: 390 / 448,
      alt: 'La pantalla de hoy, con los perfumes que se apuntan con un toque.',
      pestana: 'hoy',
    },
  },
  {
    titulo: '¿Qué me pongo hoy?',
    texto: 'Elige cuándo y para qué necesitas el perfume, y Scentify te recomienda el perfecto de entre los tuyos.',
    puntos: [
      'Tiene en cuenta dónde estás y el tiempo que hace: no te propone lo mismo con 5 grados que con 30.',
      'Vale para la oficina, una cita, el gimnasio o una ocasión elegante, de día o de noche. También puedes dejar elegido el de mañana.',
      'Entre los que encajan, te propone primero el que llevas más tiempo sin ponerte, para que no acabes siempre con los mismos.',
    ],
    captura: {
      imagen: require('../../assets/tutorial/sugerir.webp'),
      proporcion: 390 / 570,
      alt: 'La recomendación: se elige el momento y la ocasión, y sale un perfume de la colección con el motivo.',
      pestana: 'sugerir',
    },
  },
  {
    titulo: '¿Merece la pena o es un capricho?',
    texto: 'En «Wishlist» llevas la lista de los perfumes que quieres comprar.',
    puntos: [
      'Ordénalos por prioridad y ponle a cada uno un precio objetivo: lo máximo que pagarías por él.',
      'Antes de comprarlo, pulsa «¿Merece la pena?». Scentify lo compara con tu colección y te dice si te aporta algo o si ya tienes uno parecido.',
      'Si estás en la tienda y te tienta uno que no tenías en la lista, también puedes compararlo desde el «+».',
    ],
    captura: {
      imagen: require('../../assets/tutorial/wishlist.webp'),
      proporcion: 390 / 356,
      alt: 'La wishlist: cada perfume con su prioridad, su precio objetivo y «¿Merece la pena?».',
      pestana: 'wishlist',
    },
  },
];

/**
 * El trozo de pantalla y, debajo, la barra inferior con su pestaña marcada. La
 * barra se pinta aqui y no va en la captura: los iconos son los de cada sistema.
 */
function CapturaDeSeccion({ captura }: { captura: Captura }) {
  return (
    <View style={estilos.captura}>
      <Image
        source={captura.imagen}
        accessible
        accessibilityLabel={captura.alt}
        style={{ width: '100%', aspectRatio: captura.proporcion }}
      />
      <View style={estilos.barra} accessibilityElementsHidden importantForAccessibility="no-hide-descendants">
        {PESTANAS.map((p) => {
          const activa = p.clave === captura.pestana;
          const tono = activa ? color.acento : color.textoTenue;
          const nombre: SymbolViewProps['name'] = { ios: activa ? p.sfActivo : p.sf, android: p.md, web: p.md };
          return (
            <View key={p.clave} style={[estilos.pestana, activa && estilos.pestanaActiva]}>
              <SymbolView name={nombre} size={20} tintColor={tono} />
              <Text allowFontScaling={false} numberOfLines={1} style={[estilos.textoPestana, { color: tono }]}>
                {p.titulo}
              </Text>
            </View>
          );
        })}
      </View>
    </View>
  );
}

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
      // Cada paso empieza arriba: con las capturas, casi todos tienen scroll.
      key={indice}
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
      <View style={{ gap: espacio.m }}>
        <Titulo>{paso.titulo}</Titulo>
        <Parrafo>{paso.texto}</Parrafo>
      </View>
      {paso.captura ? <CapturaDeSeccion captura={paso.captura} /> : null}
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
  captura: { width: '100%', maxWidth: 264, alignSelf: 'center', borderWidth: 1, borderColor: color.borde },
  barra: { flexDirection: 'row', backgroundColor: color.superficie, borderTopWidth: 1, borderTopColor: color.borde },
  pestana: {
    flex: 1,
    alignItems: 'center',
    gap: 2,
    paddingVertical: 6,
    borderTopWidth: 2,
    borderTopColor: 'transparent',
  },
  pestanaActiva: { borderTopColor: color.acento, backgroundColor: color.superficieAlta },
  textoPestana: { fontSize: 10, fontWeight: '600' },
});
