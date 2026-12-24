/**
 * La migracion que une fichas dadas de alta a mano con la del catalogo, contra
 * PostgreSQL. Se salta solo si no hay `DATABASE_URL`. Va entera dentro de una
 * transaccion que se deshace, porque toca fichas reales del catalogo.
 */
import { readFileSync } from 'node:fs';
import postgres from 'postgres';
import { afterAll, describe, expect, it } from 'vitest';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const MIGRACION = readFileSync('drizzle/0055_unificar_duplicados.sql', 'utf8');

cuando('unificar duplicados', () => {
  let usuario: string | null = null;
  const sql = postgres(process.env.DATABASE_URL ?? '', { max: 1, onnotice: () => {} });

  afterAll(async () => {
    if (usuario) await borrarUsuarioDePruebas(usuario);
    await sql.end();
  });

  it('pasa frascos, deseos y foto a la del catálogo, y no toca lo demás', async () => {
    usuario = await crearUsuarioDePruebas('unificar');
    const DESHACER = new Error('deshacer');
    await sql
      .begin(async (tx) => {
        const alta = async (marca: string, nombre: string, foto: string | null) => {
          const [f] = await tx`
            INSERT INTO ficha (nombre, marca, busqueda_normalizada, foto, foto_en, fragrantica_url)
            VALUES (${nombre}, ${marca}, ${`${nombre} ${marca}`.toLowerCase()}, ${foto},
                    ${foto ? new Date() : null}, 'https://www.fragrantica.es/perfume/x-1.html')
            RETURNING id`;
          return f!.id as string;
        };
        const [buena] = await tx`
          SELECT id FROM ficha WHERE marca = 'Lattafa' AND nombre = 'Yara' AND concentracion = 'EDP'`;
        const [notasAntes] = await tx`SELECT count(*)::int n FROM ficha_nota WHERE ficha_id = ${buena!.id}`;
        await tx`UPDATE ficha SET foto = NULL, foto_en = NULL, fragrantica_url = NULL WHERE id = ${buena!.id}`;

        const repetida = await alta('Lattafa Perfumes', 'Yara', 'data:foto');
        // El catalogo solo tiene el EDP, que es otro perfume: se deja.
        const distinta = await alta('Rochas', 'Mademoiselle Rochas Eau de Toilette', null);
        const [frasco] = await tx`
          INSERT INTO perfume (user_id, ficha_id, valoracion) VALUES (${usuario}, ${repetida}, 4) RETURNING id`;
        const [deseo] = await tx`
          INSERT INTO wishlist (user_id, nombre, marca, ficha_id)
          VALUES (${usuario}, 'Yara', 'Lattafa Perfumes', ${repetida}) RETURNING id`;

        // Dos veces: la segunda no encuentra nada que unir.
        await tx.unsafe(MIGRACION);
        await tx.unsafe(MIGRACION);

        expect(await tx`SELECT 1 FROM ficha WHERE id = ${repetida}`).toHaveLength(0);
        expect(await tx`SELECT 1 FROM ficha WHERE id = ${distinta}`).toHaveLength(1);
        const [f] = await tx`SELECT ficha_id, valoracion FROM perfume WHERE id = ${frasco!.id}`;
        expect(f).toMatchObject({ ficha_id: buena!.id, valoracion: 4 });
        const [w] = await tx`SELECT ficha_id FROM wishlist WHERE id = ${deseo!.id}`;
        expect(w!.ficha_id).toBe(buena!.id);
        const [q] = await tx`SELECT foto, foto_en, fragrantica_url FROM ficha WHERE id = ${buena!.id}`;
        expect(q!.foto).toBe('data:foto');
        expect(q!.foto_en).not.toBeNull();
        expect(q!.fragrantica_url).toContain('fragrantica');
        const [notas] = await tx`SELECT count(*)::int n FROM ficha_nota WHERE ficha_id = ${buena!.id}`;
        expect(notas!.n).toBe(notasAntes!.n);
        throw DESHACER;
      })
      .catch((e) => {
        if (e !== DESHACER) throw e;
      });
  });
});
