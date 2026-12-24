/** Seccion 9 — Lectura y escritura de CSV. */
import { describe, expect, it } from 'vitest';
import {
  parsearCsv,
  serializarCsv,
} from '@/dominio/csv';

describe('parseo de CSV', () => {
  it('lee un fichero sencillo', () => {
    expect(parsearCsv('a,b,c\n1,2,3')).toEqual([
      ['a', 'b', 'c'],
      ['1', '2', '3'],
    ]);
  });

  it('respeta las comas dentro de un campo entrecomillado', () => {
    expect(parsearCsv('nombre,notas\n"Khamrah","canela, dátil, vainilla"')).toEqual([
      ['nombre', 'notas'],
      ['Khamrah', 'canela, dátil, vainilla'],
    ]);
  });

  it('entiende las comillas escapadas duplicándolas', () => {
    expect(parsearCsv('a\n"dice ""hola"" y se va"')).toEqual([['a'], ['dice "hola" y se va']]);
  });

  it('admite saltos de línea dentro de un campo', () => {
    expect(parsearCsv('a,b\n"linea 1\nlinea 2",x')).toEqual([
      ['a', 'b'],
      ['linea 1\nlinea 2', 'x'],
    ]);
  });

  it('acepta CRLF igual que LF', () => {
    expect(parsearCsv('a,b\r\n1,2\r\n')).toEqual([
      ['a', 'b'],
      ['1', '2'],
    ]);
  });

  it('se come el BOM que mete Excel', () => {
    expect(parsearCsv('﻿nombre,marca\nA,B')[0]).toEqual(['nombre', 'marca']);
  });

  it('ignora las líneas en blanco entre registros', () => {
    expect(parsearCsv('a\n1\n\n2\n')).toEqual([['a'], ['1'], ['2']]);
  });

  it('conserva los campos vacíos de en medio', () => {
    expect(parsearCsv('a,b,c\n1,,3')).toEqual([
      ['a', 'b', 'c'],
      ['1', '', '3'],
    ]);
  });
});

describe('serialización', () => {
  it('entrecomilla solo cuando hace falta', () => {
    expect(serializarCsv([['simple', 'con, coma', 'con "comillas"']])).toBe(
      'simple,"con, coma","con ""comillas"""',
    );
  });

  it('lo que Excel ejecutaría como fórmula va con apóstrofo; los números negativos, no', () => {
    expect(serializarCsv([['=HYPERLINK("x")', '+1', '@a', '-5', '-3.5', '-a', 'a=b']])).toBe(
      `"'=HYPERLINK(""x"")",'+1,'@a,-5,-3.5,'-a,a=b`,
    );
  });

  it('ida y vuelta sin pérdida', () => {
    const original = [
      ['nombre', 'notas'],
      ['Khamrah', 'canela, dátil\ny vainilla'],
      ['Asad', 'dice "fuerte"'],
    ];
    expect(parsearCsv(serializarCsv(original))).toEqual(original);
  });
});
