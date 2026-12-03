/**
 * Tests de integracion contra un PostgreSQL de verdad.
 *
 * Se saltan solos si no hay `DATABASE_URL`, asi que `npm test` sigue siendo
 * instantaneo en una maquina sin base de datos. Para ejecutarlos:
 *
 *   createdb scentify_test
 *   DATABASE_URL=postgresql://…/scentify_test SCENTIFY_DB_DRIVER=tcp npm test
 *
 * Cubren lo que los tests de dominio no pueden ver: que el esquema aguanta las
 * reglas duras y que la importacion y la exportacion cierran el circulo.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';

import { parsearCsv } from '@/dominio/csv';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const hayBaseDeDatos = Boolean(process.env.DATABASE_URL);
const cuando = hayBaseDeDatos ? describe : describe.skip;

let USUARIO: string;

cuando('importación y exportación de la colección (sección 9)', () => {
  let servicios: typeof import('@/servicios/datos');
  let consultas: typeof import('@/servicios/consultas');

  /**
   * Los tests no asumen una base de datos recien creada: cada ejecucion usa su
   * propio prefijo, asi que se pueden lanzar tantas veces como haga falta.
   */
  const marcaDeLaCorrida = `Prueba-${Date.now()}`;

  afterAll(() => borrarUsuarioDePruebas(USUARIO));

  beforeAll(async () => {
    USUARIO = await crearUsuarioDePruebas('datos');
    servicios = await import('@/servicios/datos');
    consultas = await import('@/servicios/consultas');
  });

  /** Un CSV como el del primer día: la colección entera de golpe. */
  function csvDePrueba(cuantos: number): string {
    const cabecera =
      'nombre,marca,concentracion,estado,valoracion,notas_fondo,contextos,estaciones,momentos';
    const filas = Array.from(
      { length: cuantos },
      (_, i) =>
        `Importado ${i + 1},${marcaDeLaCorrida},EDP,LO_TENGO,${(i % 5) + 1},Oud;Ámbar,Oficina;Casa,OTONO;INVIERNO,NOCHE`,
    );
    // Una fila sin nombre, otra con un contexto que no existe y otra sin momento.
    filas.push(',Sin nombre,EDP,LO_TENGO,3,,Oficina,OTONO,DIA');
    filas.push(`Contexto raro,${marcaDeLaCorrida},EDP,LO_TENGO,3,,Discoteca,OTONO,DIA`);
    filas.push(`Sin momento,${marcaDeLaCorrida},EDP,LO_TENGO,3,,Oficina,OTONO,`);
    return [cabecera, ...filas].join('\n');
  }

  it('previsualiza antes de tocar nada, señalando cada fila que no entra', async () => {
    const previa = await servicios.previsualizarImportacion(USUARIO, csvDePrueba(40));

    expect(previa.filas).toHaveLength(40);
    expect(previa.errores.map((e) => e.motivo)).toEqual([
      expect.stringContaining('obligatorios'),
      expect.stringContaining('Ningún contexto reconocido'),
      expect.stringContaining('«momentos»'),
    ]);
    expect(previa.contextosDesconocidos).toEqual(['Discoteca']);
  });

  it('las filas rechazadas se señalan por su línea del fichero', async () => {
    const previa = await servicios.previsualizarImportacion(USUARIO, csvDePrueba(40));
    // 40 filas buenas + cabecera = la primera mala es la 42.
    expect(previa.errores.map((e) => e.linea)).toEqual([42, 43, 44]);
  });

  it('importa 40 perfumes y el CSV exportado los devuelve todos (criterio 11)', async () => {
    const csv = csvDePrueba(40);
    const previa = await servicios.previsualizarImportacion(USUARIO, csv);
    const resultado = await servicios.importarColeccion(USUARIO, previa.filas, {
      modo: 'omitir',
    });

    expect(resultado.creados).toBe(40);
    expect(resultado.errores).toEqual([]);

    const exportado = await servicios.exportarColeccionCsv(USUARIO);
    const lineasDeLaCorrida = exportado
      .split('\r\n')
      .filter((l) => l.includes(marcaDeLaCorrida));
    expect(lineasDeLaCorrida).toHaveLength(40);
    expect(exportado).toContain('Importado 40');
    // Las listas se exportan con punto y coma, tal y como se importaron.
    expect(exportado).toContain('OTONO;INVIERNO');
  });

  it('reimportar el mismo fichero no duplica nada', async () => {
    const previa = await servicios.previsualizarImportacion(USUARIO, csvDePrueba(40));
    expect(previa.duplicados).toHaveLength(40);

    const resultado = await servicios.importarColeccion(USUARIO, previa.filas, {
      modo: 'omitir',
    });
    expect(resultado.creados).toBe(0);
    expect(resultado.omitidos).toBe(40);
  });

  describe('actualizar los que ya están', () => {
    const marca = `${marcaDeLaCorrida}-Recat`;
    const cabecera = 'nombre,marca,concentracion,valoracion,notas_fondo,contextos,estaciones,momentos';
    const original = `${cabecera}\nRecategorizado,${marca},EDP,4,,Gimnasio;Amigos,PRIMAVERA;VERANO,DIA`;
    // Sin valoración ni estado: lo que no viene no se toca.
    const corregido = `${cabecera}\nRecategorizado,${marca},EDP,,Vainilla,Cita;Amigos,PRIMAVERA;VERANO;OTONO,DIA;NOCHE`;

    async function filasExportadas() {
      const [cab, ...filas] = parsearCsv(await servicios.exportarColeccionCsv(USUARIO));
      return filas
        .map((f) => Object.fromEntries(cab!.map((c, i) => [c, f[i] ?? ''])))
        .filter((f) => f.marca === marca);
    }
    const ordenada = (lista: string) => lista.split(';').sort();

    it('dos frascos del mismo perfume, uno de ellos dado de alta como duplicado', async () => {
      const previa = await servicios.previsualizarImportacion(USUARIO, original);
      await servicios.importarColeccion(USUARIO, previa.filas, { modo: 'omitir' });
      const otra = await servicios.previsualizarImportacion(USUARIO, original);
      const resultado = await servicios.importarColeccion(USUARIO, otra.filas, { modo: 'duplicar' });
      expect(resultado.creados).toBe(1);
      expect(await filasExportadas()).toHaveLength(2);
    });

    it('la previsualización enseña qué cambia en cada eje', async () => {
      const previa = await servicios.previsualizarImportacion(USUARIO, corregido);
      expect(previa.actualizaciones).toEqual([
        expect.objectContaining({
          nombre: 'Recategorizado',
          frascos: 2,
          cambios: {
            contextos: { quitar: ['Gimnasio'], anadir: ['Cita'] },
            estaciones: { quitar: [], anadir: ['OTONO'] },
            momentos: { quitar: [], anadir: ['NOCHE'] },
          },
        }),
      ]);
    });

    it('reescribe la categorización de los dos frascos y no crea ninguno', async () => {
      const previa = await servicios.previsualizarImportacion(USUARIO, corregido);
      const resultado = await servicios.importarColeccion(USUARIO, previa.filas, {
        modo: 'actualizar',
      });
      expect(resultado).toEqual({ creados: 0, actualizados: 1, omitidos: 0, errores: [] });

      const filas = await filasExportadas();
      expect(filas).toHaveLength(2);
      for (const f of filas) {
        expect(ordenada(f.contextos!)).toEqual(['Amigos', 'Cita']);
        expect(ordenada(f.estaciones!)).toEqual(['OTONO', 'PRIMAVERA', 'VERANO']);
        expect(ordenada(f.momentos!)).toEqual(['DIA', 'NOCHE']);
        // La valoración no venía: se conserva. La ficha no tenía notas: se completa.
        expect(f.valoracion).toBe('4');
        expect(f.estado).toBe('LO_TENGO');
        expect(f.notas_fondo).toBe('Vainilla');
      }
    });

    it('reconoce por la URL de Fragrantica aunque la marca guardada sea otra', async () => {
      const url = `https://www.fragrantica.es/perfume/X/Por-Url-${Date.now()}.html`;
      const cab = 'nombre,marca,contextos,estaciones,momentos,fragrantica_url';
      const alta = `${cab}\nPor URL,${marca} Perfumes,Gimnasio,VERANO,DIA,${url}`;
      const previaAlta = await servicios.previsualizarImportacion(USUARIO, alta);
      await servicios.importarColeccion(USUARIO, previaAlta.filas, { modo: 'omitir' });

      const corto = `${cab}\nPor URL,${marca},Oficina,VERANO,DIA,${url}`;
      const previa = await servicios.previsualizarImportacion(USUARIO, corto);
      expect(previa.duplicados).toEqual([`Por URL · ${marca}`]);
      const resultado = await servicios.importarColeccion(USUARIO, previa.filas, {
        modo: 'actualizar',
      });
      expect(resultado).toMatchObject({ creados: 0, actualizados: 1 });
    });

    it('volver a previsualizar el mismo fichero ya no ve cambios', async () => {
      const previa = await servicios.previsualizarImportacion(USUARIO, corregido);
      expect(previa.actualizaciones).toEqual([expect.objectContaining({ cambios: null })]);
    });
  });

  it('la importación deduplica las notas por nombre normalizado', async () => {
    // Las 41 filas traen "Oud" y "Ámbar"; ambas ya existían en las semillas,
    // así que no debe haberse creado ninguna nota repetida.
    const notas = await consultas.listarNotas();
    const normalizados = notas.map((n) => n.nombreNormalizado);
    expect(new Set(normalizados).size).toBe(normalizados.length);
    expect(normalizados.filter((n) => n === 'oud')).toHaveLength(1);
    expect(normalizados.filter((n) => n === 'ambar')).toHaveLength(1);
  });

  it('la copia JSON incluye todo y declara su versión', async () => {
    const copia = await servicios.copiaCompleta(USUARIO);
    expect(copia.version).toBe(2);
    // Los perfumes son frascos; el nombre y la marca van en su ficha.
    const fichasDeLaCorrida = new Set(
      copia.fichas.filter((f) => f.marca === marcaDeLaCorrida).map((f) => f.id),
    );
    expect(fichasDeLaCorrida.size).toBe(40);
    expect(copia.perfumes.filter((p) => fichasDeLaCorrida.has(p.fichaId))).toHaveLength(40);
    expect(copia.fichaNota.every((n) => copia.fichas.some((f) => f.id === n.fichaId))).toBe(true);
    expect(copia.contextos).toHaveLength(6);
    // Los ocho ajustes de las semillas tienen que estar; puede haber más
    // (el recordatorio de la 10.4 añade el suyo cuando se configura).
    const claves = copia.ajustes.map((a) => a.clave);
    expect(claves).toEqual(
      expect.arrayContaining([
        'ubicacion',
        'umbral_verano',
        'umbral_verano_entretiempo',
        'umbral_entretiempo',
        'umbral_entretiempo_invierno',
        'bochorno_humedad_pct',
        'bochorno_temperatura_min',
        'bochorno_incremento',
      ]),
    );
  });
});
