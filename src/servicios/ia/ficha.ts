/**
 * Buscar en internet la ficha de un perfume. El mismo servicio para la foto,
 * el formulario y la comparacion con una ficha que ya existe.
 *
 * Claude decide que buscar. Las busquedas las hace Serper (herramienta
 * nuestra) y las paginas las abre el propio Claude con `web_fetch`, que no
 * cuesta mas que sus tokens. No guarda ninguna ficha: devuelve la propuesta
 * para que se revise.
 */
import 'server-only';
import type Anthropic from '@anthropic-ai/sdk';
import { notaBase } from '@/dominio/catalogo';
import { SIN_CONSUMO, sumarBusquedas, sumarPeticion, type Consumo } from '@/dominio/coste-ia';
import {
  fuentesVistas,
  HERRAMIENTA_ABRIR,
  HERRAMIENTA_BUSCAR,
  jsonDeRespuesta,
  leerRespuestaFicha,
  promptFichaConBusqueda,
  type Concentracion,
  type FichaDePrompt,
} from '@/dominio/ficha-por-prompt';
import type { CampoDeIa } from '@/dominio/esquemas';
import { normalizar } from '@/dominio/texto';
import { esAdmin, fichaParaRevisar } from '../admin';
import { listarContextos, listarFamilias } from '../consultas';
import { editarFicha } from '../perfumes';
import { buscarEnInternet, BusquedaFallida } from './buscador-web';
import { clienteClaude, comoErrorIa, errorDeParada, textoDe, tokensDe } from './claude';
import { configIa, ErrorIa, exigirIa } from './config';
import { cerrarLlamada, fichaDeComparacion, reservarLlamada } from './registro';

/** Por debajo de los 300 s de la ruta, para que de tiempo a apuntar el fallo. */
const PLAZO_MS = 240_000;
/** De cada pagina: la piramide suele ir al principio, y todo se paga. */
const TOKENS_POR_PAGINA = 6_000;

export interface FichaGenerada {
  llamadaId: string;
  ficha: FichaDePrompt;
}

export async function generarFicha(
  userId: string,
  pedido: {
    nombre: string;
    marca: string;
    concentracion?: Concentracion | null;
    origen: 'FOTO' | 'FORMULARIO' | 'COMPARACION';
  },
  ip: string | null = null,
): Promise<FichaGenerada> {
  await exigirIa(userId, 'ficha');
  const modelo = configIa().modeloFicha;
  const { origen, nombre, marca, concentracion = null } = pedido;
  const llamadaId = await reservarLlamada(userId, {
    tipo: 'FICHA',
    origen,
    modelo,
    nombre,
    marca,
    concentracion,
  }, ip);
  const inicio = performance.now();
  const gasto = { consumo: SIN_CONSUMO };
  try {
    const [familias, contextos] = await Promise.all([
      listarFamilias(),
      // Al comparar no se guarda nada mio: los contextos sobran.
      origen === 'COMPARACION' ? [] : listarContextos(userId),
    ]);
    const { texto, vistas } = await conversar(
      modelo,
      { nombre, marca, concentracion: concentracion ?? undefined },
      familias,
      contextos.map((c) => c.nombre),
      gasto,
    );
    // Sin ninguna busqueda buena, lo que diga lo ha puesto de memoria.
    if (vistas.size === 0) {
      throw new ErrorIa('NO_ENCONTRADO', 'La búsqueda no ha dado ningún resultado. Prueba más tarde o corrige el nombre.');
    }
    const lectura = leerRespuestaFicha(texto, familias, contextos);
    if (!lectura.ok) {
      throw jsonDeRespuesta(texto)
        ? new ErrorIa('NO_ENCONTRADO', 'No he encontrado información fiable de este perfume. Revisa el nombre y la marca.')
        : new ErrorIa('PROVEEDOR', 'La respuesta de la IA no trae la ficha. Prueba otra vez.');
    }
    const ficha = {
      ...lectura.ficha,
      notas: notasBase(lectura.ficha.notas),
      fuentes: fuentesVistas(lectura.ficha.fuentes, vistas),
    };
    await cerrarLlamada(llamadaId, {
      consumo: gasto.consumo,
      ms: performance.now() - inicio,
      // Los contextos son de la persona, no del perfume: no se registran.
      resultado: { ...ficha, contextoIds: undefined },
    });
    return { llamadaId, ficha };
  } catch (error) {
    const e = comoErrorIa(error);
    await cerrarLlamada(llamadaId, {
      consumo: gasto.consumo,
      ms: performance.now() - inicio,
      error: e.message,
    });
    throw e;
  }
}

/**
 * Genera la ficha de un perfume que YA esta en el catalogo, sin guardarla, y
 * la devuelve junto a la que hay. A la IA no se le enseña la existente. Es de
 * la prueba: solo quien administra, aunque la IA este abierta a todos.
 */
export async function compararConCatalogo(userId: string, fichaId: string) {
  if (!(await esAdmin(userId))) throw new ErrorIa('SIN_PERMISO', 'No encontrado.');
  await exigirIa(userId, 'ficha');
  const [existente, familias] = await Promise.all([fichaParaRevisar(fichaId), listarFamilias()]);
  if (!existente) throw new ErrorIa('NO_ENCONTRADO', 'Esa ficha ya no existe.');
  const { llamadaId, ficha } = await generarFicha(userId, {
    nombre: existente.nombre,
    marca: existente.marca,
    concentracion: existente.concentracion,
    origen: 'COMPARACION',
  });
  const nombreDe = new Map(familias.map((f) => [f.id, f.nombre]));
  return {
    llamadaId,
    fichaId,
    existente: {
      nombre: existente.nombre,
      marca: existente.marca,
      concentracion: existente.concentracion,
      anio: existente.anioLanzamiento,
      notas: existente.notas,
      familias: existente.familias,
      resumen: existente.resumen,
      fuentes: existente.fuentes ?? [],
    },
    generada: {
      nombre: ficha.nombre,
      marca: ficha.marca,
      concentracion: ficha.concentracion,
      anio: ficha.anio,
      notas: ficha.notas,
      familias: ficha.familiaIds.map((id) => nombreDe.get(id) ?? id),
      resumen: ficha.resumen,
      fuentes: ficha.fuentes,
    },
  };
}

export type Comparacion = Awaited<ReturnType<typeof compararConCatalogo>>;

/**
 * Pasa a la ficha del catalogo lo elegido de una comparacion. Sale de lo que
 * quedo registrado, no de lo que mande el navegador, y lo que la IA no
 * encontro no borra lo que hubiera. Quien llama comprueba el permiso.
 */
export async function usarComparacion(
  fichaId: string,
  llamadaId: string,
  campos: CampoDeIa[],
): Promise<{ ok: true } | { ok: false; error: string }> {
  const [actual, generada] = await Promise.all([
    fichaParaRevisar(fichaId),
    fichaDeComparacion(llamadaId),
  ]);
  if (!actual) return { ok: false, error: 'Esa ficha ya no existe.' };
  if (
    !generada ||
    generada.nombre !== actual.nombre ||
    generada.marca !== actual.marca ||
    generada.concentracion !== actual.concentracion
  ) {
    return { ok: false, error: 'Esta comparación no es de esa ficha. Vuelve a generarla.' };
  }
  const { ficha } = generada;
  const usa = (campo: CampoDeIa) => campos.includes(campo);
  const resultado = await editarFicha(fichaId, {
    nombre: actual.nombre,
    marca: actual.marca,
    concentracion: actual.concentracion,
    anioLanzamiento: (usa('anio') ? ficha.anio : null) ?? actual.anioLanzamiento,
    notas: (usa('notas') && ficha.notas.length > 0 ? ficha.notas : actual.notas).map(
      (n, orden) => ({ ...n, orden }),
    ),
    familiaIds: usa('familias') && ficha.familiaIds.length > 0 ? ficha.familiaIds : actual.familiaIds,
    // Van juntos: unas fuentes que no son las del resumen confundirian.
    ...(usa('resumen') && ficha.resumen
      ? { resumen: ficha.resumen, fuentes: ficha.fuentes }
      : {}),
  });
  if (resultado === 'guardada') return { ok: true };
  return {
    ok: false,
    error:
      resultado === 'no-existe'
        ? 'Esa ficha ya no existe.'
        : 'Ya hay otra ficha con ese nombre, marca y concentración.',
  };
}

/** Las variantes de origen, como la nota base; y sin repetir dentro de un nivel. */
function notasBase(notas: FichaDePrompt['notas']): FichaDePrompt['notas'] {
  const vistas = new Set<string>();
  return notas
    .map((n) => ({ ...n, nombre: notaBase(n.nombre).slice(0, 80) }))
    .filter((n) => {
      const clave = `${n.nivel}|${normalizar(n.nombre)}`;
      return vistas.has(clave) ? false : Boolean(vistas.add(clave));
    });
}

/** La conversacion con sus busquedas, hasta la respuesta final. Va sumando en `gasto`. */
async function conversar(
  modelo: string,
  perfume: { nombre: string; marca: string; concentracion?: string },
  familias: Awaited<ReturnType<typeof listarFamilias>>,
  contextos: string[],
  gasto: { consumo: Consumo },
): Promise<{ texto: string; vistas: Set<string> }> {
  const { busquedas: maxBusquedas, paginas: maxPaginas } = configIa();
  const cliente = clienteClaude();
  const { sistema, mensaje } = promptFichaConBusqueda(perfume, familias, contextos, {
    busquedas: maxBusquedas,
    paginas: maxPaginas,
  });
  const tools: Anthropic.ToolUnion[] = [
    {
      name: HERRAMIENTA_BUSCAR,
      description:
        'Busca en Google y devuelve hasta diez resultados con título, URL y un fragmento de cada página.',
      input_schema: {
        type: 'object',
        properties: { consulta: { type: 'string', description: 'Lo que se escribiría en Google.' } },
        required: ['consulta'],
        additionalProperties: false,
      },
      strict: true,
    },
  ];
  if (maxPaginas > 0) {
    tools.push({
      type: 'web_fetch_20250910',
      name: HERRAMIENTA_ABRIR,
      max_uses: maxPaginas,
      max_content_tokens: TOKENS_POR_PAGINA,
    });
  }

  const mensajes: Anthropic.MessageParam[] = [{ role: 'user', content: mensaje }];
  const vistas = new Set<string>();
  const fin = performance.now() + PLAZO_MS;
  let hechas = 0;
  // Una vuelta por busqueda y por pagina, mas la respuesta y algo de margen.
  const maxVueltas = maxBusquedas + maxPaginas + 3;

  for (let vuelta = 1; vuelta <= maxVueltas; vuelta += 1) {
    // Entero: el SDK rechaza un plazo con decimales.
    const queda = Math.floor(fin - performance.now());
    if (queda < 5_000) throw new ErrorIa('TIEMPO', 'La búsqueda ha tardado demasiado. Prueba otra vez.');
    const r = await cliente.messages.create(
      {
        model: modelo,
        max_tokens: 12_000,
        system: sistema,
        tools,
        // En la ultima vuelta ya no puede buscar: tiene que contestar.
        tool_choice: vuelta === maxVueltas ? { type: 'none' } : { type: 'auto' },
        output_config: { effort: 'medium' },
        // Cada vuelta relee todo lo anterior: de la cache cuesta la decima parte.
        cache_control: { type: 'ephemeral' },
        messages: mensajes,
      },
      { timeout: queda },
    );
    gasto.consumo = sumarPeticion(
      gasto.consumo,
      modelo,
      tokensDe(r.usage),
      r.usage.server_tool_use?.web_fetch_requests ?? 0,
    );
    for (const b of r.content) {
      if (b.type === 'web_fetch_tool_result' && b.content.type === 'web_fetch_result') {
        vistas.add(b.content.url);
      }
    }

    if (r.stop_reason === 'end_turn') return { texto: textoDe(r.content), vistas };
    // Se devuelve entero y sin tocar: lleva el razonamiento y las paginas abiertas.
    mensajes.push({ role: 'assistant', content: r.content });
    if (r.stop_reason === 'pause_turn') continue;
    if (r.stop_reason !== 'tool_use') throw errorDeParada(r.stop_reason);

    const pedidas = r.content.filter((b) => b.type === 'tool_use');
    const resultados = await Promise.all(
      pedidas.map(async (b): Promise<Anthropic.ToolResultBlockParam> => {
        const fallo = (content: string) =>
          ({ type: 'tool_result', tool_use_id: b.id, content, is_error: true }) as const;
        const consulta = (b.input as { consulta?: unknown } | null)?.consulta;
        if (b.name !== HERRAMIENTA_BUSCAR || typeof consulta !== 'string' || !consulta.trim()) {
          return fallo('Falta la consulta.');
        }
        // Se cuenta antes de esperar: varias pedidas a la vez tampoco pasan del tope.
        if (hechas >= maxBusquedas) {
          return fallo('No quedan búsquedas. Contesta ya con lo que tengas.');
        }
        hechas += 1;
        try {
          const { resultados, creditos } = await buscarEnInternet(consulta, fin - performance.now());
          gasto.consumo = sumarBusquedas(gasto.consumo, creditos);
          for (const w of resultados) vistas.add(w.url);
          return {
            type: 'tool_result',
            tool_use_id: b.id,
            content: resultados.length > 0 ? JSON.stringify(resultados) : 'Sin resultados.',
          };
        } catch (error) {
          if (error instanceof BusquedaFallida) return fallo(error.message);
          throw error;
        }
      }),
    );
    mensajes.push({ role: 'user', content: resultados });
  }
  throw new ErrorIa('PROVEEDOR', 'La búsqueda no ha terminado. Prueba otra vez.');
}
