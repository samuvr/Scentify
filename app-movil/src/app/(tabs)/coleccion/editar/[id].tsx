/**
 * Edicion de un perfume (modal), con el mismo formulario que el alta. Con
 * `ia=1` abre con «Rellenar con IA» delante; con `comprado=1` (desde un
 * decant) pasa a frasco con la compra de hoy y el volumen por rellenar.
 */
import { router, Stack, useLocalSearchParams } from 'expo-router';
import { useEffect, useState } from 'react';
import { View } from 'react-native';
import { esUuid } from '@/dominio/navegacion';
import { Aviso, Boton, Cargando, ErrorConReintento } from '~/componentes/ui';
import { useFicha, useVocabulario } from '~/pantallas/coleccion/datos';
import { FormularioPerfume, type Valores } from '~/pantallas/coleccion/Formulario';
import { TextoCabecera } from '~/pantallas/coleccion/piezas';
import { esDecant, hoyIso } from '~/pantallas/coleccion/textos';
import { color, espacio } from '~/tema';

/** Con copia guardada, lo que se espera a la de ahora antes de abrir con la vieja. */
const ESPERA_MS = 6_000;

export default function EditarPerfume() {
  const { id, ia, comprado } = useLocalSearchParams<{ id: string; ia?: string; comprado?: string }>();
  const ficha = useFicha(esUuid(id) ? id : undefined);
  const vocabulario = useVocabulario();

  /**
   * El formulario se rellena una vez, al montarse, y guarda el perfume entero:
   * abierto con lo guardado en el movil, pisaria lo que se hubiera cambiado
   * desde la web. Se espera a lo de ahora; sin red, se abre con lo que hay y se
   * avisa. Una vez abierto ya no se quita, aunque se refresque por detras.
   */
  const [abierto, setAbierto] = useState<'al-dia' | 'guardado' | null>(null);
  const hayFicha = Boolean(ficha.data);
  const { isFetching } = ficha;
  // `isPaused`: ha fallado una vez y espera a tener red para repetir.
  const sinLoDeAhora = ficha.isError || ficha.isPaused;
  useEffect(() => {
    if (abierto || !hayFicha) return;
    if (!isFetching) {
      setAbierto(sinLoDeAhora ? 'guardado' : 'al-dia');
      return;
    }
    const temporizador = setTimeout(() => setAbierto('guardado'), ESPERA_MS);
    return () => clearTimeout(temporizador);
  }, [abierto, hayFicha, isFetching, sinLoDeAhora]);

  if (!ficha.data || !vocabulario.data || !abierto) {
    const fallo = (ficha.data ? null : ficha.error) ?? (vocabulario.data ? null : vocabulario.error);
    return (
      <View style={{ flex: 1, backgroundColor: color.fondo, padding: espacio.l, gap: espacio.l }}>
        <Stack.Screen
          options={{ title: 'Editar', headerLeft: () => <TextoCabecera titulo="Cancelar" alPulsar={() => router.back()} /> }}
        />
        {fallo || !esUuid(id) ? (
          <>
            <ErrorConReintento
              error={fallo ?? new Error('Ese perfume no está en tu colección.')}
              alReintentar={() => {
                void ficha.refetch();
                void vocabulario.refetch();
              }}
            />
            <Boton titulo="Cerrar" variante="fantasma" alPulsar={() => router.back()} />
          </>
        ) : (
          <Cargando />
        )}
      </View>
    );
  }

  const { perfume } = ficha.data;
  // «Lo he comprado»: los ml del decant no son los del frasco.
  const recienComprado = comprado === '1' && esDecant(perfume.estado);
  const iniciales: Valores = {
    nombre: perfume.nombre,
    marca: perfume.marca,
    concentracion: perfume.concentracion ?? '',
    anioLanzamiento: perfume.anioLanzamiento?.toString() ?? '',
    volumenMl: recienComprado ? '' : (perfume.volumenMl?.toString() ?? ''),
    fechaCompra: perfume.fechaCompra ?? (recienComprado ? hoyIso() : ''),
    estado: recienComprado ? 'LO_TENGO' : perfume.estado,
    valoracion: perfume.valoracion,
    notasPersonales: perfume.notasPersonales ?? '',
    fragranticaUrl: perfume.fragranticaUrl ?? '',
    notas: ficha.data.notas.map((n) => ({ nombre: n.nombre, nivel: n.nivel })),
    familiaIds: ficha.data.familias.map((f) => f.id),
    contextoIds: ficha.data.contextos,
    estaciones: ficha.data.estaciones,
    momentos: ficha.data.momentos,
  };

  return (
    <>
      <Stack.Screen options={{ title: recienComprado ? 'Lo he comprado' : `Editar` }} />
      {abierto === 'guardado' ? (
        <View style={{ backgroundColor: color.fondo, paddingHorizontal: espacio.l, paddingTop: espacio.s }}>
          <Aviso>Sin conexión: son los datos de la última vez. Si lo has cambiado en otro sitio, espera a tener red.</Aviso>
        </View>
      ) : null}
      <FormularioPerfume
        vocabulario={vocabulario.data}
        perfumeId={perfume.id}
        iniciales={iniciales}
        compartidaCon={ficha.data.compartidaCon}
        fichaEditable={ficha.data.fichaEditable}
        abrirConIa={ia === '1'}
        recienComprado={recienComprado}
        fotoActual={ficha.data.fotoUrl}
        fotoPropia={perfume.tieneFoto}
      />
    </>
  );
}
