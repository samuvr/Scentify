/**
 * Hoy: el registro del dia y nada mas por encima. Es la pantalla del caso de
 * uso principal —de pie, por la mañana, en menos de diez segundos— asi que lo
 * de un toque esta arriba y el buscador a un boton.
 *
 * Llega con `?toque=ayer` (o `sugerido`, o el id de un perfume) desde el aviso
 * de la mañana: registra con un toque y deja el «Deshacer». Con `?cierre=1`,
 * desde el de la noche: las tarjetas abren preguntando «¿Qué tal?».
 */
import { router, Stack, useFocusEffect, useLocalSearchParams } from 'expo-router';
import { useCallback, useEffect, useMemo, useState } from 'react';
import { AppState, Text, View } from 'react-native';
import { esUuid } from '@/dominio/navegacion';
import { contextoParaMomento } from '@/dominio/contextos';
import { Aviso, Boton, Cargando, ErrorConReintento, Etiqueta, Vacio } from '~/componentes/ui';
import { color, espacio, texto } from '~/tema';
import { AccesosRapidos, abrirRegistro, desdeAyer, registrarDeUnToque } from '~/pantallas/hoy/AccesosRapidos';
import { Desplazable } from '~/pantallas/hoy/Desplazable';
import { esSinConexion } from '~/api/cliente';
import {
  aplicarPendientes,
  usePendientes,
  useHoy,
  usosPendientes,
  useRecienRegistrados,
  useRefresco,
} from '~/pantallas/hoy/datos';
import { fechaLargaMayuscula, hoyDelMovil, momentoDelMovil } from '~/pantallas/hoy/fechas';
import { BotonCabecera } from '~/pantallas/hoy/piezas';
import { TarjetaUso } from '~/pantallas/hoy/TarjetaUso';
import { UsoEnCola } from '~/pantallas/hoy/UsoEnCola';
import { Descartados } from '~/pantallas/hoy/Descartados';
import type { PerfumeBreve, UsoRegistrado } from '~/pantallas/hoy/tipos';

/** Toques ya atendidos en esta sesion de la app: un aviso tocado dos veces no apunta dos. */
const toquesHechos = new Set<string>();
const SIN_USOS: UsoRegistrado[] = [];
type TipoAviso = 'info' | 'error' | 'hecho';
const TEXTO_DEL_BOTON: Record<string, { texto: string; tipo: TipoAviso }> = {
  guardado: { texto: 'Apuntado desde el aviso.', tipo: 'hecho' },
  pendiente: { texto: 'Guardado en el móvil; se enviará cuando haya conexión.', tipo: 'hecho' },
  error: { texto: 'No se ha podido guardar lo que marcaste en el aviso. Apúntalo aquí.', tipo: 'error' },
};

/** La fecha y el momento del reloj, al día al volver a la pantalla o a la app. */
function useReloj() {
  const [reloj, setReloj] = useState(() => ({ fecha: hoyDelMovil(), momento: momentoDelMovil() }));
  const actualizar = useCallback(() => {
    const fecha = hoyDelMovil();
    const momento = momentoDelMovil();
    setReloj((r) => (r.fecha === fecha && r.momento === momento ? r : { fecha, momento }));
  }, []);
  useFocusEffect(actualizar);
  useEffect(() => {
    const sub = AppState.addEventListener('change', (e) => e === 'active' && actualizar());
    return () => sub.remove();
  }, [actualizar]);
  return reloj;
}

export default function Hoy() {
  const { toque, cierre, aviso: avisoDelBoton } = useLocalSearchParams<{
    toque?: string;
    cierre?: string;
    aviso?: string;
  }>();
  const consulta = useHoy();
  const pendientes = usePendientes();
  const { fecha, momento } = useReloj();
  const [refrescando, alRefrescar] = useRefresco(consulta.refetch);
  const [aviso, setAviso] = useState<{ texto: string; tipo: TipoAviso } | null>(null);

  // Lo que paso al pulsar un boton del aviso (ver `src/avisos/avisos.ts`).
  useEffect(() => {
    const resultado = TEXTO_DEL_BOTON[avisoDelBoton ?? ''];
    if (!resultado) return;
    setAviso(resultado);
    router.setParams({ aviso: undefined });
  }, [avisoDelBoton]);

  const datos = consulta.data;
  // Lo de la cache puede ser de otro dia (la app abierta desde ayer): lo de
  // ese dia no se enseña como de hoy mientras llega lo nuevo.
  const alDia = datos?.hoy === fecha;
  const delServidor = alDia ? datos.registrados : SIN_USOS;
  const registrados = useMemo(() => aplicarPendientes(delServidor, pendientes), [delServidor, pendientes]);
  const enCola = useMemo(() => usosPendientes(pendientes, fecha), [pendientes, fecha]);
  const recien = useRecienRegistrados(fecha, delServidor);
  const yaRegistrados = useMemo(
    () => new Set([...registrados.map((u) => u.perfumeId), ...enCola.map((u) => u.perfumeId), ...recien]),
    // `recien` es un array nuevo en cada render: se compara por su contenido.
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [registrados, enCola, recien.join()],
  );
  const preguntar = momento === 'NOCHE' || cierre === '1';

  // Registro pedido desde el aviso (?toque=): una sola vez, con datos frescos.
  const listo = Boolean(datos) && (consulta.isFetchedAfterMount || consulta.isError);
  useEffect(() => {
    if (!toque || !datos || !listo) return;
    router.setParams({ toque: undefined });
    const clave = `${toque}:${fecha}`;
    if (toquesHechos.has(clave)) return;
    toquesHechos.add(clave);

    const ctx = contextoParaMomento(datos.contextos, momento, datos.contextoPorMomento[momento])?.id;
    const opciones = { contextos: datos.contextos, fecha, yaRegistrados, cuando: 'hoy' };
    if (toque === 'ayer') {
      if (alDia && datos.ayer) void registrarDeUnToque(desdeAyer(datos.ayer), datos.ayer.momento, datos.ayer.contextoId, opciones);
      else setAviso({ texto: 'Ayer no registraste nada que repetir.', tipo: 'info' });
      return;
    }
    let perfume: PerfumeBreve | null = null;
    if (toque === 'sugerido') perfume = datos.sugerencias[0]?.perfume ?? null;
    else if (esUuid(toque)) perfume = datos.coleccion.find((p) => p.id === toque) ?? null;
    if (!perfume) {
      setAviso({
        texto:
          toque === 'sugerido' ? 'Hoy no hay nada que sugerir para ahora.' : 'Ese perfume no está en tu colección activa.',
        tipo: 'info',
      });
      return;
    }
    if (yaRegistrados.has(perfume.id)) {
      setAviso({ texto: `Ya tienes ${perfume.nombre} registrado hoy.`, tipo: 'info' });
      return;
    }
    void registrarDeUnToque(perfume, momento, ctx, opciones);
  }, [toque, datos, listo, fecha, momento, alDia, yaRegistrados]);

  const cabecera = (
    <Stack.Screen
      options={{
        headerRight: () => (
          <View style={{ flexDirection: 'row' }}>
            <BotonCabecera icono="calendar-outline" etiqueta="Calendario" alPulsar={() => router.push('/hoy/calendario')} />
            <BotonCabecera icono="add" etiqueta="Registrar un perfume" alPulsar={() => abrirRegistro({})} />
          </View>
        ),
      }}
    />
  );

  if (!datos) {
    return (
      <Desplazable alRefrescar={alRefrescar} refrescando={refrescando}>
        {cabecera}
        {consulta.isError ? (
          <ErrorConReintento error={consulta.error} alReintentar={() => void consulta.refetch()} />
        ) : (
          <Cargando />
        )}
      </Desplazable>
    );
  }

  const coleccionVacia = datos.coleccion.length === 0;

  return (
    <Desplazable alRefrescar={alRefrescar} refrescando={refrescando}>
      {cabecera}
      <View style={{ gap: espacio.xs, marginTop: -espacio.s }}>
        <Text style={[texto.cuerpo, { color: color.texto }]}>{fechaLargaMayuscula(fecha)}</Text>
        <Text style={texto.tenue}>{datos.estacion.explicacion}</Text>
      </View>

      {aviso ? <Aviso tipo={aviso.tipo}>{aviso.texto}</Aviso> : null}
      {consulta.isError && !consulta.isFetching ? (
        <Text style={texto.tenue}>
          {esSinConexion(consulta.error)
            ? 'Sin conexión: lo que ves es lo último que se cargó.'
            : 'No se ha podido actualizar: lo que ves es lo último que se cargó.'}
        </Text>
      ) : null}

      <Descartados />

      {/* Con algo ya puesto, lo de hoy va primero: es lo que queda por cerrar. */}
      {registrados.length > 0 || enCola.length > 0 ? (
        <View style={{ gap: espacio.m }}>
          <Etiqueta>Registrado hoy · {registrados.length + enCola.length}</Etiqueta>
          {enCola.map((p) => (
            <UsoEnCola key={p.id} uso={p} />
          ))}
          {registrados.map((uso) => (
            <TarjetaUso key={uso.id} uso={uso} fecha={fecha} preguntar={preguntar} />
          ))}
        </View>
      ) : !alDia && consulta.isFetching ? (
        <Cargando />
      ) : null}

      {datos.contextos.length === 0 ? (
        <Vacio
          titulo="No hay contextos"
          texto="Sin contextos (oficina, casa, una cita…) no se puede registrar. Créalos en Tú › Contextos."
        />
      ) : coleccionVacia ? (
        <Vacio
          titulo="Tu colección está vacía"
          texto="Añade lo que te pones —un frasco, un decant, una muestra— y regístralo aquí cada día con un toque."
          accion={<Boton titulo="Nueva fragancia" alPulsar={() => router.push('/hoy/nueva')} style={{ alignSelf: 'stretch' }} />}
        />
      ) : (
        <View style={{ gap: espacio.l }}>
          {registrados.length > 0 ? <Text style={texto.subtitulo}>¿Te pones otro?</Text> : null}
          <AccesosRapidos
            datos={alDia ? datos : { ...datos, ayer: null, sugerencias: [], habitual: null }}
            fecha={fecha}
            momento={momento}
            yaRegistrados={yaRegistrados}
          />
          <View style={{ gap: espacio.s }}>
            <Boton titulo="Buscar en mi colección" alPulsar={() => abrirRegistro({})} />
            <Boton
              titulo="Nueva fragancia"
              variante="secundario"
              alPulsar={() => router.push('/hoy/nueva')}
            />
          </View>
        </View>
      )}
    </Desplazable>
  );
}
