/**
 * Catalogo precargado: los perfumes que ya estan en el buscador del alta sin
 * que nadie los haya dado de alta antes.
 *
 * Cada lote es un fichero JSON en `datos/catalogo/` con una lista de fichas en
 * el mismo formato que contesta el agente del alta por prompt (ver
 * `ficha-por-prompt.ts`), sin los contextos, que son de cada usuario. Las
 * fichas se escriben a partir de lo que publican las marcas y las tiendas;
 * nunca se copian votos ni textos de Fragrantica.
 *
 * Aqui se valida un lote con mas exigencia que una respuesta pegada a mano
 * (en el catalogo no hay nadie revisando el formulario antes de guardar) y se
 * traduce a una migracion SQL idempotente: cargar el mismo lote dos veces deja
 * la base igual, y una ficha dada de alta a mano con el mismo nombre, marca y
 * concentracion no se toca, solo se le rellenan las sugerencias que le falten.
 *
 * Funciones puras: la lectura de ficheros y la escritura de la migracion las
 * hace `scripts/catalogo.ts`.
 */
import type { FamiliaConocida } from './familias';
import { leerRespuestaFicha, type Concentracion } from './ficha-por-prompt';
import { claveBusqueda, normalizar } from './texto';
import type { Estacion, Momento } from './tipos';

/** Las familias sembradas en `0001_semillas.sql` y `0004_familias_frescas.sql`. */
export const FAMILIAS_CATALOGO: FamiliaConocida[] = [
  ['amaderado', 'Amaderado'],
  ['oriental', 'Oriental'],
  ['ambar', 'Ámbar'],
  ['cuero', 'Cuero'],
  ['marino', 'Marino / Acuático'],
  ['aromatico', 'Aromático'],
  ['especiado', 'Especiado'],
  ['citrico', 'Cítrico'],
  ['floral', 'Floral'],
  ['gourmand', 'Gourmand'],
  ['fougere', 'Fougère'],
  ['chipre', 'Chipre'],
  ['almizclado', 'Almizclado'],
  ['atalcado', 'Atalcado'],
  ['afrutado', 'Afrutado'],
  ['verde', 'Verde'],
  ['resinoso', 'Resinoso / Incienso'],
  ['tabaco', 'Tabaco'],
  ['dulce', 'Dulce'],
  ['mineral', 'Mineral / Ozónico'],
  ['fresco', 'Fresco'],
  ['fresco-especiado', 'Fresco especiado'],
  ['calido-especiado', 'Cálido especiado'],
].map(([slug, nombre]) => ({ id: slug!, slug: slug!, nombre: nombre! }));

/** Una ficha del catalogo ya validada, con las claves que usa la base. */
export interface FichaCatalogo {
  nombre: string;
  marca: string;
  /** `ficha.busqueda_normalizada`. */
  clave: string;
  concentracion: Concentracion | null;
  anio: number | null;
  notas: { nombre: string; normalizado: string; nivel: 'SALIDA' | 'CORAZON' | 'FONDO' }[];
  /** Slugs de familia, del mas fuerte al mas debil. */
  familias: string[];
  estaciones: Estacion[];
  momentos: Momento[];
  resumen: string | null;
  fuentes: string[];
}

export type LecturaLote =
  | { ok: true; fichas: FichaCatalogo[] }
  | { ok: false; errores: string[] };

/**
 * Variantes de origen o de calidad que se guardan como la nota base, para que
 * el parecido por notas y la estadistica no se partan («Bergamota de Calabria»
 * y «Bergamota» son la misma nota). Clave normalizada → nombre base. Una nota
 * que huele distinto («Rosa de Taif», «Almizcle blanco») no entra aqui.
 */
const NOTA_BASE: Record<string, string> = Object.fromEntries(
  Object.entries({
    Bergamota: ['Bergamota de Calabria', 'Bergamota italiana', 'Bergamota de Italia', 'Esencia de bergamota'],
    Limón: ['Limón de Italia', 'Limón de Sicilia', 'Limón de Amalfi', 'Limón italiano', 'Limón siciliano'],
    Mandarina: ['Mandarina verde', 'Mandarina sanguina', 'Mandarina roja', 'Mandarina italiana', 'Mandarina de Italia'],
    Naranja: ['Naranja dulce', 'Naranja de Sicilia'],
    Jazmín: ['Jazmín sambac', 'Jazmín grandiflorum', 'Jazmín de Grasse', 'Jazmín de la India', 'Absoluto de jazmín', 'Jazmín egipcio'],
    Rosa: ['Rosa de Damasco', 'Rosa de mayo', 'Rosa centifolia', 'Rosa búlgara', 'Rosa de Bulgaria', 'Rosa turca', 'Absoluto de rosa', 'Esencia de rosa'],
    Pachulí: ['Pachulí de Indonesia', 'Pachulí indonesio', 'Esencia de pachulí', 'Corazón de pachulí'],
    Sándalo: ['Sándalo de Nueva Caledonia', 'Sándalo australiano', 'Sándalo de Mysore', 'Madera de sándalo'],
    Vainilla: ['Vainilla Bourbon', 'Vainilla de Madagascar', 'Vainilla negra', 'Absoluto de vainilla', 'Vainilla de Tahití', 'Vaina de vainilla'],
    Cedro: ['Cedro de Virginia', 'Cedro del Atlas', 'Madera de cedro', 'Cedro blanco'],
    Vetiver: ['Vetiver de Haití', 'Vetiver haitiano', 'Vetiver de Java'],
    Lavanda: ['Lavanda francesa', 'Esencia de lavanda', 'Absoluto de lavanda', 'Lavandín'],
    Iris: ['Iris pallida', 'Mantequilla de iris', 'Raíz de iris', 'Orris'],
    'Pimienta negra': ['Pimienta'],
    'Haba tonka': ['Tonka', 'Haba de tonka', 'Haba tonka de Venezuela', 'Cumarina'],
    Neroli: ['Neroli de Túnez', 'Esencia de neroli'],
    Azahar: ['Flor de azahar', 'Absoluto de azahar', 'Flor de naranjo'],
    Labdanum: ['Cisto', 'Ládano', 'Jara'],
    Tabaco: ['Hoja de tabaco', 'Hojas de tabaco', 'Absoluto de tabaco'],
    Manzana: ['Manzana confitada', 'Manzana verde', 'Manzana roja'],
    'Notas cítricas': ['Acorde cítrico', 'Cítricos'],
    Cashmeran: ['Madera de cachemira', 'Cachemira'],
    Oud: ['Madera de oud', 'Agarwood', 'Madera de agar', 'Aoud'],
    Cardamomo: ['Cardamomo de Guatemala'],
    Incienso: ['Acorde de incienso'],
    Almizcle: ['Almizcles', 'Notas almizcladas'],
    Ambroxán: ['Ambroxan', 'Ambrox'],
    Pomelo: ['Toronja'],
    Geranio: ['Geranio Bourbon', 'Hoja de geranio'],
    Abedul: ['Hoja de abedul', 'Hojas de abedul', 'Alquitrán de abedul'],
    'Hoja de violeta': ['Hojas de violeta'],
    'Hoja de piña': ['Hojas de piña'],
    'Maderas ambaradas': ['Maderas ambarinas', 'Ámbar amaderado', 'Madera ambarada', 'Madera ambarina', 'Madera de ámbar', 'Amberwood'],
    Tomillo: ['Tomillo rojo'],
    Enebro: ['Bayas de enebro', 'Baya de enebro'],
    Abeto: ['Resina de abeto', 'Bálsamo de abeto'],
    'Naranja amarga': ['Naranja agria'],
  }).flatMap(([base, variantes]) => variantes.map((v) => [normalizar(v), base])),
);

/** La nota tal como se guarda: su base si es una variante conocida. */
export function notaBase(nombre: string): string {
  return NOTA_BASE[normalizar(nombre)] ?? nombre;
}

/** Lo minimo para que una ficha del catalogo sirva sin que nadie la complete. */
const MINIMO_NOTAS = 3;

/** Valida un lote entero. Un solo error en cualquier ficha tumba el lote. */
export function leerLote(texto: string): LecturaLote {
  let crudo: unknown;
  try {
    crudo = JSON.parse(texto);
  } catch (e) {
    return { ok: false, errores: [`No es JSON válido: ${(e as Error).message}`] };
  }
  if (!Array.isArray(crudo)) return { ok: false, errores: ['El lote tiene que ser una lista de fichas.'] };

  const errores: string[] = [];
  const fichas: FichaCatalogo[] = [];
  const vistas = new Set<string>();

  crudo.forEach((entrada, i) => {
    const donde = `#${i + 1}`;
    if (!entrada || typeof entrada !== 'object' || Array.isArray(entrada)) {
      errores.push(`${donde}: no es un objeto.`);
      return;
    }
    const lectura = leerRespuestaFicha(JSON.stringify(entrada), FAMILIAS_CATALOGO, []);
    if (!lectura.ok) {
      errores.push(`${donde}: ${lectura.mensaje}`);
      return;
    }
    const f = lectura.ficha;
    const quien = `${donde} ${f.nombre ?? '¿?'} (${f.marca ?? '¿?'})`;
    const problemas: string[] = [];
    if (!f.nombre) problemas.push('falta el nombre');
    if (!f.marca) problemas.push('falta la marca');
    if (f.notas.length < MINIMO_NOTAS) problemas.push(`solo ${f.notas.length} notas`);
    if (f.familiaIds.length === 0) problemas.push('sin familias');
    if (f.estaciones.length === 0) problemas.push('sin estaciones');
    if (f.momentos.length === 0) problemas.push('sin momento');
    if (f.concentracion === 'OTRO') problemas.push('concentración no reconocida');
    if (f.descartado.length > 0) problemas.push(`no se entiende: ${f.descartado.join(', ')}`);
    if (f.fuentes.length === 0) problemas.push('sin fuentes');
    if (f.fuentes.some((u) => /fragrantica\./i.test(u))) problemas.push('Fragrantica no vale como fuente');
    if (problemas.length > 0) {
      errores.push(`${quien}: ${problemas.join('; ')}.`);
      return;
    }

    const clave = claveBusqueda(f.nombre!, f.marca!);
    const identidad = `${clave}|${f.concentracion ?? ''}`;
    if (vistas.has(identidad)) {
      errores.push(`${quien}: repetida en el lote.`);
      return;
    }
    vistas.add(identidad);

    // Una nota repetida en el mismo nivel sobra; en niveles distintos se
    // respeta, como en el alta.
    const notas: FichaCatalogo['notas'] = [];
    for (const n of f.notas) {
      const nombre = notaBase(n.nombre);
      const normalizado = normalizar(nombre);
      if (notas.some((o) => o.normalizado === normalizado && o.nivel === n.nivel)) continue;
      notas.push({ nombre, normalizado, nivel: n.nivel });
    }

    fichas.push({
      nombre: f.nombre!,
      marca: f.marca!,
      clave,
      concentracion: f.concentracion,
      anio: f.anio,
      notas,
      familias: f.familiaIds,
      estaciones: f.estaciones,
      momentos: f.momentos,
      resumen: f.resumen,
      fuentes: f.fuentes,
    });
  });

  return errores.length > 0 ? { ok: false, errores } : { ok: true, fichas };
}

/** La identidad de una ficha entre lotes: la misma que la clave unica de la base. */
export function identidadFicha(f: Pick<FichaCatalogo, 'clave' | 'concentracion'>): string {
  return `${f.clave}|${f.concentracion ?? ''}`;
}

/**
 * Las notas de un lote que no estan en el vocabulario conocido: suelen ser
 * otra forma de escribir una que ya existe («Tonka» por «Haba tonka»), y
 * conviene unificarlas antes de cargar para no partir la estadistica.
 */
export function notasNuevas(fichas: FichaCatalogo[], conocidas: Iterable<string>): string[] {
  const vocabulario = new Set([...conocidas].map(normalizar));
  const nuevas = new Map<string, string>();
  for (const f of fichas) {
    for (const n of f.notas) {
      if (!vocabulario.has(n.normalizado) && !nuevas.has(n.normalizado)) nuevas.set(n.normalizado, n.nombre);
    }
  }
  return [...nuevas.values()].sort((a, b) => a.localeCompare(b, 'es'));
}

/** Etiqueta de dolar que no aparece en el texto, para citarlo sin escapar nada. */
function etiquetaLibre(texto: string, base: string): string {
  let etiqueta = base;
  for (let i = 0; texto.includes(`$${etiqueta}$`); i++) etiqueta = `${base}${i}`;
  return etiqueta;
}

/**
 * La migracion que carga un lote. Un unico bloque DO con los datos como jsonb:
 *
 *  - Ficha nueva: se crea con `de_catalogo` y con su piramide y familias.
 *  - Ficha del catalogo que ya estaba (se recarga un lote corregido): se
 *    reescribe entera, piramide y familias incluidas.
 *  - Ficha dada de alta a mano: no se toca nada suyo; solo se rellenan las
 *    sugerencias, el resumen y el año si no los tenia.
 *
 * Las notas que no existan se crean, deduplicadas por `nombre_normalizado`.
 */
export function sqlDeLote(nombreLote: string, fichas: FichaCatalogo[]): string {
  const datos = JSON.stringify(
    fichas.map((f) => ({
      nombre: f.nombre,
      marca: f.marca,
      clave: f.clave,
      concentracion: f.concentracion,
      anio: f.anio,
      notas: f.notas.map((n, orden) => ({ ...n, orden })),
      familias: f.familias,
      estaciones: f.estaciones,
      momentos: f.momentos,
      resumen: f.resumen,
      fuentes: f.fuentes,
    })),
    null,
    1,
  );
  const tagDatos = etiquetaLibre(datos, 'datos');
  const tagBloque = etiquetaLibre(datos, 'catalogo');

  return `-- Catalogo precargado: ${nombreLote} (${fichas.length} fichas).
-- Generado con \`npm run catalogo -- ${nombreLote}\` a partir de datos/catalogo/${nombreLote}.json.
-- No editar a mano: se corrige el JSON y se vuelve a generar.
DO $${tagBloque}$
DECLARE
  e jsonb;
  fid uuid;
  manual boolean;
  conc concentracion;
BEGIN
  FOR e IN SELECT * FROM jsonb_array_elements($${tagDatos}$${datos}$${tagDatos}$::jsonb) LOOP
    conc := (e->>'concentracion')::concentracion;
    SELECT id, NOT de_catalogo INTO fid, manual
      FROM ficha
     WHERE busqueda_normalizada = e->>'clave'
       AND concentracion IS NOT DISTINCT FROM conc;

    IF fid IS NOT NULL AND manual THEN
      UPDATE ficha SET
        estaciones_sugeridas = coalesce(estaciones_sugeridas, ARRAY(SELECT jsonb_array_elements_text(e->'estaciones'))::estacion[]),
        momentos_sugeridos = coalesce(momentos_sugeridos, ARRAY(SELECT jsonb_array_elements_text(e->'momentos'))::momento[]),
        resumen = coalesce(resumen, e->>'resumen'),
        fuentes = coalesce(fuentes, ARRAY(SELECT jsonb_array_elements_text(e->'fuentes'))),
        anio_lanzamiento = coalesce(anio_lanzamiento, (e->>'anio')::integer)
      WHERE id = fid;
      CONTINUE;
    END IF;

    IF fid IS NULL THEN
      INSERT INTO ficha (nombre, marca, busqueda_normalizada, concentracion, de_catalogo)
      VALUES (e->>'nombre', e->>'marca', e->>'clave', conc, true)
      RETURNING id INTO fid;
    END IF;

    UPDATE ficha SET
      nombre = e->>'nombre',
      marca = e->>'marca',
      anio_lanzamiento = (e->>'anio')::integer,
      estaciones_sugeridas = ARRAY(SELECT jsonb_array_elements_text(e->'estaciones'))::estacion[],
      momentos_sugeridos = ARRAY(SELECT jsonb_array_elements_text(e->'momentos'))::momento[],
      resumen = e->>'resumen',
      fuentes = ARRAY(SELECT jsonb_array_elements_text(e->'fuentes')),
      actualizado_en = now()
    WHERE id = fid;

    INSERT INTO nota (nombre, nombre_normalizado)
    SELECT DISTINCT ON (n->>'normalizado') n->>'nombre', n->>'normalizado'
      FROM jsonb_array_elements(e->'notas') n
    ON CONFLICT (nombre_normalizado) DO NOTHING;

    DELETE FROM ficha_nota WHERE ficha_id = fid;
    INSERT INTO ficha_nota (ficha_id, nota_id, nivel, orden)
    SELECT fid, nota.id, (n->>'nivel')::nivel_piramide, (n->>'orden')::smallint
      FROM jsonb_array_elements(e->'notas') n
      JOIN nota ON nota.nombre_normalizado = n->>'normalizado'
    ON CONFLICT DO NOTHING;

    DELETE FROM ficha_familia WHERE ficha_id = fid;
    INSERT INTO ficha_familia (ficha_id, familia_id, orden)
    SELECT fid, familia.id, (s.orden - 1)::smallint
      FROM jsonb_array_elements_text(e->'familias') WITH ORDINALITY s(slug, orden)
      JOIN familia ON familia.slug = s.slug
    ON CONFLICT DO NOTHING;
  END LOOP;
END
$${tagBloque}$;
`;
}
