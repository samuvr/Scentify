/**
 * «Me lo pongo» y «Otro», como en la web.
 *
 * «Me lo pongo» registra el uso de un toque, sin volver a pedir momento ni
 * contexto, por la cola del movil: con red se guarda y se va a Hoy; sin red se
 * queda apuntado y se envia solo al volver. La fecha sale del reloj del movil
 * al pulsar.
 *
 * «Otro» aparta la sugerencia el resto del dia (o mañana) y deja entrar la
 * siguiente. No tiene cola: un descarte de hoy no sirve de nada mañana.
 */
import { useQueryClient } from '@tanstack/react-query';
import { randomUUID } from 'expo-crypto';
import { router } from 'expo-router';
import { useCallback, useEffect, useState } from 'react';
import { api, ErrorApi, esSinConexion } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { enviarOEncolar, escucharCola } from '~/datos/cola';
import { claves } from '~/datos/consultas';
import { claveSugerir, desplazarFecha, hoyDelMovil } from './datos';
import type { PeticionSugerir, Recomendacion, RespuestaRecomendacion } from './tipos';

export type EstadoTarjeta = 'guardando' | 'descartando' | 'apuntado';

export interface AvisoSugerir {
  tipo: 'info' | 'error' | 'hecho';
  texto: string;
}

const AVISOS = {
  encolado: 'Sin conexión: apuntado en el móvil. Se enviará solo al volver la cobertura.',
  descarte: 'Sin conexión: no se ha podido descartar. Inténtalo al volver la cobertura.',
} as const;

const MOMENTO_CORTO = { DIA: 'Día', NOCHE: 'Noche' } as const;

/** El dia para el que es la sugerencia, con el reloj del movil al mirarlo. */
const fechaDe = (datos: RespuestaRecomendacion | undefined) =>
  datos?.paraManana ? desplazarFecha(hoyDelMovil(), 1) : hoyDelMovil();

export function useAccionesSugerir(peticion: PeticionSugerir, datos: RespuestaRecomendacion | undefined) {
  const clienteConsultas = useQueryClient();
  const [estados, setEstados] = useState<Record<string, EstadoTarjeta>>({});
  /** Lo apuntado sin red: la clave de la tarjeta y el id de su uso en la cola. */
  const [enCola, setEnCola] = useState<Record<string, string>>({});
  const [aviso, setAviso] = useState<AvisoSugerir | null>(null);

  /**
   * Por perfume y tambien por dia, momento y contexto: apuntarlo para hoy de
   * dia no bloquea ponerselo de noche o mañana.
   */
  const claveDe = useCallback(
    (perfumeId: string) =>
      [perfumeId, fechaDe(datos), datos?.momento, datos?.contextoElegido?.id ?? ''].join('|'),
    [datos],
  );

  // «Apuntado» dura lo que el uso siga en la cola: enviado (o rechazado, y
  // entonces hay que poder repetirlo), la tarjeta vuelve a estar libre.
  useEffect(() => {
    if (Object.keys(enCola).length === 0) return;
    return escucharCola((pendientes) => {
      const ids = new Set(pendientes.map((p) => p.id));
      const quedan = Object.entries(enCola).filter(([, id]) => ids.has(id));
      if (quedan.length < Object.keys(enCola).length) setEnCola(Object.fromEntries(quedan));
    });
  }, [enCola]);

  const estadoDe = useCallback(
    (perfumeId: string): EstadoTarjeta | undefined => {
      const clave = claveDe(perfumeId);
      return estados[clave] ?? (enCola[clave] ? 'apuntado' : undefined);
    },
    [claveDe, enCola, estados],
  );

  const marcar = useCallback((clave: string, estado: EstadoTarjeta | null) => {
    setEstados((actual) => {
      const nuevo = { ...actual };
      if (estado) nuevo[clave] = estado;
      else delete nuevo[clave];
      return nuevo;
    });
  }, []);

  const meLoPongo = useCallback(
    async (r: Recomendacion) => {
      if (!datos?.contextoElegido || estadoDe(r.perfume.id)) return;
      const { perfume } = r;
      const contexto = datos.contextoElegido;
      const tarjeta = claveDe(perfume.id);
      // El mismo id en la cola y en el uso: reenviarlo no lo duplica.
      const id = randomUUID();
      marcar(tarjeta, 'guardando');
      setAviso(null);
      try {
        const { encolado } = await enviarOEncolar({
          id,
          metodo: 'POST',
          ruta: '/usos',
          cuerpo: {
            id,
            perfumeId: perfume.id,
            fecha: fechaDe(datos),
            momento: datos.momento,
            contextoId: contexto.id,
            sprays: perfume.promedios?.spraysHabituales ?? null,
            duracionPercibida: null,
            valoracionDia: null,
            comentario: null,
            // Las estaciones elegidas a mano viajan con el registro: la
            // idoneidad que se guarda es la que se ha visto.
            ...(datos.estacionesForzadas?.length ? { estacionesForzadas: datos.estacionesForzadas } : {}),
          },
          descripcion: `${perfume.nombre} · ${MOMENTO_CORTO[datos.momento]} · ${contexto.nombre}`,
        });
        haptico.exito();
        if (encolado) {
          // Ya esta en la cola: otro toque lo apuntaria dos veces.
          setEnCola((actual) => ({ ...actual, [tarjeta]: id }));
          marcar(tarjeta, null);
          setAviso({ tipo: 'info', texto: AVISOS.encolado });
          return;
        }
        marcar(tarjeta, null);
        router.navigate('/hoy');
      } catch (error) {
        haptico.error();
        marcar(tarjeta, null);
        setAviso({
          tipo: 'error',
          texto: error instanceof ErrorApi ? error.message : 'No se ha podido registrar. Inténtalo otra vez.',
        });
      }
    },
    [claveDe, datos, estadoDe, marcar],
  );

  const otro = useCallback(
    async (r: Recomendacion) => {
      if (!datos || estadoDe(r.perfume.id)) return;
      const { perfume } = r;
      const clave = claveSugerir(peticion);
      const tarjeta = claveDe(perfume.id);
      marcar(tarjeta, 'descartando');
      setAviso(null);
      try {
        await api('POST', '/descartes', {
          perfumeId: perfume.id,
          para: datos.paraManana ? 'manana' : 'hoy',
          contextoId: datos.contextoElegido?.id ?? null,
          momento: datos.momento,
        });
        haptico.seleccion();
        // Se va ya de la lista; la siguiente llega con la respuesta nueva.
        clienteConsultas.setQueryData<RespuestaRecomendacion>(clave, (viejo) =>
          viejo
            ? { ...viejo, recomendaciones: viejo.recomendaciones.filter((x) => x.perfume.id !== perfume.id) }
            : viejo,
        );
        // La sugerencia de Hoy tambien se salta los descartados de hoy.
        void clienteConsultas.invalidateQueries({ queryKey: claves.hoy });
        await clienteConsultas.invalidateQueries({ queryKey: ['recomendacion'] });
      } catch (error) {
        haptico.error();
        setAviso({
          tipo: 'error',
          texto: esSinConexion(error)
            ? AVISOS.descarte
            : error instanceof ErrorApi
              ? error.message
              : 'No se ha podido descartar. Inténtalo otra vez.',
        });
      } finally {
        marcar(tarjeta, null);
      }
    },
    [claveDe, clienteConsultas, datos, estadoDe, marcar, peticion],
  );

  /** Registrar con mas detalle (sprays, valoracion…): la hoja de registro. */
  const conDetalles = useCallback(
    (r: Recomendacion) => {
      if (!datos) return;
      router.push({
        pathname: '/nuevo-uso',
        params: {
          perfumeId: r.perfume.id,
          fecha: fechaDe(datos),
          momento: datos.momento,
          ...(datos.contextoElegido ? { contextoId: datos.contextoElegido.id } : {}),
        },
      });
    },
    [datos],
  );

  return { estadoDe, aviso, setAviso, meLoPongo, otro, conDetalles };
}
