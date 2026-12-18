/**
 * Modo viaje (seccion 10.3): los frascos de la colección que mejor encajan con
 * el viaje, sin llevar de más. La estación se calcula con el tiempo del
 * DESTINO para cada día y cada momento; el destino se busca por su nombre o se
 * toma de la posición actual, siempre redondeado a ~1 km.
 */
import * as Location from 'expo-location';
import { router } from 'expo-router';
import { useEffect, useState } from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { contextosDelMomento } from '@/dominio/contextos';
import type { Momento } from '@/dominio/tipos';
import { ErrorApi, esSinConexion } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Cargando, Chip, ErrorConReintento, Etiqueta, FilaChips, Parrafo, Subtitulo, Vacio } from '~/componentes/ui';
import { redondear } from '~/ubicacion/ubicacion';
import { BuscadorLugar } from '~/pantallas/tu/BuscadorLugar';
import { useRefresco, useViaje } from '~/pantallas/tu/datos';
import { diasEntre, fechaConDia, hoyMovil } from '~/pantallas/tu/fechas';
import { HojaFecha } from '~/pantallas/tu/HojaFecha';
import { recordados } from '~/pantallas/tu/recordados';
import { Fila, FilaPasos, Grupo, Lienzo } from '~/pantallas/tu/piezas';
import { DURACION_LEGIBLE, nombrarEstaciones, NOMBRE_ESTACION, NOMBRE_MOMENTO, plural } from '~/pantallas/tu/textos';
import type { ContextoBreve, FrascoViaje, Lugar, PeticionViaje, RequisitoViaje, RespuestaViaje } from '~/pantallas/tu/tipos';
import { color, espacio, texto } from '~/tema';

const ENCAJE_ALTO = 0.85;
const ENCAJE_BAJO = 0.6;
const DIAS_MAXIMOS = 60;

const etiquetaEncaje = (encaje: number) =>
  encaje >= ENCAJE_ALTO
    ? 'Hecho para este viaje'
    : encaje < ENCAJE_BAJO
      ? 'Todoterreno: entra porque sirve para casi todo'
      : null;

/** El viaje que se estaba preparando se recuerda mientras la app sigue abierta. */
function inicial(): PeticionViaje {
  const hoy = hoyMovil();
  const recordado = recordados.viaje;
  if (recordado && recordado.desde >= hoy) return recordado;
  return { desde: hoy, hasta: hoy, dia: [], noche: [], minimo: null, tope: null, destino: null };
}

export default function Viaje() {
  const [peticion, setPeticionEstado] = useState<PeticionViaje>(inicial);
  const [eligiendo, setEligiendo] = useState<'desde' | 'hasta' | null>(null);
  const consulta = useViaje(peticion);
  const { refrescando, alRefrescar } = useRefresco(consulta.refetch);
  const datos = consulta.data;

  function poner(cambios: Partial<PeticionViaje>) {
    const nueva = { ...peticion, ...cambios };
    // Si la vuelta queda antes que la ida, se arrastra con ella.
    if (nueva.hasta < nueva.desde) nueva.hasta = nueva.desde;
    recordados.viaje = nueva;
    setPeticionEstado(nueva);
  }

  // Un contexto que ya no es de la cuenta (archivado, otra sesión) hace que
  // /viaje conteste 404; sin datos no hay chips para quitarlo, así que se
  // sueltan los contextos elegidos y se vuelve a pedir.
  const contextoPerdido =
    !datos &&
    consulta.error instanceof ErrorApi &&
    consulta.error.estado === 404 &&
    peticion.dia.length + peticion.noche.length > 0;
  useEffect(() => {
    if (!contextoPerdido) return;
    setPeticionEstado((p) => {
      const nueva = { ...p, dia: [], noche: [] };
      recordados.viaje = nueva;
      return nueva;
    });
  }, [contextoPerdido]);

  const dias = diasEntre(peticion.desde, peticion.hasta) + 1;

  return (
    <>
      <Lienzo alRefrescar={alRefrescar} refrescando={refrescando}>
        <Parrafo tenue>Los frascos de tu colección que mejor encajan con este viaje, sin llevar de más.</Parrafo>

        <Grupo
          titulo="Fechas"
          pie={`${dias === 1 ? 'Un día fuera.' : `${dias} días fuera.`}${dias > DIAS_MAXIMOS ? ` Se calculan los primeros ${DIAS_MAXIMOS}.` : ''}`}
        >
          <Fila titulo="Ida" valor={fechaConDia(peticion.desde)} alPulsar={() => setEligiendo('desde')} />
          <Fila titulo="Vuelta" valor={fechaConDia(peticion.hasta)} alPulsar={() => setEligiendo('hasta')} />
        </Grupo>

        {datos ? (
          <>
            <SelectorContextos
              titulo="Contextos de día"
              contextos={contextosDelMomento(datos.contextos, 'DIA')}
              elegidos={peticion.dia}
              alCambiar={(dia) => poner({ dia })}
            />
            <SelectorContextos
              titulo="Contextos de noche"
              contextos={contextosDelMomento(datos.contextos, 'NOCHE')}
              elegidos={peticion.noche}
              alCambiar={(noche) => poner({ noche })}
            />
          </>
        ) : null}

        <Grupo
          titulo="Frascos"
          pie={
            peticion.minimo !== null && peticion.tope !== null && peticion.minimo > peticion.tope
              ? 'El mínimo pasa del máximo: manda el máximo.'
              : undefined
          }
        >
          <FilaPasos
            titulo="Mínimo"
            valor={peticion.minimo}
            mostrar={peticion.minimo === null ? 'Los justos' : String(peticion.minimo)}
            min={1}
            max={20}
            nulable
            alCambiar={(minimo) => poner({ minimo })}
          />
          <FilaPasos
            titulo="Máximo"
            valor={peticion.tope}
            mostrar={peticion.tope === null ? 'Sin tope' : String(peticion.tope)}
            min={1}
            max={20}
            nulable
            alCambiar={(tope) => poner({ tope })}
          />
        </Grupo>

        <Destino
          actual={datos?.destino.etiqueta ?? peticion.destino?.etiqueta ?? null}
          elegido={peticion.destino}
          alElegir={(destino) => poner({ destino })}
        />

        {!datos ? (
          consulta.isError ? (
            <ErrorConReintento error={consulta.error} alReintentar={() => void consulta.refetch()} />
          ) : (
            <Cargando />
          )
        ) : (
          <View style={{ gap: espacio.xl, opacity: consulta.isPlaceholderData ? 0.6 : 1 }}>
            {consulta.isError ? (
              <Aviso tipo={esSinConexion(consulta.error) ? 'info' : 'error'}>
                {esSinConexion(consulta.error)
                  ? 'Sin conexión: es el último cálculo que se hizo.'
                  : consulta.error instanceof Error
                    ? consulta.error.message
                    : 'No se ha podido calcular.'}
              </Aviso>
            ) : null}
            <Resultado datos={datos} />
          </View>
        )}
      </Lienzo>

      <HojaFecha
        visible={eligiendo !== null}
        titulo={eligiendo === 'desde' ? 'Ida' : 'Vuelta'}
        valor={eligiendo === 'desde' ? peticion.desde : peticion.hasta}
        min={eligiendo === 'hasta' ? peticion.desde : undefined}
        alCerrar={() => setEligiendo(null)}
        alElegir={(f) => {
          poner(eligiendo === 'desde' ? { desde: f } : { hasta: f });
          setEligiendo(null);
        }}
      />
    </>
  );
}

function SelectorContextos({
  titulo,
  contextos,
  elegidos,
  alCambiar,
}: {
  titulo: string;
  contextos: ContextoBreve[];
  elegidos: string[];
  alCambiar: (ids: string[]) => void;
}) {
  if (contextos.length === 0) return null;
  return (
    <View style={{ gap: espacio.s }} accessibilityRole="none" accessibilityLabel={titulo}>
      <Etiqueta style={{ paddingHorizontal: espacio.xs }}>{titulo}</Etiqueta>
      <FilaChips>
        {contextos.map((c) => {
          const activo = elegidos.includes(c.id);
          return (
            <Chip
              key={c.id}
              titulo={c.nombre}
              activo={activo}
              alPulsar={() => alCambiar(activo ? elegidos.filter((v) => v !== c.id) : [...elegidos, c.id])}
            />
          );
        })}
      </FilaChips>
    </View>
  );
}

/* --------------------------------------------------------------- destino */

function Destino({
  actual,
  elegido,
  alElegir,
}: {
  actual: string | null;
  elegido: Lugar | null;
  alElegir: (l: Lugar | null) => void;
}) {
  const [aviso, setAviso] = useState<string | null>(null);
  const [localizando, setLocalizando] = useState(false);

  function elegir(l: Lugar) {
    setAviso(null);
    alElegir({ lat: redondear(l.lat), lon: redondear(l.lon), etiqueta: l.etiqueta });
  }

  /** Para cuando ya se está allí. El permiso solo se pide al pulsar. */
  async function posicionActual() {
    setLocalizando(true);
    setAviso(null);
    try {
      const permiso = await Location.requestForegroundPermissionsAsync();
      if (!permiso.granted) {
        setAviso('Sin permiso de ubicación: busca el destino por su nombre.');
        return;
      }
      const p =
        (await Location.getLastKnownPositionAsync({ maxAge: 10 * 60_000 })) ??
        (await Location.getCurrentPositionAsync({ accuracy: Location.Accuracy.Low }));
      haptico.exito();
      elegir({ lat: p.coords.latitude, lon: p.coords.longitude, etiqueta: 'Donde estoy ahora' });
    } catch {
      setAviso('No se ha podido obtener la ubicación.');
    } finally {
      setLocalizando(false);
    }
  }

  return (
    <View style={{ gap: espacio.m }}>
      <Grupo titulo="Destino" pie="La estación se calcula con el tiempo de allí, no con el de casa.">
        <Fila titulo={elegido ? elegido.etiqueta : 'Casa'} valor={elegido ? null : actual} icono="location-outline" />
        <Fila
          titulo={localizando ? 'Buscando dónde estás…' : 'Usar mi posición actual'}
          icono="navigate-outline"
          accesorio="nada"
          desactivada={localizando}
          alPulsar={() => void posicionActual()}
        />
        {elegido ? (
          <Fila titulo="Volver a mi ubicación" icono="home-outline" accesorio="nada" alPulsar={() => alElegir(null)} />
        ) : null}
      </Grupo>
      {aviso ? <Parrafo tenue>{aviso}</Parrafo> : null}
      <BuscadorLugar etiqueta="¿Adónde vas?" placeholder="Sevilla, Lisboa, Dubái…" alElegir={elegir} />
    </View>
  );
}

/* ------------------------------------------------------------- resultado */

function Resultado({ datos }: { datos: RespuestaViaje }) {
  const nombreContexto = (id: string) => datos.contextos.find((c) => c.id === id)?.nombre ?? '—';
  const describir = (r: RequisitoViaje) =>
    r.momento === null
      ? nombreContexto(r.contextoId)
      : `${nombreContexto(r.contextoId)} ${NOMBRE_MOMENTO[r.momento]}` +
        (r.estaciones && (datos.tramos?.[r.momento].length ?? 0) > 1 ? ` (${nombrarEstaciones(r.estaciones)})` : '');

  const r = datos.resultado;
  if (!r) {
    return (
      <Vacio titulo="¿Qué te espera?" texto="Elige los contextos que esperas de día y de noche y te digo qué llevarte." />
    );
  }

  return (
    <>
      {datos.resumenTiempo ? <Parrafo tenue>{datos.resumenTiempo}</Parrafo> : null}

      {r.frascos.length > 0 ? (
        <View style={{ gap: espacio.m }}>
          <Subtitulo>
            Llévate {plural(r.frascos.length, 'frasco', 'frascos')}
            {r.esOptimo ? '' : ' (aproximado)'}
          </Subtitulo>
          {r.faltanParaMinimo > 0 ? (
            <Parrafo tenue>
              Querías llevar al menos {datos.minimo}, pero no hay más perfumes de tu colección que encajen con este viaje.
            </Parrafo>
          ) : null}
          <Grupo>
            {r.frascos.map((f) => (
              <FilaFrasco key={f.perfume.id} f={f} describir={describir} />
            ))}
          </Grupo>
        </View>
      ) : (
        <Vacio titulo="Nada encaja" texto="Ningún perfume de la colección encaja con esa combinación en el destino." />
      )}

      {r.sinCubrir.length > 0 ? (
        <View style={{ gap: espacio.m }}>
          <Subtitulo>Sin cubrir</Subtitulo>
          <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: espacio.s }}>
            {r.sinCubrir.map((s) => (
              <View key={`${s.contextoId}-${s.momento}-${s.estaciones?.join(',') ?? ''}`} style={estilos.sinCubrir}>
                <Text style={{ color: color.idNula, fontSize: 14 }}>{describir(s)}</Text>
              </View>
            ))}
          </View>
        </View>
      ) : null}

      {datos.diasDelViaje && datos.diasDelViaje.length > 1 ? (
        <Grupo
          titulo="Día a día"
          pie={
            datos.diasCalculados < datos.dias
              ? `Se calculan los primeros ${datos.diasCalculados} días del viaje.`
              : 'Con previsión, hasta 16 días vista; después, por calendario.'
          }
        >
          {datos.diasDelViaje.map((d) => (
            <Fila
              key={d.fecha}
              titulo={fechaConDia(d.fecha)}
              subtitulo={d.conPrevision ? 'Con previsión' : 'Por calendario'}
              valor={(['DIA', 'NOCHE'] as Momento[])
                .map((m) => `${NOMBRE_MOMENTO[m]}: ${d[m].estaciones.map((e) => NOMBRE_ESTACION[e]).join('/')}`)
                .join('\n')}
            />
          ))}
        </Grupo>
      ) : null}
    </>
  );
}

function FilaFrasco({ f, describir }: { f: FrascoViaje; describir: (r: RequisitoViaje) => string }) {
  const etiqueta = etiquetaEncaje(f.encaje);
  const p = f.perfume.promedios;
  const promedios = p
    ? [
        p.spraysHabituales !== null ? `${p.spraysHabituales} sprays` : null,
        p.duracionEsperada !== null ? `dura ${DURACION_LEGIBLE[p.duracionEsperada]}` : null,
        p.valoracionMedia !== null ? `${p.valoracionMedia.toLocaleString('es-ES')}/5` : null,
      ].filter(Boolean)
    : [];
  return (
    <View>
      <Fila
        titulo={f.perfume.nombre}
        subtitulo={f.perfume.marca}
        alPulsar={() => router.push(`/coleccion/${f.perfume.id}`, { withAnchor: true })}
      />
      <View style={{ paddingHorizontal: espacio.l, paddingBottom: espacio.m, marginTop: -espacio.s, gap: espacio.xs }}>
        {etiqueta ? (
          <Text style={[texto.tenue, { fontSize: 13 }]}>
            {etiqueta} · encaje {Math.round(f.encaje * 100)} %
          </Text>
        ) : null}
        <Text style={[texto.cuerpo, { fontSize: 15 }]}>
          {f.deRefuerzo ? 'De refuerzo · también sirve para: ' : 'Cubre: '}
          {f.cubre.map(describir).join(' · ')}
        </Text>
        {promedios.length > 0 ? <Text style={[texto.tenue, { fontSize: 13 }]}>{promedios.join(' · ')}</Text> : null}
      </View>
    </View>
  );
}

const estilos = StyleSheet.create({
  sinCubrir: {
    minHeight: 36,
    justifyContent: 'center',
    paddingHorizontal: espacio.m,
    borderWidth: 1,
    borderColor: color.idNula,
  },
});
