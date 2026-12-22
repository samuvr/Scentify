/** Las partes puras de la IA del alta: prompt, lectura, coste y resultados. */
import { readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { FAMILIAS_CATALOGO } from '@/dominio/catalogo';
import { costeDePeticion, SIN_CONSUMO, sumarBusquedas, sumarPeticion } from '@/dominio/coste-ia';
import { parsearCsv, serializarCsv } from '@/dominio/csv';
import {
  compararListas,
  filasCsvIa,
  proyectar,
  resumirLlamadas,
  type LlamadaIa,
} from '@/dominio/estadisticas-ia';
import { fuentesVistas, promptFichaConBusqueda } from '@/dominio/ficha-por-prompt';
import { leerLecturaFoto } from '@/dominio/lectura-foto';
import { VOCABULARIO_NOTAS } from '@/dominio/vocabulario-notas';

const HAIKU = 'claude-haiku-5-5';
const tokens = (entrada: number, salida: number, cacheLectura = 0, cacheEscritura = 0) => ({
  entrada, salida, cacheLectura, cacheEscritura,
});

describe('lectura de la foto', () => {
  const buena = { marca: 'Dior', nombre: ' Sauvage ', concentracion: 'EDT', texto: '', color: 'azul', versionPorColor: null, confianza: 'ALTA' };
  it('acepta la forma pedida y limpia los textos', () => {
    expect(leerLecturaFoto(JSON.stringify(buena))).toEqual({ ...buena, nombre: 'Sauvage', texto: null });
  });
  it('rechaza lo que no la tiene', () => {
    expect(leerLecturaFoto('no es json')).toBeNull();
    expect(leerLecturaFoto(JSON.stringify({ ...buena, concentracion: 'Agua' }))).toBeNull();
    expect(leerLecturaFoto('{"marca":"Dior"}')).toBeNull();
  });
});

describe('coste', () => {
  it('cobra Haiku a su precio, y más caro por encima de 100.000 tokens', () => {
    expect(costeDePeticion(HAIKU, tokens(100_000, 1000))).toBeCloseTo(0.0105, 8);
    expect(costeDePeticion(HAIKU, tokens(100_001, 1000))).toBeCloseTo(0.0525005, 8);
  });
  it('la caché cuenta para el tramo, pero se cobra a su precio', () => {
    expect(costeDePeticion(HAIKU, tokens(1000, 0, 10_000, 2000))).toBeCloseTo(0.00045, 8);
    expect(costeDePeticion(HAIKU, tokens(1, 0, 100_000))).toBeCloseTo(0.0050005, 8);
  });
  it('suma cada petición a su tarifa, y las búsquedas a 1 $ por 1.000', () => {
    let c = sumarPeticion(SIN_CONSUMO, HAIKU, tokens(60_000, 0));
    c = sumarPeticion(c, HAIKU, tokens(60_000, 0), 2);
    c = sumarBusquedas(c, 3);
    // Dos de 60.000 no son una de 120.000.
    expect(c.coste).toBeCloseTo(0.015, 8);
    expect(c).toMatchObject({ entrada: 120_000, paginas: 2, busquedas: 3 });
  });
  it('sin tarifa conocida, sin coste', () => {
    expect(sumarBusquedas(sumarPeticion(SIN_CONSUMO, 'otro-modelo', tokens(1, 1)), 1).coste).toBeNull();
    expect(costeDePeticion('constructor', tokens(1, 1))).toBeNull();
  });
});

describe('prompt con búsqueda', () => {
  const p = promptFichaConBusqueda(
    { nombre: 'Sauvage', marca: 'Dior', concentracion: 'EDT' },
    FAMILIAS_CATALOGO,
    ['Oficina'],
    { busquedas: 6, paginas: 3 },
  );
  it('lleva las listas y los límites; el perfume y mis contextos van aparte', () => {
    expect(p.sistema).toContain('- fresco-especiado: Fresco especiado');
    expect(p.sistema).toContain('Haba tonka');
    expect(p.sistema).toContain('6 búsquedas');
    expect(p.sistema).not.toContain('Oficina');
    expect(p.mensaje).toContain('{"nombre":"Sauvage","marca":"Dior","concentracion":"EDT"}');
    expect(p.mensaje).toContain('«Oficina»');
  });
  it('el vocabulario es el del README del catálogo', () => {
    const readme = readFileSync(new URL('../datos/catalogo/README.md', import.meta.url), 'utf8');
    const lista = readme.split('misma nota:\n')[1]!.split('\n\nUna variante')[0]!;
    expect([...VOCABULARIO_NOTAS]).toEqual(
      lista.split(',').map((n) => n.replace(/\s+/g, ' ').trim().replace(/\.$/, '')),
    );
  });
  it('solo quedan las fuentes que han salido en la búsqueda', () => {
    expect(
      fuentesVistas(
        ['https://dior.com/sauvage/', 'https://inventada.com/x'],
        ['https://www.dior.com/sauvage?ref=1', 'https://otra.com'],
      ),
    ).toEqual(['https://dior.com/sauvage/']);
  });
});

const llamada = (cambios: Partial<LlamadaIa>): LlamadaIa => ({
  id: 'x', creadoEn: new Date('2026-12-22T10:00:00Z'), tipo: 'FOTO', origen: 'FOTO', modelo: HAIKU,
  estado: 'OK', nombre: 'Sauvage', marca: 'Dior', concentracion: 'EDT', candidatos: [],
  tokensEntrada: 1, tokensCacheLectura: 0, tokensCacheEscritura: 0, tokensSalida: 1, busquedas: 0,
  paginas: 0, ms: 1000, coste: 0.001, error: null, aciertoMarca: null, aciertoNombre: null,
  aciertoConcentracion: null, enCandidatos: null, valoracion: null, nota: null, ...cambios,
});

describe('resultados de la prueba', () => {
  const todas = [
    llamada({ aciertoMarca: true, aciertoNombre: true }),
    llamada({ aciertoMarca: true, aciertoNombre: false, coste: 0.003, ms: 3000 }),
    llamada({ estado: 'ERROR', coste: 0.002, ms: 2000 }),
    llamada({ estado: 'EN_CURSO', coste: null, ms: null }),
    llamada({ tipo: 'FICHA', coste: 0.01, valoracion: 'BUENA' }),
  ];
  it('resume por tipo y modelo, y solo cuenta el acierto de lo marcado', () => {
    const [foto, ficha] = resumirLlamadas(todas);
    expect(foto).toMatchObject({
      tipo: 'FOTO', llamadas: 3, errores: 1, msMedio: 2000,
      marca: { si: 2, de: 2 }, nombre: { si: 1, de: 2 }, concentracion: { si: 0, de: 0 },
    });
    expect(foto!.costeMedio).toBeCloseTo(0.003, 8);
    // Un fallo gratis no abarata la media.
    expect(resumirLlamadas([...todas, llamada({ estado: 'ERROR', coste: 0 })])[0]!.costeMedio).toBeCloseTo(0.003, 8);
    expect(ficha).toMatchObject({ tipo: 'FICHA', valoraciones: { BUENA: 1, CON_FALLOS: 0, MALA: 0 } });
  });
  it('proyecta a 1.000 y 10.000 altas', () => {
    const [mil, diezMil] = proyectar(todas);
    expect(mil!.soloFoto).toBeCloseTo(3, 6);
    expect(mil!.conFoto).toBeCloseTo(13, 6);
    expect(diezMil!.soloFicha).toBeCloseTo(100, 6);
    expect(proyectar([])[0]).toEqual({ altas: 1000, soloFoto: null, soloFicha: null, conFoto: null });
  });
  it('el CSV se lee entero y no deja pasar fórmulas', () => {
    const filas = parsearCsv(serializarCsv(filasCsvIa([llamada({ nombre: '=HYPERLINK("x")', nota: 'a, "b"' })])));
    expect(filas[1]).toHaveLength(filas[0]!.length);
    expect(filas[1]![5]).toBe('\'=HYPERLINK("x")');
    expect(filas[1]!.at(-1)).toBe('a, "b"');
  });
  it('compara listas sin mirar tildes ni mayúsculas', () => {
    expect(compararListas(['Ámbar', 'Oud'], ['ambar', 'Rosa'])).toEqual({
      comunes: ['ambar'], soloExistente: ['Oud'], soloGenerada: ['Rosa'],
    });
  });
});
