/**
 * El perfume que se quiere no está en el catálogo: se rellena como al añadirlo
 * a la colección (con el prompt para la IA), pero solo se crea su ficha. Al
 * terminar se vuelve a la hoja del deseo, que la recoge (`recogerFicha`).
 */
import { router, Stack, useLocalSearchParams } from 'expo-router';
import { View } from 'react-native';
import { Boton, Cargando, ErrorConReintento } from '~/componentes/ui';
import { useVocabulario } from '~/pantallas/coleccion/datos';
import { FormularioPerfume, VALORES_VACIOS } from '~/pantallas/coleccion/Formulario';
import { TextoCabecera } from '~/pantallas/coleccion/piezas';
import { dejarFicha } from '~/pantallas/wishlist/datos';
import { color, espacio } from '~/tema';

export default function FichaNueva() {
  const p = useLocalSearchParams<{ nombre?: string; marca?: string }>();
  const vocabulario = useVocabulario();

  if (!vocabulario.data) {
    return (
      <View style={{ flex: 1, backgroundColor: color.fondo, padding: espacio.l, gap: espacio.l }}>
        <Stack.Screen
          options={{ headerLeft: () => <TextoCabecera titulo="Cancelar" alPulsar={() => router.back()} /> }}
        />
        {vocabulario.error && !vocabulario.isFetching ? (
          <>
            <ErrorConReintento error={vocabulario.error} alReintentar={() => void vocabulario.refetch()} />
            <Boton titulo="Cerrar" variante="fantasma" alPulsar={() => router.back()} />
          </>
        ) : (
          <Cargando />
        )}
      </View>
    );
  }

  return (
    <FormularioPerfume
      vocabulario={vocabulario.data}
      iniciales={{ ...VALORES_VACIOS, nombre: p.nombre ?? '', marca: p.marca ?? '' }}
      paraWishlist={(ficha, contextoIds) => {
        dejarFicha({ ficha, contextoIds });
        router.back();
      }}
    />
  );
}
