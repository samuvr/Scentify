/**
 * Borrar la cuenta: con la contraseña, todo lo de la cuenta y nada de las
 * demas; las fichas que tiene alguien mas se quedan sin autor. Contra
 * PostgreSQL; se salta sola sin `DATABASE_URL`.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { eq } from 'drizzle-orm';
import { llamar } from './api-v1';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const R = crypto.randomUUID().slice(0, 8);
const CLAVE = 'una-clave-larga-de-prueba';

cuando('Borrar la cuenta', () => {
  const yo = { id: '', token: '' };
  let otra = '';
  let fichaSolo = '';
  let fichaCompartida = '';
  let rutaYo: typeof import('@/app/api/v1/yo/route');

  async function sembrar(userId: string) {
    const { crearDb, schema } = await import('@/db');
    const { hashearPassword } = await import('@/servicios/auth');
    const { listarContextos } = await import('@/servicios/consultas');
    const { crearPerfume } = await import('@/servicios/perfumes');
    const { registrarUso } = await import('@/servicios/usos');
    const { crearDeseo } = await import('@/servicios/wishlist');
    await crearDb()
      .update(schema.usuario)
      .set({ passwordHash: await hashearPassword(CLAVE) })
      .where(eq(schema.usuario.id, userId));
    const contextos = await listarContextos(userId);
    const base = {
      marca: 'Casa Borrado',
      concentracion: 'EDP' as const,
      estado: 'LO_TENGO' as const,
      notas: [{ nombre: 'Rosa', nivel: 'CORAZON' as const }],
      familiaIds: [],
      contextoIds: [contextos[0]!.id],
      estaciones: ['VERANO' as const],
      momentos: ['DIA' as const],
    };
    const solo = await crearPerfume(userId, { ...base, nombre: `Solo mío ${R}` });
    const compartido = await crearPerfume(userId, { ...base, nombre: `De los dos ${R}` });
    await registrarUso(userId, {
      perfumeId: solo,
      fecha: '2026-12-01',
      momento: 'DIA',
      contextoId: contextos[0]!.id,
    });
    await crearDeseo(userId, { nombre: `Deseo ${R}`, marca: 'Casa Borrado', prioridad: 'LO_QUIERO' });
    return { solo, compartido };
  }

  beforeAll(async () => {
    const { crearDb, schema } = await import('@/db');
    const { crearToken } = await import('@/servicios/tokens');
    const { guardarTokenApp } = await import('@/servicios/push-app');
    const { sesionDeToken } = await import('@/servicios/tokens');
    const { crearPerfume } = await import('@/servicios/perfumes');
    const { listarContextos } = await import('@/servicios/consultas');
    yo.id = await crearUsuarioDePruebas('borrar');
    otra = await crearUsuarioDePruebas('borrar-otra');
    const { solo, compartido } = await sembrar(yo.id);
    yo.token = (await crearToken(yo.id, 'iPhone')).token;
    await guardarTokenApp((await sesionDeToken(yo.token))!, `ExponentPushToken[borrar${R}xx]`, 'ios');
    await crearDb()
      .insert(schema.pushReciboPendiente)
      .values({ ticketId: `ticket-borrar-${R}`, token: `ExponentPushToken[borrar${R}xx]` });

    const db = crearDb();
    const ficha = async (perfumeId: string) =>
      (await db.select({ f: schema.perfume.fichaId }).from(schema.perfume).where(eq(schema.perfume.id, perfumeId)))[0]!.f;
    fichaSolo = await ficha(solo);
    fichaCompartida = await ficha(compartido);
    // La otra cuenta tiene tambien uno de mis perfumes.
    const contextos = await listarContextos(otra);
    await crearPerfume(otra, {
      fichaId: fichaCompartida,
      nombre: `De los dos ${R}`,
      marca: 'Casa Borrado',
      concentracion: 'EDP',
      estado: 'LO_TENGO',
      notas: [{ nombre: 'Rosa', nivel: 'CORAZON' }],
      familiaIds: [],
      contextoIds: [contextos[0]!.id],
      estaciones: ['INVIERNO'],
      momentos: ['NOCHE'],
    });
    rutaYo = await import('@/app/api/v1/yo/route');
  });

  afterAll(async () => {
    await borrarUsuarioDePruebas(otra);
    await borrarUsuarioDePruebas(yo.id);
  });

  it('con otra contraseña no borra nada', async () => {
    const { borrarCuenta } = await import('@/servicios/cuenta');
    const { datosDeUsuario } = await import('@/servicios/auth');
    expect(await borrarCuenta(yo.id, 'no-es-esta')).toEqual({ resultado: 'contrasena-incorrecta' });
    expect(await datosDeUsuario(yo.id)).not.toBeNull();

    const r = await llamar(rutaYo.DELETE, { metodo: 'DELETE', token: yo.token, cuerpo: { password: 'tampoco' } });
    expect(r.estado).toBe(403);
    expect(r.datos.error.codigo).toBe('CREDENCIALES_INCORRECTAS');
    const vacia = await llamar(rutaYo.DELETE, { metodo: 'DELETE', token: yo.token, cuerpo: {} });
    expect(vacia.estado).toBe(400);
    // La sesion sigue valiendo.
    expect((await llamar(rutaYo.GET, { token: yo.token })).estado).toBe(200);
  });

  it('con la suya borra todo lo de la cuenta y deja lo compartido sin autor', async () => {
    const { crearDb, schema } = await import('@/db');
    const db = crearDb();
    const r = await llamar(rutaYo.DELETE, { metodo: 'DELETE', token: yo.token, cuerpo: { password: CLAVE } });
    expect(r.estado).toBe(204);

    const contar = async (tabla: any, columna: any) =>
      (await db.select().from(tabla).where(eq(columna, yo.id))).length;
    expect(await contar(schema.usuario, schema.usuario.id)).toBe(0);
    expect(await contar(schema.perfume, schema.perfume.userId)).toBe(0);
    expect(await contar(schema.uso, schema.uso.userId)).toBe(0);
    expect(await contar(schema.wishlist, schema.wishlist.userId)).toBe(0);
    expect(await contar(schema.contexto, schema.contexto.userId)).toBe(0);
    expect(await contar(schema.ajuste, schema.ajuste.userId)).toBe(0);
    expect(await contar(schema.tokenApi, schema.tokenApi.userId)).toBe(0);
    expect(await contar(schema.pushTokenApp, schema.pushTokenApp.userId)).toBe(0);
    const recibos = await db
      .select()
      .from(schema.pushReciboPendiente)
      .where(eq(schema.pushReciboPendiente.ticketId, `ticket-borrar-${R}`));
    expect(recibos).toHaveLength(0);

    const ficha = async (id: string) =>
      (await db.select({ creadaPor: schema.ficha.creadaPor }).from(schema.ficha).where(eq(schema.ficha.id, id)))[0];
    expect(await ficha(fichaSolo)).toBeUndefined();
    expect(await ficha(fichaCompartida)).toEqual({ creadaPor: null });
    // La otra cuenta conserva su frasco.
    const suyos = await db.select().from(schema.perfume).where(eq(schema.perfume.userId, otra));
    expect(suyos).toHaveLength(1);

    // Y el token ya no vale.
    expect((await llamar(rutaYo.GET, { token: yo.token })).estado).toBe(401);
  });
});
