/**
 * Exportacion de la coleccion (seccion 9) contra un PostgreSQL de verdad.
 *
 * Se salta sola si no hay `DATABASE_URL`, asi que `npm test` sigue siendo
 * instantaneo en una maquina sin base de datos. Cubre lo que los tests de
 * dominio no ven: que el CSV y el JSON para IA salen enteros de la base.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';

import { CABECERAS_COLECCION, parsearCsv } from '@/dominio/csv';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;

let USUARIO: string;

cuando('exportación de la colección (sección 9)', () => {
  let servicios: typeof import('@/servicios/datos');
  const marcaDeLaCorrida = `Prueba-${Date.now()}`;

  afterAll(() => borrarUsuarioDePruebas(USUARIO));

  beforeAll(async () => {
    USUARIO = await crearUsuarioDePruebas('datos');
    servicios = await import('@/servicios/datos');
    const perfumes = await import('@/servicios/perfumes');
    const consultas = await import('@/servicios/consultas');
    const [oficina, casa] = await consultas.listarContextos(USUARIO);
    for (let i = 1; i <= 12; i++) {
      await perfumes.crearPerfume(USUARIO, {
        nombre: `Exportado ${i}`,
        marca: marcaDeLaCorrida,
        concentracion: 'EDP',
        estado: i === 12 ? 'DECANT' : 'LO_TENGO',
        valoracion: (i % 5) + 1,
        notas: [
          { nombre: 'Oud', nivel: 'FONDO' },
          { nombre: 'Ámbar', nivel: 'FONDO' },
        ],
        familiaIds: [],
        contextoIds: [oficina!.id, casa!.id],
        estaciones: ['OTONO', 'INVIERNO'],
        momentos: ['NOCHE'],
      });
    }
  });

  it('el CSV de la colección trae todos los frascos con sus campos', async () => {
    const filas = parsearCsv(await servicios.exportarColeccionCsv(USUARIO));
    const [cabecera, ...resto] = filas;
    expect(cabecera).toEqual([...CABECERAS_COLECCION]);
    const col = (nombre: string) => cabecera!.indexOf(nombre);
    const mias = resto.filter((f) => f[col('marca')] === marcaDeLaCorrida);
    expect(mias).toHaveLength(12);
    const primero = mias.find((f) => f[col('nombre')] === 'Exportado 1')!;
    expect(primero[col('estaciones')]!.split(';').sort()).toEqual(['INVIERNO', 'OTONO']);
    expect(primero[col('momentos')]).toBe('NOCHE');
    expect(primero[col('notas_fondo')]!.split(';').sort()).toEqual(['Oud', 'Ámbar'].sort());
    expect(mias.filter((f) => f[col('estado')] === 'DECANT')).toHaveLength(1);
  });

  it('el CSV de usos sale aunque no haya ninguno, con su cabecera', async () => {
    const filas = parsearCsv(await servicios.exportarUsosCsv(USUARIO));
    expect(filas[0]).toContain('fecha');
    expect(filas).toHaveLength(1);
  });

  it('el JSON para IA separa la colección de los decants', async () => {
    const doc = await servicios.exportarColeccionIa(USUARIO, null, '2026-12-18');
    expect(doc.resumen.perfumes).toBe(11);
    expect(doc.coleccion).toHaveLength(11);
    expect(doc.decants).toHaveLength(1);
    expect(doc).not.toHaveProperty('ubicacion_habitual');
  });
});
