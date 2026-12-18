/**
 * Lo que estaba en la cola sin conexion y el servidor ha rechazado al
 * enviarlo: se dijo «se enviara al tener conexion», asi que hay que avisar.
 */
import { useEffect, useState } from 'react';
import { View } from 'react-native';
import { Aviso, Boton } from '~/componentes/ui';
import { escucharDescartados, olvidarDescartados, type Descartado } from '~/datos/cola';
import { espacio } from '~/tema';

export function Descartados() {
  const [descartados, setDescartados] = useState<Descartado[]>([]);
  useEffect(() => escucharDescartados(setDescartados), []);
  if (descartados.length === 0) return null;
  return (
    <View style={{ gap: espacio.s }}>
      {descartados.map((d) => (
        <Aviso key={d.id} tipo="error">
          No se ha podido guardar «{d.descripcion}»: {d.motivo}
        </Aviso>
      ))}
      <Boton titulo="Entendido" variante="fantasma" alPulsar={() => void olvidarDescartados(descartados.map((d) => d.id))} />
    </View>
  );
}
