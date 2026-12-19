/**
 * Lo que la pestaña Tú recuerda mientras la app sigue abierta (el filtro de
 * Estadísticas, el viaje que se estaba preparando). Vive fuera de React para
 * sobrevivir al desmontar la pantalla; `olvidarRecordados` lo borra al cerrar
 * la sesión, para que nada de una cuenta pase a la siguiente.
 */
import type { FiltroEstadisticas, PeticionViaje } from './tipos';

const FILTRO_INICIAL: FiltroEstadisticas = { periodo: '30d' };

export const recordados: { filtro: FiltroEstadisticas; viaje: PeticionViaje | null } = {
  filtro: FILTRO_INICIAL,
  viaje: null,
};

export function olvidarRecordados() {
  recordados.filtro = FILTRO_INICIAL;
  recordados.viaje = null;
}
