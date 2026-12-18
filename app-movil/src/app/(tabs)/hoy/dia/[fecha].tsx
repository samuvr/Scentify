/**
 * Un dia del calendario: lo que se registro (para completarlo, corregirlo o
 * borrarlo) y, si ya ha llegado, registrar lo que se olvido apuntar.
 */
import { router, Stack, useLocalSearchParams } from 'expo-router';
import { useMemo } from 'react';
import { Text, View } from 'react-native';
import { esFechaIso } from '@/dominio/navegacion';
import { Boton, Cargando, ErrorConReintento, Etiqueta, Vacio } from '~/componentes/ui';
import { color, espacio, texto } from '~/tema';
import { AccesosRapidos, abrirRegistro } from '~/pantallas/hoy/AccesosRapidos';
import { Desplazable } from '~/pantallas/hoy/Desplazable';
import {
  aplicarPendientes,
  useDia,
  useHoy,
  usePendientes,
  usosPendientes,
  useRecienRegistrados,
  useRefresco,
} from '~/pantallas/hoy/datos';
import type { UsoRegistrado } from '~/pantallas/hoy/tipos';

const SIN_USOS: UsoRegistrado[] = [];
import { desplazarDias, fechaLargaMayuscula, fechaRelativa, hoyDelMovil, momentoDelMovil } from '~/pantallas/hoy/fechas';
import { BotonCabecera } from '~/pantallas/hoy/piezas';
import { TarjetaUso } from '~/pantallas/hoy/TarjetaUso';
import { UsoEnCola } from '~/pantallas/hoy/UsoEnCola';

export default function DiaDelCalendario() {
  const { fecha: crudo } = useLocalSearchParams<{ fecha: string }>();
  const fecha = esFechaIso(crudo) ? crudo : hoyDelMovil();
  const consulta = useDia(fecha);
  const hoyConsulta = useHoy();
  const pendientes = usePendientes();
  const [refrescando, alRefrescar] = useRefresco(() =>
    Promise.all([consulta.refetch(), hoyConsulta.refetch()]),
  );

  const hoy = hoyDelMovil();
  const esHoy = fecha === hoy;
  const pasado = fecha <= hoy;
  const datos = consulta.data;
  const delServidor = datos?.usos ?? SIN_USOS;
  const usos = useMemo(() => aplicarPendientes(delServidor, pendientes), [delServidor, pendientes]);
  const enCola = useMemo(() => usosPendientes(pendientes, fecha), [pendientes, fecha]);
  const recien = useRecienRegistrados(fecha, delServidor);
  const yaRegistrados = useMemo(
    () => new Set([...usos.map((u) => u.perfumeId), ...enCola.map((u) => u.perfumeId), ...recien]),
    // `recien` es un array nuevo en cada render: se compara por su contenido.
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [usos, enCola, recien.join()],
  );
  // Para hoy, el momento que toca por la hora; para otro dia, el de dia.
  const momento = esHoy ? momentoDelMovil() : 'DIA';
  const deHoy = hoyConsulta.data;

  const cabecera = (
    <Stack.Screen
      options={{
        title: esHoy ? 'Hoy' : fechaRelativa(fecha, hoy),
        headerRight: () => (
          <View style={{ flexDirection: 'row' }}>
            <BotonCabecera
              icono="chevron-back"
              etiqueta="Día anterior"
              alPulsar={() => router.setParams({ fecha: desplazarDias(fecha, -1) })}
            />
            <BotonCabecera
              icono="chevron-forward"
              etiqueta="Día siguiente"
              alPulsar={() => router.setParams({ fecha: desplazarDias(fecha, 1) })}
            />
          </View>
        ),
      }}
    />
  );

  return (
    <Desplazable alRefrescar={alRefrescar} refrescando={refrescando}>
      {cabecera}
      <Text accessibilityRole="header" style={texto.subtitulo}>
        {fechaLargaMayuscula(fecha)}
      </Text>

      <View style={{ gap: espacio.m }}>
        <Etiqueta>{usos.length + enCola.length > 0 ? `Registrado · ${usos.length + enCola.length}` : 'Registrado'}</Etiqueta>
        {!datos ? (
          consulta.isError ? (
            <ErrorConReintento error={consulta.error} alReintentar={() => void consulta.refetch()} />
          ) : (
            <Cargando />
          )
        ) : usos.length + enCola.length === 0 ? (
          <View style={{ backgroundColor: color.superficie, padding: espacio.l, borderWidth: 1, borderColor: color.borde }}>
            <Text style={texto.tenue}>
              {pasado
                ? 'Este día no registraste ningún perfume.'
                : 'Este día todavía no ha llegado y no tiene nada apuntado.'}
            </Text>
          </View>
        ) : (
          <>
            {enCola.map((p) => (
              <UsoEnCola key={p.id} uso={p} />
            ))}
            {usos.map((uso) => (
              <TarjetaUso key={uso.id} uso={uso} fecha={fecha} preguntar={!esHoy} />
            ))}
          </>
        )}
      </View>

      {pasado && deHoy && deHoy.contextos.length > 0 ? (
        <View style={{ gap: espacio.l }}>
          <Text style={texto.subtitulo}>{usos.length > 0 ? 'Añadir otro' : 'Registrar este día'}</Text>
          {deHoy.coleccion.length === 0 ? (
            <Vacio
              titulo="Tu colección está vacía"
              accion={
                <Boton
                  titulo="Nueva fragancia"
                  style={{ alignSelf: 'stretch' }}
                  alPulsar={() => router.push({ pathname: '/hoy/nueva', params: { fecha } })}
                />
              }
            />
          ) : (
            <>
              <AccesosRapidos
                key={fecha}
                datos={deHoy}
                fecha={fecha}
                momento={momento}
                yaRegistrados={yaRegistrados}
                conSugerencia={false}
                conAyer={false}
                conHabitual={false}
                cuando={esHoy ? 'hoy' : 'ese día'}
              />
              <View style={{ gap: espacio.s }}>
                <Boton titulo="Buscar en mi colección" alPulsar={() => abrirRegistro({ fecha, momento })} />
                <Boton
                  titulo="Nueva fragancia"
                  variante="secundario"
                  alPulsar={() => router.push({ pathname: '/hoy/nueva', params: { fecha } })}
                />
              </View>
            </>
          )}
        </View>
      ) : null}
    </Desplazable>
  );
}
