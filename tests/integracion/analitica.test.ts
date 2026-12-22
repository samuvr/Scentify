/** El panel de administracion y la ultima actividad. Se salta sin `DATABASE_URL`. */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { eq } from 'drizzle-orm';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;

cuando('Analítica', () => {
  let userId: string;
  beforeAll(async () => {
    userId = await crearUsuarioDePruebas('analitica');
  });
  afterAll(() => borrarUsuarioDePruebas(userId));

  it('usar la app apunta la actividad, como mucho una vez por hora', async () => {
    const { crearDb, schema } = await import('@/db');
    const { crearToken, sesionDeToken } = await import('@/servicios/tokens');
    const leer = async () =>
      (
        await crearDb()
          .select({ a: schema.usuario.ultimaActividadEn })
          .from(schema.usuario)
          .where(eq(schema.usuario.id, userId))
      )[0]!.a;
    const poner = (cuando: Date) =>
      crearDb().update(schema.usuario).set({ ultimaActividadEn: cuando }).where(eq(schema.usuario.id, userId));

    const { token } = await crearToken(userId, 'Test');
    expect(await leer()).toBeNull();
    await sesionDeToken(token);
    expect(await leer()).not.toBeNull();

    const haceUnRato = new Date(Date.now() - 10 * 60_000);
    await poner(haceUnRato);
    await sesionDeToken(token);
    expect(await leer()).toEqual(haceUnRato);

    await poner(new Date(Date.now() - 2 * 60 * 60_000));
    await sesionDeToken(token);
    expect(Date.now() - (await leer())!.getTime()).toBeLessThan(60_000);
  });

  it('la cuenta nueva y activa sale en el resumen, en la semana y en la lista', async () => {
    const a = await import('@/servicios/analitica');
    const resumen = await a.resumenDeUsuarios();
    expect(resumen.nuevos7).toBeGreaterThanOrEqual(1);
    expect(resumen.activos1).toBeGreaterThanOrEqual(1);
    expect(resumen.activos30).toBeGreaterThanOrEqual(resumen.activos7);
    expect(resumen.total).toBeGreaterThanOrEqual(resumen.conPerfume);

    const { altas, usos } = await a.porSemanas();
    expect(altas).toHaveLength(a.SEMANAS);
    expect(usos).toHaveLength(a.SEMANAS);
    expect(altas.at(-1)!.total).toBeGreaterThanOrEqual(1);

    for (const orden of ['recientes', 'activos'] as const) {
      const mia = (await a.listarUsuarios(orden)).find((u) => u.id === userId);
      expect(mia).toMatchObject({ perfumes: 0, usos: 0, conGoogle: false });
    }
    expect(Array.isArray(await a.perfumesPopulares())).toBe(true);
    expect((await a.resumenDeContenido()).usos.total).toBeGreaterThanOrEqual(0);
  });
});
