/** Lee la marca, el nombre y la concentracion en la foto de un frasco. */
import { esquemaFotoIa } from '@/dominio/esquemas';
import { leerFoto } from '@/servicios/ia/foto';
import { atender } from '../atender';

export const maxDuration = 60;

export function POST(peticion: Request) {
  return atender(peticion, esquemaFotoIa, (userId, { foto }, ip) => leerFoto(userId, foto, ip));
}
