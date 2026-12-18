/**
 * La sesion de la app: token en el llavero, usuario en memoria. Un 401 de
 * cualquier peticion (token caducado o revocado) devuelve a la entrada.
 */
import { reiniciarFiltros } from '~/pantallas/coleccion/filtros';
import { olvidarRecordados } from '~/pantallas/tu/recordados';
import * as Device from 'expo-device';
import { createContext, useCallback, useContext, useEffect, useMemo, useState, type ReactNode } from 'react';
import { AppState } from 'react-native';
import { api, cuandoSePierdaLaSesion } from '~/api/cliente';
import { olvidarCache } from '~/datos/consultas';
import { asignarCola, olvidarCola, vaciarCola } from '~/datos/cola';
import { olvidarUbicacion } from '~/ubicacion/ubicacion';
import { borrarToken, guardarToken, leerToken } from './token';

export interface Usuario {
  id: string;
  email: string;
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
  | { fase: 'dentro' };

interface Sesion {
  estado: Estado;
  entrar(email: string, password: string): Promise<void>;
  registrarse(email: string, password: string, codigo: string): Promise<void>;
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

  const abrir = useCallback(async (r: RespuestaSesion) => {
    await asignarCola(r.usuario.id).catch(() => undefined);
    await guardarToken(r.token);
    setEstado({ fase: 'dentro' });
    void vaciarCola().catch(() => undefined);
  }, []);

  const valor = useMemo<Sesion>(
    () => ({
      estado,
      entrar: async (email, password) =>
        abrir(await api<RespuestaSesion>('POST', '/sesion', { email, password, dispositivo: dispositivo() })),
      registrarse: async (email, password, codigo) =>
        abrir(
          await api<RespuestaSesion>('POST', '/registro', { email, password, codigo, dispositivo: dispositivo() }),
        ),
      salir: async () => {
        // Sin red (o si no contesta pronto) tambien se sale: el token
        // caducara solo.
        await api('DELETE', '/sesion', undefined, 4_000).catch(() => undefined);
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
