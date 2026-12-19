/**
 * Análisis (secciones 10.1 y 10.2): los huecos que no cubre la colección y el
 * reparto por contexto, momento y estación, en la misma pantalla con un
 * control segmentado. Una sola consulta (`GET /analisis`) trae los dos.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { router } from 'expo-router';
import { useState } from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';
import { formatearFrecuencia } from '@/dominio/contextos';
import { ESTACIONES } from '@/dominio/huecos';
import type { NivelReparto } from '@/dominio/reparto';
import type { Estacion, Momento } from '@/dominio/tipos';
import { esSinConexion } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Cargando, ErrorConReintento, Parrafo, Subtitulo, Vacio } from '~/componentes/ui';
import { cambiarFiltros } from '~/pantallas/coleccion/filtros';
import { abrirMenu, avisarConAlerta } from '~/pantallas/tu/acciones';
import { useAnalisis, useRefresco } from '~/pantallas/tu/datos';
import { TarjetaPropuesta } from '~/pantallas/tu/graficos';
import { Fila, Grupo, Lienzo, Progreso, Segmentado } from '~/pantallas/tu/piezas';
import { decimal, NOMBRE_ESTACION, NOMBRE_MOMENTO, plural, TEXTO_NIVEL } from '~/pantallas/tu/textos';
import type { Casilla, ContextoReparto, Huecos, Reparto } from '~/pantallas/tu/tipos';
import { color, espacio, fuente, TACTIL, texto } from '~/tema';

type Vista = 'huecos' | 'reparto';
const VISTAS = [
  { valor: 'huecos', titulo: 'Huecos' },
  { valor: 'reparto', titulo: 'Reparto' },
] as const;

let vistaRecordada: Vista = 'huecos';

/** Un hueco o una casilla escasa se apunta en la wishlist. */
function apuntarEnWishlist(descripcion: string, textoWishlist: string) {
  abrirMenu({
    titulo: descripcion,
    opciones: [
      {
        texto: 'Añadir un deseo a la wishlist',
        accion: () => router.push({ pathname: '/wishlist/deseo', params: { hueco: textoWishlist } }, { withAnchor: true }),
      },
    ],
  });
}

export default function Analisis() {
  const [vista, setVista] = useState<Vista>(vistaRecordada);
  const consulta = useAnalisis();
  const { refrescando, alRefrescar } = useRefresco(consulta.refetch);
  const datos = consulta.data;

  return (
    <Lienzo alRefrescar={alRefrescar} refrescando={refrescando}>
      <Segmentado
        opciones={VISTAS}
        valor={vista}
        etiquetaAccesible="Vista del análisis"
        alCambiar={(v) => {
          vistaRecordada = v;
          setVista(v);
        }}
      />
      {!datos ? (
        consulta.isError ? (
          <ErrorConReintento error={consulta.error} alReintentar={() => void consulta.refetch()} />
        ) : (
          <Cargando />
        )
      ) : (
        <>
          {consulta.isError && esSinConexion(consulta.error) ? (
            <Aviso>Sin conexión: es el análisis de la última vez.</Aviso>
          ) : null}
          {vista === 'huecos' ? <VistaHuecos h={datos.huecos} /> : <VistaReparto r={datos.reparto} />}
        </>
      )}
    </Lienzo>
  );
}

/* ---------------------------------------------------------------- huecos */

function VistaHuecos({ h }: { h: Huecos }) {
  const [verTeoricos, setVerTeoricos] = useState(false);

  if (h.totalCombinaciones === 0) {
    return (
      <Vacio
        titulo="Nada que analizar todavía"
        texto="Cuando tengas contextos y perfumes marcados para ellos, aquí verás qué combinaciones no cubres."
      />
    );
  }

  return (
    <>
      <Parrafo tenue>Contextos × momentos × estaciones que no cubre ningún perfume que tengas.</Parrafo>

      <View style={estilos.tarjeta}>
        <View style={{ flexDirection: 'row', alignItems: 'baseline', justifyContent: 'space-between' }}>
          <Text style={estilos.cifraGrande}>{h.porcentaje} %</Text>
          <Text style={texto.tenue}>
            {h.cubiertas} de {h.totalCombinaciones} cubiertas
          </Text>
        </View>
        <Progreso pct={h.porcentaje} />
        {h.coberturaReal !== null ? (
          <Parrafo tenue>
            Contando lo que haces de verdad: el {h.coberturaReal} % de tus usos del último año fue en una situación que
            tienes cubierta.
          </Parrafo>
        ) : null}
      </View>

      {h.cubresSinSaberlo.length > 0 ? (
        <View style={{ gap: espacio.m }}>
          <Subtitulo>Ya lo cubres sin saberlo</Subtitulo>
          <Parrafo tenue>Te los pones así y no los tienes marcados. Marcarlos cierra huecos sin comprar nada.</Parrafo>
          {h.cubresSinSaberlo.map((p) => (
            <TarjetaPropuesta
              key={`${p.perfumeId}-${p.eje}-${p.valor}`}
              propuesta={p}
              contextos={h.contextos}
              prefijo={`${p.nombre} (cierra ${plural(p.cierra, 'hueco', 'huecos')})`}
            />
          ))}
        </View>
      ) : null}

      {h.totalHuecos === 0 ? (
        <Vacio titulo="No te falta ninguna combinación" texto="Enhorabuena, y lo siento por tu cartera." />
      ) : (
        <>
          {h.vividos.length > 0 ? (
            <Grupo
              titulo="Los que te encuentras"
              pie="Situaciones en las que has estado este último año sin nada marcado para ellas, de más a menos veces. Toca para apuntar en la wishlist."
            >
              {h.vividos.map((c) => (
                <Fila
                  key={`${c.contextoId}-${c.momento}-${c.estacion}`}
                  titulo={c.descripcion}
                  tonoTitulo={color.idNula}
                  valor={plural(c.usos, 'vez', 'veces')}
                  alPulsar={() => apuntarEnWishlist(c.descripcion, c.textoWishlist)}
                />
              ))}
            </Grupo>
          ) : (
            <Aviso>Ninguno: en el último año, todo lo que has vivido lo tenías cubierto.</Aviso>
          )}

          {h.totalTeoricos > 0 ? (
            <View style={estilos.plegable}>
              <Pressable
                accessibilityRole="button"
                accessibilityState={{ expanded: verTeoricos }}
                onPress={() => {
                  haptico.seleccion();
                  setVerTeoricos((v) => !v);
                }}
                style={({ pressed }) => [estilos.cabeceraPlegable, pressed && { backgroundColor: color.superficieAlta }]}
              >
                <Text style={[texto.cuerpo, { flex: 1, fontWeight: '600' }]}>
                  Combinaciones que no has vivido ({h.totalTeoricos})
                </Text>
                <Ionicons name={verTeoricos ? 'chevron-up' : 'chevron-down'} size={18} color={color.textoTenue} />
              </Pressable>
              {verTeoricos ? (
                <View style={{ paddingHorizontal: espacio.l, paddingBottom: espacio.l, gap: espacio.l }}>
                  <Parrafo tenue>Nadie las cubre, pero en el último año no te has visto en ellas: no apremian.</Parrafo>
                  {h.teoricos.map((t) => (
                    <View key={t.contextoId} style={{ gap: espacio.s }}>
                      <Text style={[texto.cuerpo, { fontWeight: '600' }]}>
                        {t.nombre} <Text style={texto.tenue}>({t.huecos.length})</Text>
                      </Text>
                      <View style={estilos.chips}>
                        {t.huecos.map((c) => (
                          <Pressable
                            key={`${c.momento}-${c.estacion}`}
                            accessibilityRole="button"
                            accessibilityLabel={c.descripcion}
                            onPress={() => apuntarEnWishlist(c.descripcion, c.textoWishlist)}
                            style={({ pressed }) => [estilos.chip, estilos.chipPulsable, pressed && { backgroundColor: color.superficieAlta }]}
                          >
                            <Text style={{ color: color.texto, fontSize: 14 }}>{c.etiqueta}</Text>
                          </Pressable>
                        ))}
                      </View>
                    </View>
                  ))}
                </View>
              ) : null}
            </View>
          ) : null}
        </>
      )}

      {h.frageles.length > 0 ? (
        <View style={{ gap: espacio.m }}>
          <Subtitulo>Pendientes de un hilo</Subtitulo>
          <Parrafo tenue>Estas las cubre un solo frasco: si lo vendes o se acaba, se abre un hueco.</Parrafo>
          <View style={estilos.chips}>
            {h.frageles.map((c) => (
              <View key={`${c.contextoId}-${c.momento}-${c.estacion}`} style={[estilos.chip, { borderColor: color.idParcial }]}>
                <Text style={{ color: color.idParcial, fontSize: 14 }}>{c.descripcion}</Text>
              </View>
            ))}
          </View>
        </View>
      ) : null}
    </>
  );
}

/* --------------------------------------------------------------- reparto */

const BORDE_NIVEL: Record<NivelReparto, string> = {
  vacia: color.idNula,
  escasa: color.idParcial,
  normal: color.idTotal,
  holgada: color.acento,
  'sin-uso': color.borde,
  'sin-frecuencia': color.borde,
};

function explicarCasilla(c: Casilla) {
  const lineas = [
    `${plural(c.cuantos, 'perfume', 'perfumes')}${c.esperado !== null && c.nivel !== 'sin-uso' ? `, de unos ${decimal(c.esperado)} al ritmo del resto de tu colección` : ''}.`,
    c.nivel === 'sin-frecuencia' ? 'Sin frecuencia: no se juzga.' : `${TEXTO_NIVEL[c.nivel]}.`,
    c.detalle ? `${c.detalle.charAt(0).toUpperCase()}${c.detalle.slice(1)}.` : null,
  ].filter(Boolean);
  const opciones = [];
  if (c.cuantos > 0) {
    opciones.push({
      texto: 'Ver cuáles son',
      // La Colección guarda sus filtros en memoria: se ponen y se salta a ella.
      accion: () => {
        cambiarFiltros({
          tipo: 'frascos',
          q: '',
          archivados: false,
          estado: undefined,
          marca: undefined,
          familia: undefined,
          nota: undefined,
          valoracion: undefined,
          contexto: c.contextoId,
          momento: c.momento ?? undefined,
          estacion: c.estacion ?? undefined,
        });
        router.navigate('/coleccion');
      },
    });
  }
  if (c.nivel === 'vacia' || c.nivel === 'escasa') {
    opciones.push({
      texto: 'Añadir un deseo a la wishlist',
      accion: () => router.push({ pathname: '/wishlist/deseo', params: { hueco: c.textoWishlist } }, { withAnchor: true }),
    });
  }
  if (opciones.length === 0) {
    avisarConAlerta(c.descripcion, lineas.join(' '));
    return;
  }
  abrirMenu({ titulo: c.descripcion, mensaje: lineas.join(' '), opciones });
}

function VistaReparto({ r }: { r: Reparto }) {
  return (
    <>
      <Parrafo tenue>
        Dónde vas más cojo respecto al resto de tu colección, teniendo en cuenta cuánto usas cada contexto (donde más lo
        usas, más frascos pide). «3, de ~6» son 3 perfumes donde, al ritmo del resto, tendrías unos 6. Uno marcado para
        varios cuenta en todos.
      </Parrafo>

      {r.porReforzar.length > 0 ? (
        <Grupo
          titulo="Donde vas más cojo"
          pie="Vacías, o bastante por detrás del resto para lo que las usas. Primero las que más se quedan atrás. Toca para apuntar en la wishlist."
        >
          {r.porReforzar.map((c) => (
            <Fila
              key={`${c.contextoId}-${c.momento}-${c.estacion}`}
              titulo={c.descripcion}
              tonoTitulo={c.nivel === 'vacia' ? color.idNula : color.idParcial}
              subtitulo={c.detalle || null}
              valor={String(c.cuantos)}
              alPulsar={() => apuntarEnWishlist(c.descripcion, c.textoWishlist)}
            />
          ))}
        </Grupo>
      ) : null}

      {r.equilibrado ? (
        <Aviso tipo="hecho">Reparto equilibrado: ninguna casilla va claramente por detrás ni por delante del resto.</Aviso>
      ) : null}

      {r.holgadas.length > 0 ? (
        <Grupo
          titulo="Donde vas más servido"
          pie="Bastante por delante del resto para lo que las usas: aquí otro frasco suma menos que en las de arriba."
        >
          {r.holgadas.map((c) => (
            <Fila
              key={`${c.contextoId}-${c.momento}-${c.estacion}`}
              titulo={c.descripcion}
              subtitulo={c.detalle || null}
              valor={String(c.cuantos)}
            />
          ))}
        </Grupo>
      ) : null}

      {r.contextos.length === 0 ? (
        <Vacio titulo="Sin contextos" texto="No tienes contextos creados." />
      ) : (
        r.contextos.map((c) => <TablaContexto key={c.id} c={c} />)
      )}

      {r.sinFrecuencia.length > 0 ? (
        <View style={{ gap: espacio.s }}>
          <Parrafo tenue>
            Sin frecuencia, y por eso sin juzgar: {r.sinFrecuencia.map((c) => c.nombre).join(', ')}. Dime cuántas veces a
            la semana los usas.
          </Parrafo>
          <Boton titulo="Ajustar las frecuencias" variante="secundario" alPulsar={() => router.push('/tu/ajustes')} />
        </View>
      ) : (
        <Boton titulo="Ajustar las frecuencias" variante="fantasma" alPulsar={() => router.push('/tu/ajustes')} />
      )}
    </>
  );
}

function TablaContexto({ c }: { c: ContextoReparto }) {
  const en = (m: Momento, e: Estacion) => c.casillas.find((x) => x.momento === m && x.estacion === e);
  return (
    <View style={estilos.tarjeta}>
      <View style={{ gap: 2 }}>
        <Text style={[texto.subtitulo, { fontSize: 19 }]}>{c.nombre}</Text>
        <Text style={[texto.tenue, { fontSize: 13 }]}>
          {c.usosSemana === null
            ? 'Sin frecuencia: no se juzga su reparto.'
            : `${formatearFrecuencia(c.usosSemana)}/semana${c.conNoche ? ` · ${c.pctNoche} % de noche` : ''}`}
          {' · '}
          <Text style={{ color: color.texto }}>
            real {formatearFrecuencia(c.real.usosSemana)}/semana
            {c.conNoche && c.real.pctNoche != null ? ` · ${c.real.pctNoche} %` : ''}
          </Text>
        </Text>
      </View>
      {c.atemporal ? (
        <>
          <Parrafo tenue>Cualquier momento y estación.</Parrafo>
          {c.casillas[0] ? <CeldaCasilla c={c.casillas[0]} ancha /> : null}
        </>
      ) : (
        <View style={{ gap: espacio.xs }}>
          <View style={estilos.filaTabla}>
            <View style={{ flex: 1 }} />
            {c.momentos.map((m) => (
              <Text key={m} style={[texto.etiqueta, estilos.columna, { textAlign: 'center' }]}>
                {NOMBRE_MOMENTO[m]}
              </Text>
            ))}
          </View>
          {ESTACIONES.map((e) => (
            <View key={e} style={estilos.filaTabla}>
              <Text style={[texto.cuerpo, { flex: 1, fontSize: 15 }]} numberOfLines={2}>
                {NOMBRE_ESTACION[e]}
              </Text>
              {c.momentos.map((m) => {
                const casilla = en(m, e);
                return casilla ? <CeldaCasilla key={m} c={casilla} /> : <View key={m} style={estilos.columna} />;
              })}
            </View>
          ))}
        </View>
      )}
    </View>
  );
}

function CeldaCasilla({ c, ancha }: { c: Casilla; ancha?: boolean }) {
  const apagada = c.nivel === 'sin-uso' || c.nivel === 'sin-frecuencia';
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={`${c.partes.join(', ')}: ${plural(c.cuantos, 'perfume', 'perfumes')}, ${
        c.nivel === 'sin-frecuencia' ? 'sin frecuencia' : TEXTO_NIVEL[c.nivel].toLowerCase()
      }${c.detalle ? `, ${c.detalle}` : ''}`}
      onPress={() => {
        haptico.seleccion();
        explicarCasilla(c);
      }}
      style={({ pressed }) => [
        estilos.casilla,
        ancha ? { alignSelf: 'stretch' } : estilos.columna,
        { borderLeftColor: BORDE_NIVEL[c.nivel], opacity: apagada ? 0.6 : 1 },
        pressed && { backgroundColor: color.borde },
      ]}
    >
      <View style={{ flexDirection: 'row', alignItems: 'baseline', justifyContent: 'space-between', gap: 4 }}>
        <Text style={{ color: color.texto, fontSize: 18, fontWeight: '700' }}>{c.cuantos}</Text>
        <Text style={{ color: color.textoTenue, fontSize: 12 }}>{TEXTO_NIVEL[c.nivel]}</Text>
      </View>
      {c.esperado !== null && c.nivel !== 'sin-uso' ? (
        <Text style={{ color: color.textoTenue, fontSize: 12 }}>de ~{decimal(c.esperado)}</Text>
      ) : null}
    </Pressable>
  );
}

const estilos = StyleSheet.create({
  tarjeta: {
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    padding: espacio.l,
    gap: espacio.m,
  },
  cifraGrande: { fontFamily: fuente.display, fontSize: 40, lineHeight: 46, color: color.acento },
  plegable: { backgroundColor: color.superficie, borderWidth: StyleSheet.hairlineWidth, borderColor: color.borde },
  cabeceraPlegable: {
    minHeight: TACTIL + 4,
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.m,
    paddingHorizontal: espacio.l,
    paddingVertical: espacio.m,
  },
  chips: { flexDirection: 'row', flexWrap: 'wrap', gap: espacio.s },
  chip: {
    minHeight: 40,
    justifyContent: 'center',
    paddingHorizontal: espacio.m,
    borderWidth: 1,
    borderColor: color.bordeControl,
  },
  // Los chips que se pulsan, a la medida tactil del tema (no a 40).
  chipPulsable: { minHeight: TACTIL },
  filaTabla: { flexDirection: 'row', alignItems: 'center', gap: espacio.s },
  // Columnas que reparten el ancho: con letra grande la estacion no se trunca.
  columna: { flex: 1, minWidth: 88 },
  casilla: {
    minHeight: TACTIL,
    justifyContent: 'center',
    borderLeftWidth: 4,
    backgroundColor: color.superficieAlta,
    paddingHorizontal: espacio.m,
    paddingVertical: espacio.xs,
  },
});
