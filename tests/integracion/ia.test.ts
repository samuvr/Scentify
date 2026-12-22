/**
 * La IA del alta: permisos, tope, conversacion con busquedas y lo que se
 * guarda. Claude y Serper son falsos: aqui no se llama a ninguna API real.
 */
import { afterAll, beforeAll, beforeEach, describe, expect, it, vi } from 'vitest';
import { eq } from 'drizzle-orm';
import { llamar } from './api-v1';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const falso = vi.hoisted(() => ({ sesion: null as string | null, crear: null as any }));
vi.mock('@/servicios/auth', async (original) => ({
  ...(await original<object>()),
  usuarioActual: async () => falso.sesion,
  exigirUsuario: async () => falso.sesion,
}));
vi.mock('@anthropic-ai/sdk', async (original) => {
  const real = await original<any>();
  class Falso extends real.default {
    messages = { create: (...a: unknown[]) => falso.crear(...a) };
  }
  return { ...real, default: Falso, Anthropic: Falso };
});
vi.mock('next/cache', () => ({ revalidatePath: () => {} }));

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);
const FOTO = `data:image/jpeg;base64,${'A'.repeat(40)}`;
const uso = { input_tokens: 1000, output_tokens: 100, cache_read_input_tokens: 0, cache_creation_input_tokens: 0 };
const responde = (stop_reason: string, ...content: object[]) => ({ stop_reason, content, usage: uso });
const texto = (t: string) => ({ type: 'text', text: t });
const busca = (id: string, consulta = 'q') => ({ type: 'tool_use', id, name: 'buscar_en_internet', input: { consulta } });

const FICHA = {
  nombre: `Inventado ${RONDA}`,
  marca: 'Casa IA',
  concentracion: 'EDP',
  anio: 2020,
  notas: { salida: ['Bergamota de Calabria', 'Bergamota'], corazon: ['Iris'], fondo: ['Vainilla'] },
  familias: ['floral'],
  estaciones: ['VERANO'],
  momentos: ['DIA'],
  contextos: ['Oficina'],
  resumen: 'Un iris de prueba.',
  fuentes: ['https://casa.example.com/a', 'https://de-memoria.example.com/b'],
};
const PEDIDO = { nombre: FICHA.nombre, marca: FICHA.marca, concentracion: 'EDP', origen: 'FORMULARIO' };

cuando('IA del alta', () => {
  let admin = '';
  let normal = '';
  const fetchReal = globalThis.fetch;
  const entorno = { ...process.env };
  const serper = vi.fn();

  const pedir = async (ruta: 'foto' | 'candidatos' | 'ficha' | 'comparar', cuerpo: unknown) => {
    const { POST } = await import(`@/app/api/ia/${ruta}/route.ts`);
    return llamar(POST, { metodo: 'POST', cuerpo });
  };
  const registradas = async (userId: string) => {
    const { crearDb, schema } = await import('@/db');
    return crearDb().select().from(schema.llamadaIa).where(eq(schema.llamadaIa.userId, userId));
  };

  beforeAll(async () => {
    [admin, normal] = await Promise.all([crearUsuarioDePruebas('ia-admin'), crearUsuarioDePruebas('ia')]);
  });
  beforeEach(async () => {
    const { crearDb, schema } = await import('@/db');
    await crearDb().delete(schema.llamadaIa).where(eq(schema.llamadaIa.userId, admin));
    await crearDb().delete(schema.llamadaIa).where(eq(schema.llamadaIa.userId, normal));
    Object.assign(process.env, {
      SCENTIFY_ADMINS: admin, SCENTIFY_IA: 'admin', ANTHROPIC_API_KEY: 'x', SERPER_API_KEY: 'y',
      SCENTIFY_IA_TOPE_FOTOS: '30', SCENTIFY_IA_TOPE_FICHAS: '10', SCENTIFY_IA_TOPE_FOTOS_ADMIN: '600',
      SCENTIFY_IA_TOPE_FICHAS_ADMIN: '300', SCENTIFY_IA_TOPE_GASTO: '1000', SCENTIFY_IA_BUSQUEDAS: '6',
    });
    delete process.env.SCENTIFY_IA_MODELO_FICHA;
    delete process.env.SCENTIFY_IA_MODELO_FOTO;
    falso.sesion = admin;
    falso.crear = vi.fn(() => { throw new Error('Llamada a Claude no esperada'); });
    serper.mockReset().mockImplementation(async () =>
      Response.json({ organic: [{ title: 'A', link: 'https://casa.example.com/a', snippet: 'notas' }], credits: 1 }),
    );
    globalThis.fetch = serper as typeof fetch;
  });
  afterAll(async () => {
    globalThis.fetch = fetchReal;
    process.env = entorno;
    await borrarUsuarioDePruebas(admin);
    await borrarUsuarioDePruebas(normal);
  });

  it('en pruebas: sin sesión, 401; sin administrar, 404, y no se llama a nada', async () => {
    const { GET } = await import('@/app/api/ia/csv/route');
    for (const [sesion, estado] of [[null, 401], [normal, 404]] as const) {
      falso.sesion = sesion;
      expect((await pedir('foto', { foto: FOTO })).estado).toBe(estado);
      expect((await pedir('candidatos', PEDIDO)).estado).toBe(estado);
      expect((await pedir('ficha', PEDIDO)).estado).toBe(estado);
      expect((await pedir('comparar', { fichaId: crypto.randomUUID() })).estado).toBe(estado);
      expect((await GET()).status).toBe(estado);
    }
    const { accionMarcarIa } = await import('@/app/admin/prueba-ia/acciones');
    await expect(accionMarcarIa({ id: crypto.randomUUID(), valoracion: 'BUENA' })).rejects.toThrow();
    // Tampoco llamando al servicio directamente, y en el alta no se le enseña.
    const { generarFicha } = await import('@/servicios/ia/ficha');
    const { leerFoto } = await import('@/servicios/ia/foto');
    const { opcionesIa } = await import('@/servicios/ia/config');
    await expect(generarFicha(normal, { ...PEDIDO, concentracion: 'EDP', origen: 'FORMULARIO' })).rejects.toMatchObject({ codigo: 'SIN_PERMISO' });
    await expect(leerFoto(normal, FOTO)).rejects.toMatchObject({ codigo: 'SIN_PERMISO' });
    expect(await opcionesIa(normal)).toBeNull();
    expect(falso.crear).not.toHaveBeenCalled();
    expect(serper).not.toHaveBeenCalled();
    expect(await registradas(normal)).toEqual([]);
  });

  it('apagada o sin clave no se ofrece ni funciona', async () => {
    const { opcionesIa } = await import('@/servicios/ia/config');
    expect(await opcionesIa(admin)).toEqual({ foto: true, ficha: true, marcas: true });
    delete process.env.SERPER_API_KEY;
    expect(await opcionesIa(admin)).toEqual({ foto: true, ficha: false, marcas: true });
    expect((await pedir('ficha', PEDIDO)).estado).toBe(503);
    process.env.SCENTIFY_IA = '0';
    expect(await opcionesIa(admin)).toBeNull();
    expect((await pedir('foto', { foto: FOTO })).estado).toBe(503);
    expect(await registradas(admin)).toEqual([]);
  });

  it('lee la foto, da candidatos y registra el gasto sin la foto', async () => {
    const lectura = { marca: 'Dior', nombre: 'Sauvage', concentracion: 'EDT', texto: 'SAUVAGE', color: 'azul oscuro', versionPorColor: null, confianza: 'ALTA' };
    falso.crear = vi.fn(async () => responde('end_turn', { type: 'thinking', thinking: '' }, texto(JSON.stringify(lectura))));
    const r = await pedir('foto', { foto: FOTO });
    expect(r.estado).toBe(200);
    expect(r.datos.lectura).toEqual(lectura);
    expect(r.datos.candidatos[0]).toMatchObject({ nombre: 'Sauvage', marca: 'Dior', concentracion: 'EDT', igual: true, miPerfumeId: null });
    const [fila] = await registradas(admin);
    expect(fila!.candidatos!.length).toBeLessThanOrEqual(3);
    expect(fila).toMatchObject({ tipo: 'FOTO', estado: 'OK', tokensEntrada: 1000, tokensSalida: 100, nombre: 'Sauvage' });
    expect(fila!.coste).toBeCloseTo(0.00015, 8);
    expect(JSON.stringify(fila)).not.toContain('AAAAAAAA');
    expect((await pedir('foto', { foto: 'data:image/png;base64,AAAA' })).estado).toBe(400);
  });

  it('distingue la versión por la letra pequeña o por el color', async () => {
    const yara = { marca: 'Lattafa', nombre: 'Yara', concentracion: 'EDP', color: 'blanco', confianza: 'ALTA' };
    const leer = async (l: object) => {
      falso.crear = vi.fn(async () => responde('end_turn', texto(JSON.stringify({ ...yara, ...l }))));
      return (await pedir('foto', { foto: FOTO })).datos;
    };
    const letra = await leer({ texto: 'YARA Lattafa Moi EAU DE PERFUME', versionPorColor: null });
    expect(letra.lectura.nombre).toBe('Yara Moi');
    expect(letra.candidatos[0]).toMatchObject({ nombre: 'Yara Moi', igual: true });

    const color = await leer({ texto: 'YARA Lattafa', versionPorColor: 'Yara Moi' });
    expect(color.lectura.nombre).toBe('Yara');
    expect(color.candidatos[0].nombre).toBe('Yara');
    expect(color.candidatos.slice(0, 3).find((c: any) => c.porColor)).toMatchObject({ nombre: 'Yara Moi' });

    const inventada = await leer({ texto: 'YARA Lattafa', versionPorColor: 'Yara Inexistente' });
    expect(inventada.candidatos.some((c: any) => c.porColor)).toBe(false);
  });

  it('busca, sigue tras una pausa y devuelve la ficha para revisar, sin guardarla', async () => {
    const turnos = [
      responde('tool_use', { type: 'thinking', thinking: '' }, busca('1'), busca('2')),
      responde('pause_turn', texto('Abro la página.')),
      responde('end_turn', texto(`Aquí está:\n\`\`\`json\n${JSON.stringify(FICHA)}\n\`\`\``)),
    ];
    const enviados: any[] = [];
    falso.crear = vi.fn(async (p: any) => {
      enviados.push(structuredClone(p));
      return turnos.shift();
    });
    const r = await pedir('ficha', PEDIDO);
    expect(r.estado).toBe(200);
    // La nota base, sin repetir; y solo la fuente que salio de verdad.
    expect(r.datos.ficha.notas).toEqual([
      { nombre: 'Bergamota', nivel: 'SALIDA' }, { nombre: 'Iris', nivel: 'CORAZON' }, { nombre: 'Vainilla', nivel: 'FONDO' },
    ]);
    expect(r.datos.ficha.fuentes).toEqual(['https://casa.example.com/a']);
    expect(r.datos.ficha.contextoIds).toHaveLength(1);

    expect(enviados).toHaveLength(3);
    // El SDK rechaza un plazo con decimales, y aqui el SDK es falso.
    for (const [, opciones] of falso.crear.mock.calls) expect(Number.isInteger(opciones.timeout)).toBe(true);
    expect(enviados[1].messages.at(-1).content.map((c: any) => c.tool_use_id)).toEqual(['1', '2']);
    // Tras la pausa se reenvia lo suyo tal cual, sin añadir nada.
    expect(enviados[2].messages.at(-1)).toEqual({ role: 'assistant', content: [texto('Abro la página.')] });
    for (const e of enviados) {
      expect(e).not.toHaveProperty('temperature');
      expect(e.output_config).toEqual({ effort: 'medium' });
    }
    const [fila] = await registradas(admin);
    expect(fila).toMatchObject({ tipo: 'FICHA', origen: 'FORMULARIO', estado: 'OK', busquedas: 2, tokensEntrada: 3000 });
    expect(fila!.coste).toBeCloseTo(0.00245, 8);
    expect(fila!.resultado).not.toHaveProperty('contextoIds');
    const { fichaPorClave } = await import('@/servicios/perfumes');
    expect(await fichaPorClave({ nombre: FICHA.nombre, marca: FICHA.marca, concentracion: 'EDP' })).toBeNull();
  });

  it('no pasa del máximo de búsquedas ni se queda dando vueltas', async () => {
    process.env.SCENTIFY_IA_BUSQUEDAS = '2';
    falso.crear = vi.fn(async () => responde('tool_use', busca('1'), busca('2'), busca('3')));
    expect((await pedir('ficha', PEDIDO)).estado).toBe(502);
    expect(serper).toHaveBeenCalledTimes(2);
    expect(falso.crear.mock.calls.length).toBe(8);
    expect(falso.crear.mock.calls.at(-1)[0].tool_choice).toEqual({ type: 'none' });
    expect((await registradas(admin))[0]).toMatchObject({ estado: 'ERROR', busquedas: 2 });
  });

  it('no acepta una ficha de memoria, un rechazo ni una respuesta cortada', async () => {
    falso.crear = vi.fn(async () => responde('end_turn', texto(JSON.stringify(FICHA))));
    expect((await pedir('ficha', PEDIDO)).datos.codigo).toBe('NO_ENCONTRADO');
    falso.crear = vi.fn(async () => responde('refusal'));
    expect((await pedir('ficha', PEDIDO)).datos.codigo).toBe('RECHAZADA');
    falso.crear = vi.fn(async () => responde('max_tokens', texto('{"nombre":')));
    expect((await pedir('foto', { foto: FOTO })).datos.codigo).toBe('PROVEEDOR');
    expect(falso.crear).toHaveBeenCalledTimes(1);
    // Lo gastado en un fallo tambien se apunta.
    expect((await registradas(admin)).every((f) => f.estado === 'ERROR' && f.coste! > 0)).toBe(true);
  });

  it('sin saldo en Serper corta y lo dice', async () => {
    serper.mockImplementation(async () => Response.json({ message: 'Not enough credits' }, { status: 400 }));
    falso.crear = vi.fn(async () => responde('tool_use', busca('1')));
    const r = await pedir('ficha', PEDIDO);
    expect(r.estado).toBe(502);
    expect(r.datos.error).toMatch(/Serper/);
    expect(falso.crear).toHaveBeenCalledTimes(1);
  });

  it('el tope diario no se pasa ni con peticiones a la vez', async () => {
    process.env.SCENTIFY_IA_TOPE_FOTOS_ADMIN = '2';
    falso.crear = vi.fn(async () => responde('refusal'));
    const r = await Promise.all(Array.from({ length: 5 }, () => pedir('foto', { foto: FOTO })));
    expect(r.filter((x) => x.estado === 429).length).toBeGreaterThanOrEqual(3);
    expect(falso.crear.mock.calls.length).toBeLessThanOrEqual(2);
    // Lo de ayer no cuenta.
    const { crearDb, schema } = await import('@/db');
    await crearDb().update(schema.llamadaIa).set({ creadoEn: new Date(Date.now() - 48 * 3600_000) }).where(eq(schema.llamadaIa.userId, admin));
    expect((await pedir('foto', { foto: FOTO })).estado).toBe(422);
  });

  it('compara con una ficha del catálogo sin tocarla ni enseñársela a la IA', async () => {
    const { crearDb, schema } = await import('@/db');
    const [f] = await crearDb().select({ id: schema.ficha.id, resumen: schema.ficha.resumen, actualizadoEn: schema.ficha.actualizadoEn })
      .from(schema.ficha).where(eq(schema.ficha.busquedaNormalizada, 'khamrah lattafa')).limit(1);
    const turnos = [responde('tool_use', busca('1')), responde('end_turn', texto(JSON.stringify(FICHA)))];
    falso.crear = vi.fn(async () => turnos.shift());
    const r = await pedir('comparar', { fichaId: f!.id });
    expect(r.estado).toBe(200);
    expect(r.datos.existente.nombre).toBe('Khamrah');
    expect(r.datos.generada.familias).toEqual(['Floral']);
    expect(JSON.stringify(falso.crear.mock.calls[0][0])).not.toContain(f!.resumen!);
    const [luego] = await crearDb().select({ actualizadoEn: schema.ficha.actualizadoEn }).from(schema.ficha).where(eq(schema.ficha.id, f!.id));
    expect(luego!.actualizadoEn).toEqual(f!.actualizadoEn);
    expect((await registradas(admin))[0]!.origen).toBe('COMPARACION');
  });

  it('usa en el catálogo solo lo elegido de una comparación', async () => {
    const { crearDb, schema } = await import('@/db');
    const { accionUsarIa } = await import('@/app/admin/prueba-ia/acciones');
    const { fichaParaRevisar } = await import('@/servicios/admin');
    const { resolverFicha } = await import('@/servicios/perfumes');
    const crear = (nombre: string) =>
      resolverFicha(admin, {
        nombre, marca: 'Casa IA', concentracion: 'EDP', anioLanzamiento: 1999,
        notas: [{ nombre: 'Oud', nivel: 'FONDO', orden: 0 }], familiaIds: [],
        resumen: 'El de antes.', fuentes: ['https://antes.example.com/x'],
      });
    const [id, otra] = [await crear(`Comparada ${RONDA}`), await crear(`Otra ${RONDA}`)];
    const comparar = async (ficha: object) => {
      const turnos = [responde('tool_use', busca('1')), responde('end_turn', texto(JSON.stringify(ficha)))];
      falso.crear = vi.fn(async () => turnos.shift());
      return (await pedir('comparar', { fichaId: id })).datos.llamadaId as string;
    };
    const llamadaId = await comparar(FICHA);

    falso.sesion = normal;
    await expect(accionUsarIa({ fichaId: id, llamadaId, campos: ['notas'] })).rejects.toThrow();
    falso.sesion = admin;
    expect((await accionUsarIa({ fichaId: id, llamadaId, campos: [] })).ok).toBe(false);
    expect((await accionUsarIa({ fichaId: otra, llamadaId, campos: ['notas'] })).ok).toBe(false);
    expect((await fichaParaRevisar(id))!.notas).toEqual([{ nombre: 'Oud', nivel: 'FONDO' }]);

    expect(await accionUsarIa({ fichaId: id, llamadaId, campos: ['notas'] })).toEqual({ ok: true });
    expect(await fichaParaRevisar(id)).toMatchObject({
      nombre: `Comparada ${RONDA}`, anioLanzamiento: 1999, familias: [], resumen: 'El de antes.',
      notas: [{ nombre: 'Bergamota' }, { nombre: 'Iris' }, { nombre: 'Vainilla' }],
    });
    expect(await accionUsarIa({ fichaId: id, llamadaId, campos: ['anio', 'familias', 'resumen'] })).toEqual({ ok: true });
    const entera = {
      anioLanzamiento: 2020, familias: ['Floral'], resumen: 'Un iris de prueba.',
      fuentes: ['https://casa.example.com/a'],
      notas: [{ nombre: 'Bergamota' }, { nombre: 'Iris' }, { nombre: 'Vainilla' }],
    };
    expect(await fichaParaRevisar(id)).toMatchObject(entera);

    // Lo que la IA no encuentra no borra lo que hay.
    const pobre = await comparar({ ...FICHA, anio: null, familias: [], resumen: null });
    expect(await accionUsarIa({ fichaId: id, llamadaId: pobre, campos: ['anio', 'familias', 'resumen'] })).toEqual({ ok: true });
    expect(await fichaParaRevisar(id)).toMatchObject(entera);
    await crearDb().delete(schema.ficha).where(eq(schema.ficha.marca, 'Casa IA')).catch(() => {});
  });

  it('marca el acierto', async () => {
    falso.crear = vi.fn(async () => responde('refusal'));
    await pedir('foto', { foto: FOTO });
    const [fila] = await registradas(admin);
    const { accionMarcarIa } = await import('@/app/admin/prueba-ia/acciones');
    expect(await accionMarcarIa({ id: fila!.id, aciertoMarca: true })).toBe(true);
    expect(await accionMarcarIa({ id: fila!.id, enCandidatos: false })).toBe(true);
    expect(await accionMarcarIa({ id: fila!.id, coste: 0 })).toBe(false);
    expect((await registradas(admin))[0]).toMatchObject({ aciertoMarca: true, enCandidatos: false, aciertoNombre: null });
  });

  it('al guardar, resumen y fuentes salen de la llamada propia y nunca del navegador', async () => {
    process.env.SCENTIFY_IA = '1';
    const { esquemaPerfume } = await import('@/dominio/esquemas');
    const { crearPerfume } = await import('@/servicios/perfumes');
    const { crearDb, schema } = await import('@/db');
    const { listarContextos } = await import('@/servicios/consultas');
    const guardar = async (userId: string, nombre: string, llamadaIaId?: string) => {
      const [c] = await listarContextos(userId);
      const id = await crearPerfume(userId, esquemaPerfume.parse({
        nombre, marca: 'Casa IA', estado: 'LO_TENGO', notas: [], familiaIds: [], contextoIds: [c!.id],
        estaciones: ['VERANO'], momentos: ['DIA'], llamadaIaId,
        resumen: 'Colado a mano', fuentes: ['https://spam.example.com'],
      }) as never);
      const [f] = await crearDb().select({
        resumen: schema.ficha.resumen, fuentes: schema.ficha.fuentes,
        revisadaEn: schema.ficha.revisadaEn, creadaPor: schema.ficha.creadaPor,
      }).from(schema.perfume).innerJoin(schema.ficha, eq(schema.ficha.id, schema.perfume.fichaId)).where(eq(schema.perfume.id, id));
      return f;
    };
    const generar = async (userId: string, nombre: string) => {
      falso.sesion = userId;
      falso.crear = vi.fn()
        .mockResolvedValueOnce(responde('tool_use', busca('a')))
        .mockResolvedValueOnce(responde('end_turn', texto(JSON.stringify({ ...FICHA, nombre }))));
      const r = await pedir('ficha', { ...PEDIDO, nombre });
      expect(r.estado).toBe(200);
      return (await registradas(userId)).find((l) => l.nombre === nombre)!.id;
    };
    const vacia = { resumen: null, fuentes: null };
    const mia = await generar(normal, `Mia ${RONDA}`);
    const ajena = await generar(admin, `Ajena ${RONDA}`);
    // Sin llamada, con la de otra persona o con la de otro perfume, nada.
    expect(await guardar(normal, `A mano ${RONDA}`)).toMatchObject(vacia);
    expect(await guardar(normal, `Ajena ${RONDA}`, ajena)).toMatchObject(vacia);
    expect(await guardar(normal, `Otro ${RONDA}`, mia)).toMatchObject(vacia);
    expect(await guardar(normal, `Mia ${RONDA}`, mia)).toMatchObject({
      resumen: 'Un iris de prueba.', fuentes: ['https://casa.example.com/a'], revisadaEn: null, creadaPor: normal,
    });
  });

  it('abierta a todos: cada uno con su tope, y lo de administrar sigue cerrado', async () => {
    process.env.SCENTIFY_IA = '1';
    process.env.SCENTIFY_IA_TOPE_FOTOS = '1';
    const { opcionesIa } = await import('@/servicios/ia/config');
    expect(await opcionesIa(normal)).toEqual({ foto: true, ficha: true, marcas: false });
    falso.sesion = normal;
    const lectura = { marca: 'Dior', nombre: 'Sauvage', concentracion: 'EDT', texto: 'SAUVAGE', color: null, versionPorColor: null, confianza: 'ALTA' };
    falso.crear = vi.fn(async () => responde('end_turn', texto(JSON.stringify(lectura))));
    expect((await pedir('foto', { foto: FOTO })).estado).toBe(200);
    expect((await pedir('foto', { foto: FOTO })).estado).toBe(429);
    falso.sesion = admin;
    expect((await pedir('foto', { foto: FOTO })).estado).toBe(200);
    expect((await pedir('foto', { foto: FOTO })).estado).toBe(200);

    falso.sesion = normal;
    falso.crear.mockClear();
    const { GET } = await import('@/app/api/ia/csv/route');
    expect((await pedir('comparar', { fichaId: crypto.randomUUID() })).estado).toBe(404);
    expect((await GET()).status).toBe(404);
    const { accionMarcarIa } = await import('@/app/admin/prueba-ia/acciones');
    await expect(accionMarcarIa({ id: crypto.randomUUID(), valoracion: 'BUENA' })).rejects.toThrow();
    expect(falso.crear).not.toHaveBeenCalled();
  });

  it('el gasto de todos tiene un techo, que borrar la cuenta no baja', async () => {
    process.env.SCENTIFY_IA = '1';
    const { crearDb, schema } = await import('@/db');
    const { gastadoHoy } = await import('@/servicios/ia/registro');
    const { borrarTodoDe } = await import('@/servicios/cuenta');
    const fugaz = await crearUsuarioDePruebas('ia-fugaz');
    const antes = await gastadoHoy();
    const [fila] = await crearDb().insert(schema.llamadaIa)
      .values({ userId: fugaz, tipo: 'FICHA', origen: 'FORMULARIO', modelo: 'x', estado: 'OK', coste: 5 })
      .returning({ id: schema.llamadaIa.id });
    try {
      await borrarTodoDe(fugaz);
      expect(await gastadoHoy()).toBeCloseTo(antes + 5);
      process.env.SCENTIFY_IA_TOPE_GASTO = '4';
      for (const quien of [normal, admin]) {
        falso.sesion = quien;
        const n = (await registradas(quien)).length;
        expect(await pedir('ficha', PEDIDO)).toMatchObject({ estado: 429, datos: { codigo: 'TOPE' } });
        expect(await registradas(quien)).toHaveLength(n);
      }
      expect(falso.crear).not.toHaveBeenCalled();
    } finally {
      await crearDb().delete(schema.llamadaIa).where(eq(schema.llamadaIa.id, fila!.id));
    }
  });
});
