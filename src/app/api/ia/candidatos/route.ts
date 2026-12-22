/** Las fichas del catalogo que se parecen a lo escrito. No llama a la IA ni cuesta nada. */
import { esquemaBuscadoIa } from '@/dominio/esquemas';
import { candidatosDelCatalogo } from '@/servicios/ia/catalogo';
import { atender } from '../atender';

export function POST(peticion: Request) {
  return atender(peticion, esquemaBuscadoIa, async (userId, d) => {
    const { candidatos } = await candidatosDelCatalogo(userId, {
      ...d,
      concentracion: d.concentracion ?? null,
    });
    return { candidatos };
  });
}
