/**
 * Un uso ya registrado, con el cierre del dia a un toque: la valoracion y la
 * duracion se guardan al tocarlas, sin boton Guardar (son los datos de los que
 * viven los promedios y la recomendacion). Lo demas —sprays, comentario,
 * borrar— va en el menu «…» o manteniendo pulsada la tarjeta.
 *
 * Se usa en Hoy y en el dia del calendario. Si el perfume es un decant,
 * pregunta ademas si se ha acabado.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import AsyncStorage from '@react-native-async-storage/async-storage';
import { router, type Href } from 'expo-router';
import { useEffect, useState } from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';
import { Boton } from '~/componentes/ui';
import { haptico } from '~/componentes/hapticos';
import { color, espacio, fuente, TACTIL, texto } from '~/tema';
import { abrirAcciones, avisarConAlerta, confirmar } from './acciones';
import { borrarUso, completarUso, marcarDecant } from './datos';
import { textoMomento } from './fechas';
import { DesgloseIdoneidad, InsigniaIdoneidad, SelectorDuracion, SelectorValoracion } from './piezas';
import type { DuracionPercibida, UsoRegistrado } from './tipos';

const claveDecant = (usoId: string) => `scentify.decant-sigue.${usoId}`;

export const abrirFicha = (perfumeId: string) => router.push(`/coleccion/${perfumeId}` as Href, { withAnchor: true });

export function abrirEdicion(uso: UsoRegistrado, fecha: string) {
  router.push({ pathname: '/hoy/uso/[id]', params: { id: uso.id, fecha } } as unknown as Href);
}

/** El menu de un uso: editar, ver la ficha, borrar. */
export function menuDeUso(uso: UsoRegistrado, fecha: string) {
  abrirAcciones({
    titulo: uso.nombre,
    opciones: [
      { texto: 'Editar detalles', accion: () => abrirEdicion(uso, fecha) },
      { texto: 'Ver ficha del perfume', accion: () => abrirFicha(uso.perfumeId) },
      {
        texto: 'Borrar registro',
        destructiva: true,
        accion: () => void preguntarYBorrar(uso, fecha),
      },
    ],
  });
}

export async function preguntarYBorrar(uso: UsoRegistrado, fecha: string): Promise<boolean> {
  const si = await confirmar('¿Borrar este registro?', `${uso.nombre} · ${textoMomento(uso.momento)} · ${uso.contexto}. No se puede deshacer.`, 'Borrar');
  if (!si) return false;
  const r = await borrarUso(uso.id, fecha);
  if (!r.ok) {
    avisarConAlerta('No se ha podido borrar', r.mensaje);
    return false;
  }
  haptico.exito();
  return true;
}

export function TarjetaUso({
  uso,
  fecha,
  preguntar,
}: {
  uso: UsoRegistrado;
  fecha: string;
  /** Si pregunta «¿Qué tal?» de entrada: por la noche, o llegando desde el aviso. */
  preguntar: boolean;
}) {
  const [abierto, setAbierto] = useState(preguntar);
  const [error, setError] = useState<string | null>(null);
  useEffect(() => {
    if (preguntar) setAbierto(true);
  }, [preguntar]);

  const completo = uso.valoracionDia !== null && uso.duracionPercibida !== null;

  async function guardar(campos: { valoracionDia?: number | null; duracionPercibida?: DuracionPercibida | null }) {
    setError(null);
    const r = await completarUso(uso.id, fecha, campos);
    if (!r.ok) {
      haptico.error();
      setError(r.mensaje);
    } else {
      const v = campos.valoracionDia !== undefined ? campos.valoracionDia : uso.valoracionDia;
      const d = campos.duracionPercibida !== undefined ? campos.duracionPercibida : uso.duracionPercibida;
      // El dia queda cerrado con las dos: se celebra con un toque.
      if (v !== null && d !== null) haptico.exito();
    }
  }

  const detalle = [
    uso.marca,
    textoMomento(uso.momento),
    uso.contexto,
    uso.sprays !== null ? `${uso.sprays} ${uso.sprays === 1 ? 'spray' : 'sprays'}` : null,
  ]
    .filter(Boolean)
    .join(' · ');

  return (
    <Pressable
      onLongPress={() => menuDeUso(uso, fecha)}
      delayLongPress={350}
      // Un Pressable es accesible por defecto y en iOS esconderia a VoiceOver
      // todo lo de dentro (estrellas, duracion, «…»). El menu ya tiene su boton.
      accessible={false}
      style={estilos.tarjeta}
    >
      <View style={estilos.cabecera}>
        <Pressable
          accessibilityRole="link"
          onPress={() => {
            haptico.seleccion();
            abrirFicha(uso.perfumeId);
          }}
          style={{ flex: 1, minWidth: 0, minHeight: TACTIL - 8, justifyContent: 'center' }}
        >
          <Text style={estilos.nombre} numberOfLines={2}>
            {uso.nombre}
          </Text>
          <Text style={texto.tenue} numberOfLines={2}>
            {detalle}
          </Text>
        </Pressable>
        <Pressable
          accessibilityRole="button"
          accessibilityLabel={`Opciones de ${uso.nombre}`}
          onPress={() => menuDeUso(uso, fecha)}
          hitSlop={4}
          style={({ pressed }) => [estilos.menu, pressed && { opacity: 0.5 }]}
        >
          <Ionicons name="ellipsis-horizontal" size={22} color={color.textoTenue} />
        </Pressable>
      </View>

      <View style={estilos.filaIdoneidad}>
        <InsigniaIdoneidad pct={uso.idoneidadPct} />
      </View>
      {/* El desglose solo cuando algo no encaja: es lo que hay que ver. */}
      {uso.idoneidadPct < 100 ? <DesgloseIdoneidad detalle={uso.idoneidadDetalle} /> : null}

      {uso.comentario ? (
        <Text style={[texto.tenue, { fontStyle: 'italic' }]} numberOfLines={3}>
          «{uso.comentario}»
        </Text>
      ) : null}

      <PreguntaDecant usoId={uso.id} perfumeId={uso.perfumeId} estado={uso.estadoPerfume} />

      {abierto ? (
        <View style={estilos.cierre}>
          <View style={{ gap: espacio.xs }}>
            <Text style={texto.tenue}>¿Qué tal?</Text>
            <SelectorValoracion valor={uso.valoracionDia} alCambiar={(v) => void guardar({ valoracionDia: v })} />
          </View>
          <View style={{ gap: espacio.xs }}>
            <Text style={texto.tenue}>¿Cuánto ha durado?</Text>
            <SelectorDuracion
              valor={uso.duracionPercibida}
              alCambiar={(d) => void guardar({ duracionPercibida: d })}
            />
          </View>
          {error ? (
            <Text accessibilityRole="alert" style={[texto.tenue, { color: color.idNula }]}>
              {error}
            </Text>
          ) : completo ? (
            <Text accessibilityLiveRegion="polite" style={[texto.tenue, { color: color.idTotal }]}>
              ✓ Día cerrado.
            </Text>
          ) : null}
        </View>
      ) : (
        <Pressable
          accessibilityRole="button"
          onPress={() => {
            haptico.seleccion();
            setAbierto(true);
          }}
          style={({ pressed }) => [estilos.enlace, pressed && { opacity: 0.6 }]}
        >
          <Ionicons name={completo ? 'create-outline' : 'star-outline'} size={18} color={color.acento} />
          <Text style={estilos.textoEnlace}>{completo ? 'Editar valoración' : '¿Qué tal? Valorar'}</Text>
        </Pressable>
      )}
    </Pressable>
  );
}

/**
 * «¿Se ha acabado el decant?». «Todavía no» solo esconde la pregunta de ese
 * uso en este movil: el siguiente uso volvera a preguntar.
 */
function PreguntaDecant({
  usoId,
  perfumeId,
  estado,
}: {
  usoId: string;
  perfumeId: string;
  estado: UsoRegistrado['estadoPerfume'];
}) {
  const [sigue, setSigue] = useState<boolean | null>(null);
  const [acabadoAqui, setAcabadoAqui] = useState(false);
  const [enviando, setEnviando] = useState(false);

  useEffect(() => {
    let vigente = true;
    AsyncStorage.getItem(claveDecant(usoId))
      .then((v) => vigente && setSigue(v === '1'))
      .catch(() => vigente && setSigue(false));
    return () => {
      vigente = false;
    };
  }, [usoId]);

  async function marcar(gastado: boolean) {
    setEnviando(true);
    const r = await marcarDecant(perfumeId, gastado);
    setEnviando(false);
    if (!r.ok) {
      haptico.error();
      avisarConAlerta('No se ha podido guardar', r.mensaje);
      return;
    }
    haptico.exito();
    setAcabadoAqui(gastado);
  }

  if (estado === 'DECANT_GASTADO') {
    if (!acabadoAqui) return null;
    return (
      <View style={[estilos.cierre, { flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between' }]}>
        <Text style={[texto.tenue, { flex: 1 }]}>Decant acabado: ya no te lo sugeriré.</Text>
        <Boton titulo="Deshacer" variante="fantasma" cargando={enviando} alPulsar={() => void marcar(false)} />
      </View>
    );
  }
  if (estado !== 'DECANT' || sigue !== false) return null;
  return (
    <View style={estilos.cierre}>
      <Text style={texto.tenue}>¿Se ha acabado el decant?</Text>
      <View style={{ flexDirection: 'row', gap: espacio.s }}>
        <Boton
          titulo="Se ha acabado"
          variante="secundario"
          cargando={enviando}
          style={{ flex: 1 }}
          alPulsar={() => void marcar(true)}
        />
        <Boton
          titulo="Todavía no"
          variante="fantasma"
          style={{ flex: 1 }}
          alPulsar={() => {
            setSigue(true);
            void AsyncStorage.setItem(claveDecant(usoId), '1');
          }}
        />
      </View>
    </View>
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
  cabecera: { flexDirection: 'row', alignItems: 'flex-start', gap: espacio.s },
  nombre: { fontFamily: fuente.display, fontSize: 19, lineHeight: 24, color: color.texto },
  menu: { width: TACTIL, height: TACTIL, alignItems: 'center', justifyContent: 'center', marginTop: -espacio.s, marginRight: -espacio.s },
  filaIdoneidad: { flexDirection: 'row' },
  cierre: {
    gap: espacio.m,
    borderTopWidth: StyleSheet.hairlineWidth,
    borderTopColor: color.borde,
    paddingTop: espacio.m,
  },
  enlace: { flexDirection: 'row', alignItems: 'center', gap: espacio.s, minHeight: TACTIL, alignSelf: 'flex-start' },
  textoEnlace: { fontSize: 15, fontWeight: '600', color: color.acento },
});
