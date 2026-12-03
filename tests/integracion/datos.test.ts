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
      omitirDuplicados: true,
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
      omitirDuplicados: true,
    });
    expect(resultado.creados).toBe(0);
    expect(resultado.omitidos).toBe(40);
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
