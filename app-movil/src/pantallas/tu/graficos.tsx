/**
 * Indicadores, calendario de registros y propuestas de marcas: lo que pintan
 * Estadísticas y Análisis, con Views (sin librerias de graficos).
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { router } from 'expo-router';
import { useEffect, useRef, useState } from 'react';
import { Pressable, ScrollView, StyleSheet, Text, View, type ScrollViewInstance } from 'react-native';
import { explicarPropuesta, nombreDeValor } from '@/dominio/recategorizacion';
import { haptico } from '~/componentes/hapticos';
import { Boton } from '~/componentes/ui';
import { color, espacio, fuente, TACTIL, texto } from '~/tema';
import { avisarConAlerta, mensajeDeEscritura } from './acciones';
import { ajustarMarca } from './datos';
import { fechaConDia, sumarDias } from './fechas';
import type { Comparacion, Propuesta } from './tipos';

/* ------------------------------------------------------------ indicador */

export function Indicador({
  titulo,
  comparacion,
  formato = 'entero',
  destacado = false,
  explicacion,
}: {
  titulo: string;
  comparacion: Comparacion;
  formato?: 'entero' | 'pct' | 'ratio';
  destacado?: boolean;
  /** Lo que abre el «?»: qué es y cómo se calcula. */
  explicacion: { titulo: string; parrafos: string[] };
}) {
  const mostrar = (v: number) =>
    formato === 'pct' ? `${v} %` : formato === 'ratio' ? v.toFixed(2).replace('.', ',') : String(v);
  const sube = comparacion.diferencia > 0;
  const baja = comparacion.diferencia < 0;
  const tono = sube ? color.idTotal : baja ? color.idNula : color.textoTenue;
  const cambio = `${sube ? '▲' : baja ? '▼' : '='} ${mostrar(Math.abs(comparacion.diferencia))}${
    comparacion.variacionPct !== null ? ` (${comparacion.variacionPct} %)` : ''
  }`;
  return (
    <View style={[estilos.indicador, destacado && estilos.destacado]}>
      {/* Fuera del bloque accesible: dentro, el lector de pantalla no lo encontraría. */}
      <Pressable
        accessibilityRole="button"
        accessibilityLabel={`Qué es ${titulo.toLowerCase()} y cómo se calcula`}
        onPress={() => {
          haptico.seleccion();
          avisarConAlerta(explicacion.titulo, explicacion.parrafos.join('\n\n'));
        }}
        style={({ pressed }) => [estilos.ayuda, pressed && { opacity: 0.6 }]}
      >
        <Ionicons name="help-circle-outline" size={20} color={color.textoTenue} />
      </Pressable>
      <View
        style={{ gap: espacio.xs }}
        accessible
        accessibilityLabel={`${titulo}: ${mostrar(comparacion.actual)}. ${
          sube ? 'Sube' : baja ? 'Baja' : 'Igual'
        } ${mostrar(Math.abs(comparacion.diferencia))} respecto al periodo anterior.`}
      >
        <Text
          style={[texto.tenue, { fontSize: 13, marginRight: 26, minHeight: destacado ? undefined : 36 }]}
          numberOfLines={2}
        >
          {titulo}
        </Text>
        <Text
          style={{
            fontFamily: fuente.display,
            fontSize: destacado ? 48 : 26,
            lineHeight: destacado ? 54 : 32,
            color: destacado ? color.acento : color.texto,
          }}
          adjustsFontSizeToFit
          numberOfLines={1}
        >
          {mostrar(comparacion.actual)}
        </Text>
        <Text style={{ fontSize: 12, lineHeight: 16, color: tono }} numberOfLines={2}>
          {cambio}
          <Text style={{ color: color.textoTenue }}> vs. anterior</Text>
        </Text>
      </View>
    </View>
  );
}

/** Tres numeros pequeños en fila (sprays, duracion, valoracion). */
export function Cifras({ datos }: { datos: { etiqueta: string; valor: string }[] }) {
  return (
    <View style={{ flexDirection: 'row', gap: espacio.s }}>
      {datos.map((d) => (
        <View key={d.etiqueta} style={estilos.cifra} accessible accessibilityLabel={`${d.etiqueta}: ${d.valor}`}>
          <Text style={[texto.etiqueta, { fontSize: 11 }]}>{d.etiqueta}</Text>
          <Text style={[texto.cuerpo, { fontWeight: '600' }]} numberOfLines={1} adjustsFontSizeToFit>
            {d.valor}
          </Text>
        </View>
      ))}
    </View>
  );
}

/* --------------------------------------------------------------- heatmap */

const CELDA = 13;
const HUECO = 3;

/**
 * Calendario de contribuciones: semanas en columnas, empezando en lunes, en
 * scroll horizontal que arranca al final (lo mas reciente).
 */
export function Heatmap({ desde, hasta, registros }: { desde: string; hasta: string; registros: Record<string, number> }) {
  const scroll = useRef<ScrollViewInstance>(null);
  const inicio = Date.parse(`${desde}T00:00:00Z`);
  const lunes = sumarDias(desde, -((new Date(inicio).getUTCDay() + 6) % 7));
  const semanas: string[][] = [];
  for (let f = lunes; f <= hasta; f = sumarDias(f, 7)) {
    semanas.push(Array.from({ length: 7 }, (_, d) => sumarDias(f, d)));
  }
  const maximo = Math.max(1, ...Object.values(registros));
  const tono = (n: number) => {
    if (n === 0) return color.superficieAlta;
    const i = n / maximo;
    return i > 0.66 ? color.acento : i > 0.33 ? 'rgba(214,164,94,0.7)' : 'rgba(214,164,94,0.4)';
  };
  const dias = Object.values(registros).filter((n) => n > 0).length;
  return (
    <View style={{ gap: espacio.s }}>
      <ScrollView
        ref={scroll}
        horizontal
        showsHorizontalScrollIndicator={false}
        onContentSizeChange={() => scroll.current?.scrollToEnd({ animated: false })}
        accessible
        accessibilityLabel={`${dias} ${dias === 1 ? 'día' : 'días'} con registro entre ${fechaConDia(desde)} y ${fechaConDia(hasta)}`}
      >
        <View style={{ flexDirection: 'row', gap: HUECO }}>
          {semanas.map((semana) => (
            <View key={semana[0]} style={{ gap: HUECO }}>
              {semana.map((f) => (
                <View
                  key={f}
                  style={{
                    width: CELDA,
                    height: CELDA,
                    backgroundColor: f > hasta || f < desde ? 'transparent' : tono(registros[f] ?? 0),
                  }}
                />
              ))}
            </View>
          ))}
        </View>
      </ScrollView>
      <Text style={[texto.tenue, { fontSize: 13 }]}>
        {dias} {dias === 1 ? 'día' : 'días'} con registro en el periodo.
      </Text>
    </View>
  );
}

/* -------------------------------------------------------------- propuesta */

/**
 * Una propuesta de marca con su evidencia y dos botones: aplicarla o
 * apartarla («Fue casualidad»). Al terminar, la lista se refresca sola.
 */
export function TarjetaPropuesta({
  propuesta,
  contextos,
  prefijo,
}: {
  propuesta: Propuesta & { explicacion?: string; nombreValor?: string };
  contextos: { id: string; nombre: string }[];
  /** Lo que va delante del texto, normalmente el nombre del perfume. */
  prefijo?: string;
}) {
  const [ocupado, setOcupado] = useState<'aplicar' | 'rechazar' | null>(null);
  const [hecho, setHecho] = useState(false);
  const montado = useRef(true);
  useEffect(
    () => () => {
      montado.current = false;
    },
    [],
  );

  const valor =
    propuesta.nombreValor ??
    nombreDeValor(propuesta.eje, propuesta.valor, (id) => contextos.find((c) => c.id === id)?.nombre ?? '—');
  const frase = propuesta.explicacion ?? explicarPropuesta(propuesta, valor);

  async function hacer(tipo: 'aplicar' | 'rechazar') {
    setOcupado(tipo);
    try {
      await ajustarMarca(propuesta.perfumeId, propuesta.eje, propuesta.valor, tipo === 'aplicar' ? propuesta.accion : 'rechazar');
      haptico.exito();
      if (montado.current) setHecho(true);
    } catch (e) {
      haptico.error();
      avisarConAlerta('No se ha podido guardar', mensajeDeEscritura(e, 'Inténtalo de nuevo.'));
    } finally {
      if (montado.current) setOcupado(null);
    }
  }

  return (
    <View style={[estilos.tarjeta, hecho && { opacity: 0.5 }]}>
      <Text style={texto.cuerpo}>
        {prefijo ? (
          <Text style={{ fontFamily: fuente.display, color: color.acentoTenue }}>
            {prefijo}
            {': '}
          </Text>
        ) : null}
        {frase}
      </Text>
      {prefijo ? (
        // El enlace a la ficha, fuera del parrafo: un texto anidado solo se
        // puede tocar en sus letras (22 pt) y no admite hitSlop.
        <Pressable
          accessibilityRole="link"
          accessibilityLabel={`Ver ficha de ${prefijo}`}
          onPress={() => router.push(`/coleccion/${propuesta.perfumeId}`, { withAnchor: true })}
          style={({ pressed }) => [estilos.enlaceFicha, pressed && { opacity: 0.6 }]}
        >
          <Text style={{ color: color.acento, fontSize: 15, fontWeight: '600' }}>Ver ficha</Text>
        </Pressable>
      ) : null}
      {hecho ? (
        <Text style={[texto.tenue, { color: color.idTotal }]}>Hecho.</Text>
      ) : (
        <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: espacio.s }}>
          <Boton
            titulo={propuesta.accion === 'añadir' ? `Añadir ${valor}` : `Quitar ${valor}`}
            variante="secundario"
            cargando={ocupado === 'aplicar'}
            desactivado={ocupado !== null}
            alPulsar={() => void hacer('aplicar')}
          />
          <Boton
            titulo={propuesta.accion === 'añadir' ? 'Fue casualidad' : 'Déjalo así'}
            variante="fantasma"
            cargando={ocupado === 'rechazar'}
            desactivado={ocupado !== null}
            alPulsar={() => void hacer('rechazar')}
          />
        </View>
      )}
    </View>
  );
}

const estilos = StyleSheet.create({
  enlaceFicha: { minHeight: TACTIL, alignSelf: 'flex-start', justifyContent: 'center' },
  indicador: {
    flex: 1,
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    padding: espacio.m,
  },
  // 44 de zona táctil con el icono en la esquina de la tarjeta.
  ayuda: {
    position: 'absolute',
    top: 0,
    right: 0,
    zIndex: 1,
    width: 44,
    height: 44,
    alignItems: 'center',
    justifyContent: 'center',
  },
  destacado: { borderColor: color.acento, padding: espacio.l },
  cifra: { flex: 1, backgroundColor: color.superficieAlta, paddingHorizontal: espacio.m, paddingVertical: espacio.s, gap: 2 },
  tarjeta: {
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    padding: espacio.l,
    gap: espacio.m,
  },
});
