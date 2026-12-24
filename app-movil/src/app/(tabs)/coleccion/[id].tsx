/**
 * Ficha de un perfume: foto, promedios, piramide, a que se parece, lo que
 * haces frente a lo que marcaste, el historial y lo que se cambia con un
 * toque (estado, archivado, foto). Editar abre el formulario como modal.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { router, Stack, useLocalSearchParams } from 'expo-router';
import { useCallback, useMemo, useRef, useState, type ReactNode } from 'react';
import { Pressable, RefreshControl, ScrollView, Share, StyleSheet, Text, View } from 'react-native';
import { esUuid } from '@/dominio/navegacion';
import { porcentajePositivo } from '@/dominio/parecidos-puro';
import { explicarPropuesta, nombreDeValor } from '@/dominio/recategorizacion';
import { esSinConexion, get } from '~/api/cliente';
import { claves, clienteConsultas } from '~/datos/consultas';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Cargando, ErrorConReintento, Parrafo, Titulo, Vacio } from '~/componentes/ui';
import { abrirMenu, alerta } from '~/pantallas/coleccion/acciones';
import {
  actualizarPerfume,
  ajustarMarca,
  cambiarPerfume,
  cuerpoDesdeFicha,
  useFicha,
  useVocabulario,
} from '~/pantallas/coleccion/datos';
import { cambiarFiltros, FILTROS_INICIALES, leerFiltros } from '~/pantallas/coleccion/filtros';
import { elegirFoto, ErrorFoto, type Origen } from '~/pantallas/coleccion/foto';
import {
  BotonCabecera,
  Etiquetilla,
  FilaInterruptor,
  FilaPulsable,
  FotoFrasco,
  Grupo,
  Rejilla,
  TextoCabecera,
} from '~/pantallas/coleccion/piezas';
import {
  DURACION_LEGIBLE,
  esDecant,
  ESTADO_LEGIBLE,
  formatearFecha,
  NIVELES,
  NOMBRE_ESTACION,
  NOMBRE_MOMENTO,
} from '~/pantallas/coleccion/textos';
import type { FichaPerfume, PropuestaDePerfume, UsoDelHistorial } from '~/pantallas/coleccion/tipos';
import { color, espacio, fuente, TACTIL, texto } from '~/tema';

/** Los ultimos usos que se ven sin pedirlo, como en la web. */
const USOS_A_LA_VISTA = 10;
/** Los que se añaden cada vez que se pide ver mas. */
const USOS_POR_TANDA = 30;

export default function Ficha() {
  const { id, desde } = useLocalSearchParams<{ id: string; desde?: string }>();
  // Abierta desde el alta, la edicion o «Varios a la vez», la ficha sube como
  // otra hoja modal (expo-router la presenta asi encima de un modal) y en iOS
  // no tendria boton para volver: se le pone «Cerrar».
  const cerrarHoja =
    desde === 'modal' ? { headerLeft: () => <TextoCabecera titulo="Cerrar" alPulsar={() => router.back()} /> } : {};
  const valido = esUuid(id);
  const consulta = useFicha(valido ? id : undefined);
  const vocabulario = useVocabulario();
  const [refrescando, setRefrescando] = useState(false);
  const [subiendo, setSubiendo] = useState(false);
  // Contra el doble toque: el estado tarda un render en llegar.
  const ocupadoConFoto = useRef(false);

  const ficha = consulta.data;
  const nombreContexto = useCallback(
    (cid: string) => vocabulario.data?.contextos.find((c) => c.id === cid)?.nombre ?? '—',
    [vocabulario.data],
  );

  const refrescar = async () => {
    setRefrescando(true);
    try {
      await consulta.refetch();
    } finally {
      setRefrescando(false);
    }
  };

  /** Cambiar la foto es guardar la ficha entera con la foto nueva (o sin ella). */
  const ponerFoto = async (origen: Origen | 'quitar') => {
    if (!ficha || ocupadoConFoto.current) return;
    ocupadoConFoto.current = true;
    try {
      const foto = origen === 'quitar' ? null : await elegirFoto(origen);
      if (foto === null && origen !== 'quitar') return;
      setSubiendo(true);
      // El PUT reescribe la ficha entera: se parte de la del servidor, no de
      // la cache (que puede ser de hace dias y pisaria cambios hechos en otro sitio).
      const perfumeId = ficha.perfume.id;
      const fresca = await clienteConsultas.fetchQuery({
        queryKey: claves.perfume(perfumeId),
        queryFn: () => get<FichaPerfume>(`/perfumes/${perfumeId}`),
        staleTime: 0,
      });
      await actualizarPerfume(perfumeId, { ...cuerpoDesdeFicha(fresca), foto });
      haptico.exito();
    } catch (error) {
      haptico.error();
      alerta(
        'No se ha podido cambiar la foto',
        error instanceof ErrorFoto || error instanceof Error ? error.message : undefined,
      );
    } finally {
      ocupadoConFoto.current = false;
      setSubiendo(false);
    }
  };

  const menuFoto = () => {
    if (!ficha || subiendo || ocupadoConFoto.current) return;
    abrirMenu({
      titulo: 'Foto del frasco',
      mensaje: ficha.perfume.tieneFoto ? undefined : 'Tu foto solo la ves tú; sin ella se usa la del catálogo.',
      opciones: [
        { texto: 'Hacer una foto', accion: () => void ponerFoto('camara') },
        { texto: 'Elegir de la galería', accion: () => void ponerFoto('galeria') },
        ...(ficha.perfume.tieneFoto
          ? [{ texto: 'Quitar mi foto', destructiva: true, accion: () => void ponerFoto('quitar') }]
          : []),
      ],
    });
  };

  const compartir = async () => {
    if (!ficha) return;
    // El haptico lo pone el boton que lo abre (cabecera o fila).
    try {
      await Share.share({ message: textoParaCompartir(ficha), title: ficha.perfume.nombre });
    } catch {
      // Cancelado o sin hoja de compartir (la vista web): no pasa nada.
    }
  };

  const cabecera = useMemo(
    () => ({
      title: ficha?.perfume.nombre ?? '',
      ...cerrarHoja,
      headerRight: ficha
        ? () => (
            <View style={{ flexDirection: 'row', alignItems: 'center' }}>
              <BotonCabecera icono="share-outline" etiqueta="Compartir" alPulsar={() => void compartir()} />
              <TextoCabecera titulo="Editar" alPulsar={() => router.push(`/coleccion/editar/${ficha.perfume.id}`)} />
            </View>
          )
        : undefined,
    }),
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [ficha, desde],
  );

  if (!valido) {
    return (
      <View style={estilos.relleno}>
        <Vacio titulo="Ese perfume no existe" accion={<Boton titulo="Volver" variante="secundario" alPulsar={() => router.back()} />} />
      </View>
    );
  }
  if (!ficha) {
    return (
      <View style={estilos.raiz}>
        <Stack.Screen options={{ title: '', ...cerrarHoja }} />
        <View style={estilos.relleno}>
          {consulta.isError ? (
            <ErrorConReintento error={consulta.error} alReintentar={() => void consulta.refetch()} />
          ) : (
            <Cargando />
          )}
        </View>
      </View>
    );
  }

  const { perfume, notas, familias, parecidos, promedios, historial, propuestas } = ficha;
  const decant = esDecant(perfume.estado);
  const gastado = perfume.estado === 'DECANT_GASTADO';
  const disponible = (perfume.estado === 'LO_TENGO' || perfume.estado === 'DECANT') && !perfume.archivado;

  /** Tocar una nota o una familia: la coleccion filtrada por ella. */
  const filtrarPor = (cambios: Parameters<typeof cambiarFiltros>[0]) => {
    const { tipo, orden, dir } = leerFiltros();
    cambiarFiltros({ ...FILTROS_INICIALES, tipo: decant ? 'decants' : tipo === 'decants' ? 'frascos' : tipo, orden, dir, ...cambios });
    router.dismissTo('/coleccion');
  };

  const cambiar = async (cambios: Parameters<typeof cambiarPerfume>[1]) => {
    try {
      await cambiarPerfume(perfume.id, cambios);
      haptico.exito();
    } catch (error) {
      haptico.error();
      alerta(
        esSinConexion(error) ? 'Sin conexión' : 'No se ha podido guardar',
        esSinConexion(error) ? 'No se ha cambiado. Vuelve a probar cuando tengas cobertura.' : error instanceof Error ? error.message : undefined,
      );
    }
  };

  const promediosVisibles = [
    { etiqueta: 'Veces usado', valor: String(promedios.vecesUsado) },
    { etiqueta: 'Último uso', valor: promedios.ultimoUso ? formatearFecha(promedios.ultimoUso) : 'nunca' },
    promedios.spraysHabituales !== null ? { etiqueta: 'Sprays', valor: String(promedios.spraysHabituales) } : null,
    promedios.duracionEsperada !== null ? { etiqueta: 'Suele durar', valor: DURACION_LEGIBLE[promedios.duracionEsperada] } : null,
    promedios.valoracionMedia !== null
      ? { etiqueta: 'Valoración', valor: `${promedios.valoracionMedia.toLocaleString('es-ES')} / 5` }
      : null,
  ].filter((d): d is { etiqueta: string; valor: string } => d !== null);

  return (
    <View style={estilos.raiz}>
      <Stack.Screen options={cabecera} />
      <ScrollView
        contentInsetAdjustmentBehavior="automatic"
        contentContainerStyle={estilos.contenido}
        refreshControl={
          <RefreshControl
            refreshing={refrescando}
            onRefresh={() => void refrescar()}
            tintColor={color.acento}
            colors={[color.acento]}
            progressBackgroundColor={color.superficieAlta}
          />
        }
      >
        {/* Cabecera: foto, nombre y lo esencial. */}
        <View style={estilos.cabecera}>
          <Pressable
            accessibilityRole="button"
            accessibilityLabel={perfume.tieneFoto ? 'Cambiar la foto' : 'Poner una foto'}
            onPress={() => {
              haptico.toque();
              menuFoto();
            }}
            disabled={subiendo}
            style={({ pressed }) => [pressed && { opacity: 0.7 }]}
          >
            <FotoFrasco url={ficha.fotoUrl} nombre={perfume.nombre} ancho={96} alto={128} />
            <View style={estilos.botonFoto}>
              <Ionicons name={subiendo ? 'hourglass-outline' : 'camera'} size={16} color={color.sobreAcento} />
            </View>
          </Pressable>
          <View style={{ flex: 1, gap: espacio.xs }}>
            <Titulo style={{ fontSize: 26, lineHeight: 31 }}>{perfume.nombre}</Titulo>
            <Parrafo tenue>
              {[perfume.marca, perfume.concentracion, perfume.anioLanzamiento].filter(Boolean).join(' · ')}
            </Parrafo>
            <View style={estilos.etiquetas}>
              <Etiquetilla>{ESTADO_LEGIBLE[perfume.estado]}</Etiquetilla>
              {perfume.volumenMl ? <Etiquetilla tenue>{perfume.volumenMl} ml</Etiquetilla> : null}
              {perfume.valoracion ? <Etiquetilla tenue>★ {perfume.valoracion}/5</Etiquetilla> : null}
              {perfume.archivado ? <Etiquetilla tenue>Archivado</Etiquetilla> : null}
            </View>
          </View>
        </View>

        {consulta.isError && esSinConexion(consulta.error) ? <Aviso>Sin conexión: ves lo último guardado.</Aviso> : null}
        {gastado ? (
          <Parrafo tenue>
            Este decant se ha acabado: ya no entra en las sugerencias. Su historial sigue contando en las estadísticas.
          </Parrafo>
        ) : null}
        {disponible ? (
          <Boton
            titulo="Me lo pongo hoy"
            icono={<Ionicons name="water" size={18} color={color.sobreAcento} />}
            alPulsar={() => router.push({ pathname: '/nuevo-uso', params: { perfumeId: perfume.id } })}
          />
        ) : null}

        <Bloque titulo="Promedios">
          {promedios.vecesUsado === 0 ? (
            <Parrafo tenue>Todavía no lo has usado nunca.</Parrafo>
          ) : (
            <Rejilla datos={promediosVisibles} />
          )}
          {ficha.contextoMasFrecuente || ficha.estacionMasFrecuente ? (
            <Parrafo tenue style={{ fontSize: 14 }}>
              {ficha.contextoMasFrecuente ? `Contexto más frecuente: ${nombreContexto(ficha.contextoMasFrecuente)}. ` : ''}
              {ficha.estacionMasFrecuente ? `Estación más frecuente: ${NOMBRE_ESTACION[ficha.estacionMasFrecuente]}.` : ''}
            </Parrafo>
          ) : null}
        </Bloque>

        <Bloque titulo="Pirámide">
          {notas.length === 0 ? <Parrafo tenue>Sin notas.</Parrafo> : null}
          {NIVELES.map(({ clave, titulo }) => {
            const delNivel = notas.filter((n) => n.nivel === clave);
            if (delNivel.length === 0) return null;
            return (
              <View key={clave} style={{ gap: espacio.xs }}>
                <Text style={texto.tenue}>{titulo}</Text>
                <View style={estilos.etiquetas}>
                  {delNivel.map((n) => (
                    <Pastilla
                      key={`${clave}-${n.id}`}
                      titulo={n.nombre}
                      etiqueta={`Ver los perfumes con ${n.nombre}`}
                      alPulsar={() => filtrarPor({ nota: { id: n.id, nombre: n.nombre } })}
                    />
                  ))}
                </View>
              </View>
            );
          })}
        </Bloque>

        {parecidos ? (
          <Bloque titulo="Me recuerda a">
            <View style={estilos.lista}>
              {parecidos.perfumes.map((p, i) => {
                const pct = porcentajePositivo(p);
                return (
                  <View key={`${i}-${p.nombre}`} style={[estilos.filaLista, i > 0 && estilos.conLinea]}>
                    <View style={{ flex: 1 }}>
                      <Text style={estilos.nombrePerfume}>{p.nombre}</Text>
                      {p.marca ? <Text style={texto.tenue}>{p.marca}</Text> : null}
                    </View>
                    {pct !== null ? <Text style={[texto.cuerpo, { fontWeight: '600' }]}>{pct}% a favor</Text> : null}
                  </View>
                );
              })}
            </View>
          </Bloque>
        ) : null}

        {propuestas.length > 0 ? (
          <Bloque titulo="Lo que haces y lo que marcaste">
            {propuestas.map((p) => (
              <Propuesta key={`${p.eje}-${p.valor}-${p.accion}`} propuesta={p} nombreContexto={nombreContexto} />
            ))}
          </Bloque>
        ) : null}

        <Bloque titulo="Cómo lo tengo marcado">
          <View style={{ gap: espacio.s }}>
            <Text style={texto.tenue}>Familias</Text>
            <View style={estilos.etiquetas}>
              {familias.length > 0 ? (
                familias.map((f) => (
                  <Pastilla
                    key={f.id}
                    titulo={f.nombre}
                    etiqueta={`Ver los perfumes de la familia ${f.nombre}`}
                    alPulsar={() => filtrarPor({ familia: f.id })}
                  />
                ))
              ) : (
                <Parrafo>—</Parrafo>
              )}
            </View>
          </View>
          <Linea titulo="Estaciones" valor={ficha.estaciones.map((e) => NOMBRE_ESTACION[e]).join(', ')} />
          <Linea titulo="Momento" valor={ficha.momentos.map((m) => NOMBRE_MOMENTO[m]).join(', ')} />
          <Linea titulo="Contextos" valor={ficha.contextos.map(nombreContexto).join(', ')} />
          {ficha.fichaEditable ? (
            <Boton
              titulo="Rehacer la ficha con IA"
              variante="secundario"
              alPulsar={() => router.push({ pathname: '/coleccion/editar/[id]', params: { id: perfume.id, ia: '1' } })}
            />
          ) : null}
        </Bloque>

        {perfume.notasPersonales ? (
          <Bloque titulo="Notas personales">
            <Parrafo>{perfume.notasPersonales}</Parrafo>
          </Bloque>
        ) : null}

        <Historial historial={historial} />

        <Grupo
          titulo="Estado"
          pie="Los perfumes no se borran, se archivan: el historial de usos depende de ellos."
        >
          {decant ? (
            <>
              <FilaInterruptor
                titulo="Se ha acabado"
                detalle={gastado ? 'Ya no entra en las sugerencias.' : 'Entra en las sugerencias mientras quede.'}
                valor={gastado}
                alCambiar={(v) => void cambiar({ decantGastado: v })}
              />
              <FilaPulsable
                titulo="Lo he comprado"
                icono="bag-check-outline"
                alPulsar={() => router.push({ pathname: '/coleccion/editar/[id]', params: { id: perfume.id, comprado: '1' } })}
              />
            </>
          ) : (
            <FilaInterruptor
              titulo="Ya no lo tengo"
              detalle={perfume.estado === 'LO_TUVE' ? 'Marcado como «lo tuve».' : 'Pásalo a «lo tuve» si lo vendes o se acaba.'}
              valor={perfume.estado === 'LO_TUVE'}
              alCambiar={(v) => void cambiar({ estado: v ? 'LO_TUVE' : 'LO_TENGO' })}
            />
          )}
          <FilaInterruptor
            titulo="Archivado"
            detalle={perfume.archivado ? 'No sale en la lista ni en las sugerencias.' : undefined}
            valor={perfume.archivado}
            alCambiar={(v) => void cambiar({ archivado: v })}
            ultima
          />
        </Grupo>

        <Grupo>
          <FilaPulsable titulo={perfume.tieneFoto ? 'Cambiar la foto' : 'Poner una foto'} icono="camera-outline" alPulsar={menuFoto} />
          <FilaPulsable titulo="Compartir" icono="share-outline" alPulsar={() => void compartir()} />
          <FilaPulsable
            titulo="Editar la ficha"
            icono="create-outline"
            alPulsar={() => router.push(`/coleccion/editar/${perfume.id}`)}
            ultima
          />
        </Grupo>
      </ScrollView>
    </View>
  );
}

/* ----------------------------------------------------------------- piezas */

function Bloque({ titulo, children }: { titulo: string; children: ReactNode }) {
  return (
    <View style={{ gap: espacio.m }}>
      <Text accessibilityRole="header" style={texto.subtitulo}>
        {titulo}
      </Text>
      {children}
    </View>
  );
}

function Linea({ titulo, valor }: { titulo: string; valor: string }) {
  return (
    <Text style={texto.cuerpo}>
      <Text style={texto.tenue}>{titulo}: </Text>
      {valor || '—'}
    </Text>
  );
}

/** Una nota o familia que lleva a la lista filtrada. */
function Pastilla({ titulo, etiqueta, alPulsar }: { titulo: string; etiqueta: string; alPulsar: () => void }) {
  return (
    <Pressable
      accessibilityRole="link"
      accessibilityLabel={etiqueta}
      hitSlop={4}
      onPress={() => {
        haptico.seleccion();
        alPulsar();
      }}
      style={({ pressed }) => [estilos.pastilla, pressed && { backgroundColor: color.superficieAlta }]}
    >
      <Text style={{ color: color.texto, fontSize: 15 }}>{titulo}</Text>
    </Pressable>
  );
}

function Propuesta({ propuesta: p, nombreContexto }: { propuesta: PropuestaDePerfume; nombreContexto: (id: string) => string }) {
  const [ocupado, setOcupado] = useState<'aplicar' | 'rechazar' | null>(null);
  const valor = nombreDeValor(p.eje, p.valor, nombreContexto);
  const hacer = async (accion: 'añadir' | 'quitar' | 'rechazar') => {
    setOcupado(accion === 'rechazar' ? 'rechazar' : 'aplicar');
    try {
      await ajustarMarca(p.perfumeId, { eje: p.eje, valor: p.valor, accion });
      haptico.exito();
    } catch (error) {
      haptico.error();
      alerta('No se ha podido guardar', error instanceof Error ? error.message : undefined);
      setOcupado(null);
    }
  };
  return (
    <View style={estilos.tarjeta}>
      <Parrafo>{explicarPropuesta(p, valor)}</Parrafo>
      <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: espacio.s }}>
        <Boton
          titulo={p.accion === 'añadir' ? `Añadir ${valor}` : `Quitar ${valor}`}
          variante="secundario"
          cargando={ocupado === 'aplicar'}
          desactivado={ocupado !== null}
          alPulsar={() => void hacer(p.accion)}
        />
        <Boton
          titulo={p.accion === 'añadir' ? 'Fue casualidad' : 'Déjalo así'}
          variante="fantasma"
          cargando={ocupado === 'rechazar'}
          desactivado={ocupado !== null}
          alPulsar={() => void hacer('rechazar')}
        />
      </View>
    </View>
  );
}

const ESCALA: Record<number, { etiqueta: string; color: string }> = {
  100: { etiqueta: 'Total', color: color.idTotal },
  67: { etiqueta: 'Alta', color: color.idAlta },
  33: { etiqueta: 'Parcial', color: color.idParcial },
  0: { etiqueta: 'Nula', color: color.idNula },
};

function Historial({ historial }: { historial: UsoDelHistorial[] }) {
  // Por tandas: con cientos de usos, montarlos todos de golpe en el
  // ScrollView de la ficha congela la pantalla un momento.
  const [cuantos, setCuantos] = useState(USOS_A_LA_VISTA);
  const [abierto, setAbierto] = useState<string | null>(null);
  const visibles = historial.slice(0, cuantos);
  const quedan = historial.length - visibles.length;
  return (
    <Bloque titulo={`Historial (${historial.length})`}>
      {historial.length === 0 ? (
        <Parrafo tenue>Todavía no lo has usado.</Parrafo>
      ) : (
        <View style={estilos.lista}>
          {visibles.map((uso, i) => {
            const escala = ESCALA[uso.idoneidadPct] ?? ESCALA[0]!;
            const desplegado = abierto === uso.id;
            return (
              <View key={uso.id} style={i > 0 ? estilos.conLinea : undefined}>
                <Pressable
                  accessibilityRole="button"
                  accessibilityState={{ expanded: desplegado }}
                  onPress={() => {
                    haptico.seleccion();
                    setAbierto(desplegado ? null : uso.id);
                  }}
                  style={({ pressed }) => [estilos.filaUso, pressed && { backgroundColor: color.superficieAlta }]}
                >
                  <View style={{ flex: 1 }}>
                    <Text style={[texto.cuerpo, { fontWeight: '600' }]}>{formatearFecha(uso.fecha)}</Text>
                    <Text style={texto.tenue} numberOfLines={1}>
                      {NOMBRE_MOMENTO[uso.momento]} · {uso.contexto}
                      {uso.valoracionDia !== null ? ` · ${uso.valoracionDia}/5` : ''}
                    </Text>
                  </View>
                  <View
                    accessible
                    accessibilityLabel={`Idoneidad ${uso.idoneidadPct}%, ${escala.etiqueta}`}
                    style={[estilos.insignia, { backgroundColor: `${escala.color}26` }]}
                  >
                    <Text style={{ color: escala.color, fontSize: 13, fontWeight: '600' }}>
                      {uso.idoneidadPct}% · {escala.etiqueta}
                    </Text>
                  </View>
                  <Ionicons name={desplegado ? 'chevron-up' : 'chevron-down'} size={16} color={color.textoTenue} />
                </Pressable>
                {desplegado ? (
                  <View style={estilos.detalleUso}>
                    <Text style={texto.tenue}>
                      {NOMBRE_ESTACION[uso.estacionEfectiva]}
                      {uso.sprays !== null ? ` · ${uso.sprays} ${uso.sprays === 1 ? 'spray' : 'sprays'}` : ''}
                      {uso.duracionPercibida ? ` · ${DURACION_LEGIBLE[uso.duracionPercibida]}` : ''}
                    </Text>
                    <Text style={texto.tenue}>
                      {uso.idoneidadDetalle.atemporal
                        ? `Contexto ${uso.idoneidadDetalle.contexto ? '✓' : '✗'} · momento y estación no cuentan`
                        : `Momento ${uso.idoneidadDetalle.momento ? '✓' : '✗'} · Contexto ${uso.idoneidadDetalle.contexto ? '✓' : '✗'} · Estación ${uso.idoneidadDetalle.estacion ? '✓' : '✗'}`}
                    </Text>
                    {uso.comentario ? <Parrafo>{uso.comentario}</Parrafo> : null}
                    <Boton
                      titulo="Completar o corregir"
                      variante="secundario"
                      alPulsar={() => router.push({ pathname: '/hoy/uso/[id]', params: { id: uso.id, fecha: uso.fecha } })}
                    />
                  </View>
                ) : null}
              </View>
            );
          })}
        </View>
      )}
      {quedan > 0 ? (
        <Boton
          titulo={quedan <= USOS_POR_TANDA ? `Ver los ${quedan} que faltan` : `Ver ${USOS_POR_TANDA} más (quedan ${quedan})`}
          variante="fantasma"
          alPulsar={() => setCuantos((n) => n + USOS_POR_TANDA)}
        />
      ) : null}
    </Bloque>
  );
}

/** Lo que se manda al compartir: nombre, marca y la piramide. */
function textoParaCompartir(f: FichaPerfume): string {
  const p = f.perfume;
  const lineas = [
    `${p.nombre} · ${p.marca}${p.concentracion ? ` (${p.concentracion})` : ''}${p.anioLanzamiento ? `, ${p.anioLanzamiento}` : ''}`,
    ...NIVELES.map(({ clave, titulo }) => {
      const delNivel = f.notas.filter((n) => n.nivel === clave).map((n) => n.nombre);
      return delNivel.length > 0 ? `${titulo}: ${delNivel.join(', ')}` : null;
    }),
    f.familias.length > 0 ? `Familias: ${f.familias.map((x) => x.nombre).join(', ')}` : null,
    p.valoracion ? `Mi valoración: ${p.valoracion}/5` : null,
  ];
  return lineas.filter(Boolean).join('\n');
}

const estilos = StyleSheet.create({
  raiz: { flex: 1, backgroundColor: color.fondo },
  relleno: { flex: 1, padding: espacio.l, backgroundColor: color.fondo },
  contenido: { padding: espacio.l, gap: espacio.xl, paddingBottom: espacio.xxl * 2 },
  cabecera: { flexDirection: 'row', gap: espacio.l, alignItems: 'flex-start' },
  botonFoto: {
    position: 'absolute',
    right: -6,
    bottom: -6,
    width: 28,
    height: 28,
    borderRadius: 14,
    backgroundColor: color.acento,
    alignItems: 'center',
    justifyContent: 'center',
  },
  etiquetas: { flexDirection: 'row', flexWrap: 'wrap', gap: espacio.s },
  pastilla: {
    minHeight: 40,
    paddingHorizontal: espacio.m,
    justifyContent: 'center',
    borderWidth: 1,
    borderColor: color.bordeControl,
  },
  lista: { borderTopWidth: StyleSheet.hairlineWidth, borderBottomWidth: StyleSheet.hairlineWidth, borderColor: color.borde },
  filaLista: { flexDirection: 'row', alignItems: 'center', gap: espacio.m, paddingVertical: espacio.m },
  conLinea: { borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: color.borde },
  nombrePerfume: { fontFamily: fuente.display, fontSize: 17, color: color.texto },
  tarjeta: {
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    padding: espacio.l,
    gap: espacio.m,
  },
  filaUso: { flexDirection: 'row', alignItems: 'center', gap: espacio.m, minHeight: TACTIL + 8, paddingVertical: espacio.s },
  insignia: { paddingHorizontal: espacio.s, paddingVertical: 2 },
  detalleUso: { gap: espacio.s, paddingBottom: espacio.m },
});
