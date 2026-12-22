import { ErrorApi } from '@/servicios/api-v1';
import { ErrorDeseoRepetido, ErrorFichaDesconocida } from '@/servicios/wishlist';

/** Los errores de guardar un deseo, en la forma de la API. */
export async function conErroresDeDeseo<T>(guardar: () => Promise<T>): Promise<T> {
  try {
    return await guardar();
  } catch (error) {
    if (error instanceof ErrorDeseoRepetido) {
      throw new ErrorApi(409, 'DUPLICADO', error.message, { deseoId: error.deseoId });
    }
    if (error instanceof ErrorFichaDesconocida) {
      throw new ErrorApi(422, 'DATOS_NO_VALIDOS', error.message);
    }
    throw error;
  }
}
