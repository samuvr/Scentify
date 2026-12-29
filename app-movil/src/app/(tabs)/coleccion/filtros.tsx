/**
 * Hoja de filtros y orden. Cada cambio se aplica al momento (la lista de
 * detras ya se ve filtrada); «Ver resultados» solo cierra la hoja.
 */
import { router } from 'expo-router';
import type { ReactNode } from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import { admiteMomento, momentosDe } from '@/dominio/contextos';
import { sentidoPorDefecto, type OrdenColeccion } from '@/dominio/orden-coleccion';
import { CabeceraHoja } from '~/componentes/CabeceraHoja';
import { Boton, Chip, FilaChips, Parrafo } from '~/componentes/ui';
import { useColeccion, useVocabulario } from '~/pantallas/coleccion/datos';
import {
  cambiarFiltros,
  cuadrarContextoYMomento,
  cuantosFiltros,
  leerFiltros,
  limpiarFiltros,
  TEXTO_ORDEN,
  TEXTO_SENTIDO,
  useFiltros,
  type Filtros,
} from '~/pantallas/coleccion/filtros';
import { FilaInterruptor, Grupo, TextoCabecera } from '~/pantallas/coleccion/piezas';
import { ESTACIONES, NOMBRE_ESTACION, NOMBRE_MOMENTO } from '~/pantallas/coleccion/textos';
import type { EstadoPerfume, Momento } from '~/pantallas/coleccion/tipos';
import { color, espacio, texto } from '~/tema';

export default function HojaFiltros() {
  const filtros = useFiltros();
  const vocabulario = useVocabulario().data;
  const lista = useColeccion(filtros);
  const decants = filtros.tipo === 'decants';
  const contextos = vocabulario?.contextos ?? [];
  const contextoElegido = contextos.find((c) => c.id === filtros.contexto);
  const sentido = filtros.dir ?? sentidoPorDefecto(filtros.orden);
  const cuantos = lista.data?.perfumes.length;

  const estados: { valor: EstadoPerfume; texto: string }[] = decants
    ? [
        { valor: 'DECANT', texto: 'En uso' },
        { valor: 'DECANT_GASTADO', texto: 'Gastados' },
      ]
    : [
        { valor: 'LO_TENGO', texto: 'Lo tengo' },
        { valor: 'LO_TUVE', texto: 'Lo tuve' },
      ];

  /** Un toque elige; otro sobre el mismo lo quita. */
  const alternar = <K extends 'estado' | 'marca' | 'familia' | 'estacion' | 'valoracion'>(clave: K, valor: Filtros[K]) =>
    cambiarFiltros({ [clave]: leerFiltros()[clave] === valor ? undefined : valor } as Partial<Filtros>);

  const elegirContexto = (id: string) => {
    const f = leerFiltros();
    cambiarFiltros(cuadrarContextoYMomento({ ...f, contexto: f.contexto === id ? undefined : id }, contextos, 'contexto'));
  };
  const elegirMomento = (m: Momento) => {
    const f = leerFiltros();
    cambiarFiltros(cuadrarContextoYMomento({ ...f, momento: f.momento === m ? undefined : m }, contextos, 'momento'));
  };

  return (
    <View style={{ flex: 1, backgroundColor: color.fondo }}>
      <CabeceraHoja
        titulo="Filtros y orden"
        izquierda={cuantosFiltros(filtros) > 0 ? <TextoCabecera titulo="Limpiar" alPulsar={limpiarFiltros} /> : null}
        derecha={<TextoCabecera titulo="Listo" fuerte alPulsar={() => router.back()} />}
      />
      <ScrollView contentContainerStyle={estilos.contenido} contentInsetAdjustmentBehavior="automatic">
        <Seccion titulo="Ordenar por">
          <FilaChips>
            {(Object.keys(TEXTO_ORDEN) as OrdenColeccion[]).map((o) => (
              <Chip
                key={o}
                titulo={TEXTO_ORDEN[o]}
                activo={filtros.orden === o}
                alPulsar={() => cambiarFiltros({ orden: o, dir: undefined })}
              />
            ))}
          </FilaChips>
          <FilaChips>
            {(['asc', 'desc'] as const).map((d) => (
              <Chip
                key={d}
                titulo={TEXTO_SENTIDO[filtros.orden][d]}
                activo={sentido === d}
                alPulsar={() => cambiarFiltros({ dir: d })}
              />
            ))}
          </FilaChips>
        </Seccion>

        <Seccion titulo="Estado">
          <FilaChips>
            {estados.map((e) => (
              <Chip key={e.valor} titulo={e.texto} activo={filtros.estado === e.valor} alPulsar={() => alternar('estado', e.valor)} />
            ))}
          </FilaChips>
        </Seccion>

        <Seccion titulo="Estación">
          <FilaChips>
            {ESTACIONES.map((e) => (
              <Chip key={e} titulo={NOMBRE_ESTACION[e]} activo={filtros.estacion === e} alPulsar={() => alternar('estacion', e)} />
            ))}
          </FilaChips>
        </Seccion>

        <Seccion titulo="Momento">
          <FilaChips>
            {(contextoElegido ? momentosDe(contextoElegido) : (['DIA', 'NOCHE'] as const)).map((m) => (
              <Chip key={m} titulo={NOMBRE_MOMENTO[m]} activo={filtros.momento === m} alPulsar={() => elegirMomento(m)} />
            ))}
          </FilaChips>
        </Seccion>

        {contextos.length > 0 ? (
          <Seccion titulo="Contexto">
            <FilaChips>
              {contextos
                .filter((c) => !filtros.momento || admiteMomento(c, filtros.momento))
                .map((c) => (
                  <Chip key={c.id} titulo={c.nombre} activo={filtros.contexto === c.id} alPulsar={() => elegirContexto(c.id)} />
                ))}
            </FilaChips>
          </Seccion>
        ) : null}

        <Seccion titulo="Valoración mínima">
          <FilaChips>
            {[1, 2, 3, 4, 5].map((n) => (
              <Chip key={n} titulo={`★ ${n}${n < 5 ? '+' : ''}`} activo={filtros.valoracion === n} alPulsar={() => alternar('valoracion', n)} />
            ))}
          </FilaChips>
        </Seccion>

        {vocabulario && vocabulario.marcas.length > 0 ? (
          <Seccion titulo="Marca">
            <FilaChips>
              {vocabulario.marcas.map((m) => (
                <Chip key={m} titulo={m} activo={filtros.marca === m} alPulsar={() => alternar('marca', m)} />
              ))}
            </FilaChips>
          </Seccion>
        ) : null}

        {vocabulario ? (
          <Seccion titulo="Familia">
            <FilaChips>
              {vocabulario.familias.map((f) => (
                <Chip key={f.id} titulo={f.nombre} activo={filtros.familia === f.id} alPulsar={() => alternar('familia', f.id)} />
              ))}
            </FilaChips>
          </Seccion>
        ) : null}

        {filtros.nota ? (
          <Seccion titulo="Nota">
            <FilaChips>
              <Chip titulo={`${filtros.nota.nombre} ×`} activo alPulsar={() => cambiarFiltros({ nota: undefined })} />
            </FilaChips>
            <Parrafo tenue style={{ fontSize: 13 }}>
              Para filtrar por otra nota, tócala en la ficha de un perfume.
            </Parrafo>
          </Seccion>
        ) : null}

        <Grupo pie="Los archivados no salen en la lista ni en las sugerencias, pero conservan su historial.">
          <FilaInterruptor
            titulo="Incluir archivados"
            valor={filtros.archivados}
            alCambiar={(archivados) => cambiarFiltros({ archivados })}
            ultima
          />
        </Grupo>

        <Boton
          titulo={
            cuantos === undefined
              ? 'Ver resultados'
              : cuantos === 1
                ? 'Ver 1 resultado'
                : `Ver ${cuantos} resultados`
          }
          alPulsar={() => router.back()}
        />
      </ScrollView>
    </View>
  );
}

function Seccion({ titulo, children }: { titulo: string; children: ReactNode }) {
  return (
    <View style={{ gap: espacio.s }}>
      <Text style={texto.etiqueta}>{titulo}</Text>
      {children}
    </View>
  );
}

const estilos = StyleSheet.create({
  contenido: { padding: espacio.l, gap: espacio.xl, paddingBottom: espacio.xxl * 2 },
});
