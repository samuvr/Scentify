/**
 * El perfume que se quiere, buscado por su nombre en el catálogo. La marca,
 * las notas y la foto salen de su ficha; si no está, se crea.
 */
import Ionicons from '@expo/vector-icons/Ionicons';
import { router } from 'expo-router';
import { useEffect, useState } from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';
import { MINIMO_CARACTERES_BUSQUEDA } from '@/dominio/texto';
import { haptico } from '~/componentes/hapticos';
import { Boton, Campo, Cargando, ErrorConReintento, FotoPerfume } from '~/componentes/ui';
import { useCatalogo } from '~/pantallas/coleccion/datos';
import type { ResultadoCatalogo } from '~/pantallas/coleccion/tipos';
import { color, espacio, fuente, TACTIL, texto } from '~/tema';

export function BuscadorDeDeseo({
  inicial = '',
  marca,
  alElegir,
}: {
  inicial?: string;
  /** La marca que ya se sabe, por si hay que crear la ficha. */
  marca?: string;
  alElegir: (r: ResultadoCatalogo) => void;
}) {
  const [nombre, setNombre] = useState(inicial);
  const [buscado, setBuscado] = useState(inicial.trim());
  useEffect(() => {
    const espera = setTimeout(() => setBuscado(nombre.trim()), 250);
    return () => clearTimeout(espera);
  }, [nombre]);

  const catalogo = useCatalogo(buscado);
  const corto = buscado.length < MINIMO_CARACTERES_BUSQUEDA;
  const resultados = corto ? [] : (catalogo.data?.resultados ?? []);
  const buscando = !corto && (catalogo.isPending || catalogo.isPlaceholderData);

  return (
    <View style={{ gap: espacio.l }}>
      <Campo
        etiqueta="¿Qué perfume quieres?"
        value={nombre}
        onChangeText={setNombre}
        autoFocus
        autoCapitalize="words"
        // Nombres de perfume: el corrector los cambiaría por palabras del diccionario.
        autoCorrect={false}
        spellCheck={false}
        autoComplete="off"
        returnKeyType="search"
        placeholder="Escribe el nombre"
        accessibilityLabel="Nombre del perfume"
      />

      {catalogo.isError && !corto && resultados.length === 0 ? (
        <ErrorConReintento error={catalogo.error} alReintentar={() => void catalogo.refetch()} />
      ) : null}
      {buscando && resultados.length === 0 && !catalogo.isError ? <Cargando /> : null}

      {resultados.length > 0 ? (
        <View style={estilos.lista}>
          {resultados.map((r, i) => (
            <Pressable
              key={r.id}
              accessibilityRole="button"
              accessibilityLabel={`${r.nombre}, ${r.marca}${r.miPerfumeId ? '. Ya lo tienes' : ''}`}
              onPress={() => {
                haptico.seleccion();
                alElegir(r);
              }}
              android_ripple={{ color: color.superficieAlta }}
              style={({ pressed }) => [estilos.fila, i > 0 && estilos.conBorde, pressed && { opacity: 0.7 }]}
            >
              <FotoPerfume url={r.fotoUrl} nombre={r.nombre} tamano={42} alto={56} />
              <View style={{ flex: 1, gap: 2 }}>
                <Text style={estilos.nombre} numberOfLines={1}>
                  {r.nombre}
                </Text>
                <Text style={texto.tenue} numberOfLines={1}>
                  {[r.marca, r.concentracion, r.anioLanzamiento].filter(Boolean).join(' · ')}
                </Text>
              </View>
              {r.miPerfumeId ? <Text style={[texto.tenue, { fontSize: 13 }]}>Ya lo tienes</Text> : null}
              <Ionicons name="chevron-forward" size={18} color={color.textoTenue} />
            </Pressable>
          ))}
        </View>
      ) : null}

      {!corto && !buscando && catalogo.data ? (
        <View style={{ gap: espacio.m }}>
          <Text style={texto.tenue}>
            {resultados.length === 0
              ? `«${buscado}» todavía no está en Scentify. Añádelo con tu agente de IA y sigue desde ahí.`
              : '¿No es ninguno de estos?'}
          </Text>
          <Boton
            titulo={`Añadir «${buscado}» a Scentify`}
            variante={resultados.length === 0 ? 'primario' : 'secundario'}
            alPulsar={() =>
              router.push({ pathname: '/wishlist/ficha', params: { nombre: buscado, ...(marca ? { marca } : {}) } })
            }
          />
        </View>
      ) : null}
    </View>
  );
}

const estilos = StyleSheet.create({
  lista: { backgroundColor: color.superficie, borderWidth: StyleSheet.hairlineWidth, borderColor: color.borde },
  fila: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: espacio.m,
    minHeight: TACTIL + 20,
    paddingHorizontal: espacio.m,
    paddingVertical: espacio.s,
  },
  conBorde: { borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: color.borde },
  nombre: { fontFamily: fuente.display, fontSize: 17, color: color.texto },
});
