/** Seccion 9 — Lectura y escritura de CSV. */
import { describe, expect, it } from 'vitest';
import {
  analizarCsvColeccion,
  CABECERAS_COLECCION,
  compararCategorizacion,
  esModoDuplicados,
  frascosQueCasan,
  MODOS_DUPLICADOS,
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

  it('ida y vuelta sin pérdida', () => {
    const original = [
      ['nombre', 'notas'],
      ['Khamrah', 'canela, dátil\ny vainilla'],
      ['Asad', 'dice "fuerte"'],
    ];
    expect(parsearCsv(serializarCsv(original))).toEqual(original);
  });
});

describe('importación de colección', () => {
  const cabecera = CABECERAS_COLECCION.join(',');

  it('lee una fila completa', () => {
    const csv = `${cabecera}\nKhamrah,Lattafa,EDP,2022,100,2024-03-15,LO_TENGO,5,Canela;Nuez moscada,Dátil;Praliné,Vainilla;Haba tonka,Oriental;Gourmand,Oficina;Amigos,OTONO;INVIERNO,NOCHE,https://x.test/p/1,Mi favorito`;
    const resultado = analizarCsvColeccion(csv);

    expect(resultado.errores).toEqual([]);
    expect(resultado.filas).toHaveLength(1);
    expect(resultado.filas[0]).toMatchObject({
      nombre: 'Khamrah',
      marca: 'Lattafa',
      concentracion: 'EDP',
      anioLanzamiento: 2022,
      volumenMl: 100,
      estado: 'LO_TENGO',
      valoracion: 5,
      notasSalida: ['Canela', 'Nuez moscada'],
      notasFondo: ['Vainilla', 'Haba tonka'],
      contextos: ['Oficina', 'Amigos'],
      estaciones: ['OTONO', 'INVIERNO'],
      momentos: ['NOCHE'],
    });
  });

  /** Cabecera minima con las cinco columnas obligatorias. */
  const minima = 'nombre,marca,contextos,estaciones,momentos';

  it('con las cinco columnas obligatorias basta', () => {
    const resultado = analizarCsvColeccion(`${minima}\nAsad,Lattafa,Oficina,OTONO,DIA`);
    expect(resultado.errores).toEqual([]);
    expect(resultado.filas[0]).toMatchObject({ nombre: 'Asad', estado: 'LO_TENGO' });
  });

  it('acepta los decants que escribe la propia exportación', () => {
    const csv = [
      `${minima},estado`,
      'Aventus,Creed,Oficina,VERANO,DIA,DECANT',
      'Erba Pura,Xerjoff,Oficina,VERANO,DIA,DECANT_GASTADO',
    ].join('\n');
    const resultado = analizarCsvColeccion(csv);
    expect(resultado.errores).toEqual([]);
    expect(resultado.filas.map((f) => f.estado)).toEqual(['DECANT', 'DECANT_GASTADO']);
  });

  it('lee como decant el estado MUESTRA de las exportaciones antiguas', () => {
    const resultado = analizarCsvColeccion(`${minima},estado\nAventus,Creed,Oficina,VERANO,DIA,MUESTRA`);
    expect(resultado.errores).toEqual([]);
    expect(resultado.filas[0]).toMatchObject({ nombre: 'Aventus', estado: 'DECANT' });
  });

  it('avisa fila a fila sin descartar el resto del fichero', () => {
    const csv = [
      `${minima},valoracion`,
      'Bueno,Marca,Oficina,OTONO,DIA,4',
      ',Sin nombre,Oficina,OTONO,DIA,3',
      'Otro,Marca,Oficina,OTONO,DIA,9',
    ].join('\n');
    const resultado = analizarCsvColeccion(csv);

    expect(resultado.filas.map((f) => f.nombre)).toEqual(['Bueno']);
    expect(resultado.errores).toEqual([
      { linea: 3, motivo: 'Nombre y marca son obligatorios.' },
      { linea: 4, motivo: 'La valoración va de 1 a 5.' },
    ]);
  });

  it('cada fila guarda su línea, para poder señalarla', () => {
    const csv = [
      minima,
      'Primero,Marca,Oficina,OTONO,DIA',
      'Segundo,Marca,Oficina,OTONO,DIA',
    ].join('\n');
    expect(analizarCsvColeccion(csv).filas.map((f) => f.linea)).toEqual([2, 3]);
  });

  it('rechaza valores de enum que no existen, diciendo cuál', () => {
    const resultado = analizarCsvColeccion(
      `${minima}\nX,Y,Oficina,VERANO;PRIMEVERA,DIA`,
    );
    expect(resultado.errores[0]?.motivo).toContain('PRIMEVERA');
  });

  it('exige la fecha en AAAA-MM-DD', () => {
    const resultado = analizarCsvColeccion(
      `${minima},fecha_compra\nX,Y,Oficina,OTONO,DIA,15/03/2024`,
    );
    expect(resultado.errores[0]?.motivo).toContain('AAAA-MM-DD');
  });

  it('no distingue mayúsculas en los enums ni en las cabeceras', () => {
    const resultado = analizarCsvColeccion(
      'Nombre,Marca,Contextos,Estaciones,Momentos,Estado\nX,Y,Oficina,otono,dia,lo_tuve',
    );
    expect(resultado.errores).toEqual([]);
    expect(resultado.filas[0]?.estado).toBe('LO_TUVE');
    expect(resultado.filas[0]?.estaciones).toEqual(['OTONO']);
  });

  it('ignora columnas que no conoce, pero las nombra', () => {
    const resultado = analizarCsvColeccion(
      `${minima},precio_pagado\nX,Y,Oficina,OTONO,DIA,42`,
    );
    expect(resultado.errores).toEqual([]);
    expect(resultado.cabecerasDesconocidas).toEqual(['precio_pagado']);
  });

  it('un fichero al que le faltan columnas obligatorias no se importa a medias', () => {
    const resultado = analizarCsvColeccion('titulo,fabricante\nX,Y');
    expect(resultado.filas).toEqual([]);
    expect(resultado.errores[0]?.motivo).toContain('obligatorias');
  });

  it('nombra exactamente qué columnas obligatorias faltan', () => {
    const resultado = analizarCsvColeccion('nombre,marca,estaciones\nX,Y,OTONO');
    expect(resultado.errores[0]?.motivo).toContain('«contextos»');
    expect(resultado.errores[0]?.motivo).toContain('«momentos»');
    expect(resultado.errores[0]?.motivo).not.toContain('«estaciones»');
  });

  it('una fila con la columna presente pero vacía también se rechaza, y dice cuál', () => {
    const resultado = analizarCsvColeccion(
      [minima, 'Sin contexto,Marca,,OTONO,DIA', 'Sin estación,Marca,Oficina,,DIA'].join('\n'),
    );
    expect(resultado.filas).toEqual([]);
    expect(resultado.errores[0]?.motivo).toContain('«contextos»');
    expect(resultado.errores[1]?.motivo).toContain('«estaciones»');
  });

  it('un fichero vacío no revienta', () => {
    expect(analizarCsvColeccion('').errores[0]?.motivo).toContain('vacío');
  });
});

describe('filas que ya están en la colección', () => {
  const minima = 'nombre,marca,contextos,estaciones,momentos';

  it('recuerda si el fichero traía el estado', () => {
    const sin = analizarCsvColeccion(`${minima}\nAsad,Lattafa,Cita,OTONO,NOCHE`);
    expect(sin.filas[0]).toMatchObject({ estado: 'LO_TENGO', estadoIndicado: false });
    const con = analizarCsvColeccion(`${minima},estado\nAsad,Lattafa,Cita,OTONO,NOCHE,LO_TUVE`);
    expect(con.filas[0]).toMatchObject({ estado: 'LO_TUVE', estadoIndicado: true });
  });

  const fila = (extra: Partial<Parameters<typeof frascosQueCasan>[0]> = {}) => ({
    nombre: 'Atlas',
    marca: 'Lattafa',
    concentracion: null,
    fragranticaUrl: null,
    ...extra,
  });
  const frasco = (id: string, extra: Partial<Parameters<typeof frascosQueCasan>[1][number]> = {}) => ({
    id,
    clave: 'atlas lattafa',
    concentracion: null,
    idFragrantica: null,
    ...extra,
  });

  it('casa por concentración si la fila la trae y algún frasco la tiene', () => {
    const edt = frasco('a', { concentracion: 'EDT' });
    const edp = frasco('b', { concentracion: 'EDP' });
    const otro = frasco('c', { clave: 'asad lattafa' });
    expect(frascosQueCasan(fila({ concentracion: 'EDP' }), [edt, edp, otro])).toEqual([edp]);
    // Sin concentración en la fila, o sin ninguno que la tenga: todos los del nombre.
    expect(frascosQueCasan(fila(), [edt, edp, otro])).toEqual([edt, edp]);
    expect(frascosQueCasan(fila({ concentracion: 'PARFUM' }), [edt, edp, otro])).toEqual([edt, edp]);
    expect(frascosQueCasan(fila(), [otro])).toEqual([]);
  });

  it('casa por la URL de Fragrantica aunque la marca guardada sea otra', () => {
    // Dado de alta desde Fragrantica: la ficha dice «Lattafa Perfumes».
    const guardado = frasco('a', { clave: 'atlas lattafa perfumes', idFragrantica: '89765' });
    const url = 'https://www.fragrantica.com/perfume/Lattafa-Perfumes/Atlas-89765.html';
    expect(frascosQueCasan(fila({ fragranticaUrl: url }), [guardado])).toEqual([guardado]);
    // Sin URL, por nombre y marca no lo encuentra.
    expect(frascosQueCasan(fila(), [guardado])).toEqual([]);
    // Una URL que no es de ninguno vuelve a nombre y marca.
    const otraUrl = 'https://www.fragrantica.es/perfume/Lattafa-Perfumes/Asad-1.html';
    const porNombre = frasco('b');
    expect(frascosQueCasan(fila({ fragranticaUrl: otraUrl }), [guardado, porNombre])).toEqual([
      porNombre,
    ]);
  });

  it('describe lo que se quita y lo que se añade en cada eje', () => {
    const antes = {
      contextos: ['Cita', 'Amigos', 'Gimnasio'],
      estaciones: ['PRIMAVERA', 'VERANO'],
      momentos: ['DIA', 'NOCHE'],
    };
    const despues = {
      contextos: ['Cita', 'Amigos'],
      estaciones: ['PRIMAVERA', 'VERANO', 'OTONO'],
      momentos: ['NOCHE', 'DIA'],
    };
    expect(compararCategorizacion(antes, despues)).toEqual({
      contextos: { quitar: ['Gimnasio'], anadir: [] },
      estaciones: { quitar: [], anadir: ['OTONO'] },
      momentos: { quitar: [], anadir: [] },
    });
  });

  it('sin cambios devuelve null, aunque cambie el orden', () => {
    const c = { contextos: ['Cita'], estaciones: ['OTONO', 'INVIERNO'], momentos: ['NOCHE'] };
    expect(
      compararCategorizacion(c, { ...c, estaciones: ['INVIERNO', 'OTONO'] }),
    ).toBeNull();
  });

  it('reconoce los tres modos y nada más', () => {
    expect(MODOS_DUPLICADOS.every(esModoDuplicados)).toBe(true);
    expect(esModoDuplicados('borrar')).toBe(false);
    expect(esModoDuplicados(true)).toBe(false);
  });
});
