/** Busca en internet la ficha de un perfume. No guarda nada: la devuelve para revisarla. */
import { esquemaFichaIa } from '@/dominio/esquemas';
import { generarFicha } from '@/servicios/ia/ficha';
import { atender } from '../atender';

// Lo maximo en todos los planes de Vercel. El servicio corta antes (240 s).
export const maxDuration = 300;

export function POST(peticion: Request) {
  return atender(peticion, esquemaFichaIa, generarFicha);
}
