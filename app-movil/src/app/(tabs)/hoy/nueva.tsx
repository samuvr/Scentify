/**
 * «Nueva fragancia» desde Hoy o el calendario: lo que te pones ahora y aun no
 * esta en tu coleccion. Un frasco recien comprado, o un decant, una muestra o
 * el probador de una tienda. Se busca en el catalogo comun (que trae notas y
 * familias), con una foto o en internet con la IA, o se escribe a mano; se marca cuando te lo pondrias y, al
 * guardar, se pasa a registrar el uso. La ficha completa (foto, notas, IA) se
 * termina despues desde Colección.
 *
 * `?tipo=frasco|decant` elige de entrada (por defecto, decant), `?nombre=` lo
 * trae escrito desde el buscador y `?fecha=` es el dia que se registrara.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { keepPreviousData, useQuery } from '@tanstack/react-query';
import { router, Stack, useLocalSearchParams } from 'expo-router';
import { type ComponentRef, useEffect, useMemo, useRef, useState } from 'react';
import { ActivityIndicator, Pressable, ScrollView, StyleSheet, Text, TextInput, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { contextoParaMomento } from '@/dominio/contextos';
import { esFechaIso } from '@/dominio/navegacion';
import { normalizar } from '@/dominio/texto';
import { api, consulta as conConsulta, ErrorApi, get } from '~/api/cliente';
import { claves, clienteConsultas } from '~/datos/consultas';
import { Aviso, Boton, Campo, Chip, Etiqueta, FilaChips, FotoPerfume } from '~/componentes/ui';
import { haptico } from '~/componentes/hapticos';
import { color, espacio, fuente, TACTIL, texto } from '~/tema';
import { cerrarHoja } from '~/pantallas/hoy/cerrar';
import { abrirAcciones, HojaAcciones } from '~/pantallas/hoy/acciones';
import { EvitarTeclado } from '~/componentes/EvitarTeclado';
import { useHoy } from '~/pantallas/hoy/datos';
import { ESTACIONES, hoyDelMovil, momentoDelMovil, textoMomento } from '~/pantallas/hoy/fechas';
import { Segmentos } from '~/pantallas/hoy/piezas';
import { BuscarInfoIa, claveDePerfume } from '~/pantallas/ia/BuscarInfoIa';
import { useIa, type FichaDePrompt, type LecturaFoto } from '~/pantallas/ia/datos';
import { FotoIa } from '~/pantallas/ia/FotoIa';
import type { Estacion, FichaEncontrada, FichaParaAlta, Momento } from '~/pantallas/hoy/tipos';

type Tipo = 'decant' | 'frasco';

const MINIMO = 3;

function alternar<T>(lista: T[], valor: T): T[] {
  return lista.includes(valor) ? lista.filter((v) => v !== valor) : [...lista, valor];
}

export default function NuevaFragancia() {
  const p = useLocalSearchParams<{ tipo?: string; nombre?: string; fecha?: string }>();
  const fecha = esFechaIso(p.fecha) ? p.fecha : undefined;
  const hoy = useHoy();
  const datos = hoy.data;
  const refMarca = useRef<ComponentRef<typeof TextInput>>(null);

  const [tipo, setTipo] = useState<Tipo>(p.tipo === 'frasco' ? 'frasco' : 'decant');
  const [nombre, setNombre] = useState((p.nombre ?? '').slice(0, 200));
  const [marca, setMarca] = useState('');
  const [busqueda, setBusqueda] = useState(nombre.trim());
  const [ficha, setFicha] = useState<FichaParaAlta | null>(null);
  // El frasco propio de la ficha elegida, guardado al elegirla: al rellenar
  // el nombre cambia la busqueda y su resultado deja de estar a mano.
  const [miPerfumeDeFicha, setMiPerfumeDeFicha] = useState<string | null>(null);
  const [cargandoFicha, setCargandoFicha] = useState(false);
  const ia = useIa();
  // Al volver la foto se parte de lo escrito entonces, no al hacerla.
  const escrito = useRef({ nombre, marca });
  escrito.current = { nombre, marca };
  /** Lo leído en la foto, y lo que ha encontrado la IA para ese nombre y esa marca. */
  const [deFoto, setDeFoto] = useState<LecturaFoto | null>(null);
  const [descartadoIa, setDescartadoIa] = useState<string | null>(null);
  const [generada, setGenerada] = useState<{ clave: string; ficha: FichaDePrompt; llamadaIaId: string } | null>(null);
  const concentracionLeida = deFoto?.concentracion ?? null;
  const claveIa = claveDePerfume(nombre, marca, concentracionLeida);
  // Si se cambia el nombre después, lo encontrado era de otro perfume.
  const deIa = !ficha && generada?.clave === claveIa ? generada : null;
  const [momentos, setMomentos] = useState<Momento[]>([fecha && fecha !== hoyDelMovil() ? 'DIA' : momentoDelMovil()]);
  const [estaciones, setEstaciones] = useState<Estacion[]>([]);
  const [contextoIds, setContextoIds] = useState<string[]>([]);
  const [tocado, setTocado] = useState(false);
  const [guardando, setGuardando] = useState(false);
  const [error, setError] = useState<string | null>(null);

  // Lo de hoy como punto de partida: la estacion y el contexto de ahora.
  useEffect(() => {
    if (!datos || tocado) return;
    const m = momentos[0] ?? 'DIA';
    const ctx = contextoParaMomento(datos.contextos, m, datos.contextoPorMomento[m]);
    setContextoIds(ctx ? [ctx.id] : []);
    if (estaciones.length === 0) setEstaciones(datos.estacion.estaciones);
    // Solo al llegar los datos.
  }, [datos]);

  // Buscar en el catalogo mientras se escribe, con una pausa.
  useEffect(() => {
    const t = setTimeout(() => setBusqueda(nombre.trim()), 300);
    return () => clearTimeout(t);
  }, [nombre]);
  const catalogo = useQuery({
    queryKey: claves.catalogo(busqueda),
    queryFn: () => get<{ resultados: FichaEncontrada[] }>(`/catalogo${conConsulta({ q: busqueda })}`),
    enabled: !ficha && busqueda.length >= MINIMO,
    placeholderData: keepPreviousData,
  });

  async function elegirFicha(f: Pick<FichaEncontrada, 'id' | 'miPerfumeId'>) {
    haptico.seleccion();
    setCargandoFicha(true);
    setError(null);
    try {
      const { ficha: completa } = await get<{ ficha: FichaParaAlta }>(`/catalogo${conConsulta({ id: f.id })}`);
      setFicha(completa);
      setMiPerfumeDeFicha(f.miPerfumeId);
      setNombre(completa.nombre);
      setMarca(completa.marca);
      if (completa.momentos.length > 0) setMomentos(completa.momentos);
      if (completa.estaciones.length > 0) setEstaciones(completa.estaciones);
    } catch (e) {
      setError(e instanceof Error ? e.message : 'No se ha podido abrir la ficha.');
    } finally {
      setCargandoFicha(false);
    }
  }

  function usarLectura(l: LecturaFoto) {
    const n = l.nombre ?? escrito.current.nombre;
    const m = l.marca ?? escrito.current.marca;
    setNombre(n);
    setMarca(m);
    setDeFoto(l);
    setDescartadoIa(claveDePerfume(n, m, l.concentracion));
  }

  function aplicarIa(f: FichaDePrompt, llamadaIaId: string) {
    setGenerada({ clave: claveIa, ficha: f, llamadaIaId });
    setTocado(true);
    if (f.momentos.length > 0) setMomentos(f.momentos);
    if (f.estaciones.length > 0) setEstaciones(f.estaciones);
    if (f.contextoIds.length > 0) setContextoIds(f.contextoIds);
  }

  // ¿Ya lo tengo? Como frasco lo dice el catalogo; como decant, la coleccion.
  const yaComoFrasco = tipo === 'frasco' && ficha && miPerfumeDeFicha ? miPerfumeDeFicha : null;
  const yaComoDecant = useMemo(() => {
    if (tipo !== 'decant' || !datos || !nombre.trim() || !marca.trim()) return null;
    const clave = normalizar(`${nombre} ${marca}`);
    return datos.coleccion.find((x) => x.decant && x.clave === clave)?.id ?? null;
  }, [tipo, datos, nombre, marca]);
  const yaLoTengo = yaComoFrasco ?? yaComoDecant;

  const faltan = [
    !nombre.trim() ? 'el nombre' : null,
    !marca.trim() ? 'la marca' : null,
    momentos.length === 0 ? 'un momento' : null,
    estaciones.length === 0 ? 'una estación' : null,
    contextoIds.length === 0 ? 'un contexto' : null,
  ].filter(Boolean) as string[];

  function registrar(perfumeId: string) {
    cerrarHoja();
    router.push({ pathname: '/nuevo-uso', params: { perfumeId, fecha } });
  }

  async function guardar(confirmarDuplicado = false) {
    if (faltan.length > 0 || guardando) return;
    setGuardando(true);
    setError(null);
    try {
      const { id } = await api<{ id: string }>('POST', '/perfumes', {
        fichaId: ficha?.id ?? null,
        nombre: nombre.trim(),
        marca: marca.trim(),
        concentracion: ficha ? ficha.concentracion : (deIa?.ficha.concentracion ?? concentracionLeida),
        anioLanzamiento: ficha?.anioLanzamiento ?? deIa?.ficha.anio ?? null,
        fragranticaUrl: ficha?.fragranticaUrl ?? null,
        estado: tipo === 'frasco' ? 'LO_TENGO' : 'DECANT',
        notas: (ficha?.notas ?? deIa?.ficha.notas ?? []).map((n, orden) => ({ ...n, nombre: n.nombre.slice(0, 80), orden })),
        familiaIds: ficha?.familiaIds ?? deIa?.ficha.familiaIds ?? [],
        ...(deIa ? { llamadaIaId: deIa.llamadaIaId } : {}),
        ...(deIa && deIa.ficha.parecidos.length > 0 ? { parecidos: deIa.ficha.parecidos } : {}),
        contextoIds,
        estaciones,
        momentos,
        confirmarDuplicado,
      });
      haptico.exito();
      // La hoja de registrar espera a que la coleccion nueva traiga este.
      for (const k of ['hoy', 'perfumes', 'recomendacion', 'catalogo']) {
        void clienteConsultas.invalidateQueries({ queryKey: [k] });
      }
      registrar(id);
    } catch (e) {
      haptico.error();
      if (e instanceof ErrorApi && e.codigo === 'DUPLICADO') {
        const suyo = typeof e.extra.perfumeId === 'string' ? e.extra.perfumeId : null;
        abrirAcciones({
          titulo: 'Ya tienes este perfume',
          mensaje: e.message,
          opciones: [
            ...(suyo ? [{ texto: 'Registrar el uso del que tengo', accion: () => registrar(suyo) }] : []),
            { texto: 'Guardarlo igual', accion: () => void guardar(true) },
          ],
        });
      } else {
        setError(e instanceof Error ? e.message : 'No se ha podido guardar.');
      }
    } finally {
      setGuardando(false);
    }
  }

  const resultados = !ficha && busqueda.length >= MINIMO ? (catalogo.data?.resultados ?? []) : [];

  return (
    <EvitarTeclado style={{ backgroundColor: color.fondo }}>
      {(tecladoArriba) => (
        <>
          <Stack.Screen
            options={{
              headerLeft: () => (
                <Pressable accessibilityRole="button" onPress={() => cerrarHoja()} style={estilos.botonCabecera} hitSlop={6}>
                  <Text style={{ color: color.acento, fontSize: 17 }}>Cancelar</Text>
                </Pressable>
              ),
            }}
          />
          <ScrollView contentContainerStyle={estilos.contenido} keyboardShouldPersistTaps="handled" keyboardDismissMode="interactive">
            <Text style={texto.tenue}>
              Un frasco recién comprado, o un decant, una muestra o el probador de una tienda. Al guardarlo pasas a
              registrar el uso. Un decant te lo sugeriré hasta que se acabe.
            </Text>

            <Segmentos
              etiqueta="Qué es"
              valor={tipo}
              alCambiar={setTipo}
              opciones={[
                { valor: 'decant', texto: 'Decant o muestra' },
                { valor: 'frasco', texto: 'Frasco' },
              ]}
            />

            {ficha ? (
              <View style={estilos.tarjeta}>
                <FotoPerfume url={ficha.fotoUrl} nombre={ficha.nombre} tamano={64} />
                <View style={{ flex: 1, gap: 2 }}>
                  <Text style={estilos.nombre}>{ficha.nombre}</Text>
                  <Text style={texto.tenue}>
                    {[ficha.marca, ficha.concentracion, ficha.anioLanzamiento].filter(Boolean).join(' · ')}
                  </Text>
                  {ficha.notas.length > 0 ? (
                    <Text style={[texto.tenue, { fontSize: 13 }]} numberOfLines={2}>
                      {ficha.notas.map((n) => n.nombre).join(', ')}
                    </Text>
                  ) : null}
                </View>
                <Pressable
                  accessibilityRole="button"
                  accessibilityLabel="Quitar la ficha del catálogo"
                  onPress={() => {
                    haptico.seleccion();
                    setFicha(null);
                    setMiPerfumeDeFicha(null);
                  }}
                  style={estilos.quitar}
                >
                  <Ionicons name="close" size={22} color={color.textoTenue} />
                </Pressable>
              </View>
            ) : (
              <View style={{ gap: espacio.m }}>
                {ia.foto ? (
                  <FotoIa ocupado={cargandoFicha} elegir={(c) => void elegirFicha(c)} ninguno={usarLectura} />
                ) : null}
                <Campo
                  etiqueta="Nombre"
                  value={nombre}
                  onChangeText={setNombre}
                  placeholder="Busca en el catálogo o escríbelo"
                  autoCorrect={false}
                  // Con la foto delante, el teclado la taparía.
                  autoFocus={!nombre && !ia.foto}
                  maxLength={200}
                  returnKeyType="next"
                  submitBehavior="submit"
                  onSubmitEditing={() => refMarca.current?.focus()}
                />
                {cargandoFicha || (catalogo.isFetching && busqueda.length >= MINIMO && resultados.length === 0) ? (
                  <ActivityIndicator color={color.acento} accessibilityLabel="Buscando en el catálogo" />
                ) : null}
                {resultados.length > 0 ? (
                  <View style={{ gap: espacio.xs }}>
                    <Etiqueta>En el catálogo</Etiqueta>
                    <View style={estilos.lista}>
                      {resultados.map((r, i) => (
                        <Pressable
                          key={r.id}
                          accessibilityRole="button"
                          accessibilityLabel={`${r.nombre}, ${r.marca}`}
                          onPress={() => void elegirFicha(r)}
                          android_ripple={{ color: color.superficieAlta }}
                          style={({ pressed }) => [
                            estilos.fila,
                            i > 0 && estilos.separada,
                            pressed && { backgroundColor: color.superficieAlta },
                          ]}
                        >
                          <FotoPerfume url={r.fotoUrl} nombre={r.nombre} tamano={44} />
                          <View style={{ flex: 1, minWidth: 0 }}>
                            <Text style={estilos.nombreFila} numberOfLines={1}>
                              {r.nombre}
                            </Text>
                            <Text style={texto.tenue} numberOfLines={1}>
                              {[r.marca, r.concentracion].filter(Boolean).join(' · ')}
                              {r.miPerfumeId ? ' · ya lo tienes' : ''}
                            </Text>
                          </View>
                          <Ionicons name="chevron-forward" size={18} color={color.textoTenue} />
                        </Pressable>
                      ))}
                    </View>
                  </View>
                ) : busqueda.length >= MINIMO && catalogo.isError && !catalogo.isFetching ? (
                  <View style={{ gap: espacio.xs }}>
                    <Text style={texto.tenue}>No se ha podido buscar en el catálogo. Puedes escribir la marca y seguir.</Text>
                    <Pressable
                      accessibilityRole="button"
                      onPress={() => void catalogo.refetch()}
                      style={{ minHeight: TACTIL, justifyContent: 'center', alignSelf: 'flex-start' }}
                    >
                      <Text style={{ color: color.acento, fontWeight: '600', fontSize: 15 }}>Reintentar</Text>
                    </Pressable>
                  </View>
                ) : busqueda.length >= MINIMO && catalogo.fetchStatus === 'paused' && !catalogo.data ? (
                  <Text style={texto.tenue}>Sin conexión no se puede buscar en el catálogo: escribe la marca y sigue.</Text>
                ) : busqueda.length >= MINIMO && catalogo.isSuccess && !catalogo.isFetching ? (
                  <Text style={texto.tenue}>No está en el catálogo: escribe la marca y sigue.</Text>
                ) : null}
                <Campo
                  ref={refMarca}
                  etiqueta="Marca"
                  value={marca}
                  onChangeText={setMarca}
                  placeholder="Lattafa, Dior, Zara…"
                  autoCorrect={false}
                  maxLength={200}
                  returnKeyType="done"
                />
                {deIa ? (
                  <Aviso tipo="hecho">
                    {[
                      'Encontrado en internet.',
                      deIa.ficha.resumen,
                      deIa.ficha.notas.length > 0 ? `Notas: ${deIa.ficha.notas.map((n) => n.nombre).join(', ')}.` : null,
                    ]
                      .filter(Boolean)
                      .join(' ')}
                  </Aviso>
                ) : ia.ficha ? (
                  <BuscarInfoIa
                    nombre={nombre}
                    marca={marca}
                    concentracion={concentracionLeida}
                    deFoto={deFoto !== null}
                    sinCatalogo={descartadoIa === claveIa}
                    ocupado={cargandoFicha}
                    elegir={(c) => void elegirFicha(c)}
                    aplicar={aplicarIa}
                  />
                ) : null}
              </View>
            )}

            {yaLoTengo ? (
              <View style={{ gap: espacio.m }}>
                <Aviso>
                  {yaComoDecant ? 'Ya lo tienes en tus decants.' : 'Este perfume ya está en tu colección, como frasco.'}
                </Aviso>
                <Boton titulo="Registrar el uso" alPulsar={() => registrar(yaLoTengo)} />
              </View>
            ) : (
              <>
                <View style={{ gap: espacio.s }}>
                  <Etiqueta>¿Cuándo te lo pondrías?</Etiqueta>
                  <FilaChips>
                    {(['DIA', 'NOCHE'] as const).map((m) => (
                      <Chip
                        key={m}
                        titulo={textoMomento(m)}
                        activo={momentos.includes(m)}
                        alPulsar={() => {
                          setTocado(true);
                          setMomentos((l) => alternar(l, m));
                        }}
                      />
                    ))}
                  </FilaChips>
                </View>
                <View style={{ gap: espacio.s }}>
                  <Etiqueta>Estaciones</Etiqueta>
                  <FilaChips>
                    {ESTACIONES.map((e) => (
                      <Chip
                        key={e.valor}
                        titulo={e.texto}
                        activo={estaciones.includes(e.valor)}
                        alPulsar={() => {
                          setTocado(true);
                          setEstaciones((l) => alternar(l, e.valor));
                        }}
                      />
                    ))}
                  </FilaChips>
                </View>
                <View style={{ gap: espacio.s }}>
                  <Etiqueta>Contextos</Etiqueta>
                  <FilaChips>
                    {(datos?.contextos ?? []).map((c) => (
                      <Chip
                        key={c.id}
                        titulo={c.nombre}
                        activo={contextoIds.includes(c.id)}
                        alPulsar={() => {
                          setTocado(true);
                          setContextoIds((l) => alternar(l, c.id));
                        }}
                      />
                    ))}
                  </FilaChips>
                </View>
                <Text style={[texto.tenue, { fontSize: 13 }]}>
                  {deIa || ficha
                    ? 'La foto y el inventario se completan después desde Colección.'
                    : 'Las notas, la foto y el resto de la ficha se completan después desde Colección.'}
                </Text>
              </>
            )}
          </ScrollView>

          {yaLoTengo ? null : (
            // Margen medido en nativo: el de useSafeAreaInsets aqui es el de la
            // pestaña (incluye la barra) y el modal no la tiene.
            <SafeAreaView
              edges={{ bottom: tecladoArriba ? 'off' : 'maximum' }}
              style={[estilos.pie, { paddingBottom: espacio.l }]}
            >
              {error ? (
                <Text accessibilityRole="alert" style={[texto.tenue, { color: color.idNula }]}>
                  {error}
                </Text>
              ) : faltan.length > 0 && (nombre || marca) ? (
                <Text style={texto.tenue}>Falta {faltan.join(', ')}.</Text>
              ) : null}
              <Boton
                titulo="Guardar y registrar el uso"
                cargando={guardando}
                desactivado={faltan.length > 0}
                alPulsar={() => void guardar()}
              />
            </SafeAreaView>
          )}
          <HojaAcciones />
        </>
      )}
    </EvitarTeclado>
  );
}

const estilos = StyleSheet.create({
  botonCabecera: { minHeight: TACTIL - 4, justifyContent: 'center', paddingHorizontal: espacio.xs },
  contenido: { padding: espacio.l, gap: espacio.xl, paddingBottom: espacio.xxl },
  tarjeta: {
    flexDirection: 'row',
    gap: espacio.m,
    alignItems: 'flex-start',
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    padding: espacio.m,
  },
  nombre: { fontFamily: fuente.display, fontSize: 20, lineHeight: 25, color: color.texto },
  quitar: { width: TACTIL, height: TACTIL, alignItems: 'center', justifyContent: 'center', marginTop: -espacio.s, marginRight: -espacio.s },
  lista: { backgroundColor: color.superficie, borderWidth: StyleSheet.hairlineWidth, borderColor: color.borde },
  fila: { flexDirection: 'row', alignItems: 'center', gap: espacio.m, minHeight: TACTIL + 12, paddingHorizontal: espacio.m, paddingVertical: espacio.s },
  separada: { borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: color.borde },
  nombreFila: { fontFamily: fuente.display, fontSize: 16, lineHeight: 21, color: color.texto },
  pie: {
    padding: espacio.l,
    gap: espacio.s,
    borderTopWidth: StyleSheet.hairlineWidth,
    borderTopColor: color.borde,
    backgroundColor: color.fondo,
  },
});
