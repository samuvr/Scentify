/**
 * Avisa de las fichas de los lotes que ya estan dadas de alta a mano.
 *
 *   npm run catalogo:cruzar -- a-mano.txt [lote-030]
 *
 * La carga solo reconoce una ficha si nombre, marca y concentracion coinciden
 * letra a letra; «Yara», de «Lattafa Perfumes» y sin concentracion, no le
 * parece la «Yara» EDP de Lattafa y la duplica. Aqui se compara con margen y
 * decide quien prepara el lote. La lista sale de la consulta del README de
 * `datos/catalogo`, con una linea por ficha: `marca | nombre | concentracion`.
 *
 * No necesita base de datos.
 */
import { readdirSync, readFileSync } from 'node:fs';
import { join } from 'node:path';
import { leerLote } from '../dominio/catalogo';
import type { Concentracion } from '../dominio/ficha-por-prompt';
import { puntuar } from '../dominio/parecido-catalogo';

const [lista, soloLote] = process.argv.slice(2);
if (!lista) {
  console.error('Uso: npm run catalogo:cruzar -- <lista.txt> [lote-NNN]');
  process.exit(1);
}

const aMano = readFileSync(lista, 'utf8')
  .split('\n')
  .map((l) => l.split('|').map((p) => p.trim()))
  .filter((p) => p.length === 3)
  .map(([marca, nombre, c]) => ({
    marca: marca!,
    nombre: nombre!,
    concentracion: (c === '-' ? null : c) as Concentracion | null,
  }));

const DATOS = join(import.meta.dirname, '..', '..', 'datos', 'catalogo');
let repetidas = 0;
for (const fichero of readdirSync(DATOS).filter((f) => /^lote-\d+\.json$/.test(f)).sort()) {
  const lote = fichero.replace(/\.json$/, '');
  if (soloLote && lote !== soloLote) continue;
  const lectura = leerLote(readFileSync(join(DATOS, fichero), 'utf8'));
  if (!lectura.ok) throw new Error(`${lote}: ${lectura.errores.join('\n')}`);
  for (const f of lectura.fichas) {
    for (const m of aMano) {
      if (!puntuar(m, { id: '', nombre: f.nombre, marca: f.marca, concentracion: f.concentracion }).igual) continue;
      repetidas++;
      console.log(
        `${lote}: ${f.marca} | ${f.nombre} | ${f.concentracion ?? '-'}  ←  ${m.marca} | ${m.nombre} | ${m.concentracion ?? '-'}`,
      );
    }
  }
}
console.log(`${aMano.length} fichas a mano, ${repetidas} coincidencias.`);
