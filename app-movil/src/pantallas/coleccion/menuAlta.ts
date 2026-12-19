import { router } from 'expo-router';
import { abrirMenu } from './acciones';

/** El menu del «+»: las tres formas de dar de alta. */
export function abrirMenuAlta(decants: boolean) {
  abrirMenu({
    titulo: decants ? 'Añadir un decant' : 'Añadir a la colección',
    opciones: [
      { texto: 'Buscar en el catálogo', accion: () => router.push({ pathname: '/coleccion/catalogo', params: decants ? { tipo: 'decant' } : {} }) },
      { texto: decants ? 'Decant nuevo, a mano' : 'Perfume nuevo, a mano', accion: () => router.push({ pathname: '/coleccion/nuevo', params: decants ? { tipo: 'decant' } : {} }) },
      { texto: 'Varios a la vez, con IA', accion: () => router.push('/coleccion/varios') },
    ],
  });
}
