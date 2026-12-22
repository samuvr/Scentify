/**
 * «¿Merece la pena?» sin preguntar nada: la valoracion automatica de una ficha
 * del catalogo para la wishlist. Dice si se parece a algo que ya tengo y si
 * aporta algo a la coleccion, con el mismo calculo que la pantalla de valorar
 * a mano (`pantalla-evaluar.ts`).
 *
 * Lo que alli se marca, aqui se supone: las estaciones y los momentos salen de
 * la ficha, y los contextos de lo que se sepa del deseo o, si no, de mis
 * perfumes mas parecidos (`dominio/marcas-deducidas`). Se devuelve lo supuesto
 * para enseñarlo: un veredicto sin sus premisas no se puede discutir.
 */
import 'server-only';
import { asc, eq, inArray, and } from 'drizzle-orm';
import { crearDb, schema } from '@/db';
import {
  evaluarCompra,
  parecidosEnLaColeccion,
  recuentoPorNivel,
  type EvaluacionCompra,
} from '@/dominio/evaluacion-compra';
import { deducirMarcas, type PerfumeConMarcas } from '@/dominio/marcas-deducidas';
import { parecidosPorNotas, type NotaConNivel } from '@/dominio/parecido-notas';
import { parecidosValidos } from '@/dominio/parecidos';
import type { NivelReparto } from '@/dominio/reparto';
import { explicarSupuesto, resumenEvaluacion, TITULO_VEREDICTO } from '@/dominio/resumen-evaluacion';
import type { Estacion, Momento } from '@/dominio/tipos';
import {
  candidatosParaRecomendar,
  listarContextos,
  marcasDePerfume,
  piramidesDeLaColeccion,
} from './consultas';

export interface AValorar {
  fichaId: string;
  /** Los contextos que ya se saben del deseo. Null o vacio: se deducen. */
  contextoIds?: string[] | null;
}

export interface ValoracionFicha {
  evaluacion: EvaluacionCompra;
  /** Nombre de cada contexto, para pintar las casillas. */
  nombres: Record<string, string>;
  recuento: Record<NivelReparto, number>;
  titulo: string;
  resumen: string;
  /** Con que se ha valorado. */
  supuesto: {
    contextoIds: string[];
    estaciones: Estacion[];
    momentos: Momento[];
    /** De donde salen los contextos: dichos por el usuario, de sus perfumes parecidos, o no se saben. */
    contextosSegun: 'dicho' | 'parecidos' | 'nada';
    /** Nombres de los perfumes propios de los que se han deducido. */
    segun: string[];
    /** Lo anterior en una frase, para enseñarlo. Null si no hay contextos. */
    texto: string | null;
  };
}

/** Las fichas con lo que hace falta para valorarlas, de una vez para toda la lista. */
async function perfilesDeFichas(fichaIds: string[]) {
  const db = crearDb();
  const [fichas, notas, familias, primeros] = await Promise.all([
    db
      .select({
        id: schema.ficha.id,
        nombre: schema.ficha.nombre,
        marca: schema.ficha.marca,
        parecidos: schema.ficha.parecidos,
        estaciones: schema.ficha.estacionesSugeridas,
        momentos: schema.ficha.momentosSugeridos,
      })
      .from(schema.ficha)
      .where(inArray(schema.ficha.id, fichaIds)),
    db
      .select({
        fichaId: schema.fichaNota.fichaId,
        nombre: schema.nota.nombre,
        nivel: schema.fichaNota.nivel,
      })
      .from(schema.fichaNota)
      .innerJoin(schema.nota, eq(schema.nota.id, schema.fichaNota.notaId))
      .where(inArray(schema.fichaNota.fichaId, fichaIds))
      .orderBy(asc(schema.fichaNota.orden)),
    db
      .select({ fichaId: schema.fichaFamilia.fichaId, familiaId: schema.fichaFamilia.familiaId })
      .from(schema.fichaFamilia)
      .where(inArray(schema.fichaFamilia.fichaId, fichaIds)),
    // El primer frasco de cada ficha: sus estaciones y momentos mandan sobre
    // los sugeridos, como al dar de alta desde el catalogo (`fichaParaAlta`).
    db
      .selectDistinctOn([schema.perfume.fichaId], {
        fichaId: schema.perfume.fichaId,
        perfumeId: schema.perfume.id,
      })
      .from(schema.perfume)
      .where(inArray(schema.perfume.fichaId, fichaIds))
      .orderBy(schema.perfume.fichaId, asc(schema.perfume.creadoEn)),
  ]);
  const marcas = await marcasDePerfume(primeros.map((p) => p.perfumeId));
  const primeroDe = new Map(primeros.map((p) => [p.fichaId, p.perfumeId]));

  return new Map(
    fichas.map((f) => {
      const primero = primeroDe.get(f.id);
      return [
        f.id,
        {
          nombre: f.nombre,
          marca: f.marca,
          recuerdaA: parecidosValidos(f.parecidos)?.perfumes ?? [],
          notas: notas
            .filter((n) => n.fichaId === f.id)
            .map(({ nombre, nivel }): NotaConNivel => ({ nombre, nivel })),
          familiaIds: familias.filter((x) => x.fichaId === f.id).map((x) => x.familiaId),
          estaciones: (primero ? marcas.estaciones.get(primero) : null) ?? f.estaciones ?? [],
          momentos: (primero ? marcas.momentos.get(primero) : null) ?? f.momentos ?? [],
        },
      ] as const;
    }),
  );
}

/** Valora varias fichas a la vez, cargando la coleccion una sola vez. */
export async function valorarFichas(
  userId: string,
  lista: readonly AValorar[],
): Promise<Map<string, ValoracionFicha>> {
  const resultado = new Map<string, ValoracionFicha>();
  const fichaIds = [...new Set(lista.map((x) => x.fichaId))];
  if (fichaIds.length === 0) return resultado;

  const db = crearDb();
  const [perfiles, contextos, coleccion, piramides, familias] = await Promise.all([
    perfilesDeFichas(fichaIds),
    listarContextos(userId),
    candidatosParaRecomendar(userId),
    piramidesDeLaColeccion(userId),
    db
      .select({ perfumeId: schema.perfume.id, familiaId: schema.fichaFamilia.familiaId })
      .from(schema.perfume)
      .innerJoin(schema.fichaFamilia, eq(schema.fichaFamilia.fichaId, schema.perfume.fichaId))
      .where(and(eq(schema.perfume.userId, userId), eq(schema.perfume.archivado, false))),
  ]);

  const nombres = Object.fromEntries(contextos.map((c) => [c.id, c.nombre]));
  const notasDe = new Map(piramides.map((p) => [p.id, p.notas]));
  const conMarcas: PerfumeConMarcas[] = coleccion
    .filter((p) => p.estado === 'LO_TENGO' && !p.archivado)
    .map((p) => ({
      id: p.id,
      nombre: p.nombre,
      contextos: p.contextos.filter((c) => c in nombres),
      estaciones: p.estaciones,
      momentos: p.momentos,
      notas: notasDe.get(p.id) ?? [],
      familiaIds: familias.filter((f) => f.perfumeId === p.id).map((f) => f.familiaId),
    }));

  for (const { fichaId, contextoIds } of lista) {
    const ficha = perfiles.get(fichaId);
    if (!ficha) continue;
    const dichos = (contextoIds ?? []).filter((c) => c in nombres);
    const deducidas = deducirMarcas(ficha, conMarcas);
    const contextosFinales = dichos.length > 0 ? dichos : deducidas.contextos;
    // Sin estaciones o momentos en la ficha ni en los parecidos, todos: no se
    // sabe que alguno no le vaya.
    const estaciones: Estacion[] =
      ficha.estaciones.length > 0
        ? ficha.estaciones
        : deducidas.estaciones.length > 0
          ? deducidas.estaciones
          : ['PRIMAVERA', 'VERANO', 'OTONO', 'INVIERNO'];
    const momentos: Momento[] =
      ficha.momentos.length > 0
        ? ficha.momentos
        : deducidas.momentos.length > 0
          ? deducidas.momentos
          : ['DIA', 'NOCHE'];

    const evaluacion = evaluarCompra({
      candidato: {
        nombre: ficha.nombre,
        marca: ficha.marca,
        contextos: contextosFinales,
        momentos,
        estaciones,
      },
      coleccion,
      contextos,
      parecidos: parecidosEnLaColeccion(
        parecidosPorNotas(ficha.notas, piramides),
        ficha.recuerdaA,
        coleccion,
      ),
    });
    const contextosSegun = dichos.length > 0 ? 'dicho' : contextosFinales.length > 0 ? 'parecidos' : 'nada';
    const segun = contextosSegun === 'parecidos' ? deducidas.segun.map((s) => s.nombre) : [];
    resultado.set(fichaId, {
      evaluacion,
      nombres,
      recuento: recuentoPorNivel(evaluacion.casillas),
      titulo: TITULO_VEREDICTO[evaluacion.veredicto],
      resumen:
        evaluacion.veredicto !== 'sin-datos'
          ? resumenEvaluacion(evaluacion)
          : contextosSegun === 'nada'
            ? 'No tienes nada parecido, así que no sé en qué contextos te lo pondrías. Márcalos en «¿Merece la pena?» y te lo digo.'
            : contextos.every((c) => c.usosSemana === null)
              ? 'Me falta saber cuántas veces por semana usas cada contexto. Dilo en Contextos, en tus ajustes, y lo valoro.'
              : resumenEvaluacion(evaluacion),
      supuesto: {
        contextoIds: contextosFinales,
        estaciones,
        momentos,
        contextosSegun,
        segun,
        texto: explicarSupuesto({ contextoIds: contextosFinales, estaciones, momentos, segun }, nombres),
      },
    });
  }
  return resultado;
}

export async function valorarFicha(
  userId: string,
  entrada: AValorar,
): Promise<ValoracionFicha | null> {
  return (await valorarFichas(userId, [entrada])).get(entrada.fichaId) ?? null;
}
