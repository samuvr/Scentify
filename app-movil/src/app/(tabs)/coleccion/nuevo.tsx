/**
 * Alta de un perfume (modal). Llega vacia desde el «+», con la ficha ya
 * elegida desde el catalogo (`fichaId`), con el nombre de una busqueda, o
 * desde un deseo de la wishlist (`deseoId`, `nombre`, `marca`, `url`).
 * Con `tipo=decant` empieza como decant.
 */
import { useQuery } from '@tanstack/react-query';
import { router, Stack, useLocalSearchParams } from 'expo-router';
import { View } from 'react-native';
import { esUuid } from '@/dominio/navegacion';
import { Boton, Cargando, ErrorConReintento } from '~/componentes/ui';
import { fichaDelCatalogo, useVocabulario } from '~/pantallas/coleccion/datos';
import { FormularioPerfume, VALORES_VACIOS } from '~/pantallas/coleccion/Formulario';
import { TextoCabecera } from '~/pantallas/coleccion/piezas';
import { color, espacio } from '~/tema';

export default function NuevoPerfume() {
  const p = useLocalSearchParams<{
    tipo?: string;
    nombre?: string;
    marca?: string;
    fichaId?: string;
    deseoId?: string;
    url?: string;
  }>();
  const decant = p.tipo === 'decant';
  const fichaId = esUuid(p.fichaId) ? p.fichaId : undefined;
  const vocabulario = useVocabulario();
  const ficha = useQuery({
    queryKey: ['catalogo', 'ficha', fichaId ?? ''],
    queryFn: () => fichaDelCatalogo(fichaId!),
    enabled: Boolean(fichaId),
    staleTime: 5 * 60 * 1000,
  });

  const titulo = decant ? 'Añadir decant' : 'Añadir perfume';
  const fallo = vocabulario.error ?? ficha.error;
  if (!vocabulario.data || (fichaId && !ficha.data)) {
    return (
      <View style={{ flex: 1, backgroundColor: color.fondo, padding: espacio.l, gap: espacio.l }}>
        <Stack.Screen
          options={{ title: titulo, headerLeft: () => <TextoCabecera titulo="Cancelar" alPulsar={() => router.back()} /> }}
        />
        {fallo && !vocabulario.isFetching && !ficha.isFetching ? (
          <>
            <ErrorConReintento
              error={fallo}
              alReintentar={() => {
                void vocabulario.refetch();
                if (fichaId) void ficha.refetch();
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

  return (
    <>
      <Stack.Screen options={{ title: titulo }} />
      <FormularioPerfume
        vocabulario={vocabulario.data}
        iniciales={{
          ...VALORES_VACIOS,
          estado: decant ? 'DECANT' : 'LO_TENGO',
          nombre: p.nombre ?? '',
          marca: p.marca ?? '',
          fragranticaUrl: p.url ?? '',
        }}
        fichaInicial={ficha.data ?? null}
        deseoId={esUuid(p.deseoId) ? p.deseoId : undefined}
      />
    </>
  );
}
