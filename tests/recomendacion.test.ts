/**
 * Seccion 7.2 — Motor de recomendacion.
 *
 * Filtros duros: lo que se tiene (LO_TENGO, o un DECANT sin gastar) y no archivado.
 *   1. Candidatos con idoneidad 100.
 *   2. Orden por dias desde el ultimo uso, de mas a menos.
 *   3. Los tres primeros.
 *   4. Si hay menos de tres, se completa con idoneidad 67 marcados como parciales,
 *      indicando que eje falla.
 *
 * Decidido con el usuario: una sola lista. Los nunca usados entran en ella como
 * los que mas tiempo llevan sin usar, y los empates de tiempo se barajan.
 */
import { describe, expect, it } from 'vitest';
import { porQueNoHayRecomendacion, recomendar } from '@/dominio/recomendacion';
import type { PerfumeCandidato, PeticionRecomendacion } from '@/dominio/recomendacion';

const OFICINA = 'ctx-oficina';
const CASA = 'ctx-casa';
const HOY = '2026-11-15';

/** Perfume que encaja en todo por defecto: Oficina, Día y otoño. */
function candidato(
  nombre: string,
  parcial: Partial<PerfumeCandidato> = {},
): PerfumeCandidato {
  return {
    id: `id-${nombre.toLowerCase().replaceAll(' ', '-')}`,
    nombre,
    marca: 'Lattafa',
    estado: 'LO_TENGO',
    archivado: false,
    momentos: ['DIA', 'NOCHE'],
    contextos: [OFICINA, CASA],
    estaciones: ['OTONO', 'INVIERNO'],
    ultimoUso: null,
    vecesUsado: 0,
    ...parcial,
  };
}

/** Perfume con historial: usado por ultima vez hace `dias` dias. */
function usadoHace(nombre: string, dias: number, parcial: Partial<PerfumeCandidato> = {}) {
  const fecha = new Date(`${HOY}T00:00:00Z`);
  fecha.setUTCDate(fecha.getUTCDate() - dias);
  return candidato(nombre, {
    ultimoUso: fecha.toISOString().slice(0, 10),
    vecesUsado: 3,
    ...parcial,
  });
}

const peticion = (
  coleccion: PerfumeCandidato[],
  parcial: Partial<PeticionRecomendacion> = {},
): PeticionRecomendacion => ({
  coleccion,
  momento: 'DIA',
  contextoId: OFICINA,
  estacionesCompatibles: ['OTONO'],
  hoy: HOY,
  ...parcial,
});

const nombres = (lista: { perfume: PerfumeCandidato }[]) => lista.map((r) => r.perfume.nombre);

describe('filtros duros', () => {
  it('deja fuera los LO_TUVE (criterio 9)', () => {
    const resultado = recomendar(
      peticion([
        usadoHace('Khamrah', 40),
        usadoHace('Asad', 30, { estado: 'LO_TUVE' }),
      ]),
    );
    expect(nombres(resultado.recomendaciones)).toEqual(['Khamrah']);
  });

  it('deja fuera los archivados', () => {
    const resultado = recomendar(
      peticion([usadoHace('Khamrah', 40), usadoHace('Asad', 50, { archivado: true })]),
    );
    expect(nombres(resultado.recomendaciones)).toEqual(['Khamrah']);
  });

  it('los decants entran en la misma lista que los frascos, por tiempo sin usar', () => {
    const resultado = recomendar(
      peticion([
        usadoHace('Khamrah', 10),
        usadoHace('Aventus', 40, { estado: 'DECANT' }),
        usadoHace('Asad', 20),
      ]),
    );
    expect(nombres(resultado.recomendaciones)).toEqual(['Aventus', 'Asad', 'Khamrah']);
    expect(resultado.recomendaciones[0]!.perfume.estado).toBe('DECANT');
  });

  it('deja fuera los decants que se han acabado', () => {
    const resultado = recomendar(
      peticion([
        usadoHace('Khamrah', 10),
        usadoHace('Aventus', 40, { estado: 'DECANT_GASTADO' }),
      ]),
    );
    expect(nombres(resultado.recomendaciones)).toEqual(['Khamrah']);
  });

  it('el filtro de archivado tambien se aplica a los nunca usados', () => {
    const resultado = recomendar(
      peticion([candidato('Nuevo'), candidato('Guardado', { archivado: true })]),
    );
    expect(nombres(resultado.recomendaciones)).toEqual(['Nuevo']);
  });
});

describe('orden por dias desde el ultimo uso, de mas a menos', () => {
  it('ordena los de idoneidad total por tiempo sin usar', () => {
    const resultado = recomendar(
      peticion([
        usadoHace('Reciente', 2),
        usadoHace('Antiguo', 120),
        usadoHace('Medio', 47),
      ]),
    );
    expect(nombres(resultado.recomendaciones)).toEqual(['Antiguo', 'Medio', 'Reciente']);
    expect(resultado.recomendaciones[0]?.diasSinUsar).toBe(120);
    expect(resultado.recomendaciones[2]?.diasSinUsar).toBe(2);
  });

  it('devuelve como mucho tres (criterio 8)', () => {
    const resultado = recomendar(
      peticion([
        usadoHace('A', 10),
        usadoHace('B', 20),
        usadoHace('C', 30),
        usadoHace('D', 40),
        usadoHace('E', 50),
      ]),
    );
    expect(nombres(resultado.recomendaciones)).toEqual(['E', 'D', 'C']);
  });

  it('un uso de hoy cuenta como cero dias sin usar y va el ultimo', () => {
    const resultado = recomendar(peticion([usadoHace('Hoy', 0), usadoHace('Ayer', 1)]));
    expect(nombres(resultado.recomendaciones)).toEqual(['Ayer', 'Hoy']);
    expect(resultado.recomendaciones[1]?.diasSinUsar).toBe(0);
    // «Llevas 0 días sin ponértelo» no es una frase que diga nadie.
    expect(resultado.recomendaciones[1]?.explicacion).toMatch(/^Te lo has puesto hoy/);
    expect(resultado.recomendaciones[1]?.explicacion).not.toContain('0 días');
  });

  it('para mañana cuenta los dias hasta mañana', () => {
    const resultado = recomendar(
      peticion([usadoHace('Hoy', 0), usadoHace('Antes', 5)], {
        hoy: '2026-11-16',
        paraManana: true,
      }),
    );
    expect(nombres(resultado.recomendaciones)).toEqual(['Antes', 'Hoy']);
    expect(resultado.recomendaciones[0]?.explicacion).toMatch(/^Llevas 6 días/);
    expect(resultado.recomendaciones[1]?.explicacion).toMatch(/^Llevas 1 día sin/);
  });

  it('un uso ya apuntado para mañana no dice «te lo has puesto hoy»', () => {
    const manana = candidato('Apuntado', { ultimoUso: '2026-11-16', vecesUsado: 1 });
    const paraManana = recomendar(peticion([manana], { hoy: '2026-11-16', paraManana: true }));
    expect(paraManana.recomendaciones[0]?.explicacion).toMatch(/^Ya lo tienes apuntado para mañana/);
    // Y pidiendo para hoy tampoco sale «Llevas -1 días».
    const paraHoy = recomendar(peticion([manana]));
    expect(paraHoy.recomendaciones[0]?.explicacion).toMatch(/^Lo tienes apuntado para mañana/);
  });

  it('a igualdad de dias el orden se baraja, no va por nombre', () => {
    const empatados = ['Asad', 'Khamrah', 'Yara', 'Hawas', 'Bade'].map((n) => usadoHace(n, 30));
    const vistos = new Set<string>();
    for (let semilla = 0; semilla < 40; semilla++) {
      let x = semilla;
      const aleatorio = () => ((x = (x * 9301 + 49297) % 233280) / 233280);
      const r = recomendar(peticion(empatados, { aleatorio }));
      vistos.add(nombres(r.recomendaciones)[0]!);
    }
    expect(vistos.size).toBeGreaterThan(1);
  });

  it('el barajado no rompe el orden por tiempo sin usar', () => {
    const resultado = recomendar(
      peticion([usadoHace('Viejo', 90), usadoHace('A', 30), usadoHace('B', 30)], {
        aleatorio: Math.random,
      }),
    );
    expect(nombres(resultado.recomendaciones)[0]).toBe('Viejo');
    expect(nombres(resultado.recomendaciones).slice(1).sort()).toEqual(['A', 'B']);
  });

  it('sin fuente de azar el orden es el mismo durante todo el dia', () => {
    const coleccion = ['Asad', 'Khamrah', 'Yara', 'Hawas', 'Bade'].map((n) => usadoHace(n, 30));
    const una = nombres(recomendar(peticion(coleccion)).recomendaciones);
    const otra = nombres(recomendar(peticion([...coleccion].reverse())).recomendaciones);
    expect(otra).toEqual(una);
  });

  it('"Otro" deja entrar la siguiente de la misma lista barajada', () => {
    const coleccion = ['Asad', 'Khamrah', 'Yara', 'Hawas', 'Bade'].map((n) => usadoHace(n, 30));
    const [primera, segunda, tercera] = nombres(recomendar(peticion(coleccion)).recomendaciones);
    const tras = recomendar(
      peticion(coleccion, { descartados: [`id-${primera!.toLowerCase()}`] }),
    );
    expect(nombres(tras.recomendaciones).slice(0, 2)).toEqual([segunda, tercera]);
  });
});

describe('los nunca usados van en la misma lista', () => {
  it('van primeros, como los que mas tiempo llevan sin usar', () => {
    const resultado = recomendar(peticion([usadoHace('Khamrah', 500), candidato('Sin estrenar')]));
    expect(nombres(resultado.recomendaciones)).toEqual(['Sin estrenar', 'Khamrah']);
    expect(resultado.recomendaciones[0]?.diasSinUsar).toBeNull();
    expect(resultado.recomendaciones[0]?.motivo).toMatch(/^Aún no lo has estrenado/);
  });

  it('tambien tienen que encajar: una total usada va antes que una parcial sin estrenar', () => {
    const resultado = recomendar(
      peticion([candidato('Nocturno', { momentos: ['NOCHE'] }), usadoHace('Khamrah', 3)]),
    );
    expect(nombres(resultado.recomendaciones)).toEqual(['Khamrah', 'Nocturno']);
    expect(resultado.recomendaciones[1]?.parcial).toBe(true);
  });

  it('una idoneidad de 33 no entra aunque no se haya estrenado', () => {
    const resultado = recomendar(
      peticion([candidato('Malo', { momentos: ['NOCHE'], contextos: [CASA] })]),
    );
    expect(resultado.recomendaciones).toEqual([]);
  });

  it('entre varios nunca usados el orden se baraja', () => {
    const nuevos = ['A', 'B', 'C', 'D', 'E'].map((n) => candidato(n));
    const vistos = new Set<string>();
    for (let semilla = 1; semilla < 40; semilla++) {
      let x = semilla;
      const aleatorio = () => ((x = (x * 9301 + 49297) % 233280) / 233280);
      vistos.add(nombres(recomendar(peticion(nuevos, { aleatorio })).recomendaciones)[0]!);
    }
    expect(vistos.size).toBeGreaterThan(1);
  });
});

describe('relleno con coincidencias parciales', () => {
  it('completa hasta tres con idoneidad 67 marcados como parciales', () => {
    const resultado = recomendar(
      peticion([
        usadoHace('Total', 10),
        usadoHace('SoloNoche', 90, { momentos: ['NOCHE'] }),
        usadoHace('OtroContexto', 80, { contextos: [CASA] }),
      ]),
    );
    expect(nombres(resultado.recomendaciones)).toEqual(['Total', 'SoloNoche', 'OtroContexto']);
    expect(resultado.recomendaciones.map((r) => r.parcial)).toEqual([false, true, true]);
    expect(resultado.recomendaciones.map((r) => r.idoneidad.pct)).toEqual([100, 67, 67]);
  });

  it('las totales van siempre antes que las parciales, aunque lleven menos tiempo sin usar', () => {
    const resultado = recomendar(
      peticion([
        usadoHace('ParcialAntigua', 300, { momentos: ['NOCHE'] }),
        usadoHace('TotalReciente', 1),
      ]),
    );
    expect(nombres(resultado.recomendaciones)).toEqual(['TotalReciente', 'ParcialAntigua']);
  });

  it('las parciales tambien se ordenan entre si por tiempo sin usar', () => {
    const resultado = recomendar(
      peticion([
        usadoHace('ParcialNueva', 5, { momentos: ['NOCHE'] }),
        usadoHace('ParcialVieja', 200, { momentos: ['NOCHE'] }),
      ]),
    );
    expect(nombres(resultado.recomendaciones)).toEqual(['ParcialVieja', 'ParcialNueva']);
  });

  it('indica que eje falla en cada parcial', () => {
    const resultado = recomendar(
      peticion([usadoHace('SoloNoche', 90, { momentos: ['NOCHE'] })]),
    );
    const parcial = resultado.recomendaciones[0];
    expect(parcial?.idoneidad.detalle).toEqual({
      momento: false,
      contexto: true,
      estacion: true,
    });
    expect(parcial?.ejesQueFallan).toEqual(['momento']);
    expect(parcial?.explicacion).toContain('marcado solo para noche');
  });

  it('nunca baja de 67: una idoneidad de 33 no entra ni para rellenar', () => {
    const resultado = recomendar(
      peticion([usadoHace('Malo', 500, { momentos: ['NOCHE'], contextos: [CASA] })]),
    );
    expect(resultado.recomendaciones).toEqual([]);
  });
});

describe('boton "Otro": descarta y muestra la siguiente (criterio 8)', () => {
  const coleccion = [
    usadoHace('A', 100),
    usadoHace('B', 80),
    usadoHace('C', 60),
    usadoHace('D', 40),
  ];

  it('sin descartes devuelve las tres primeras', () => {
    expect(nombres(recomendar(peticion(coleccion)).recomendaciones)).toEqual(['A', 'B', 'C']);
  });

  it('al descartar una entra la cuarta en su lugar', () => {
    const resultado = recomendar(peticion(coleccion, { descartados: ['id-b'] }));
    expect(nombres(resultado.recomendaciones)).toEqual(['A', 'C', 'D']);
  });

  it('los descartes se acumulan durante el dia', () => {
    const resultado = recomendar(peticion(coleccion, { descartados: ['id-a', 'id-b'] }));
    expect(nombres(resultado.recomendaciones)).toEqual(['C', 'D']);
  });

  it('descartar tambien saca a los nunca usados', () => {
    const resultado = recomendar(
      peticion([candidato('Nuevo'), candidato('Otro nuevo')], { descartados: ['id-nuevo'] }),
    );
    expect(nombres(resultado.recomendaciones)).toEqual(['Otro nuevo']);
  });
});

describe('explicacion de cada recomendacion', () => {
  it('el motivo es la explicacion sin los promedios, que la tarjeta pinta aparte', () => {
    const resultado = recomendar(
      peticion([
        usadoHace('Khamrah', 47, {
          promedios: { spraysHabituales: 6, duracionEsperada: 'DE_6_8H', valoracionMedia: 4 },
        }),
      ]),
    );
    const [r] = resultado.recomendaciones;
    expect(r?.explicacion).toContain('sueles echarte 6 sprays');
    expect(r?.motivo).toContain('Llevas 47 días sin ponértelo');
    expect(r?.motivo).not.toContain('sprays');
    expect(r?.motivo).not.toContain('durar');
    expect(r?.motivo.endsWith('.')).toBe(true);
  });

  it('escribe «Día e invierno», no «Día y invierno»', () => {
    const resultado = recomendar(
      peticion([usadoHace('Khamrah', 47)], { nombreContexto: 'Oficina', estacionesCompatibles: ['INVIERNO'] }),
    );
    expect(resultado.recomendaciones[0]?.explicacion).toContain('encaja con Oficina, Día e invierno');
  });

  it('junta tiempo sin usar, encaje y promedios (ejemplo de la especificacion)', () => {
    const resultado = recomendar(
      peticion(
        [
          usadoHace('Khamrah', 47, {
            promedios: { spraysHabituales: 6, duracionEsperada: 'DE_6_8H', valoracionMedia: 4.5 },
          }),
        ],
        { nombreContexto: 'Oficina' },
      ),
    );
    expect(resultado.recomendaciones[0]?.explicacion).toBe(
      'Llevas 47 días sin ponértelo · encaja con Oficina, Día y otoño · sueles echarte 6 sprays · te suele durar 6-8h.',
    );
  });

  it('omite los promedios que no existen todavia', () => {
    const resultado = recomendar(
      peticion([usadoHace('Khamrah', 47)], { nombreContexto: 'Oficina' }),
    );
    const explicacion = resultado.recomendaciones[0]?.explicacion ?? '';
    expect(explicacion).toContain('Llevas 47 días sin ponértelo');
    expect(explicacion).not.toContain('sprays');
    expect(explicacion).not.toContain('durar');
  });

  it('el singular de un dia esta bien escrito', () => {
    const resultado = recomendar(peticion([usadoHace('Khamrah', 1)], { nombreContexto: 'Oficina' }));
    expect(resultado.recomendaciones[0]?.explicacion).toContain('Llevas 1 día sin ponértelo');
  });
});

describe('casos limite', () => {
  it('una coleccion vacia no revienta', () => {
    const resultado = recomendar(peticion([]));
    expect(resultado.recomendaciones).toEqual([]);
  });

  it('no muta la coleccion que recibe', () => {
    const coleccion = [usadoHace('B', 10), usadoHace('A', 20)];
    const copia = coleccion.map((p) => p.nombre);
    recomendar(peticion(coleccion));
    expect(coleccion.map((p) => p.nombre)).toEqual(copia);
  });

  it('el limite es configurable para la pantalla que lo necesite', () => {
    const resultado = recomendar(
      peticion([usadoHace('A', 10), usadoHace('B', 20), usadoHace('C', 30), usadoHace('D', 40)], {
        limite: 2,
      }),
    );
    expect(resultado.recomendaciones).toHaveLength(2);
  });

  it('un perfume con vecesUsado 0 pero con fecha de ultimo uso se trata como usado', () => {
    // Incoherencia defensiva: manda la fecha, que es el dato que ordena.
    const resultado = recomendar(peticion([candidato('Raro', { ultimoUso: '2026-01-01' })]));
    expect(nombres(resultado.recomendaciones)).toEqual(['Raro']);
    expect(resultado.recomendaciones[0]?.diasSinUsar).not.toBeNull();
  });
});

describe('por qué no hay recomendación', () => {
  it('sin nada disponible lo dice, sin culpar al contexto', () => {
    const causa = porQueNoHayRecomendacion(
      peticion([candidato('Vendido', { estado: 'LO_TUVE' }), candidato('Guardado', { archivado: true })]),
    );
    expect(causa).toEqual({ causa: 'SIN_PERFUMES' });
  });

  it('con solo decants sin gastar no dice que no hay perfumes', () => {
    const causa = porQueNoHayRecomendacion(
      peticion([candidato('Aventus', { estado: 'DECANT', contextos: [CASA] })]),
    );
    expect(causa).toMatchObject({ causa: 'NINGUNO_ENCAJA', disponibles: 1 });
    expect(
      porQueNoHayRecomendacion(peticion([candidato('Aventus', { estado: 'DECANT_GASTADO' })])),
    ).toEqual({ causa: 'SIN_PERFUMES' });
  });

  it('distingue cuando todo se ha descartado con «Otro»', () => {
    const causa = porQueNoHayRecomendacion(
      peticion([candidato('Khamrah'), candidato('Asad')], {
        descartados: ['id-khamrah', 'id-asad'],
      }),
    );
    expect(causa).toEqual({ causa: 'TODOS_DESCARTADOS', descartados: 2 });
  });

  it('cuando nada encaja, cuenta lo marcado en cada eje', () => {
    const causa = porQueNoHayRecomendacion(
      peticion(
        [
          candidato('Nocturno', { momentos: ['NOCHE'], contextos: [CASA], estaciones: ['OTONO'] }),
          candidato('Veraniego', { momentos: ['NOCHE'], contextos: [CASA], estaciones: ['VERANO'] }),
        ],
        { momento: 'DIA', contextoId: OFICINA, estacionesCompatibles: ['OTONO'] },
      ),
    );
    expect(causa).toEqual({
      causa: 'NINGUNO_ENCAJA',
      marcados: { contexto: 0, momento: 0, estacion: 1 },
      disponibles: 2,
      atemporal: false,
    });
    // Y es coherente con el motor: de verdad no recomienda nada.
    expect(
      recomendar(
        peticion(
          [
            candidato('Nocturno', { momentos: ['NOCHE'], contextos: [CASA], estaciones: ['OTONO'] }),
            candidato('Veraniego', { momentos: ['NOCHE'], contextos: [CASA], estaciones: ['VERANO'] }),
          ],
          { momento: 'DIA', contextoId: OFICINA, estacionesCompatibles: ['OTONO'] },
        ),
      ).recomendaciones,
    ).toHaveLength(0);
  });
});

describe('contexto atemporal (gimnasio)', () => {
  const GIMNASIO = 'ctx-gimnasio';
  const enElGimnasio = (coleccion: PerfumeCandidato[], parcial: Partial<PeticionRecomendacion> = {}) =>
    peticion(coleccion, {
      contextoId: GIMNASIO,
      contextoAtemporal: true,
      nombreContexto: 'Gimnasio',
      momento: 'NOCHE',
      estacionesCompatibles: ['INVIERNO'],
      ...parcial,
    });

  it('recomienda lo marcado para el gimnasio aunque sea de otra hora y otra estación', () => {
    const resultado = recomendar(
      enElGimnasio([
        usadoHace('Deportivo', 10, { contextos: [GIMNASIO], momentos: ['DIA'], estaciones: ['VERANO'] }),
        usadoHace('Khamrah', 40),
      ]),
    );
    expect(nombres(resultado.recomendaciones)).toEqual(['Deportivo']);
    const [r] = resultado.recomendaciones;
    expect(r?.idoneidad.pct).toBe(100);
    expect(r?.parcial).toBe(false);
    expect(r?.ejesQueFallan).toEqual([]);
  });

  it('el motivo no habla de la hora ni de la estación', () => {
    const [r] = recomendar(
      enElGimnasio([usadoHace('Deportivo', 10, { contextos: [GIMNASIO] })]),
    ).recomendaciones;
    expect(r?.motivo).toBe('Llevas 10 días sin ponértelo · encaja con Gimnasio.');
  });

  it('no rellena con parciales: lo que no es de gimnasio no encaja', () => {
    const resultado = recomendar(enElGimnasio([usadoHace('Khamrah', 40)]));
    expect(resultado.recomendaciones).toEqual([]);
    const causa = porQueNoHayRecomendacion(enElGimnasio([usadoHace('Khamrah', 40)]));
    expect(causa).toMatchObject({ causa: 'NINGUNO_ENCAJA', atemporal: true, marcados: { contexto: 0 } });
  });
});
