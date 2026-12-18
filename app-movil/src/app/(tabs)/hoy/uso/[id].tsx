/**
 * Hoja para completar o corregir un uso ya registrado: sprays, duracion,
 * valoracion y comentario (no tocan la idoneidad, que es historia). Cambiar
 * el perfume, el momento o el contexto es otro registro: abre la hoja de
 * registrar en modo «Ajustar», que lo sustituye de una vez.
 */
import { router, Stack, useLocalSearchParams } from 'expo-router';
import { useEffect, useState } from 'react';
import { KeyboardAvoidingView, Platform, Pressable, Text, View } from 'react-native';
import { esFechaIso } from '@/dominio/navegacion';
import { useQueryClient } from '@tanstack/react-query';
import { Boton, Campo, Cargando, Pantalla, Vacio } from '~/componentes/ui';
import { haptico } from '~/componentes/hapticos';
import { claves } from '~/datos/consultas';
import { color, espacio, fuente, texto } from '~/tema';
import { cerrarHoja } from '~/pantallas/hoy/cerrar';
import { avisarConAlerta } from '~/pantallas/hoy/acciones';
import { completarUso, useDia } from '~/pantallas/hoy/datos';
import { hoyDelMovil, textoMomento } from '~/pantallas/hoy/fechas';
import { InsigniaIdoneidad, SelectorDuracion, SelectorValoracion } from '~/pantallas/hoy/piezas';
import { preguntarYBorrar } from '~/pantallas/hoy/TarjetaUso';
import type { DatosHoy, DuracionPercibida, UsoRegistrado } from '~/pantallas/hoy/tipos';
import { HojaAcciones } from '~/pantallas/hoy/acciones';

export default function EditarUso() {
  const { id, fecha: crudo } = useLocalSearchParams<{ id: string; fecha?: string }>();
  const fecha = esFechaIso(crudo) ? crudo : hoyDelMovil();
  const cliente = useQueryClient();
  const dia = useDia(fecha);
  const deHoy = cliente.getQueryData<DatosHoy>(claves.hoy);
  const uso: UsoRegistrado | undefined =
    dia.data?.usos.find((u) => u.id === id) ?? (deHoy?.hoy === fecha ? deHoy.registrados.find((u) => u.id === id) : undefined);

  if (!uso) {
    return (
      <Pantalla bordes={[]}>
        {dia.isPending ? (
          <Cargando />
        ) : (
          <Vacio
            titulo="Ese registro ya no está"
            texto="Puede que se haya borrado desde otro sitio."
            accion={<Boton titulo="Cerrar" variante="secundario" alPulsar={() => cerrarHoja()} />}
          />
        )}
      </Pantalla>
    );
  }
  return <Formulario uso={uso} fecha={fecha} />;
}

function Formulario({ uso, fecha }: { uso: UsoRegistrado; fecha: string }) {
  const [sprays, setSprays] = useState(uso.sprays === null ? '' : String(uso.sprays));
  const [duracion, setDuracion] = useState<DuracionPercibida | null>(uso.duracionPercibida);
  const [valoracion, setValoracion] = useState<number | null>(uso.valoracionDia);
  const [comentario, setComentario] = useState(uso.comentario ?? '');
  const [guardando, setGuardando] = useState(false);

  // Si llega un cambio de fuera (otra pantalla, el aviso) antes de tocar nada.
  useEffect(() => setDuracion(uso.duracionPercibida), [uso.duracionPercibida]);
  useEffect(() => setValoracion(uso.valoracionDia), [uso.valoracionDia]);

  const spraysValidos = sprays === '' || (/^\d+$/.test(sprays) && Number(sprays) <= 100);

  async function guardar() {
    if (!spraysValidos || guardando) return;
    setGuardando(true);
    const r = await completarUso(uso.id, fecha, {
      sprays: sprays === '' ? null : Number(sprays),
      duracionPercibida: duracion,
      valoracionDia: valoracion,
      comentario: comentario.trim() || null,
    });
    setGuardando(false);
    if (!r.ok) {
      haptico.error();
      avisarConAlerta('No se ha podido guardar', r.mensaje);
      return;
    }
    haptico.exito();
    cerrarHoja();
  }

  function ajustar() {
    cerrarHoja();
    router.push({
      pathname: '/nuevo-uso',
      params: {
        reemplazar: uso.id,
        perfumeId: uso.perfumeId,
        fecha,
        momento: uso.momento,
        sprays: sprays === '' ? undefined : sprays,
        contextoNombre: uso.contexto,
        // Lo ya rellenado viaja con el: «Ajustar» sustituye el registro entero.
        duracion: duracion ?? undefined,
        valoracion: valoracion === null ? undefined : String(valoracion),
        comentario: comentario.trim() || undefined,
      },
    });
  }

  return (
    <KeyboardAvoidingView style={{ flex: 1 }} behavior={Platform.OS === 'ios' ? 'padding' : undefined}>
      <Stack.Screen
        options={{
          headerLeft: () => (
            <Pressable
              accessibilityRole="button"
              onPress={() => cerrarHoja()}
              hitSlop={6}
              style={{ minHeight: 44, justifyContent: 'center', paddingHorizontal: espacio.xs }}
            >
              <Text style={{ color: color.acento, fontSize: 17 }}>Cancelar</Text>
            </Pressable>
          ),
        }}
      />
      <Pantalla
        bordes={[]}
        pie={
          <Boton
            titulo="Guardar"
            cargando={guardando}
            desactivado={!spraysValidos}
            alPulsar={() => void guardar()}
          />
        }
      >
        <View style={{ gap: espacio.xs }}>
          <Text style={{ fontFamily: fuente.display, fontSize: 22, lineHeight: 28, color: color.texto }}>{uso.nombre}</Text>
          <Text style={texto.tenue}>
            {uso.marca} · {textoMomento(uso.momento)} · {uso.contexto}
          </Text>
          <View style={{ flexDirection: 'row', marginTop: espacio.xs }}>
            <InsigniaIdoneidad pct={uso.idoneidadPct} />
          </View>
        </View>

        <View style={{ gap: espacio.xs }}>
          <Text style={texto.tenue}>Valoración del día</Text>
          <SelectorValoracion valor={valoracion} alCambiar={setValoracion} />
        </View>
        <View style={{ gap: espacio.xs }}>
          <Text style={texto.tenue}>Duración percibida</Text>
          <SelectorDuracion valor={duracion} alCambiar={setDuracion} />
        </View>
        <Campo
          etiqueta="Sprays"
          value={sprays}
          onChangeText={(t) => setSprays(t.replace(/[^\d]/g, ''))}
          keyboardType="number-pad"
          inputMode="numeric"
          maxLength={3}
          placeholder="Sin indicar"
          error={spraysValidos ? null : 'Un número entero entre 0 y 100.'}
        />
        <Campo
          etiqueta="Comentario"
          value={comentario}
          onChangeText={setComentario}
          multiline
          maxLength={2000}
          placeholder="Cómo te ha sentado, qué te han dicho…"
          style={{ minHeight: 96, textAlignVertical: 'top' }}
        />
        <Text style={texto.tenue}>Deja un campo en blanco para quitarlo.</Text>

        <View style={{ gap: espacio.s }}>
          <Boton titulo="Cambiar perfume, momento o contexto" variante="secundario" alPulsar={ajustar} />
          <Boton
            titulo="Borrar este registro"
            variante="peligro"
            alPulsar={() => void preguntarYBorrar(uso, fecha).then((borrado) => borrado && cerrarHoja())}
          />
        </View>
      </Pantalla>
      <HojaAcciones />
    </KeyboardAvoidingView>
  );
}
