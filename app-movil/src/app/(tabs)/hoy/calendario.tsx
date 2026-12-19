/**
 * Calendario: el mes de un vistazo, con cada dia marcado segun si tiene algun
 * perfume registrado. Lo que se busca aqui son los huecos —los dias que se
 * olvido apuntar— para entrar y registrarlos.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { router, useLocalSearchParams } from 'expo-router';
import { useState } from 'react';
import { ActivityIndicator, Pressable, StyleSheet, Text, View } from 'react-native';
import { DIAS_SEMANA, desplazarMes, esMesIso, fechaLarga, nombreMes, type DiaCalendario } from '@/dominio/calendario';
import { Cargando, Chip, ErrorConReintento } from '~/componentes/ui';
import { haptico } from '~/componentes/hapticos';
import { color, espacio, TACTIL, texto } from '~/tema';
import { useCalendario, useRefresco } from '~/pantallas/hoy/datos';
import { Desplazable } from '~/pantallas/hoy/Desplazable';
import { hoyDelMovil } from '~/pantallas/hoy/fechas';

// Con el dia de la semana y si es hoy: en la cuadricula solo se ve con el color.
function etiquetaDia(d: DiaCalendario): string {
  const dia = `${d.esHoy ? 'Hoy, ' : ''}${fechaLarga(d.fecha).replace(/ de \d{4}$/, '')}`;
  if (d.usos > 0) return `${dia}: ${d.usos} ${d.usos === 1 ? 'perfume' : 'perfumes'}`;
  return `${dia}: ${d.estado === 'FUTURO' ? 'todavía no ha llegado' : 'sin registrar'}`;
}

export default function Calendario() {
  const params = useLocalSearchParams<{ mes?: string }>();
  const mesDeHoy = hoyDelMovil().slice(0, 7);
  const [mes, setMes] = useState(esMesIso(params.mes) ? params.mes : mesDeHoy);
  const consulta = useCalendario(mes);
  const [refrescando, alRefrescar] = useRefresco(consulta.refetch);
  const datos = consulta.data;
  // Con el mes anterior aun pintado mientras llega el nuevo.
  const cambiando = consulta.isPlaceholderData;

  function irA(m: string) {
    haptico.seleccion();
    setMes(m);
  }

  const [anio] = mes.split('-');
  const mesActual = datos?.mesActual ?? mesDeHoy;

  return (
    <Desplazable alRefrescar={alRefrescar} refrescando={refrescando} conAviso={false}>
      <Text style={[texto.tenue, { marginTop: -espacio.s }]}>
        Pulsa un día para ver qué te pusiste o registrar lo que se te olvidó.
      </Text>

      <View style={{ gap: espacio.s }}>
        <View style={estilos.navegacion}>
          <Pressable
            accessibilityRole="button"
            accessibilityLabel="Mes anterior"
            onPress={() => irA(desplazarMes(mes, -1))}
            style={({ pressed }) => [estilos.flecha, pressed && { opacity: 0.5 }]}
          >
            <Ionicons name="chevron-back" size={26} color={color.acento} />
          </Pressable>
          <View style={{ flexDirection: 'row', alignItems: 'center', gap: espacio.s }}>
            <Text accessibilityRole="header" style={texto.subtitulo}>
              {nombreMes(mes)}
            </Text>
            {cambiando ? <ActivityIndicator size="small" color={color.acento} /> : null}
          </View>
          <Pressable
            accessibilityRole="button"
            accessibilityLabel="Mes siguiente"
            onPress={() => irA(desplazarMes(mes, 1))}
            style={({ pressed }) => [estilos.flecha, pressed && { opacity: 0.5 }]}
          >
            <Ionicons name="chevron-forward" size={26} color={color.acento} />
          </Pressable>
        </View>
        <View style={estilos.navegacion}>
          <Pressable
            accessibilityRole="button"
            accessibilityLabel={`Mismo mes de ${Number(anio) - 1}`}
            onPress={() => irA(desplazarMes(mes, -12))}
            style={estilos.anio}
          >
            <Text style={texto.tenue}>« {Number(anio) - 1}</Text>
          </Pressable>
          {mes !== mesActual ? <Chip titulo="Volver a hoy" alPulsar={() => setMes(mesActual)} /> : null}
          <Pressable
            accessibilityRole="button"
            accessibilityLabel={`Mismo mes de ${Number(anio) + 1}`}
            onPress={() => irA(desplazarMes(mes, 12))}
            style={[estilos.anio, { alignItems: 'flex-end' }]}
          >
            <Text style={texto.tenue}>{Number(anio) + 1} »</Text>
          </Pressable>
        </View>
      </View>

      {!datos ? (
        consulta.isError ? (
          <ErrorConReintento error={consulta.error} alReintentar={() => void consulta.refetch()} />
        ) : (
          <Cargando />
        )
      ) : (
        <>
          <View
            style={[estilos.cuadricula, cambiando && { opacity: 0.4 }]}
            accessibilityLabel={`Calendario de ${nombreMes(datos.mes)}`}
          >
            {DIAS_SEMANA.map((d) => (
              // Las iniciales sueltas («X») no dicen nada leidas; el dia ya va en cada celda.
              <View key={d} style={estilos.celda} accessibilityElementsHidden importantForAccessibility="no-hide-descendants">
                <Text maxFontSizeMultiplier={1.4} style={[texto.etiqueta, { textAlign: 'center' }]}>
                  {d}
                </Text>
              </View>
            ))}
            {Array.from({ length: Math.max(0, datos.diaSemanaInicial) }, (_, i) => (
              <View key={`hueco-${i}`} style={estilos.celda} />
            ))}
            {datos.dias.map((d) => (
              <View key={d.fecha} style={estilos.celda}>
                <Pressable
                  accessibilityRole="button"
                  accessibilityLabel={etiquetaDia(d)}
                  // Mientras llega el mes nuevo se ve el anterior: no se abre.
                  disabled={cambiando}
                  accessibilityState={{ disabled: cambiando }}
                  onPress={() => {
                    haptico.seleccion();
                    router.push({ pathname: '/hoy/dia/[fecha]', params: { fecha: d.fecha } });
                  }}
                  style={({ pressed }) => [
                    estilos.dia,
                    d.estado === 'REGISTRADO' && estilos.registrado,
                    d.estado === 'SIN_REGISTRO' && estilos.sinRegistro,
                    d.estado === 'FUTURO' && estilos.futuro,
                    d.esHoy && estilos.hoy,
                    pressed && { opacity: 0.6 },
                  ]}
                >
                  {/* La celda es cuadrada y fija: con letra muy grande el texto se saldria. */}
                  <Text
                    maxFontSizeMultiplier={1.4}
                    style={[
                      estilos.numero,
                      d.estado === 'FUTURO' && { color: color.textoTenue },
                      d.esHoy && { color: color.acento, fontWeight: '800' },
                    ]}
                  >
                    {d.dia}
                  </Text>
                  <Text maxFontSizeMultiplier={1.4} style={estilos.marca}>
                    {d.estado === 'REGISTRADO' ? (
                      <Text style={{ color: color.acento }}>{d.usos > 1 ? `●${d.usos}` : '●'}</Text>
                    ) : d.estado === 'SIN_REGISTRO' ? (
                      <Text style={{ color: color.idNula }}>○</Text>
                    ) : (
                      ' '
                    )}
                  </Text>
                </Pressable>
              </View>
            ))}
          </View>

          <View style={estilos.leyenda}>
            <Text style={texto.tenue}>
              <Text style={{ color: color.acento }}>● </Text>
              {datos.registrados} {datos.registrados === 1 ? 'día registrado' : 'días registrados'}
            </Text>
            <Text style={texto.tenue}>
              <Text style={{ color: color.idNula }}>○ </Text>
              {datos.sinRegistro} {datos.sinRegistro === 1 ? 'día sin registrar' : 'días sin registrar'}
            </Text>
          </View>
        </>
      )}
    </Desplazable>
  );
}

const estilos = StyleSheet.create({
  navegacion: { flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between' },
  flecha: { width: TACTIL, height: TACTIL, alignItems: 'center', justifyContent: 'center' },
  anio: { minHeight: TACTIL, minWidth: 72, justifyContent: 'center', paddingHorizontal: espacio.s },
  cuadricula: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    padding: espacio.xs,
  },
  celda: { width: `${100 / 7}%`, padding: 2 },
  dia: {
    aspectRatio: 1,
    minHeight: 44,
    alignItems: 'center',
    justifyContent: 'center',
    borderWidth: 1,
    borderColor: 'transparent',
  },
  registrado: { borderColor: `${color.acento}99`, backgroundColor: `${color.acento}26` },
  sinRegistro: { borderStyle: 'dashed', borderColor: `${color.idNula}b3` },
  futuro: { borderColor: `${color.borde}66` },
  hoy: { borderWidth: 2, borderColor: color.acento, borderStyle: 'solid' },
  numero: { fontSize: 15, fontWeight: '600', color: color.texto },
  marca: { fontSize: 10, lineHeight: 12 },
  leyenda: { flexDirection: 'row', flexWrap: 'wrap', gap: espacio.l },
});
