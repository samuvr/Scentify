/**
 * La sesion de la app: token en el llavero, usuario en memoria. Un 401 de
 * cualquier peticion (token caducado o revocado) devuelve a la entrada.
 */
import * as Device from 'expo-device';
import { createContext, useCallback, useContext, useEffect, useMemo, useState, type ReactNode } from 'react';
import { api, cuandoSePierdaLaSesion } from '~/api/cliente';
import { olvidarCache } from '~/datos/consultas';
import { olvidarCola } from '~/datos/cola';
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

type Estado = { fase: 'cargando' } | { fase: 'fuera' } | { fase: 'dentro' };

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
    await borrarToken();
    await olvidarCache();
    await olvidarCola();
    setEstado({ fase: 'fuera' });
  }, []);

  useEffect(() => {
    void leerToken().then((t) => setEstado({ fase: t ? 'dentro' : 'fuera' }));
    cuandoSePierdaLaSesion(() => void olvidarTodo());
  }, [olvidarTodo]);

  const abrir = useCallback(async (r: RespuestaSesion) => {
    await guardarToken(r.token);
    setEstado({ fase: 'dentro' });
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
        // Sin red tambien se sale: el token caducara solo.
        await api('DELETE', '/sesion').catch(() => undefined);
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
