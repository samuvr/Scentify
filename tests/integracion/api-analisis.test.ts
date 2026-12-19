/**
 * API de la app nativa: la pantalla Analisis (huecos y reparto). Contra
 * PostgreSQL; se salta sola sin `DATABASE_URL`.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { llamar } from './api-v1';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);

cuando('API v1: análisis (huecos y reparto)', () => {
  const yo = { id: '', token: '' };
  const otra = { id: '', token: '' };
  /** Dos contextos que existen de dia y de noche: A esta marcado, B no. */
  const ctx = { a: '', b: '', nombreB: '' };
  let perfumeId = '';
  let rutas: Record<string, any>;

  beforeAll(async () => {
    const { crearToken } = await import('@/servicios/tokens');
    const { listarContextos } = await import('@/servicios/consultas');
    const { crearPerfume } = await import('@/servicios/perfumes');
    const { registrarUso, desplazarDias, hoyIso } = await import('@/servicios/usos');
    yo.id = await crearUsuarioDePruebas('api-analisis');
    yo.token = (await crearToken(yo.id)).token;
    otra.id = await crearUsuarioDePruebas('api-analisis-otra');
    otra.token = (await crearToken(otra.id)).token;

    const completos = (await listarContextos(yo.id)).filter(
      (c) => !c.atemporal && c.momentos.length === 2,
    );
    ctx.a = completos[0]!.id;
    ctx.b = completos[1]!.id;
    ctx.nombreB = completos[1]!.nombre;
    // Solo para A, de dia y en verano: todo lo demas son huecos.
    perfumeId = await crearPerfume(yo.id, {
      nombre: `Análisis ${RONDA}`,
      marca: 'Casa Análisis',
      concentracion: 'EDP',
      estado: 'LO_TENGO',
      notas: [],
      familiaIds: [],
      contextoIds: [ctx.a],
      estaciones: ['VERANO'],
      momentos: ['DIA'],
    });
    // Cuatro veces en B, de dia y en verano, sin tenerlo marcado: un hueco
    // vivido y una propuesta de añadir B que lo cerraria.
    const hoy = hoyIso('UTC');
    for (const dias of [5, 6, 7, 8]) {
      await registrarUso(yo.id, {
        perfumeId,
        contextoId: ctx.b,
        fecha: desplazarDias(hoy, -dias),
        momento: 'DIA',
        estacionesForzadas: ['VERANO'],
      });
    }
    rutas = { analisis: await import('@/app/api/v1/analisis/route') };
  });

  afterAll(async () => {
    await borrarUsuarioDePruebas(yo.id);
    await borrarUsuarioDePruebas(otra.id);
  });

  it('sin token o con uno que no vale, 401', async () => {
    expect((await llamar(rutas.analisis.GET)).estado).toBe(401);
    const r = await llamar(rutas.analisis.GET, { token: 'sct_no-vale' });
    expect(r.estado).toBe(401);
    expect(r.datos.error.codigo).toBe('NO_AUTENTICADO');
  });

  it('huecos: cobertura, vividos, teóricos por contexto y lo que ya cubres sin saberlo', async () => {
    const r = await llamar(rutas.analisis.GET, { token: yo.token });
    expect(r.estado).toBe(200);
    expect(r.datos.hoy).toMatch(/^\d{4}-\d{2}-\d{2}$/);
    const h = r.datos.huecos;

    // Solo cubre A · Verano · Día.
    expect(h.cubiertas).toBe(1);
    expect(h.totalCombinaciones).toBeGreaterThan(1);
    expect(h.totalHuecos).toBe(h.totalCombinaciones - 1);
    expect(h.porcentaje).toBe(Math.round(100 / h.totalCombinaciones));
    // Los cuatro usos fueron en un hueco.
    expect(h.coberturaReal).toBe(0);
    expect(h.frageles).toHaveLength(1);
    expect(h.frageles[0]).toMatchObject({ contextoId: ctx.a, momento: 'DIA', estacion: 'VERANO', cuantos: 1 });
    expect(h.frageles[0].descripcion).toContain('Verano · Día');

    expect(h.vividos).toEqual([
      {
        contextoId: ctx.b,
        momento: 'DIA',
        estacion: 'VERANO',
        nombreContexto: ctx.nombreB,
        descripcion: `${ctx.nombreB} · Verano · Día`,
        etiqueta: 'Verano · Día',
        textoWishlist: `${ctx.nombreB} + Verano + Día`,
        usos: 4,
      },
    ]);
    expect(h.totalTeoricos).toBe(h.totalHuecos - 1);
    const sumaTeoricos = h.teoricos.reduce((s: number, g: { huecos: unknown[] }) => s + g.huecos.length, 0);
    expect(sumaTeoricos).toBe(h.totalTeoricos);
    const grupoB = h.teoricos.find((g: { contextoId: string }) => g.contextoId === ctx.b);
    expect(grupoB.nombre).toBe(ctx.nombreB);
    expect(grupoB.huecos).toHaveLength(7);
    // Un atemporal es una casilla sola, sin momento ni estacion.
    const atemporal = h.teoricos
      .flatMap((g: { huecos: any[] }) => g.huecos)
      .find((c: { momento: string | null }) => c.momento === null);
    if (atemporal) expect(atemporal.etiqueta).toBe('Cualquier día y estación');

    expect(h.cubresSinSaberlo).toHaveLength(1);
    expect(h.cubresSinSaberlo[0]).toMatchObject({
      perfumeId,
      eje: 'contexto',
      valor: ctx.b,
      accion: 'añadir',
      usos: 4,
      cierra: 1,
      nombreValor: ctx.nombreB,
    });
    expect(h.cubresSinSaberlo[0].explicacion).toContain(`para ${ctx.nombreB}`);
    expect(h.contextos.map((c: { id: string }) => c.id)).toContain(ctx.b);
  });

  it('reparto: cada contexto con sus casillas, la frecuencia real y lo que va cojo', async () => {
    const r = await llamar(rutas.analisis.GET, { token: yo.token });
    const rep = r.datos.reparto;
    expect(rep.diasFrecuenciaReal).toBe(90);
    expect(rep.contextos.map((c: { id: string }) => c.id)).toEqual(
      r.datos.huecos.contextos.map((c: { id: string }) => c.id),
    );

    const a = rep.contextos.find((c: { id: string }) => c.id === ctx.a);
    expect(a.conNoche).toBe(true);
    expect(a.momentos).toEqual(['DIA', 'NOCHE']);
    expect(a.casillas).toHaveLength(8);
    const veranoDia = a.casillas.find(
      (c: { momento: string; estacion: string }) => c.momento === 'DIA' && c.estacion === 'VERANO',
    );
    expect(veranoDia).toMatchObject({ cuantos: 1, partes: [a.nombre, 'Día', 'Verano'] });
    expect(veranoDia.descripcion).toBe(`${a.nombre} · Día · Verano`);
    expect(veranoDia.textoWishlist).toBe(`${a.nombre} + Día + Verano`);
    expect(a.real).toEqual({ usosSemana: 0, pctNoche: null });

    // Los cuatro usos de B, en una semana de historial: ~4 por semana, ninguno de noche.
    const b = rep.contextos.find((c: { id: string }) => c.id === ctx.b);
    expect(b.real.usosSemana).toBeGreaterThan(0);
    expect(b.real.pctNoche).toBe(0);

    for (const c of rep.porReforzar) expect(['vacia', 'escasa']).toContain(c.nivel);
    for (const c of rep.holgadas) expect(c.nivel).toBe('holgada');
    expect(typeof rep.equilibrado).toBe('boolean');
    expect(rep.sinFrecuencia).toEqual(
      rep.contextos
        .filter((c: { usosSemana: number | null }) => c.usosSemana === null)
        .map((c: { id: string; nombre: string }) => ({ id: c.id, nombre: c.nombre })),
    );
  });

  it('X-Zona-Horaria decide que dia es hoy; una zona que no vale no rompe nada', async () => {
    const pedir = async (zona: string) => {
      const respuesta = await rutas.analisis.GET(
        new Request('http://localhost/api/v1/analisis?estacion=NO_EXISTE', {
          headers: { authorization: `Bearer ${yo.token}`, 'x-zona-horaria': zona },
        }),
        { params: Promise.resolve({}) },
      );
      return { estado: respuesta.status, datos: await respuesta.json() };
    };
    // +14 y -11: siempre en dias distintos.
    const delante = await pedir('Pacific/Kiritimati');
    const detras = await pedir('Pacific/Pago_Pago');
    expect(delante.estado).toBe(200);
    expect(detras.estado).toBe(200);
    expect(delante.datos.hoy > detras.datos.hoy).toBe(true);
    // Los usos son de hace 5-8 dias: siguen dentro de la ventana en las dos.
    expect(delante.datos.huecos.vividos).toHaveLength(1);
    expect(detras.datos.huecos.vividos).toHaveLength(1);

    const mala = await pedir('No/Existe');
    expect(mala.estado).toBe(200);
    expect(mala.datos.hoy).toMatch(/^\d{4}-\d{2}-\d{2}$/);
  });

  it('cada cuenta ve solo lo suyo', async () => {
    const r = await llamar(rutas.analisis.GET, { token: otra.token });
    expect(r.estado).toBe(200);
    const h = r.datos.huecos;
    expect(h.cubiertas).toBe(0);
    expect(h.porcentaje).toBe(0);
    expect(h.coberturaReal).toBeNull();
    expect(h.vividos).toEqual([]);
    expect(h.cubresSinSaberlo).toEqual([]);
    expect(h.frageles).toEqual([]);
    const ids = h.contextos.map((c: { id: string }) => c.id);
    expect(ids).not.toContain(ctx.a);
    expect(ids).not.toContain(ctx.b);
    expect(JSON.stringify(r.datos)).not.toContain(perfumeId);
    for (const c of r.datos.reparto.contextos) {
      expect(c.real).toEqual({ usosSemana: 0, pctNoche: null });
      for (const casilla of c.casillas) expect(casilla.cuantos).toBe(0);
    }
  });
});
