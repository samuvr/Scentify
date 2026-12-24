/**
 * La migracion que pasa las altas a mano de Mercadona a la marca del catalogo,
 * contra PostgreSQL. Se salta solo si no hay `DATABASE_URL`. Va dentro de una
 * transaccion que se deshace.
 */
import { readFileSync } from 'node:fs';
import postgres from 'postgres';
import { afterAll, describe, expect, it } from 'vitest';
import { claveBusqueda } from '@/dominio/texto';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const MIGRACION = readFileSync('drizzle/0066_marca_mercadona.sql', 'utf8');
const MARCA = 'Deliplus (Mercadona)';

cuando('marca de Mercadona', () => {
  const sql = postgres(process.env.DATABASE_URL ?? '', { max: 1, onnotice: () => {} });
  afterAll(() => sql.end());

  it('cambia marca y clave, y deja las que chocarían o son de otra marca', async () => {
    const DESHACER = new Error('deshacer');
    await sql
      .begin(async (tx) => {
        const alta = async (marca: string, nombre: string, conc: string | null = null) => {
          const [f] = await tx`
            INSERT INTO ficha (nombre, marca, busqueda_normalizada, concentracion)
            VALUES (${nombre}, ${marca}, ${claveBusqueda(nombre, marca)}, ${conc}) RETURNING id`;
          return f!.id as string;
        };
        const casos = [
          [await alta('Deliplus', 'Prueba tú amor', 'EDP'), 'Prueba tú amor', MARCA],
          [await alta('Mercadona', 'Prueba Ego'), 'Prueba Ego', MARCA],
          [await alta('Mercadona 9.60', 'Prueba Acción'), '9.60 Prueba Acción', MARCA],
          [await alta('Prueba Mercadona', 'Otra'), 'Otra', 'Prueba Mercadona'],
          // El catalogo ya tiene «Soplo» en EDT.
          [await alta('Deliplus', 'Soplo', 'EDT'), 'Soplo', 'Deliplus'],
        ] as const;

        // Dos veces: la segunda no cambia nada.
        await tx.unsafe(MIGRACION);
        await tx.unsafe(MIGRACION);

        for (const [id, nombre, marca] of casos) {
          const [f] = await tx`SELECT nombre, marca, busqueda_normalizada clave FROM ficha WHERE id = ${id}`;
          expect(f).toEqual({ nombre, marca, clave: claveBusqueda(nombre, marca) });
        }
        throw DESHACER;
      })
      .catch((e) => {
        if (e !== DESHACER) throw e;
      });
  });
});
