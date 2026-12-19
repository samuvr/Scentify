/**
 * Buscar un sitio por su nombre (`GET /viaje/lugares`): para el destino del
 * viaje y para la ciudad cuando no hay permiso de ubicación. Las coordenadas
 * llegan ya redondeadas a ~1 km.
 */
import { useState } from 'react';
import { Keyboard, View } from 'react-native';
import { ErrorApi, esSinConexion } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { Boton, Campo, Parrafo } from '~/componentes/ui';
import { espacio } from '~/tema';
import { buscarLugares } from './datos';
import { Fila, Grupo } from './piezas';
import type { Lugar } from './tipos';

export function BuscadorLugar({
  etiqueta,
  placeholder,
  alElegir,
}: {
  etiqueta: string;
  placeholder: string;
  alElegir: (l: Lugar) => void;
}) {
  const [busqueda, setBusqueda] = useState('');
  const [lugares, setLugares] = useState<Lugar[] | null>(null);
  const [aviso, setAviso] = useState<string | null>(null);
  const [buscando, setBuscando] = useState(false);

  async function buscar() {
    const q = busqueda.trim();
    if (q.length < 2 || buscando) return;
    // El boton «Buscar» no quita el foco del campo (el lienzo deja pasar los
    // toques): sin esto el teclado tapa los resultados, que salen debajo.
    Keyboard.dismiss();
    setBuscando(true);
    setAviso(null);
    try {
      const encontrados = await buscarLugares(q);
      setLugares(encontrados);
      if (encontrados === null) setAviso('No se ha podido buscar ahora. Prueba más tarde.');
      else if (encontrados.length === 0) setAviso('No encuentro ese sitio. Prueba con el nombre de la ciudad.');
    } catch (e) {
      setLugares(null);
      setAviso(
        esSinConexion(e)
          ? 'Sin conexión: no se puede buscar ahora.'
          : e instanceof ErrorApi
            ? e.message
            : 'No se ha podido buscar.',
      );
    } finally {
      setBuscando(false);
    }
  }

  return (
    <View style={{ gap: espacio.m }}>
      <View style={{ flexDirection: 'row', gap: espacio.s, alignItems: 'flex-end' }}>
        <View style={{ flex: 1 }}>
          <Campo
            etiqueta={etiqueta}
            value={busqueda}
            onChangeText={setBusqueda}
            placeholder={placeholder}
            returnKeyType="search"
            autoCorrect={false}
            autoComplete="off"
            onSubmitEditing={() => void buscar()}
          />
        </View>
        <Boton
          titulo="Buscar"
          variante="secundario"
          cargando={buscando}
          desactivado={busqueda.trim().length < 2}
          alPulsar={() => void buscar()}
        />
      </View>
      {lugares && lugares.length > 0 ? (
        <Grupo titulo="Resultados">
          {lugares.map((l) => (
            <Fila
              key={`${l.lat},${l.lon},${l.etiqueta}`}
              titulo={l.etiqueta}
              accesorio="nada"
              alPulsar={() => {
                Keyboard.dismiss();
                haptico.exito();
                setLugares(null);
                setAviso(null);
                setBusqueda('');
                alElegir(l);
              }}
            />
          ))}
        </Grupo>
      ) : null}
      {aviso ? <Parrafo tenue>{aviso}</Parrafo> : null}
    </View>
  );
}
