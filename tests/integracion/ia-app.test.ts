/**
 * La IA del alta por `/api/v1`, la de la app: el token, los errores con la
 * forma de la API y el latido. Claude y Serper son falsos.
 */
import { afterAll, beforeAll, beforeEach, describe, expect, it, vi } from 'vitest';
import { eq } from 'drizzle-orm';
import { llamar } from './api-v1';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const falso = vi.hoisted(() => ({ crear: null as any }));
vi.mock('@anthropic-ai/sdk', async (original) => {
  const real = await original<any>();
  class Falso extends real.default {
    messages = { create: (...a: unknown[]) => falso.crear(...a) };
  }
  return { ...real, default: Falso, Anthropic: Falso };
});

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);
const FOTO = `data:image/jpeg;base64,${'A'.repeat(40)}`;
const responde = (datos: object) => ({
  stop_reason: 'end_turn',
  content: [{ type: 'text', text: JSON.stringify(datos) }],
  usage: { input_tokens: 1000, output_tokens: 100, cache_read_input_tokens: 0, cache_creation_input_tokens: 0 },
});
const LECTURA = {
  marca: 'Dior', nombre: 'Sauvage', concentracion: 'EDT', texto: 'SAUVAGE', color: 'azul',
  versionPorColor: null, confianza: 'ALTA',
};
const PEDIDO = { nombre: `Inventado app ${RONDA}`, marca: 'Casa IA', concentracion: 'EDP', origen: 'FOTO' };

cuando('IA del alta en la app', () => {
  let normal = '';
  let token = '';
  const fetchReal = globalThis.fetch;
  const entorno = { ...process.env };

  const pedir = async (ruta: 'foto' | 'candidatos' | 'ficha', cuerpo: unknown, conToken = true) => {
    const { POST } = await import(`@/app/api/v1/ia/${ruta}/route.ts`);
    return llamar(POST, { metodo: 'POST', cuerpo, token: conToken ? token : undefined });
  };
  const opciones = async () => {
    const { GET } = await import('@/app/api/v1/ia/route');
    return llamar(GET, { token });
  };

  beforeAll(async () => {
    normal = await crearUsuarioDePruebas('ia-app');
    const { crearToken } = await import('@/servicios/tokens');
    token = (await crearToken(normal)).token;
  });
  beforeEach(async () => {
    const { crearDb, schema } = await import('@/db');
    await crearDb().delete(schema.llamadaIa).where(eq(schema.llamadaIa.userId, normal));
    Object.assign(process.env, {
      SCENTIFY_ADMINS: crypto.randomUUID(), SCENTIFY_IA: '1', ANTHROPIC_API_KEY: 'x', SERPER_API_KEY: 'y',
      SCENTIFY_IA_TOPE_FOTOS: '30', SCENTIFY_IA_TOPE_FICHAS: '10', SCENTIFY_IA_TOPE_GASTO: '1000',
    });
    falso.crear = vi.fn(() => { throw new Error('Llamada a Claude no esperada'); });
    globalThis.fetch = vi.fn(async () => Response.json({ organic: [], credits: 1 })) as typeof fetch;
  });
  afterAll(async () => {
    globalThis.fetch = fetchReal;
    process.env = entorno;
    await borrarUsuarioDePruebas(normal);
  });

  it('sin token, 401; con la IA solo para administrar, 404 y no se ofrece', async () => {
    for (const [ruta, cuerpo] of [['foto', { foto: FOTO }], ['candidatos', PEDIDO], ['ficha', PEDIDO]] as const) {
      expect((await pedir(ruta, cuerpo, false)).estado).toBe(401);
    }
    process.env.SCENTIFY_IA = 'admin';
    for (const [ruta, cuerpo] of [['foto', { foto: FOTO }], ['candidatos', PEDIDO], ['ficha', PEDIDO]] as const) {
      expect(await pedir(ruta, cuerpo)).toMatchObject({ estado: 404, datos: { error: { codigo: 'NO_ENCONTRADO' } } });
    }
    expect((await opciones()).datos).toEqual({ ia: null });
    expect(falso.crear).not.toHaveBeenCalled();
  });

  it('abierta a todos: dice qué se ofrece, sin lo de administrar', async () => {
    expect((await opciones()).datos).toEqual({ ia: { foto: true, ficha: true } });
    delete process.env.SERPER_API_KEY;
    expect((await opciones()).datos).toEqual({ ia: { foto: true, ficha: false } });
  });

  it('lee la foto y da los candidatos con su imagen', async () => {
    falso.crear = vi.fn(async () => responde(LECTURA));
    const r = await pedir('foto', { foto: FOTO });
    expect(r.estado).toBe(200);
    expect(r.datos.lectura).toEqual(LECTURA);
    expect(r.datos.candidatos[0]).toMatchObject({ nombre: 'Sauvage', marca: 'Dior', igual: true });
    expect(r.datos.candidatos[0]).toHaveProperty('fotoUrl');
    expect((await pedir('foto', { foto: 'data:image/png;base64,AAAA' })).estado).toBe(400);
    expect((await pedir('candidatos', { nombre: 'Sauvage', marca: 'Dior' })).datos.candidatos[0]).toHaveProperty('fotoUrl');
  });

  it('el tope llega en el cuerpo, y lo interno no se cuenta', async () => {
    process.env.SCENTIFY_IA_TOPE_FOTOS = '1';
    falso.crear = vi.fn(async () => { throw new Error('clave secreta caducada'); });
    const fallo = await pedir('foto', { foto: FOTO });
    expect(JSON.stringify(fallo.datos)).not.toContain('secreta');
    expect(fallo.datos.error.mensaje).toBeTruthy();
    falso.crear = vi.fn(async () => responde(LECTURA));
    await pedir('foto', { foto: FOTO });
    expect((await pedir('foto', { foto: FOTO })).datos.error.codigo).toBe('TOPE_IA');
  });

  it('desde un mismo sitio hay un tope al día, aunque sean cuentas distintas', async () => {
    const { reservarLlamada } = await import('@/servicios/ia/registro');
    const { claves, LIMITES, olvidarFallos } = await import('@/servicios/intentos');
    const { crearDb, schema } = await import('@/db');
    const ip = `10.7.${Math.floor(Math.random() * 250)}.${Math.floor(Math.random() * 250)}`;
    const clave = claves.iaIp(ip, 'FICHA');
    await crearDb()
      .insert(schema.intentoFallido)
      .values(Array.from({ length: LIMITES.iaIpFicha.maximo - 1 }, () => ({ clave: clave[0] })));
    const pedirla = (desde: string | null) =>
      reservarLlamada(normal, { tipo: 'FICHA', origen: 'FORMULARIO', modelo: 'x' }, desde);
    await pedirla(ip);
    await expect(pedirla(ip)).rejects.toMatchObject({ codigo: 'TOPE' });
    // Desde otro sitio, la misma cuenta sigue.
    await pedirla(null);
    await olvidarFallos([clave]);
  });

  it('mientras trabaja manda espacios, y el resultado sigue siendo JSON', async () => {
    const { conLatido } = await import('@/servicios/ia/para-app');
    const r = conLatido(normal, () => new Promise((si) => setTimeout(() => si({ bien: true }), 60)), 10);
    const lector = r.body!.getReader();
    const primero = await lector.read();
    expect(new TextDecoder().decode(primero.value)).toBe(' ');
    let resto = '';
    for (let t = await lector.read(); !t.done; t = await lector.read()) resto += new TextDecoder().decode(t.value);
    expect(resto.startsWith('  ')).toBe(true);
    expect(JSON.parse(resto)).toEqual({ bien: true });
  });
});
