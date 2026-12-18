/**
 * «Un toque y listo»: la sugerencia del dia, repetir el de ayer, lo de siempre
 * y los usados hace poco. Un toque registra con el momento de ahora, el contexto habitual y
 * la media de sprays, y deja el aviso con «Deshacer» y «Ajustar». Mantener
 * pulsado abre la hoja de registrar con ese perfume, para cambiar algo antes.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { router } from 'expo-router';
import { useState } from 'react';
import { Alert, Platform, Pressable, StyleSheet, Text, View } from 'react-native';
import { admiteMomento, contextoParaMomento } from '@/dominio/contextos';
import { Etiqueta } from '~/componentes/ui';
import { haptico } from '~/componentes/hapticos';
import { color, espacio, fuente, TACTIL, texto } from '~/tema';
import { avisarConAlerta } from './acciones';
import { descartarSugerencia, registrarUso } from './datos';
import { textoMomento } from './fechas';
import type { ContextoHoy, DatosHoy, Momento, PerfumeBreve, UsoDeAyer, UsoHabitual } from './tipos';

/** Pregunta antes de registrar dos veces lo mismo el mismo dia. */
function confirmarRepetido(nombre: string, cuando: string): Promise<boolean> {
  const mensaje = `Ya tienes ${nombre} registrado ${cuando}.`;
  if (Platform.OS === 'web') return Promise.resolve(window.confirm(mensaje));
  return new Promise((resolver) =>
    Alert.alert(
      mensaje,
      undefined,
      [
        { text: 'Cancelar', style: 'cancel', onPress: () => resolver(false) },
        { text: 'Registrar otra vez', onPress: () => resolver(true) },
      ],
      { cancelable: true, onDismiss: () => resolver(false), userInterfaceStyle: 'dark' },
    ),
  );
}

export interface OpcionesToque {
  contextos: ContextoHoy[];
  fecha: string;
  yaRegistrados: Set<string>;
  /** «hoy» o «ese día». */
  cuando: string;
}

/**
 * Registro de un toque: nada que rellenar. Si ya estaba ese dia, pregunta.
 * Devuelve el error para enseñarlo, o null.
 */
export async function registrarDeUnToque(
  perfume: PerfumeBreve,
  momento: Momento,
  contextoId: string | null | undefined,
  o: OpcionesToque,
): Promise<void> {
  const contexto = o.contextos.find((c) => c.id === contextoId);
  if (!contexto) {
    avisarConAlerta('Elige un contexto', 'No hay ningún contexto para este momento.');
    return;
  }
  if (o.yaRegistrados.has(perfume.id) && !(await confirmarRepetido(perfume.nombre, o.cuando))) return;
  const r = await registrarUso({
    perfume,
    fecha: o.fecha,
    momento,
    contextoId: contexto.id,
    contexto: contexto.nombre,
    sprays: perfume.spraysHabituales ?? null,
  });
  if (!r.ok) avisarConAlerta('No se ha podido guardar', r.mensaje);
}

export const desdeAyer = (a: UsoDeAyer): PerfumeBreve => ({
  id: a.perfumeId,
  nombre: a.nombre,
  marca: a.marca,
  spraysHabituales: a.sprays,
});

/** El habitual no trae la marca: sale de la coleccion, si sigue ahi. */
export const desdeHabitual = (h: UsoHabitual, coleccion: readonly PerfumeBreve[]): PerfumeBreve => ({
  id: h.perfumeId,
  nombre: h.nombre,
  marca: coleccion.find((p) => p.id === h.perfumeId)?.marca ?? '',
  spraysHabituales: h.sprays,
});

export function abrirRegistro(params: {
  perfumeId?: string;
  fecha?: string;
  momento?: Momento;
  contextoId?: string;
  nombre?: string;
}) {
  router.push({ pathname: '/nuevo-uso', params });
}

export function AccesosRapidos({
  datos,
  fecha,
  momento,
  yaRegistrados,
  conSugerencia = true,
  conAyer = true,
  conHabitual = true,
  cuando = 'hoy',
}: {
  datos: Pick<
    DatosHoy,
    'contextos' | 'coleccion' | 'recientes' | 'ayer' | 'sugerencias' | 'contextoPorMomento' | 'habitual'
  >;
  fecha: string;
  momento: Momento;
  yaRegistrados: Set<string>;
  conSugerencia?: boolean;
  conAyer?: boolean;
  conHabitual?: boolean;
  cuando?: string;
}) {
  // Lo descartado con «Otro» en esta sesion. No vale un indice: al refrescar,
  // el servidor ya quita de `sugerencias` lo descartado hoy y la lista se mueve.
  const [descartados, setDescartados] = useState<ReadonlySet<string>>(() => new Set());
  const [ocupado, setOcupado] = useState(false);
  const ctxAhora = contextoParaMomento(datos.contextos, momento, datos.contextoPorMomento[momento]);
  const sugerencia = conSugerencia
    ? (datos.sugerencias.find((s) => !descartados.has(s.perfume.id)) ?? null)
    : null;
  const ayer = conAyer ? datos.ayer : null;
  // «Lo de siempre», con las mismas reglas que el boton del aviso: no si es el
  // de ayer (ya sale como «Repetir»). Tampoco si ya esta puesto hoy, ni si su
  // contexto ya no existe o no admite su momento (lo han cambiado en Ajustes).
  const candidatoHabitual = conHabitual ? (datos.habitual ?? null) : null;
  const ctxHabitual = candidatoHabitual
    ? datos.contextos.find((c) => c.id === candidatoHabitual.contextoId)
    : undefined;
  const habitual =
    candidatoHabitual &&
    candidatoHabitual.perfumeId !== ayer?.perfumeId &&
    // Si ya es la sugerencia del dia, una tarjeta basta.
    candidatoHabitual.perfumeId !== sugerencia?.perfume.id &&
    !yaRegistrados.has(candidatoHabitual.perfumeId) &&
    ctxHabitual &&
    admiteMomento(ctxHabitual, candidatoHabitual.momento)
      ? candidatoHabitual
      : null;
  const opciones: OpcionesToque = { contextos: datos.contextos, fecha, yaRegistrados, cuando };

  async function tocar(perfume: PerfumeBreve, m: Momento, ctx: string | null | undefined) {
    if (ocupado) return;
    haptico.toque();
    setOcupado(true);
    try {
      await registrarDeUnToque(perfume, m, ctx, opciones);
    } finally {
      setOcupado(false);
    }
  }

  // En un orden estable para que la mano aprenda donde esta cada uno, y sin
  // repetir lo que ya sale arriba.
  // El habitual recien registrado tampoco vuelve como chip: ya esta en
  // «Registrado hoy», y asi no salta de un sitio a otro al tocarlo.
  const habitualPuesto =
    candidatoHabitual && yaRegistrados.has(candidatoHabitual.perfumeId) ? candidatoHabitual.perfumeId : null;
  const deArriba = new Set(
    [ayer?.perfumeId, sugerencia?.perfume.id, habitual?.perfumeId, habitualPuesto].filter(Boolean),
  );
  const chips = [...datos.recientes]
    .filter((p) => !deArriba.has(p.id))
    .sort((a, b) => a.nombre.localeCompare(b.nombre, 'es'));
  if (!sugerencia && !ayer && !habitual && chips.length === 0) return null;

  const nombreCtx = (id: string) => datos.contextos.find((c) => c.id === id)?.nombre ?? '';
  const ayerDistinto =
    ayer && (ayer.momento !== momento || ayer.contextoId !== ctxAhora?.id)
      ? ` · ${textoMomento(ayer.momento)} · ${nombreCtx(ayer.contextoId)}`
      : '';
  // Como en «Repetir el de ayer»: se guarda con su momento y su contexto, y si
  // no son los de ahora se dice antes de pulsar.
  const habitualDistinto =
    habitual && (habitual.momento !== momento || habitual.contextoId !== ctxAhora?.id)
      ? ` · ${textoMomento(habitual.momento)} · ${ctxHabitual?.nombre ?? habitual.contexto}`
      : '';
  const marca = (id: string) => (yaRegistrados.has(id) ? ` ✓ ${cuando === 'hoy' ? 'hoy' : 'ya'}` : '');

  return (
    <View style={{ gap: espacio.m }}>
      <View style={estilos.cabecera}>
        <Etiqueta>Un toque y listo</Etiqueta>
        {/* Lo que se va a guardar, dicho antes de pulsar. */}
        <Text style={[texto.tenue, { fontSize: 13 }]}>
          {textoMomento(momento)}
          {ctxAhora ? ` · ${ctxAhora.nombre}` : ''}
        </Text>
      </View>

      {sugerencia ? (
        <View style={estilos.sugerencia}>
          <Pressable
            accessibilityRole="button"
            accessibilityLabel={`Registrar ${sugerencia.perfume.nombre}, la sugerencia de hoy`}
            disabled={ocupado}
            onPress={() => void tocar(sugerencia.perfume, momento, ctxAhora?.id)}
            onLongPress={() =>
              abrirRegistro({ perfumeId: sugerencia.perfume.id, fecha, momento, contextoId: ctxAhora?.id })
            }
            style={({ pressed }) => [estilos.sugerenciaToque, pressed && { opacity: 0.7 }]}
          >
            <View style={{ flexDirection: 'row', alignItems: 'center', gap: espacio.s }}>
              <Ionicons name="star" size={16} color={color.acento} />
              <Text style={estilos.nombre} numberOfLines={1}>
                {sugerencia.perfume.nombre}
                <Text style={[texto.tenue, { fontFamily: undefined }]}>{marca(sugerencia.perfume.id)}</Text>
              </Text>
            </View>
            <Text style={texto.tenue} numberOfLines={2}>
              {sugerencia.motivo}
            </Text>
          </Pressable>
          <Pressable
            accessibilityRole="button"
            accessibilityLabel={`Otro: descartar ${sugerencia.perfume.nombre} por hoy`}
            onPress={() => {
              haptico.seleccion();
              descartarSugerencia(sugerencia.perfume.id, ctxAhora?.id ?? null, momento);
              const id = sugerencia.perfume.id;
              setDescartados((d) => new Set([...d, id]));
            }}
            style={({ pressed }) => [estilos.otro, pressed && { opacity: 0.6 }]}
          >
            <Ionicons name="refresh" size={22} color={color.acento} />
          </Pressable>
        </View>
      ) : null}

      <View style={estilos.chips}>
        {ayer ? (
          <Pressable
            accessibilityRole="button"
            accessibilityLabel={`Repetir el de ayer: ${ayer.nombre}`}
            disabled={ocupado}
            onPress={() => void tocar(desdeAyer(ayer), ayer.momento, ayer.contextoId)}
            onLongPress={() =>
              abrirRegistro({ perfumeId: ayer.perfumeId, fecha, momento: ayer.momento, contextoId: ayer.contextoId })
            }
            style={({ pressed }) => [estilos.chip, estilos.chipAyer, pressed && { opacity: 0.7 }]}
          >
            <Ionicons name="repeat" size={16} color={color.acento} />
            <Text style={[estilos.textoChip, { color: color.acento }]}>{ayer.nombre}</Text>
            <Text style={[texto.tenue, { fontSize: 12 }]}>
              como ayer{ayerDistinto}
              {marca(ayer.perfumeId)}
            </Text>
          </Pressable>
        ) : null}
        {habitual ? (
          <Pressable
            accessibilityRole="button"
            accessibilityLabel={`Lo de siempre: ${habitual.nombre}`}
            disabled={ocupado}
            onPress={() => void tocar(desdeHabitual(habitual, datos.coleccion), habitual.momento, habitual.contextoId)}
            onLongPress={() =>
              abrirRegistro({
                perfumeId: habitual.perfumeId,
                fecha,
                momento: habitual.momento,
                contextoId: habitual.contextoId,
              })
            }
            style={({ pressed }) => [estilos.chip, estilos.chipAyer, pressed && { opacity: 0.7 }]}
          >
            <Ionicons name="infinite" size={18} color={color.acento} />
            <Text style={[estilos.textoChip, { color: color.acento }]}>{habitual.nombre}</Text>
            <Text style={[texto.tenue, { fontSize: 12 }]}>
              lo de siempre{habitualDistinto}
            </Text>
          </Pressable>
        ) : null}
        {chips.map((p) => (
          <Pressable
            key={p.id}
            accessibilityRole="button"
            accessibilityLabel={`Registrar ${p.nombre}`}
            disabled={ocupado}
            onPress={() => void tocar(p, momento, ctxAhora?.id)}
            onLongPress={() => abrirRegistro({ perfumeId: p.id, fecha, momento, contextoId: ctxAhora?.id })}
            style={({ pressed }) => [estilos.chip, pressed && { opacity: 0.7 }]}
          >
            <Text style={estilos.textoChip}>{p.nombre}</Text>
            {yaRegistrados.has(p.id) ? <Text style={[texto.tenue, { fontSize: 12 }]}>{marca(p.id).trim()}</Text> : null}
          </Pressable>
        ))}
      </View>
    </View>
  );
}

const estilos = StyleSheet.create({
  cabecera: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'baseline', gap: espacio.m },
  sugerencia: {
    flexDirection: 'row',
    alignItems: 'stretch',
    borderWidth: 1,
    borderColor: `${color.acento}99`,
    backgroundColor: color.superficie,
  },
  sugerenciaToque: { flex: 1, minHeight: TACTIL + 12, paddingHorizontal: espacio.l, paddingVertical: espacio.m, gap: 2 },
  nombre: { fontFamily: fuente.display, fontSize: 18, lineHeight: 23, color: color.texto, flexShrink: 1 },
  otro: {
    width: TACTIL + 8,
    alignItems: 'center',
    justifyContent: 'center',
    borderLeftWidth: 1,
    borderLeftColor: `${color.acento}4d`,
  },
  chips: { flexDirection: 'row', flexWrap: 'wrap', gap: espacio.s },
  chip: {
    minHeight: TACTIL,
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.s,
    paddingHorizontal: espacio.m,
    borderWidth: 1,
    borderColor: color.bordeControl,
    backgroundColor: color.superficie,
  },
  chipAyer: { borderColor: `${color.acento}99` },
  textoChip: { fontSize: 15, color: color.texto },
});
