import { describe, expect, it } from 'vitest';
import { leerLote, notasNuevas, sqlDeLote } from '@/dominio/catalogo';

const BASE = {
  nombre: 'Prueba',
  marca: 'Casa',
  concentracion: 'EDP',
  anio: 2020,
  notas: { salida: ['Bergamota'], corazon: ['Iris', 'Rosa'], fondo: ['Vainilla'] },
  familias: ['floral', 'atalcado'],
  estaciones: ['PRIMAVERA', 'OTONO'],
  momentos: ['DIA'],
  resumen: 'Un iris limpio.',
  fuentes: ['https://casa.example.com/prueba'],
};

const lote = (...fichas: object[]) => JSON.stringify(fichas);

describe('leerLote', () => {
  it('acepta una ficha completa y calcula la clave de busqueda', () => {
    const r = leerLote(lote(BASE));
    expect(r.ok).toBe(true);
    if (!r.ok) return;
    expect(r.fichas[0]).toMatchObject({
      clave: 'prueba casa',
      concentracion: 'EDP',
      familias: ['floral', 'atalcado'],
      estaciones: ['PRIMAVERA', 'OTONO'],
    });
    expect(r.fichas[0]!.notas.map((n) => n.normalizado)).toEqual(['bergamota', 'iris', 'rosa', 'vainilla']);
  });

  it('rechaza fichas incompletas o con datos fuera de vocabulario', () => {
    const r = leerLote(
      lote(
        { ...BASE, notas: { salida: ['Bergamota'] } },
        { ...BASE, nombre: 'Otra', familias: ['inventada'] },
        { ...BASE, nombre: 'Sin estacion', estaciones: [] },
        { ...BASE, nombre: 'Sin fuentes', fuentes: [] },
      ),
    );
    expect(r.ok).toBe(false);
    if (r.ok) return;
    expect(r.errores).toHaveLength(4);
    expect(r.errores.join('\n')).toMatch(/solo 1 notas/);
    expect(r.errores.join('\n')).toMatch(/familia «inventada»/);
    expect(r.errores.join('\n')).toMatch(/sin estaciones/);
    expect(r.errores.join('\n')).toMatch(/sin fuentes/);
  });

  it('no admite Fragrantica como fuente', () => {
    const r = leerLote(lote({ ...BASE, fuentes: ['https://www.fragrantica.es/perfume/x.html'] }));
    expect(r.ok).toBe(false);
  });

  it('detecta la misma ficha dos veces, pero no dos concentraciones', () => {
    expect(leerLote(lote(BASE, { ...BASE, nombre: 'PRUEBA' })).ok).toBe(false);
    expect(leerLote(lote(BASE, { ...BASE, concentracion: 'EDT' })).ok).toBe(true);
  });

  it('rechaza lo que no es una lista', () => {
    expect(leerLote('{}').ok).toBe(false);
    expect(leerLote('no').ok).toBe(false);
  });
});

describe('notaBase', () => {
  it('guarda las variantes de origen como la nota base, sin fusionar notas distintas', () => {
    const r = leerLote(
      lote({ ...BASE, notas: { salida: ['Bergamota de Calabria', 'Bergamota'], corazon: ['Rosa de mayo', 'Rosa de Taif'], fondo: ['Vainilla Bourbon'] } }),
    );
    if (!r.ok) throw new Error(r.errores.join());
    expect(r.fichas[0]!.notas.map((n) => n.nombre)).toEqual(['Bergamota', 'Rosa', 'Rosa de Taif', 'Vainilla']);
  });
});

describe('notasNuevas', () => {
  it('lista las que no estan en el vocabulario, sin acentos de por medio', () => {
    const r = leerLote(lote({ ...BASE, notas: { salida: ['Bergamota', 'Mahonia'], corazon: ['iris'], fondo: [] } }));
    if (!r.ok) throw new Error(r.errores.join());
    expect(notasNuevas(r.fichas, ['Bergamota', 'Íris'])).toEqual(['Mahonia']);
  });
});

describe('sqlDeLote', () => {
  it('cita los datos con una etiqueta de dolar que no aparece en ellos', () => {
    const r = leerLote(lote({ ...BASE, resumen: 'Trampa: $datos$ y $catalogo$; drop table ficha;' }));
    if (!r.ok) throw new Error(r.errores.join());
    const sql = sqlDeLote('lote-999', r.fichas);
    expect(sql).toContain('$datos0$');
    expect(sql).toContain('$catalogo0$');
    expect(sql.match(/\$datos0\$/g)).toHaveLength(2);
  });
});

describe('datos/catalogo', () => {
  it('cada lote es valido y su migracion esta al dia con el JSON', async () => {
    const { readdirSync, readFileSync } = await import('node:fs');
    const lotes = readdirSync('datos/catalogo').filter((f) => /^lote-\d+\.json$/.test(f));
    const journal = JSON.parse(readFileSync('drizzle/meta/_journal.json', 'utf8')) as { entries: { tag: string }[] };
    for (const fichero of lotes) {
      const lote = fichero.replace(/\.json$/, '');
      const r = leerLote(readFileSync(`datos/catalogo/${fichero}`, 'utf8'));
      if (!r.ok) throw new Error(`${lote}: ${r.errores.join('\n')}`);
      const tag = journal.entries.find((e) => e.tag.endsWith(`_catalogo_${lote.replace(/-/g, '_')}`))?.tag;
      expect(tag, `${lote} sin migración`).toBeTruthy();
      expect(readFileSync(`drizzle/${tag}.sql`, 'utf8'), `${lote} desfasado`).toBe(sqlDeLote(lote, r.fichas));
    }
  });
});
