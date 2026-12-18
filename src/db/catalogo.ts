/**
 * Convierte un lote del catalogo precargado en su migracion.
 *
 *   npm run catalogo -- lote-001   valida datos/catalogo/lote-001.json y
 *                                  escribe (o reescribe) su migracion
 *   npm run catalogo               valida todos los lotes y comprueba que cada
 *                                  migracion coincide con su JSON
 *
 * La carga en si la hace `db:migrate`, como cualquier otra migracion: en
 * Vercel, al desplegar produccion. Asi el catalogo llega a la base sin que
 * nadie tenga que pasar credenciales a ningun sitio.
 *
 * No necesita base de datos.
 */
import { execFileSync } from 'node:child_process';
import { existsSync, readdirSync, readFileSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';
import { identidadFicha, leerLote, notasNuevas, sqlDeLote, type FichaCatalogo } from '../dominio/catalogo';

const RAIZ = join(import.meta.dirname, '..', '..');
const DATOS = join(RAIZ, 'datos', 'catalogo');
const MIGRACIONES = join(RAIZ, 'drizzle');

const lotes = readdirSync(DATOS)
  .filter((f) => /^lote-\d+\.json$/.test(f))
  .map((f) => f.replace(/\.json$/, ''))
  .sort();

/** El vocabulario de notas sembrado en la primera migracion. */
function notasSembradas(): string[] {
  const semillas = readFileSync(join(MIGRACIONES, '0001_semillas.sql'), 'utf8');
  const bloque = semillas.slice(semillas.indexOf('INSERT INTO "nota"'));
  return [...bloque.matchAll(/^\s*\('([^']+)',\s*'[^']+'\)/gm)].map((m) => m[1]!);
}

/** El fichero de migracion de un lote, por su etiqueta en el journal. */
function migracionDe(lote: string): string | null {
  const journal = JSON.parse(readFileSync(join(MIGRACIONES, 'meta', '_journal.json'), 'utf8')) as {
    entries: { tag: string }[];
  };
  const sufijo = `_catalogo_${lote.replace(/-/g, '_')}`;
  const entrada = journal.entries.find((e) => e.tag.endsWith(sufijo));
  return entrada ? join(MIGRACIONES, `${entrada.tag}.sql`) : null;
}

function leer(lote: string): FichaCatalogo[] {
  const lectura = leerLote(readFileSync(join(DATOS, `${lote}.json`), 'utf8'));
  if (!lectura.ok) {
    console.error(`${lote}: ${lectura.errores.length} errores`);
    for (const e of lectura.errores) console.error(`  - ${e}`);
    process.exit(1);
  }
  return lectura.fichas;
}

const pedido = process.argv[2];
const vocabulario = new Set(notasSembradas());
const vistas = new Map<string, string>();
let desfasados = 0;

for (const lote of lotes) {
  const fichas = leer(lote);
  for (const f of fichas) {
    const otro = vistas.get(identidadFicha(f));
    if (otro) {
      console.error(`${lote}: ${f.nombre} (${f.marca}) ya está en ${otro}.`);
      process.exit(1);
    }
    vistas.set(identidadFicha(f), lote);
  }
  const nuevas = notasNuevas(fichas, vocabulario);
  for (const f of fichas) for (const n of f.notas) vocabulario.add(n.nombre);

  const sql = sqlDeLote(lote, fichas);
  if (lote === pedido) {
    if (nuevas.length > 0) console.log(`Notas nuevas (${nuevas.length}): ${nuevas.join(', ')}`);
    let fichero = migracionDe(lote);
    if (!fichero) {
      execFileSync('npx', ['drizzle-kit', 'generate', '--custom', `--name=catalogo_${lote.replace(/-/g, '_')}`], {
        cwd: RAIZ,
        stdio: 'ignore',
      });
      fichero = migracionDe(lote);
      if (!fichero) throw new Error('drizzle-kit no ha creado la migración.');
    }
    writeFileSync(fichero, sql);
    console.log(`${lote}: ${fichas.length} fichas → ${fichero.slice(RAIZ.length + 1)}`);
  } else if (!pedido) {
    const fichero = migracionDe(lote);
    const actual = fichero && existsSync(fichero) ? readFileSync(fichero, 'utf8') : null;
    const estado = actual === null ? 'sin migración' : actual === sql ? 'al día' : 'DESFASADO';
    if (estado !== 'al día') desfasados++;
    console.log(`${lote}: ${fichas.length} fichas, ${estado}`);
  }
}

if (pedido && !lotes.includes(pedido)) {
  console.error(`No existe datos/catalogo/${pedido}.json`);
  process.exit(1);
}
if (!pedido) {
  console.log(`Total: ${vistas.size} fichas en ${lotes.length} lotes.`);
  if (desfasados > 0) process.exit(1);
}
