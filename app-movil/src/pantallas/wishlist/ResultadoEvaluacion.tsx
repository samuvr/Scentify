/**
 * El resultado de «¿Merece la pena?», como en la web: el veredicto arriba
 * con el titulo y la frase que da la API, lo que se parece a lo que ya tienes,
 * y las casillas que cubriria (primero donde suma y luego donde ya vas
 * servido, con los perfumes con los que competiria).
 */
import { router } from 'expo-router';
import type { ReactNode } from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';
import { haptico } from '~/componentes/hapticos';
import { Etiqueta } from '~/componentes/ui';
import { color, espacio, fuente, TACTIL, texto } from '~/tema';
import { COLOR_NIVEL, COLOR_VEREDICTO, TEXTO_ESTACION, TEXTO_MOMENTO, TEXTO_NIVEL } from './textos';
import type { EvaluacionCompra, Momento, RespuestaEvaluar } from './tipos';

type Casilla = EvaluacionCompra['casillas'][number];
type Parecido = EvaluacionCompra['parecidos'][number];

const NIVEL_NOTA = { SALIDA: 'salida', CORAZON: 'corazón', FONDO: 'fondo' } as const;

/** «comparten salida: bergamota · fondo: ámbar» */
function textoComunes(p: Parecido): string {
  const partes = (['SALIDA', 'CORAZON', 'FONDO'] as const)
    .filter((n) => p.comunes[n].length > 0)
    .map((n) => `${NIVEL_NOTA[n]}: ${p.comunes[n].join(', ')}`);
  return [
    partes.length > 0 ? `comparten ${partes.join(' · ')}` : null,
    p.segunFicha ? 'su ficha dice que lo recuerda' : null,
  ]
    .filter(Boolean)
    .join(' · ');
}

interface Grupo {
  clave: string;
  contextoId: string;
  momento: Momento | null;
  casillas: Casilla[];
}

/** Las estaciones de un mismo contexto y momento, juntas en una fila. */
function agrupar(casillas: Casilla[]): Grupo[] {
  const grupos = new Map<string, Grupo>();
  for (const c of casillas) {
    const clave = `${c.contextoId}|${c.momento ?? '-'}`;
    const g = grupos.get(clave) ?? { clave, contextoId: c.contextoId, momento: c.momento, casillas: [] };
    g.casillas.push(c);
    grupos.set(clave, g);
  }
  return [...grupos.values()];
}

const abrirPerfume = (id: string) => {
  haptico.seleccion();
  router.push(`/coleccion/${id}`, { withAnchor: true });
};

/** Cada competidor, un botón de al menos el área táctil mínima (no un enlace dentro de la frase). */
function Competidores({ casillas }: { casillas: Casilla[] }) {
  const vistos = new Map<string, { id: string; nombre: string }>();
  for (const c of casillas) for (const p of c.competidores) vistos.set(p.id, p);
  const lista = [...vistos.values()].sort((a, b) => a.nombre.localeCompare(b.nombre, 'es'));
  if (lista.length === 0) return null;
  const MAXIMO = 5;
  const vistosAhora = lista.slice(0, MAXIMO);
  return (
    <View style={{ gap: espacio.xs }}>
      <Text style={[texto.tenue, { fontSize: 13 }]}>Compite con:</Text>
      <View style={estilos.filaCompetidores}>
        {vistosAhora.map((p) => (
          <Pressable
            key={p.id}
            accessibilityRole="link"
            accessibilityLabel={`${p.nombre}, ver en la colección`}
            onPress={() => abrirPerfume(p.id)}
            style={({ pressed }) => [estilos.competidor, pressed && { opacity: 0.7 }]}
          >
            <Text style={estilos.textoCompetidor}>{p.nombre}</Text>
          </Pressable>
        ))}
        {lista.length > MAXIMO ? (
          <Text style={[texto.tenue, { fontSize: 13, alignSelf: 'center' }]}>y {lista.length - MAXIMO} más</Text>
        ) : null}
      </View>
    </View>
  );
}

function FilaGrupo({
  grupo,
  nombres,
  conCompetidores,
}: {
  grupo: Grupo;
  nombres: Record<string, string>;
  conCompetidores: boolean;
}) {
  const titulo = [nombres[grupo.contextoId] ?? '—', grupo.momento ? TEXTO_MOMENTO[grupo.momento] : null]
    .filter(Boolean)
    .join(' · ');
  return (
    <View style={estilos.grupo}>
      <Text style={[texto.cuerpo, { fontWeight: '600' }]}>{titulo}</Text>
      <View style={estilos.filaCasillas}>
        {grupo.casillas.map((c) => (
          <View
            key={c.estacion ?? 'todas'}
            accessible
            accessibilityLabel={`${c.estacion ? TEXTO_ESTACION[c.estacion] : 'Siempre'}: ${TEXTO_NIVEL[c.antes.nivel]}, ${c.antes.cuantos}; pasaría a ${TEXTO_NIVEL[c.despues.nivel]}, ${c.despues.cuantos}`}
            style={[estilos.casilla, { borderLeftColor: COLOR_NIVEL[c.antes.nivel] }]}
          >
            <Text style={estilos.textoCasilla}>
              <Text style={{ fontWeight: '700', color: color.texto }}>
                {c.estacion ? TEXTO_ESTACION[c.estacion] : 'Siempre'}
              </Text>{' '}
              {TEXTO_NIVEL[c.antes.nivel]} ({c.antes.cuantos}) → {TEXTO_NIVEL[c.despues.nivel]} ({c.despues.cuantos})
            </Text>
          </View>
        ))}
      </View>
      {conCompetidores ? <Competidores casillas={grupo.casillas} /> : null}
    </View>
  );
}

export function ResultadoEvaluacion({
  resultado,
  children,
}: {
  resultado: RespuestaEvaluar;
  /** Las acciones: lo he comprado, a la wishlist, cambiar lo marcado. */
  children?: ReactNode;
}) {
  const { evaluacion, nombres, titulo, resumen } = resultado;
  const suma = evaluacion.casillas.filter((c) => c.antes.nivel === 'vacia' || c.antes.nivel === 'escasa');
  const servido = evaluacion.casillas.filter((c) => c.antes.nivel === 'normal' || c.antes.nivel === 'holgada');

  return (
    <View style={{ gap: espacio.xl }}>
      <View
        accessibilityLiveRegion="polite"
        style={[estilos.veredicto, { borderLeftColor: COLOR_VEREDICTO[evaluacion.veredicto] }]}
      >
        <Text accessibilityRole="header" style={estilos.titulo}>
          {titulo}
        </Text>
        <Text style={texto.cuerpo}>{resumen}</Text>
      </View>

      {evaluacion.parecidos.length > 0 ? (
        <View style={[estilos.tarjeta, { borderColor: color.idParcial }]}>
          <Text style={[texto.cuerpo, { fontWeight: '700' }]}>Se parece a lo que ya tienes</Text>
          {evaluacion.parecidos.map((p) => (
            <Pressable
              key={p.perfumeId}
              accessibilityRole="link"
              onPress={() => abrirPerfume(p.perfumeId)}
              style={({ pressed }) => [estilos.filaParecido, pressed && { opacity: 0.7 }]}
            >
              <Text style={estilos.enlace}>{p.nombre}</Text>
              <Text style={[texto.tenue, { fontSize: 13 }]}>{textoComunes(p)}</Text>
            </Pressable>
          ))}
        </View>
      ) : null}

      {suma.length > 0 ? (
        <View style={{ gap: espacio.m }}>
          <Etiqueta>Donde suma</Etiqueta>
          <View style={estilos.tarjeta}>
            {agrupar(suma).map((g) => (
              <FilaGrupo key={g.clave} grupo={g} nombres={nombres} conCompetidores={false} />
            ))}
          </View>
        </View>
      ) : null}

      {servido.length > 0 ? (
        <View style={{ gap: espacio.m }}>
          <Etiqueta>Donde ya vas servido</Etiqueta>
          <View style={estilos.tarjeta}>
            {agrupar(servido).map((g) => (
              <FilaGrupo key={g.clave} grupo={g} nombres={nombres} conCompetidores />
            ))}
          </View>
        </View>
      ) : null}

      {evaluacion.contextosSinJuzgar.length > 0 ? (
        <Text style={texto.tenue}>
          Sin valorar: {evaluacion.contextosSinJuzgar.map((id) => nombres[id] ?? '—').join(', ')}. No tienen
          frecuencia de uso, o no existen en los momentos marcados. Se ajusta en Tú › Contextos.
        </Text>
      ) : null}

      {children}
    </View>
  );
}

const estilos = StyleSheet.create({
  veredicto: {
    backgroundColor: color.superficie,
    borderLeftWidth: 4,
    padding: espacio.l,
    gap: espacio.s,
  },
  titulo: { fontFamily: fuente.display, fontSize: 26, lineHeight: 32, color: color.texto },
  tarjeta: {
    backgroundColor: color.superficie,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    padding: espacio.l,
    gap: espacio.m,
  },
  filaParecido: { minHeight: TACTIL, justifyContent: 'center', gap: 2 },
  enlace: { fontSize: 16, fontWeight: '600', color: color.acento },
  filaCompetidores: { flexDirection: 'row', flexWrap: 'wrap', gap: espacio.s },
  competidor: {
    minHeight: 44,
    justifyContent: 'center',
    paddingHorizontal: espacio.m,
    borderWidth: StyleSheet.hairlineWidth,
    borderColor: color.borde,
    backgroundColor: color.superficieAlta,
  },
  textoCompetidor: { fontSize: 14, fontWeight: '600', color: color.acento },
  grupo: { gap: espacio.s },
  filaCasillas: { flexDirection: 'row', flexWrap: 'wrap', gap: espacio.s },
  casilla: {
    backgroundColor: color.superficieAlta,
    borderLeftWidth: 4,
    paddingHorizontal: espacio.s,
    paddingVertical: espacio.xs,
  },
  textoCasilla: { fontSize: 13, color: color.textoTenue },
});
