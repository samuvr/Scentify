/**
 * Tus datos (seccion 9): la colección y los usos en CSV y el JSON para
 * preguntar a una IA, a la hoja de compartir del sistema.
 */
import { useState } from 'react';
import { Platform } from 'react-native';
import { esSinConexion } from '~/api/cliente';
import { haptico } from '~/componentes/hapticos';
import { Aviso } from '~/componentes/ui';
import { exportar, type QueExportar } from '~/pantallas/tu/exportar';
import { Fila, Grupo, Lienzo } from '~/pantallas/tu/piezas';

export default function Datos() {
  const [ocupado, setOcupado] = useState<QueExportar | null>(null);
  const [aviso, setAviso] = useState<{ tipo: 'hecho' | 'error'; texto: string } | null>(null);

  async function descargar(que: QueExportar, titulo: string) {
    if (ocupado) return;
    setOcupado(que);
    setAviso(null);
    try {
      const nombre = await exportar(que, titulo);
      // En el movil, la hoja de compartir se resuelve igual si se cancela:
      // no hay exito que celebrar. En la web si hay una descarga hecha.
      if (Platform.OS === 'web') {
        haptico.exito();
        setAviso({ tipo: 'hecho', texto: `Descargado: ${nombre}` });
      }
    } catch (e) {
      haptico.error();
      setAviso({
        tipo: 'error',
        texto: esSinConexion(e)
          ? 'Sin conexión: hace falta red para exportar.'
          : e instanceof Error
            ? e.message
            : 'No se ha podido exportar.',
      });
    } finally {
      setOcupado(null);
    }
  }

  const fila = (que: QueExportar, titulo: string, subtitulo: string, icono: 'document-text-outline' | 'sparkles-outline') => (
    <Fila
      icono={icono}
      titulo={titulo}
      subtitulo={subtitulo}
      valor={ocupado === que ? 'Preparando…' : null}
      accesorio="nada"
      desactivada={ocupado !== null}
      alPulsar={() => void descargar(que, titulo)}
    />
  );

  return (
    <Lienzo>
      {aviso ? <Aviso tipo={aviso.tipo}>{aviso.texto}</Aviso> : null}

      <Grupo titulo="Exportar" pie="Tus datos son tuyos: llévatelos en CSV para abrirlos en cualquier hoja de cálculo.">
        {fila('coleccion', 'Colección en CSV', 'Todos tus perfumes con sus marcas', 'document-text-outline')}
        {fila('usos', 'Histórico de usos en CSV', 'Cada día que has apuntado', 'document-text-outline')}
      </Grupo>

      <Grupo
        titulo="Preguntar a una IA"
        pie="Tu colección con sus notas, tus marcas y cómo la usas, en un JSON pensado para adjuntarlo en Claude o cualquier otro asistente y preguntarle qué notas te faltan o qué ponerte."
      >
        {fila('ia', 'Exportar colección para IA', 'Un archivo JSON', 'sparkles-outline')}
      </Grupo>
    </Lienzo>
  );
}
