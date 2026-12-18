/** «Varios a la vez»: la lista, el prompt de varios y la lectura del lote. */
import { describe, expect, it } from 'vitest';
import {
  esRespuestaDeVarios,
  jsonDeRespuesta,
  leerRespuestaFicha,
  leerRespuestaVarias,
  lineasDeLista,
  MAXIMO_LOTE,
  promptVariasFichas,
} from '@/dominio/ficha-por-prompt';

const FAMILIAS = [
  { id: 'f-amad', slug: 'amaderado', nombre: 'Amaderado' },
  { id: 'f-dulce', slug: 'dulce', nombre: 'Dulce' },
];
const CONTEXTOS = [
  { id: 'c-ofi', nombre: 'Oficina' },
  { id: 'c-cita', nombre: 'Cita' },
];

const uno = (nombre: string, marca: string) => ({
  nombre,
  marca,
  concentracion: 'EDP',
  notas: { salida: ['Bergamota'], corazon: [], fondo: ['Vainilla'] },
  familias: ['dulce'],
  estaciones: ['INVIERNO'],
  momentos: ['NOCHE'],
  contextos: ['Cita'],
});

describe('la lista', () => {
  it('un perfume por línea, sin viñetas, números, vacías ni repetidos', () => {
    expect(
      lineasDeLista('- Sauvage, Dior\n\n2. Aventus  Creed\n• sauvage, dior\n* Layton\r\n   '),
    ).toEqual(['Sauvage, Dior', 'Aventus Creed', 'Layton']);
  });
});

describe('prompt de varios', () => {
  const lineas = Array.from({ length: MAXIMO_LOTE + 3 }, (_, i) => `Perfume ${i + 1}, Marca`);
  const texto = promptVariasFichas(lineas, FAMILIAS, ['Oficina', 'Cita']);

  it('numera los perfumes, hasta el tope', () => {
    expect(texto).toContain('1. Perfume 1, Marca');
    expect(texto).toContain(`${MAXIMO_LOTE}. Perfume ${MAXIMO_LOTE}, Marca`);
    expect(texto).not.toContain(`Perfume ${MAXIMO_LOTE + 1},`);
  });

  it('lleva las mismas reglas y listas que el de uno, y pide "perfumes"', () => {
    expect(texto).toContain('- dulce: Dulce');
    expect(texto).toContain('- Oficina\n- Cita');
    expect(texto).toContain('PRIMAVERA, VERANO, OTONO, INVIERNO');
    expect(texto).toContain('"noEncontrado": true');
    expect(texto).toContain('"perfumes": [');
  });

  it('el ejemplo del formato se lee con el propio lector', () => {
    const ejemplo = texto.slice(texto.indexOf('```json'));
    const lectura = leerRespuestaVarias(ejemplo, FAMILIAS, CONTEXTOS);
    expect(lectura.ok).toBe(true);
    if (lectura.ok) expect(lectura.perfumes).toHaveLength(1);
  });
});

describe('leer la respuesta de varios', () => {
  const respuesta = `Aquí van:\n\`\`\`json\n${JSON.stringify({
    perfumes: [
      uno('Rare Blend', 'Casa Pequeña'),
      { nombre: 'Fantasma', marca: 'Nadie', noEncontrado: true },
      { nombre: 'Vacío', marca: 'X' },
      uno('Otro', 'Casa'),
    ],
  })}\n\`\`\``;

  it('cada perfume por su cuenta: los que fallan no tiran los demás', () => {
    const lectura = leerRespuestaVarias(respuesta, FAMILIAS, CONTEXTOS);
    expect(lectura.ok).toBe(true);
    if (!lectura.ok) return;
    const [a, b, c, d] = lectura.perfumes;
    expect(a?.ok && a.ficha.contextoIds).toEqual(['c-cita']);
    expect(a?.ok && a.ficha.familiaIds).toEqual(['f-dulce']);
    expect(b).toMatchObject({ ok: false, nombre: 'Fantasma', marca: 'Nadie' });
    expect(c).toMatchObject({ ok: false, nombre: 'Vacío' });
    expect(d?.ok && d.ficha.nombre).toBe('Otro');
  });

  it('acepta la lista suelta y la respuesta de uno solo', () => {
    const suelta = leerRespuestaVarias(JSON.stringify([uno('A', 'B'), uno('C', 'D')]), FAMILIAS, CONTEXTOS);
    expect(suelta.ok && suelta.perfumes).toHaveLength(2);
    const sola = leerRespuestaVarias(JSON.stringify(uno('A', 'B')), FAMILIAS, CONTEXTOS);
    expect(sola.ok && sola.perfumes).toHaveLength(1);
  });

  it('un perfume sin nombre o sin marca no vale', () => {
    const lectura = leerRespuestaVarias(
      JSON.stringify({ perfumes: [{ ...uno('A', 'B'), marca: null }] }),
      FAMILIAS,
      CONTEXTOS,
    );
    expect(lectura.ok && lectura.perfumes[0]?.ok).toBe(false);
  });

  it('sin JSON o sin perfumes, un mensaje', () => {
    expect(leerRespuestaVarias('nada', FAMILIAS, CONTEXTOS).ok).toBe(false);
    expect(leerRespuestaVarias('{"perfumes": []}', FAMILIAS, CONTEXTOS).ok).toBe(false);
  });

  it('el alta de uno entiende un lote de uno y avisa con varios', () => {
    expect(
      leerRespuestaFicha(JSON.stringify({ perfumes: [uno('A', 'B')] }), FAMILIAS, CONTEXTOS).ok,
    ).toBe(true);
    const varios = leerRespuestaFicha(respuesta, FAMILIAS, CONTEXTOS);
    expect(varios.ok).toBe(false);
    if (!varios.ok) expect(varios.mensaje).toContain('Varios a la vez');
  });

  it('sabe si una respuesta compartida es de varios', () => {
    expect(esRespuestaDeVarios(jsonDeRespuesta(respuesta)!)).toBe(true);
    expect(esRespuestaDeVarios(JSON.stringify(uno('A', 'B')))).toBe(false);
    expect(esRespuestaDeVarios(jsonDeRespuesta(JSON.stringify([uno('A', 'B'), uno('C', 'D')]))!)).toBe(true);
  });
});
