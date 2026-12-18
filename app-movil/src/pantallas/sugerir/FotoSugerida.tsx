/**
 * La foto de un perfume. La propia del frasco se sirve por /api/v1 y pide el
 * token (la de la ficha y la de Fragrantica son publicas): aqui se le pone la
 * cabecera. Sin foto, o si no carga, el hueco con la inicial.
 */
import { Image } from 'expo-image';
import { useEffect, useState } from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { urlAbsoluta } from '~/api/cliente';
import { leerToken, tokenLeido } from '~/sesion/token';
import { color, fuente } from '~/tema';

export function FotoSugerida({ url, nombre, tamano }: { url: string | null | undefined; nombre: string; tamano: number }) {
  const conToken = !!url?.startsWith('/api/v1/');
  // El token se lee cuando haga falta, no solo en el primer render: la URL
  // protegida puede llegar despues (las fotos se piden tras las sugerencias).
  const [token, setToken] = useState<string | null | undefined>(() => tokenLeido());
  const [fallo, setFallo] = useState(false);

  useEffect(() => {
    if (!conToken || token !== undefined) return;
    let vivo = true;
    void leerToken().then((t) => vivo && setToken(t));
    return () => {
      vivo = false;
    };
  }, [conToken, token]);
  // Otra foto (u otra version, ?v=) merece otro intento.
  useEffect(() => setFallo(false), [url]);

  const absoluta = urlAbsoluta(url);
  const marco = { width: tamano, height: tamano };

  if (!absoluta || fallo || (conToken && token === undefined)) {
    return (
      <View style={[estilos.hueco, marco]} accessibilityElementsHidden importantForAccessibility="no-hide-descendants">
        {absoluta && !fallo ? null : (
          <Text style={[estilos.inicial, { fontSize: tamano * 0.4, lineHeight: tamano * 0.5 }]}>
            {nombre.trim().charAt(0).toUpperCase()}
          </Text>
        )}
      </View>
    );
  }

  return (
    <Image
      source={{ uri: absoluta, headers: token ? { authorization: `Bearer ${token}` } : undefined }}
      style={[marco, { backgroundColor: color.superficieAlta }]}
      contentFit="cover"
      transition={150}
      cachePolicy="disk"
      onError={() => setFallo(true)}
      accessibilityIgnoresInvertColors
    />
  );
}

const estilos = StyleSheet.create({
  hueco: {
    backgroundColor: color.superficieAlta,
    alignItems: 'center',
    justifyContent: 'center',
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
  },
  inicial: { fontFamily: fuente.display, color: color.textoTenue },
});
