/**
 * La sesion de la app: token en el llavero, usuario en memoria. Un 401 de
 * cualquier peticion (token caducado o revocado) devuelve a la entrada.
 */
import { reiniciarFiltros } from '~/pantallas/coleccion/filtros';
import { olvidarRecordados } from '~/pantallas/tu/recordados';
import * as Device from 'expo-device';
import { createContext, useCallback, useContext, useEffect, useMemo, useState, type ReactNode } from 'react';
import { Alert, AppState } from 'react-native';
import { api, cuandoSePierdaLaSesion } from '~/api/cliente';
import { olvidarCache } from '~/datos/consultas';
import { asignarCola, olvidarCola, vaciarCola } from '~/datos/cola';
import { olvidarFicheros } from '~/datos/ficheros';
import { olvidarDecants } from '~/pantallas/hoy/decants';
import { olvidarSiguiente } from '~/avisos/siguiente';
import { olvidarUbicacion } from '~/ubicacion/ubicacion';
import { pedirCodigoDeGoogle } from './google';
import { cerrarOApartar, cerrarPendientes } from './por-cerrar';
import { borrarToken, guardarToken, leerToken } from './token';

export interface Usuario {
  id: string;
  email: string;
  tutorialVisto: boolean;
}

interface RespuestaSesion {
  token: string;
  caducaEn: string;
  usuario: Usuario;
}

type Estado =
  | { fase: 'cargando' }
  /** `motivo: 'caducada'`: el servidor la cerro (401); la entrada lo explica. */
  | { fase: 'fuera'; motivo?: 'caducada' }
  /** `tutorial`: acaba de entrar y aun no lo ha visto. */
  | { fase: 'dentro'; tutorial?: boolean };

interface Sesion {
  estado: Estado;
  entrar(email: string, password: string): Promise<void>;
  registrarse(email: string, password: string): Promise<void>;
  /** Entra o crea la cuenta. False si se ha dejado a medias. */
  entrarConGoogle(): Promise<boolean>;
  /** Cierra la sesion de este movil (y la del servidor si hay red). */
  salir(): Promise<void>;
  /** Tras borrar la cuenta: el servidor ya no tiene nada que cerrar. */
  olvidarTodo(): Promise<void>;
}

const Contexto = createContext<Sesion | null>(null);

const dispositivo = () => Device.deviceName ?? Device.modelName ?? 'Móvil';

export function ProveedorSesion({ children }: { children: ReactNode }) {
  const [estado, setEstado] = useState<Estado>({ fase: 'cargando' });

  const olvidarTodo = useCallback(async () => {
    await borrarToken().catch(() => undefined);
    await olvidarCache().catch(() => undefined);
    await olvidarCola().catch(() => undefined);
    await olvidarUbicacion().catch(() => undefined);
    await olvidarSiguiente().catch(() => undefined);
    await olvidarDecants().catch(() => undefined);
    await olvidarFicheros().catch(() => undefined);
    reiniciarFiltros();
    olvidarRecordados();
    setEstado({ fase: 'fuera' });
  }, []);

  /**
   * Sesion caducada o revocada (401): fuera, pero lo pendiente de la cola se
   * conserva por si vuelve a entrar la misma cuenta (`asignarCola`).
   */
  const perderSesion = useCallback(async (motivo?: 'caducada') => {
    await borrarToken().catch(() => undefined);
    await olvidarCache().catch(() => undefined);
    reiniciarFiltros();
    olvidarRecordados();
    setEstado(motivo ? { fase: 'fuera', motivo } : { fase: 'fuera' });
  }, []);

  useEffect(() => {
    let vivo = true;
    let sub: { remove(): void } | null = null;
    const leer = () =>
      leerToken()
        .then((t) => {
          if (vivo) setEstado({ fase: t ? 'dentro' : 'fuera' });
        })
        .catch(() => {
          if (!vivo) return;
          // iOS no deja leer el llavero con el movil bloqueado (la app puede
          // arrancar en segundo plano): se reintenta al volver a primer plano.
          if (AppState.currentState === 'background' && !sub) {
            sub = AppState.addEventListener('change', (e) => {
              if (e !== 'active') return;
              sub?.remove();
              void leerToken()
                .then((t) => {
                  if (vivo) setEstado({ fase: t ? 'dentro' : 'fuera' });
                })
                .catch(() => {
                  if (vivo) void perderSesion();
                });
            });
            return;
          }
          // Con el movil desbloqueado el fallo es real (Keystore invalidado
          // tras restaurar o cambiar el bloqueo): se borra y a la entrada.
          void perderSesion();
        });
    void leer();
    cuandoSePierdaLaSesion(() => void perderSesion('caducada'));
    return () => {
      vivo = false;
      sub?.remove();
    };
  }, [perderSesion]);

  // Las sesiones de las que se salio sin red, al arrancar y al volver a la app.
  useEffect(() => {
    void cerrarPendientes();
    const sub = AppState.addEventListener('change', (e) => {
      if (e === 'active') void cerrarPendientes();
    });
    return () => sub.remove();
  }, []);

  const abrir = useCallback(async (r: RespuestaSesion) => {
    const habiaOtra = await asignarCola(r.usuario.id).catch(() => false);
    if (habiaOtra) {
      // La sesion de la otra cuenta caduco sin salir: su ciudad y su aviso
      // diario seguian en el movil.
      await olvidarUbicacion().catch(() => undefined);
      await olvidarSiguiente().catch(() => undefined);
    }
    await guardarToken(r.token);
    // `=== false`: un servidor anterior no lo dice.
    setEstado({ fase: 'dentro', tutorial: r.usuario.tutorialVisto === false });
    void vaciarCola().catch(() => undefined);
  }, []);

  const valor = useMemo<Sesion>(
    () => ({
      estado,
      entrar: async (email, password) =>
        abrir(await api<RespuestaSesion>('POST', '/sesion', { email, password, dispositivo: dispositivo() })),
      registrarse: async (email, password) =>
        abrir(await api<RespuestaSesion>('POST', '/registro', { email, password, dispositivo: dispositivo() })),
      entrarConGoogle: async () => {
        const vuelta = await pedirCodigoDeGoogle();
        if (!vuelta) return false;
        const r = await api<RespuestaSesion & { contrasenaAnulada: boolean }>('POST', '/sesion/google', {
          ...vuelta,
          dispositivo: dispositivo(),
        });
        await abrir(r);
        if (r.contrasenaAnulada) {
          Alert.alert(
            'Cuenta vinculada con Google',
            'Ya había una cuenta con tu correo sin comprobar. Por seguridad hemos quitado su contraseña y cerrado las demás sesiones. Si quieres una, usa «¿Has olvidado la contraseña?».',
          );
        }
        return true;
      },
      salir: async () => {
        // Sin red (o si no contesta pronto) tambien se sale: el token se
        // aparta y la sesion se cierra en el servidor al volver la red.
        const token = await leerToken().catch(() => null);
        if (token) await cerrarOApartar(token, 4_000).catch(() => undefined);
        await olvidarTodo();
      },
      olvidarTodo,
    }),
    [estado, abrir, olvidarTodo],
  );

  return <Contexto.Provider value={valor}>{children}</Contexto.Provider>;
}

export function useSesion(): Sesion {
  const s = useContext(Contexto);
  if (!s) throw new Error('useSesion fuera de ProveedorSesion');
  return s;
}
