/**
 * Lo que una cuenta no puede hacerle a las demas, y los guardados que tienen
 * que entrar enteros o no entrar. Contra PostgreSQL; se salta sola sin
 * `DATABASE_URL`.
 */
import { afterAll, beforeAll, describe, expect, it, vi } from 'vitest';
import { eq, inArray, like } from 'drizzle-orm';
import { llamar } from './api-v1';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const { sendNotification, sesion } = vi.hoisted(() => ({
  sendNotification: vi.fn(),
  sesion: { cookie: undefined as string | undefined },
}));
vi.mock('web-push', () => ({ default: { setVapidDetails: () => undefined, sendNotification } }));
vi.mock('next/headers', () => ({
  cookies: async () => ({
    get: () => (sesion.cookie ? { value: sesion.cookie } : undefined),
    set: (_n: string, valor: string) => void (sesion.cookie = valor),
    delete: () => void (sesion.cookie = undefined),
  }),
  headers: async () => new Headers(),
}));

vi.mock('next/cache', () => ({ revalidatePath: () => undefined }));

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const R = crypto.randomUUID().replace(/-/g, '').slice(0, 10);

cuando('Topes y guardados completos', () => {
  const yo = { id: '', token: '' };
  const otra = { id: '', token: '' };
  let contextos: string[];
  let db: ReturnType<typeof import('@/db').crearDb>;
  let schema: typeof import('@/db').schema;

  const ficha = (nombre: string, notas: string[]) => ({
    nombre: `${nombre} ${R}`,
    marca: 'Topes',
    notas: notas.map((n) => ({ nombre: n, nivel: 'FONDO' as const })),
    familiaIds: [] as string[],
    estaciones: ['INVIERNO' as const],
    momentos: ['NOCHE' as const],
  });
  const frasco = (nombre: string) => ({
    ...ficha(nombre, []),
    estado: 'LO_TENGO' as const,
    contextoIds: [contextos[0]!],
  });

  const suContexto = async (userId: string) =>
    (await db.select({ id: schema.contexto.id }).from(schema.contexto).where(eq(schema.contexto.userId, userId)))[0]!.id;

  beforeAll(async () => {
    vi.stubEnv('AUTH_SECRET', 'secreto-de-pruebas-de-mas-de-32-caracteres');
    ({ schema } = await import('@/db'));
    db = (await import('@/db')).crearDb();
    const { crearToken } = await import('@/servicios/tokens');
    for (const c of [yo, otra]) {
      c.id = await crearUsuarioDePruebas('topes');
      c.token = (await crearToken(c.id)).token;
    }
    contextos = (
      await db.select({ id: schema.contexto.id }).from(schema.contexto).where(eq(schema.contexto.userId, yo.id))
    ).map((c) => c.id);
  });

  afterAll(async () => {
    vi.unstubAllEnvs();
    await borrarUsuarioDePruebas(yo.id);
    await borrarUsuarioDePruebas(otra.id);
    await db.delete(schema.nota).where(like(schema.nota.nombreNormalizado, `%${R}%`));
    await db.delete(schema.intentoFallido).where(like(schema.intentoFallido.clave, `%${yo.id}`));
  });

  it('una ficha no admite miles de notas, y las nuevas no salen a los demás hasta revisarla', async () => {
    const { POST } = await import('@/app/api/v1/catalogo/route');
    const { GET } = await import('@/app/api/v1/vocabulario/route');
    const crear = (cuerpo: object) => llamar(POST, { metodo: 'POST', token: yo.token, cuerpo });
    const muchas = Array.from({ length: 91 }, (_, i) => `mucha ${R} ${i}`);
    expect((await crear(ficha('Muchas', muchas))).estado).toBe(400);

    const r = await crear(ficha('Una', [`Rareza ${R}`]));
    expect(r.estado).toBe(201);
    const ve = async (token: string) =>
      (await llamar(GET, { token })).datos.notas.some((n: { nombre: string }) => n.nombre === `Rareza ${R}`);
    expect(await ve(yo.token)).toBe(true);
    expect(await ve(otra.token)).toBe(false);
    await db.update(schema.ficha).set({ revisadaEn: new Date() }).where(eq(schema.ficha.id, r.datos.ficha.id));
    expect(await ve(otra.token)).toBe(true);
  });

  it('el tope diario de notas nuevas corta sin dejar nada a medias', async () => {
    const { claves, LIMITES } = await import('@/servicios/intentos');
    const { POST } = await import('@/app/api/v1/catalogo/route');
    const [clave] = claves.notasNuevas(yo.id);
    await db
      .insert(schema.intentoFallido)
      .values(Array.from({ length: LIMITES.notasNuevas.maximo }, () => ({ clave })));
    const r = await llamar(POST, {
      metodo: 'POST',
      token: yo.token,
      cuerpo: ficha('Pasada', [`Otra rareza ${R}`]),
    });
    expect(r.estado).toBe(422);
    const creadas = await db.select().from(schema.ficha).where(eq(schema.ficha.nombre, `Pasada ${R}`));
    expect(creadas).toEqual([]);
    // Con notas que ya existen se puede seguir.
    const conocida = await llamar(POST, {
      metodo: 'POST',
      token: yo.token,
      cuerpo: ficha('Conocida', [`rareza ${R}`]),
    });
    expect(conocida.estado).toBe(201);
  });

  it('dos altas a la vez de la misma ficha acaban en una sola', async () => {
    const { crearFichaDeCatalogo } = await import('@/servicios/wishlist');
    const ids = await Promise.all(
      Array.from({ length: 4 }, () => crearFichaDeCatalogo(yo.id, ficha('Gemela', [`Rareza ${R}`]))),
    );
    expect(new Set(ids).size).toBe(1);
  });

  it('un doble toque no da de alta dos veces el mismo perfume, y confirmarlo sí', async () => {
    const { crearPerfume, ErrorDuplicado } = await import('@/servicios/perfumes');
    const id = await crearPerfume(yo.id, frasco('Doble toque'));
    const [f] = await db.select().from(schema.perfume).where(eq(schema.perfume.id, id));
    await db.delete(schema.perfume).where(eq(schema.perfume.id, id));
    const elegida = { ...frasco('Doble toque'), fichaId: f!.fichaId };
    const r = await Promise.allSettled(Array.from({ length: 4 }, () => crearPerfume(yo.id, elegida)));
    expect(r.filter((x) => x.status === 'fulfilled')).toHaveLength(1);
    for (const x of r) if (x.status === 'rejected') expect(x.reason).toBeInstanceOf(ErrorDuplicado);
    await crearPerfume(yo.id, { ...elegida, confirmarDuplicado: true });
    const mios = await db.select({ id: schema.perfume.id }).from(schema.perfume).where(eq(schema.perfume.fichaId, f!.fichaId));
    expect(mios).toHaveLength(2);
  });

  it('ni apunta dos veces el mismo deseo', async () => {
    const { crearDeseo, actualizarDeseo, ErrorDeseoRepetido } = await import('@/servicios/wishlist');
    const { crearPerfume } = await import('@/servicios/perfumes');
    const id = await crearPerfume(otra.id, { ...frasco('Deseado'), contextoIds: [await suContexto(otra.id)] });
    const [f] = await db.select().from(schema.perfume).where(eq(schema.perfume.id, id));
    const deseo = { fichaId: f!.fichaId, prioridad: 'LO_QUIERO' as const };
    const r = await Promise.allSettled(Array.from({ length: 4 }, () => crearDeseo(yo.id, deseo)));
    const hechos = r.filter((x): x is PromiseFulfilledResult<string> => x.status === 'fulfilled');
    expect(hechos).toHaveLength(1);
    for (const x of r) if (x.status === 'rejected') expect(x.reason).toBeInstanceOf(ErrorDeseoRepetido);
    // Editar el que ya hay sigue funcionando, y sigue siendo suyo.
    expect(await actualizarDeseo(yo.id, hechos[0]!.value, { ...deseo, notas: 'regalo' })).toBe(true);
    const [w] = await db.select().from(schema.wishlist).where(eq(schema.wishlist.id, hechos[0]!.value));
    expect(w).toMatchObject({ userId: yo.id, notas: 'regalo' });
  });

  it('la foto cambia de dirección solo cuando cambia la foto', async () => {
    const { crearPerfume, actualizarPerfume } = await import('@/servicios/perfumes');
    const { fichaDePerfume } = await import('@/servicios/consultas');
    const foto = (letra: string) => `data:image/jpeg;base64,${letra.repeat(8)}`;
    const datos = frasco('Con foto');
    const id = await crearPerfume(yo.id, { ...datos, foto: foto('A') });
    const version = async () => {
      const { perfume } = (await fichaDePerfume(yo.id, id))!;
      expect(perfume).not.toHaveProperty('foto');
      return { tiene: perfume.tieneFoto, en: perfume.fotoEn?.getTime() ?? null };
    };
    const antes = await version();
    expect(antes.tiene).toBe(true);
    await actualizarPerfume(yo.id, id, { ...datos, valoracion: 4 });
    await actualizarPerfume(yo.id, id, { ...datos, foto: foto('A') });
    expect(await version()).toEqual(antes);
    await actualizarPerfume(yo.id, id, { ...datos, foto: foto('B') });
    expect((await version()).en).toBeGreaterThan(antes.en!);
    await actualizarPerfume(yo.id, id, { ...datos, foto: null });
    expect(await version()).toEqual({ tiene: false, en: null });
  });

  it('un uso de la cola de otra cuenta no se guarda en esta, y se distingue de un rechazo', async () => {
    const { abrirSesion } = await import('@/servicios/auth');
    const { crearPerfume } = await import('@/servicios/perfumes');
    const { POST } = await import('@/app/api/usos/route');
    const perfumeId = await crearPerfume(yo.id, frasco('En cola'));
    await abrirSesion(yo.id);
    const mandar = (mas: object) =>
      llamar(POST as never, {
        metodo: 'POST',
        cuerpo: {
          id: crypto.randomUUID(), perfumeId, fecha: '2026-01-05', momento: 'NOCHE', contextoId: contextos[0], ...mas,
        },
      });
    expect(await mandar({ usuarioId: otra.id })).toMatchObject({ estado: 409, datos: { codigo: 'OTRA_CUENTA' } });
    expect((await mandar({ usuarioId: yo.id })).estado).toBe(201);
    // Lo encolado antes de este cambio no dice de quien es.
    expect((await mandar({})).estado).toBe(201);
    expect((await mandar({ fecha: '2026-02-30' })).estado).toBe(400);
  });

  it('dos guardados a la vez del mismo perfume no fallan ni se mezclan', async () => {
    const { crearPerfume, actualizarPerfume } = await import('@/servicios/perfumes');
    const datos = frasco('Doble');
    const id = await crearPerfume(yo.id, datos);
    for (let i = 0; i < 10; i++) {
      await Promise.all([
        actualizarPerfume(yo.id, id, { ...datos, estaciones: ['INVIERNO', 'OTONO'], momentos: ['NOCHE'] }),
        actualizarPerfume(yo.id, id, { ...datos, estaciones: ['VERANO', 'PRIMAVERA'], momentos: ['DIA'] }),
      ]);
      const e = await db.select().from(schema.perfumeEstacion).where(eq(schema.perfumeEstacion.perfumeId, id));
      const m = await db.select().from(schema.perfumeMomento).where(eq(schema.perfumeMomento.perfumeId, id));
      const quedan = e.map((x) => x.estacion).sort().join();
      expect(m).toHaveLength(1);
      expect(quedan).toBe(m[0]!.momento === 'DIA' ? 'PRIMAVERA,VERANO' : 'INVIERNO,OTONO');
    }
  });

  it('si el guardado falla a medias, el perfume se queda como estaba', async () => {
    const { crearPerfume, actualizarPerfume } = await import('@/servicios/perfumes');
    const datos = frasco('Entero');
    const id = await crearPerfume(yo.id, datos);
    await expect(
      actualizarPerfume(yo.id, id, { ...datos, valoracion: 5, estaciones: ['NO_EXISTE' as never] }),
    ).rejects.toThrow();
    const [fila] = await db.select().from(schema.perfume).where(eq(schema.perfume.id, id));
    const e = await db.select().from(schema.perfumeEstacion).where(eq(schema.perfumeEstacion.perfumeId, id));
    expect(fila!.valoracion).toBeNull();
    expect(e.map((x) => x.estacion)).toEqual(['INVIERNO']);
  });

  it('se puede registrar un uso con tres o cuatro estaciones a mano, aunque vengan repetidas', async () => {
    const { crearPerfume } = await import('@/servicios/perfumes');
    const { POST } = await import('@/app/api/v1/usos/route');
    const perfumeId = await crearPerfume(yo.id, frasco('Estaciones'));
    for (const estacionesForzadas of [
      ['VERANO', 'OTONO', 'INVIERNO'],
      ['PRIMAVERA', 'VERANO', 'OTONO', 'INVIERNO'],
      ['VERANO', 'VERANO', 'VERANO', 'OTONO', 'INVIERNO'],
    ]) {
      const id = crypto.randomUUID();
      const r = await llamar(POST, {
        metodo: 'POST',
        token: yo.token,
        cuerpo: { id, perfumeId, fecha: '2026-01-10', momento: 'NOCHE', contextoId: contextos[0], estacionesForzadas },
      });
      expect(r.estado).toBe(201);
      const [uso] = await db.select().from(schema.uso).where(eq(schema.uso.id, id));
      expect(uso!.estacionesEfectivas).toEqual([...new Set(estacionesForzadas)]);
    }
  });

  it('cerrar todas las sesiones corta también la web y sus avisos', async () => {
    const { abrirSesion, usuarioActual } = await import('@/servicios/auth');
    const { guardarSuscripcion } = await import('@/servicios/recordatorio');
    const { crearToken } = await import('@/servicios/tokens');
    const { DELETE } = await import('@/app/api/v1/sesion/route');
    await abrirSesion(otra.id);
    expect(await usuarioActual()).toBe(otra.id);
    await guardarSuscripcion(otra.id, { endpoint: `https://push.ejemplo.com/${R}`, keys: { p256dh: 'a', auth: 'b' } });
    const { token } = await crearToken(otra.id);
    await new Promise((r) => setTimeout(r, 5));

    const r = await llamar(DELETE, { metodo: 'DELETE', token, ruta: '/api/v1/sesion?todas=1' });
    expect(r.estado).toBe(204);
    expect(await usuarioActual()).toBeNull();
    expect(
      await db.select().from(schema.pushSuscripcion).where(eq(schema.pushSuscripcion.userId, otra.id)),
    ).toEqual([]);
    // Y se puede volver a entrar.
    await abrirSesion(otra.id);
    expect(await usuarioActual()).toBe(otra.id);
  });

  it('guarda como mucho diez navegadores por cuenta, los últimos', async () => {
    const { guardarSuscripcion } = await import('@/servicios/recordatorio');
    for (let i = 0; i < 12; i++) {
      await guardarSuscripcion(yo.id, {
        endpoint: `https://push.ejemplo.com/${R}/${i}`,
        keys: { p256dh: 'a', auth: 'b' },
      });
    }
    const filas = await db.select().from(schema.pushSuscripcion).where(eq(schema.pushSuscripcion.userId, yo.id));
    expect(filas.map((f) => Number(f.endpoint.split('/').pop())).sort((a, b) => a - b)).toEqual([
      2, 3, 4, 5, 6, 7, 8, 9, 10, 11,
    ]);
  });

  it('un navegador que no contesta no deja sin avisos a nadie', { timeout: 15_000 }, async () => {
    vi.stubEnv('VAPID_PUBLIC_KEY', 'x');
    vi.stubEnv('VAPID_PRIVATE_KEY', 'x');
    const { enviarRecordatoriosPendientes, guardarSuscripcion } = await import('@/servicios/recordatorio');
    const { guardarAjuste } = await import('@/servicios/ajustes');
    const { guardarTokenApp } = await import('@/servicios/push-app');
    const { crearToken, sesionDeToken } = await import('@/servicios/tokens');
    for (const c of [yo, otra]) {
      await guardarAjuste(c.id, 'recordatorio', { activo: true, hora: 0, zona: 'Europe/Madrid' });
    }
    await guardarSuscripcion(otra.id, { endpoint: `https://bien.ejemplo.com/${R}`, keys: { p256dh: 'a', auth: 'b' } });
    // Una fila de antes de comprobar las direcciones.
    await db
      .insert(schema.pushSuscripcion)
      .values({ endpoint: `https://127.0.0.1/${R}`, userId: otra.id, p256dh: 'a', auth: 'b' });
    const token = `ExponentPushToken[topes${R}]`;
    const sesionApp = (await sesionDeToken((await crearToken(otra.id)).token))!;
    await guardarTokenApp(sesionApp, token, 'ios');

    const orden: string[] = [];
    sendNotification.mockImplementation((s: { endpoint: string }) => {
      orden.push(new URL(s.endpoint).hostname);
      return s.endpoint.includes('bien') ? Promise.resolve() : new Promise(() => undefined);
    });
    const expo = (async (_url: string, init: RequestInit) => {
      orden.push('expo');
      const mensajes = JSON.parse(String(init.body)) as unknown[];
      return Response.json({ data: mensajes.map((_, i) => ({ status: 'ok', id: `t${R}${i}` })) });
    }) as unknown as typeof fetch;

    const r = await enviarRecordatoriosPendientes(new Date('2026-01-10T20:00:00Z'), expo, [yo.id, otra.id]);
    expect(orden[0]).toBe('expo');
    expect(r.enviadosApp).toBe(1);
    expect(r.enviados).toBe(1);
    expect(r.omitidos).toHaveLength(10);
    expect(orden).not.toContain('127.0.0.1');
    const malas = await db
      .select()
      .from(schema.pushSuscripcion)
      .where(inArray(schema.pushSuscripcion.endpoint, [`https://127.0.0.1/${R}`]));
    expect(malas).toEqual([]);
    await db.delete(schema.pushReciboPendiente).where(eq(schema.pushReciboPendiente.token, token));
  });
});
