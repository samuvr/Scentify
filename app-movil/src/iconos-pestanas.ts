/**
 * Los iconos de las cinco pestañas: SF Symbols en iOS y, en Android, los de
 * Material como imagen. Con `md` habria que instalar `expo-symbols`, que mete
 * en la app la fuente entera (casi 1 MB) para dibujar estos cinco.
 *
 * Los PNG son los glifos `today`, `auto_awesome`, `grid_view`, `favorite` y
 * `person` de Material Symbols (Google, Apache 2.0) a 24 dp, en blanco: el
 * color lo pone cada pantalla.
 */
export const ICONOS = {
  hoy: {
    sf: { default: 'sun.max', selected: 'sun.max.fill' },
    src: require('../assets/pestanas/hoy.png') as number,
  },
  sugerir: {
    sf: { default: 'sparkles', selected: 'sparkles' },
    src: require('../assets/pestanas/sugerir.png') as number,
  },
  coleccion: {
    sf: { default: 'square.grid.2x2', selected: 'square.grid.2x2.fill' },
    src: require('../assets/pestanas/coleccion.png') as number,
  },
  wishlist: {
    sf: { default: 'heart', selected: 'heart.fill' },
    src: require('../assets/pestanas/wishlist.png') as number,
  },
  tu: {
    sf: { default: 'person.crop.circle', selected: 'person.crop.circle.fill' },
    src: require('../assets/pestanas/tu.png') as number,
  },
} as const;
