/**
 * Entrar con Google en el navegador del sistema (ver `servicios/google.ts` en
 * la raiz). El servidor habla con Google y devuelve por `scentify://google` un
 * codigo que solo sirve junto al secreto que se genera aqui.
 */
import * as Crypto from 'expo-crypto';
import * as WebBrowser from 'expo-web-browser';
import { ErrorApi, URL_API } from '~/api/cliente';

const VUELTA = 'scentify://google';

const FALLOS: Record<string, string> = {
  correo: 'Ya hay una cuenta con ese correo. Entra con tu contraseña.',
  error: 'No se ha podido entrar con Google. Prueba otra vez.',
};

/** El codigo y su secreto, o null si la persona lo ha dejado a medias. */
export async function pedirCodigoDeGoogle(): Promise<{ codigo: string; verificador: string } | null> {
  const verificador = Array.from(Crypto.getRandomBytes(32), (b) => b.toString(16).padStart(2, '0')).join('');
  const resumen = await Crypto.digestStringAsync(Crypto.CryptoDigestAlgorithm.SHA256, verificador, {
    encoding: Crypto.CryptoEncoding.BASE64,
  });
  const reto = resumen.replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');

  const resultado = await WebBrowser.openAuthSessionAsync(`${URL_API}/api/auth/google?reto=${reto}`, VUELTA);
  if (resultado.type !== 'success') return null;
  const parametro = (nombre: string) => {
    const valor = resultado.url.match(new RegExp(`[?&]${nombre}=([^&#]*)`))?.[1];
    return valor ? decodeURIComponent(valor) : null;
  };
  const codigo = parametro('codigo');
  if (codigo) return { codigo, verificador };
  const error = parametro('error');
  if (error === 'cancelado') return null;
  throw new ErrorApi(401, 'CREDENCIALES_INCORRECTAS', FALLOS[error ?? 'error'] ?? FALLOS.error!);
}
