/**
 * Estadísticas (seccion 8): el periodo y los filtros arriba; los indicadores
 * con su comparativa; la tasa de acierto explicada; lo mas usado, lo que no
 * te pones y los repartos en barras. Lo mismo que la web, en nativo.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { router } from 'expo-router';
import { useEffect, useMemo, useState } from 'react';
import { Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { admiteMomento } from '@/dominio/contextos';
import { explicarIndicador, explicarTasaAcierto, type ClaveIndicador, type Periodo } from '@/dominio/estadisticas';
import { esSinConexion } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Cargando, Chip, ErrorConReintento, Parrafo, Subtitulo, Vacio } from '~/componentes/ui';
import { abrirMenu } from '~/pantallas/tu/acciones';
import { useAjustes, useEstadisticas, useRefresco } from '~/pantallas/tu/datos';
import { fechaConDia, haceCuanto, hoyMovil, sumarDias } from '~/pantallas/tu/fechas';
import { Cifras, Heatmap, Indicador, TarjetaPropuesta } from '~/pantallas/tu/graficos';
import { HojaFecha } from '~/pantallas/tu/HojaFecha';
import { Barras, Fila, Grupo, Lienzo } from '~/pantallas/tu/piezas';
import { DURACION_LEGIBLE, ETIQUETA_PERIODO, NOMBRE_ESTACION, NOMBRE_MOMENTO, plural } from '~/pantallas/tu/textos';
import { recordados } from '~/pantallas/tu/recordados';
import type { FiltroEstadisticas } from '~/pantallas/tu/tipos';
import { color, espacio, TACTIL, texto } from '~/tema';

const PERIODOS = Object.keys(ETIQUETA_PERIODO) as Periodo[];


export default function Estadisticas() {
  const [filtro, setFiltroEstado] = useState<FiltroEstadisticas>(() => recordados.filtro);
  const [eligiendo, setEligiendo] = useState<'desde' | 'hasta' | null>(null);
  const [verAcierto, setVerAcierto] = useState(false);
  const consulta = useEstadisticas(filtro);
  const ajustes = useAjustes();
  const { refrescando, alRefrescar } = useRefresco(consulta.refetch);
  const contextos = useMemo(() => ajustes.data?.contextos ?? [], [ajustes.data]);

  function poner(cambios: Partial<FiltroEstadisticas>) {
    const nuevo = { ...filtro, ...cambios };
    // Contexto y momento solo se combinan si el contexto existe en ese momento.
    const contexto = contextos.find((c) => c.id === nuevo.contexto);
    if (contexto && nuevo.momento && !admiteMomento(contexto, nuevo.momento)) {
      if ('contexto' in cambios) delete nuevo.momento;
      else delete nuevo.contexto;
    }
    if (nuevo.periodo === 'personalizado') {
      const hoy = hoyMovil();
      nuevo.hasta ??= hoy;
      nuevo.desde ??= sumarDias(nuevo.hasta, -29);
      if (nuevo.desde > nuevo.hasta) nuevo.hasta = nuevo.desde;
    } else {
      // Fuera de «personalizado» las fechas no cuentan: fuera de la clave de la
      // consulta, para que 30 días sea siempre la misma entrada de la caché.
      delete nuevo.desde;
      delete nuevo.hasta;
    }
    // Sin claves a undefined: la clave de la consulta queda siempre igual.
    if (nuevo.momento === undefined) delete nuevo.momento;
    if (nuevo.contexto === undefined) delete nuevo.contexto;
    recordados.filtro = nuevo;
    setFiltroEstado(nuevo);
  }

  const contextoElegido = contextos.find((c) => c.id === filtro.contexto);

  // Un contexto que ya no existe (archivado, otra cuenta) no se queda
  // filtrando a escondidas mientras la fila dice «Todos».
  const contextoPerdido = ajustes.data !== undefined && filtro.contexto !== undefined && !contextoElegido;
  useEffect(() => {
    if (!contextoPerdido) return;
    setFiltroEstado((f) => {
      const { contexto: _quitado, ...resto } = f;
      recordados.filtro = resto;
      return resto;
    });
  }, [contextoPerdido]);

  function elegirMomento() {
    const posibles = contextoElegido
      ? (['DIA', 'NOCHE'] as const).filter((m) => admiteMomento(contextoElegido, m))
      : (['DIA', 'NOCHE'] as const);
    abrirMenu({
      titulo: 'Momento',
      opciones: [
        { texto: 'Ambos', elegida: !filtro.momento, accion: () => poner({ momento: undefined }) },
        ...posibles.map((m) => ({ texto: NOMBRE_MOMENTO[m], elegida: filtro.momento === m, accion: () => poner({ momento: m }) })),
      ],
    });
  }

  function elegirContexto() {
    abrirMenu({
      titulo: 'Contexto',
      opciones: [
        { texto: 'Todos', elegida: !filtro.contexto, accion: () => poner({ contexto: undefined }) },
        ...contextos
          .filter((c) => !filtro.momento || admiteMomento(c, filtro.momento))
          .map((c) => ({ texto: c.nombre, elegida: filtro.contexto === c.id, accion: () => poner({ contexto: c.id }) })),
      ],
    });
  }

  const datos = consulta.data;
  const e = datos?.estadisticas;
  const ayuda = (clave: ClaveIndicador) =>
    explicarIndicador(clave, {
      usos: e!.indicadores.usos,
      perfumesDistintos: e!.indicadores.perfumesDistintos,
      totalColeccion: e!.totalColeccion,
      desglose: e!.desgloseAcierto,
    });
  const filtroLegible = [
    filtro.momento ? (filtro.momento === 'DIA' ? 'de día' : 'de noche') : null,
    contextoElegido ? `para ${contextoElegido.nombre}` : null,
  ]
    .filter(Boolean)
    .join(' ');

  return (
    <>
      <Lienzo alRefrescar={alRefrescar} refrescando={refrescando}>
        {/* Periodo: en scroll horizontal, como un control segmentado largo. */}
        <View style={{ gap: espacio.m }}>
          <ScrollView horizontal showsHorizontalScrollIndicator={false} contentContainerStyle={{ gap: espacio.s }}>
            {PERIODOS.map((p) => (
              <Chip key={p} titulo={ETIQUETA_PERIODO[p]} activo={filtro.periodo === p} alPulsar={() => poner({ periodo: p })} />
            ))}
          </ScrollView>
          <Grupo>
            {filtro.periodo === 'personalizado' && filtro.desde && filtro.hasta ? (
              <Fila titulo="Desde" valor={fechaConDia(filtro.desde)} alPulsar={() => setEligiendo('desde')} />
            ) : null}
            {filtro.periodo === 'personalizado' && filtro.desde && filtro.hasta ? (
              <Fila titulo="Hasta" valor={fechaConDia(filtro.hasta)} alPulsar={() => setEligiendo('hasta')} />
            ) : null}
            <Fila titulo="Momento" valor={filtro.momento ? NOMBRE_MOMENTO[filtro.momento] : 'Ambos'} alPulsar={elegirMomento} />
            <Fila titulo="Contexto" valor={contextoElegido?.nombre ?? 'Todos'} alPulsar={elegirContexto} />
          </Grupo>
        </View>

        {!datos ? (
          consulta.isError ? (
            <ErrorConReintento error={consulta.error} alReintentar={() => void consulta.refetch()} />
          ) : (
            <Cargando />
          )
        ) : (
          <View style={{ gap: espacio.xl, opacity: consulta.isPlaceholderData ? 0.6 : 1 }}>
            {consulta.isError && esSinConexion(consulta.error) ? (
              <Aviso>Sin conexión: son los datos de la última vez.</Aviso>
            ) : null}

            {/* Indicadores */}
            <View style={{ gap: espacio.s }}>
              <Indicador titulo="Tasa de acierto" comparacion={e!.comparativa.tasaAcierto} formato="pct" destacado explicacion={ayuda('tasaAcierto')} />
              <View style={{ flexDirection: 'row', gap: espacio.s }}>
                <Indicador titulo="Usos" comparacion={e!.comparativa.usos} explicacion={ayuda('usos')} />
                <Indicador titulo="Perfumes distintos" comparacion={e!.comparativa.perfumesDistintos} explicacion={ayuda('perfumesDistintos')} />
                <Indicador titulo="Rotación" comparacion={e!.comparativa.rotacion} formato="ratio" explicacion={ayuda('rotacion')} />
              </View>
              <Parrafo tenue style={{ fontSize: 13, lineHeight: 18 }}>
                Del {fechaConDia(datos.rango.desde)} al {fechaConDia(datos.rango.hasta)}. Rotación:{' '}
                {e!.indicadores.perfumesDistintos} perfumes distintos sobre {e!.totalColeccion} en colección. Se compara
                con el periodo anterior de la misma duración.
              </Parrafo>
            </View>

            {/* La tasa de acierto, explicada */}
            <View style={estilos.plegable}>
              <Pressable
                accessibilityRole="button"
                accessibilityState={{ expanded: verAcierto }}
                onPress={() => {
                  haptico.seleccion();
                  setVerAcierto((v) => !v);
                }}
                style={({ pressed }) => [estilos.cabeceraPlegable, pressed && { backgroundColor: color.superficieAlta }]}
              >
                <Text style={[texto.cuerpo, { flex: 1, fontWeight: '600' }]}>
                  Tasa de acierto: {e!.indicadores.tasaAcierto} %. ¿Qué mide?
                </Text>
                <Ionicons name={verAcierto ? 'chevron-up' : 'chevron-down'} size={18} color={color.textoTenue} />
              </Pressable>
              {verAcierto ? (
                <View style={{ paddingHorizontal: espacio.l, paddingBottom: espacio.l, gap: espacio.s }}>
                  {explicarTasaAcierto(e!.desgloseAcierto).map((frase) => (
                    <Parrafo key={frase} tenue>
                      {frase}
                    </Parrafo>
                  ))}
                  {e!.masFallados.length > 0 ? (
                    <>
                      <Subtitulo style={{ marginTop: espacio.s, fontSize: 18 }}>Los que más la bajan</Subtitulo>
                      <Grupo>
                        {e!.masFallados.map((f) => (
                          <Fila
                            key={f.id}
                            titulo={f.nombre}
                            subtitulo={f.marca}
                            valor={`${f.fallos} ${f.fallos === 1 ? 'uso' : 'usos'} sin encajar`}
                            alPulsar={() => router.push(`/coleccion/${f.id}`, { withAnchor: true })}
                          />
                        ))}
                      </Grupo>
                      <Parrafo tenue style={{ fontSize: 13, lineHeight: 18 }}>
                        Si de verdad te los pones así, márcalos en su ficha para ese uso: subirá la tasa y la
                        recomendación te los ofrecerá.
                      </Parrafo>
                    </>
                  ) : null}
                </View>
              ) : null}
            </View>

            {datos.propuestas.length > 0 ? (
              <View style={{ gap: espacio.m }}>
                <Subtitulo>Lo que haces y no tienes marcado</Subtitulo>
                <Parrafo tenue>
                  La tasa de acierto mide si cada uso encajaba con lo marcado. Estos desajustes la bajan y confunden a
                  la recomendación.
                </Parrafo>
                {datos.propuestas.slice(0, 3).map((p) => (
                  <TarjetaPropuesta
                    key={`${p.perfumeId}-${p.eje}-${p.valor}-${p.accion}`}
                    propuesta={p}
                    contextos={contextos}
                    prefijo={p.nombre}
                  />
                ))}
              </View>
            ) : null}

            {e!.indicadores.usos === 0 && e!.sinUsar.length === 0 ? (
              <Vacio
                titulo="Sin registros en el periodo"
                texto="Cuando apuntes lo que te pones, aquí verás qué usas más, cuándo y cuánto aciertas."
              />
            ) : null}

            {e!.ranking.length > 0 ? (
              <Grupo titulo="Más usados">
                {e!.ranking.slice(0, 15).map((f, i) => (
                  <Fila
                    key={f.id}
                    titulo={`${i + 1}. ${f.nombre}`}
                    subtitulo={f.marca}
                    valor={String(f.usos)}
                    alPulsar={() => router.push(`/coleccion/${f.id}`, { withAnchor: true })}
                    etiquetaAccesible={`${i + 1}. ${f.nombre}, ${f.marca}: ${plural(f.usos, 'uso', 'usos')}`}
                  />
                ))}
              </Grupo>
            ) : null}

            {e!.sinUsar.length > 0 ? (
              <Grupo titulo={`Sin usar ${filtroLegible ? `${filtroLegible} ` : ''}en el periodo (${e!.sinUsar.length})`}>
                {e!.sinUsar.slice(0, 20).map((f) => (
                  <Fila
                    key={f.id}
                    titulo={f.nombre}
                    subtitulo={f.marca}
                    valor={f.ultimoUso ? haceCuanto(f.ultimoUso) : 'nunca'}
                    alPulsar={() => router.push(`/coleccion/${f.id}`, { withAnchor: true })}
                  />
                ))}
              </Grupo>
            ) : null}

            <SeccionBarras titulo="Por familia olfativa" datos={e!.porFamilia} />
            <SeccionBarras titulo="Notas más frecuentes" datos={e!.porNota} />
            <SeccionBarras titulo="Por contexto" datos={e!.porContexto} />
            <SeccionBarras
              titulo="Por momento"
              datos={e!.porMomento.map((f) => ({ nombre: NOMBRE_MOMENTO[f.momento], usos: f.usos }))}
            />
            <SeccionBarras
              titulo="Por estación efectiva"
              datos={e!.porEstacion.map((f) => ({ nombre: NOMBRE_ESTACION[f.estacion], usos: f.usos }))}
            />

            {e!.indicadores.usos > 0 ? (
              <View style={{ gap: espacio.m }}>
                <Subtitulo>Promedios de aplicación</Subtitulo>
                <Cifras
                  datos={[
                    { etiqueta: 'Sprays', valor: e!.promedios.spraysMedios?.toString() ?? '—' },
                    {
                      etiqueta: 'Duración',
                      valor: e!.promedios.duracionMasFrecuente ? DURACION_LEGIBLE[e!.promedios.duracionMasFrecuente] : '—',
                    },
                    {
                      etiqueta: 'Valoración',
                      valor: e!.promedios.valoracionMedia !== null ? e!.promedios.valoracionMedia.toLocaleString('es-ES') : '—',
                    },
                  ]}
                />
              </View>
            ) : null}

            {/* El servidor aun manda el heatmap vacio ({}); solo se pinta si trae dias. */}
            {e!.heatmap && Object.keys(e!.heatmap).length > 0 ? (
              <View style={{ gap: espacio.m }}>
                <Subtitulo>Días con registro</Subtitulo>
                <Heatmap desde={datos.rango.desde} hasta={datos.rango.hasta} registros={e!.heatmap} />
              </View>
            ) : null}
          </View>
        )}
      </Lienzo>

      <HojaFecha
        visible={eligiendo !== null}
        titulo={eligiendo === 'desde' ? 'Desde' : 'Hasta'}
        valor={(eligiendo === 'desde' ? filtro.desde : filtro.hasta) ?? hoyMovil()}
        min={eligiendo === 'hasta' ? filtro.desde : undefined}
        max={eligiendo === 'desde' ? filtro.hasta : hoyMovil()}
        alCerrar={() => setEligiendo(null)}
        alElegir={(f) => {
          poner(eligiendo === 'desde' ? { desde: f } : { hasta: f });
          setEligiendo(null);
        }}
      />
    </>
  );
}

function SeccionBarras({ titulo, datos }: { titulo: string; datos: { nombre: string; usos: number }[] }) {
  if (datos.length === 0) return null;
  return (
    <View style={{ gap: espacio.m }}>
      <Subtitulo>{titulo}</Subtitulo>
      <Barras datos={datos} />
    </View>
  );
}

const estilos = StyleSheet.create({
  plegable: { backgroundColor: color.superficie, borderWidth: StyleSheet.hairlineWidth, borderColor: color.borde },
  cabeceraPlegable: {
    minHeight: TACTIL + 4,
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.m,
    paddingHorizontal: espacio.l,
    paddingVertical: espacio.m,
  },
});
