/**
 * El tiempo: que se pregunta a Open-Meteo y cuando. Contra PostgreSQL, con un
 * Open-Meteo de mentira; se salta sola sin `DATABASE_URL`.
 */
import { afterAll, afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import { eq } from 'drizzle-orm';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const dia = (n: number) => new Date(Date.now() + n * 86_400_000).toISOString().slice(0, 10);

cuando('clima', () => {
  // Un sitio que no use ningun otro test.
  const lat = -40 - Math.floor(Math.random() * 9999) / 1000;
  const aqui = { lat, lon: 12.34, etiqueta: 'Prueba' };
  let pedidos: { desde: string; hasta: string }[];
  let grados: number;
  let falla: number | null;

  beforeEach(async () => {
    pedidos = [];
    grados = 20;
    falla = null;
    (await import('@/servicios/clima')).olvidarClimaEnMemoria();
    vi.stubGlobal('fetch', async (url: string) => {
      const q = new URL(url).searchParams;
      const [desde, hasta] = [q.get('start_date')!, q.get('end_date')!];
      pedidos.push({ desde, hasta });
      if (falla) return new Response('{}', { status: falla });
      const time: string[] = [];
      for (let d = desde; d <= hasta; ) {
        time.push(d);
        d = new Date(Date.parse(`${d}T00:00:00Z`) + 86_400_000).toISOString().slice(0, 10);
      }
      return Response.json({
        daily: {
          time,
          temperature_2m_max: time.map((_, i) => grados + i),
          temperature_2m_min: time.map(() => 5),
          relative_humidity_2m_mean: time.map(() => 50),
        },
      });
    });
  });
  afterEach(() => vi.unstubAllGlobals());
  afterAll(async () => {
    const { crearDb, schema } = await import('@/db');
    await crearDb().delete(schema.climaDiario).where(eq(schema.climaDiario.lat, lat.toFixed(5)));
  });

  it('un viaje es una petición, y la previsión se recuerda un rato', async () => {
    const { obtenerClima, obtenerClimas } = await import('@/servicios/clima');
    const dias = await obtenerClimas(aqui, [dia(2), dia(3), dia(4)]);
    expect(dias.map((d) => d?.temperaturaMax)).toEqual([20, 21, 22]);
    expect(pedidos).toEqual([{ desde: dia(2), hasta: dia(4) }]);
    expect((await obtenerClima(aqui, dia(3)))?.temperaturaMax).toBe(21);
    expect(pedidos).toHaveLength(1);
  });

  it('tras un fallo no vuelve a preguntar lo mismo enseguida', async () => {
    const { obtenerClima } = await import('@/servicios/clima');
    falla = 503;
    expect(await obtenerClima(aqui, dia(5))).toBeNull();
    expect(await obtenerClima(aqui, dia(5))).toBeNull();
    expect(pedidos).toHaveLength(1);
  });

  it('un día guardado antes de acabar se corrige, y si no se puede vale lo que había', async () => {
    const { obtenerClima, olvidarClimaEnMemoria } = await import('@/servicios/clima');
    const { crearDb, schema } = await import('@/db');
    const fecha = dia(-5);
    const fila = eq(schema.climaDiario.lat, lat.toFixed(5));
    await crearDb().insert(schema.climaDiario).values({
      lat: lat.toFixed(5), lon: '12.34000', fecha, temperaturaMax: '11', temperaturaMin: '1',
      obtenidoEn: new Date(`${fecha}T07:00:00Z`),
    });
    falla = 503;
    expect((await obtenerClima(aqui, fecha))?.temperaturaMax).toBe(11);
    falla = null;
    olvidarClimaEnMemoria();
    expect((await obtenerClima(aqui, fecha))?.temperaturaMax).toBe(20);
    const [guardada] = await crearDb().select().from(schema.climaDiario).where(fila);
    expect(guardada).toMatchObject({ temperaturaMax: '20.0', humedadMedia: '50.00' });
    // Ya es lo que hizo: no se vuelve a pedir.
    grados = 30;
    expect((await obtenerClima(aqui, fecha))?.temperaturaMax).toBe(20);
    expect(pedidos).toHaveLength(2);
  });
});
