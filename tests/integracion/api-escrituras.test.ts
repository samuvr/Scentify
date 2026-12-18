/**
 * API de la app nativa: escrituras. Contra PostgreSQL; se salta sola sin
 * `DATABASE_URL`. Dos cuentas, para comprobar que una no toca lo de la otra.
 */
import { afterAll, beforeAll, describe, expect, it } from 'vitest';
import { llamar } from './api-v1';
import { borrarUsuarioDePruebas, crearUsuarioDePruebas } from './usuario';

const cuando = process.env.DATABASE_URL ? describe : describe.skip;
const RONDA = crypto.randomUUID().slice(0, 8);

cuando('API v1: escrituras', () => {
  let perfumes: typeof import('@/app/api/v1/perfumes/route');
  let perfume: typeof import('@/app/api/v1/perfumes/[id]/route');
  let lote: typeof import('@/app/api/v1/perfumes/lote/route');
  let yaTengo: typeof import('@/app/api/v1/perfumes/ya-tengo/route');
  let usos: typeof import('@/app/api/v1/usos/route');
  let uso: typeof import('@/app/api/v1/usos/[id]/route');
  let descartes: typeof import('@/app/api/v1/descartes/route');
  let wishlist: typeof import('@/app/api/v1/wishlist/route');
  let deseo: typeof import('@/app/api/v1/wishlist/[id]/route');

  const yo = { id: '', token: '', contexto: '' };
  const otra = { id: '', token: '', contexto: '' };
  let miPerfume = '';

  async function cuenta(c: typeof yo, etiqueta: string) {
    const { crearToken } = await import('@/servicios/tokens');
    const { listarContextos } = await import('@/servicios/consultas');
    c.id = await crearUsuarioDePruebas(etiqueta);
    c.token = (await crearToken(c.id, 'test')).token;
    c.contexto = (await listarContextos(c.id))[0]!.id;
  }

  const alta = (contexto: string, extra: Record<string, unknown> = {}) => ({
    nombre: `Api ${RONDA}`,
    marca: 'Casa Api',
    concentracion: 'EDP',
    estado: 'LO_TENGO',
    notas: ['Vainilla', 'Ámbar', 'Pachulí'].map((nombre) => ({ nombre, nivel: 'FONDO' })),
    familiaIds: [],
    contextoIds: [contexto],
    estaciones: ['INVIERNO'],
    momentos: ['NOCHE'],
    ...extra,
  });

  beforeAll(async () => {
    perfumes = await import('@/app/api/v1/perfumes/route');
    perfume = await import('@/app/api/v1/perfumes/[id]/route');
    lote = await import('@/app/api/v1/perfumes/lote/route');
    yaTengo = await import('@/app/api/v1/perfumes/ya-tengo/route');
    usos = await import('@/app/api/v1/usos/route');
    uso = await import('@/app/api/v1/usos/[id]/route');
    descartes = await import('@/app/api/v1/descartes/route');
    wishlist = await import('@/app/api/v1/wishlist/route');
    deseo = await import('@/app/api/v1/wishlist/[id]/route');
    await cuenta(yo, 'api-yo');
    await cuenta(otra, 'api-otra');
  });

  afterAll(async () => {
    await borrarUsuarioDePruebas(yo.id);
    await borrarUsuarioDePruebas(otra.id);
  });

  it('da de alta un perfume; el segundo igual es 409 con el que ya tengo', async () => {
    const r = await llamar(perfumes.POST, { metodo: 'POST', token: yo.token, cuerpo: alta(yo.contexto) });
    expect(r.estado).toBe(201);
    miPerfume = r.datos.id;
    const otra_vez = await llamar(perfumes.POST, { metodo: 'POST', token: yo.token, cuerpo: alta(yo.contexto) });
    expect(otra_vez.estado).toBe(409);
    expect(otra_vez.datos.error).toMatchObject({ codigo: 'DUPLICADO', perfumeId: miPerfume });
  });

  it('un alta incompleta dice qué campo falla', async () => {
    const r = await llamar(perfumes.POST, {
      metodo: 'POST',
      token: yo.token,
      cuerpo: alta(yo.contexto, { contextoIds: [] }),
    });
    expect(r.estado).toBe(400);
    expect(r.datos.error).toMatchObject({ codigo: 'DATOS_NO_VALIDOS', campo: 'contextoIds' });
  });

  it('un contexto de otra cuenta no se puede usar', async () => {
    const r = await llamar(perfumes.POST, {
      metodo: 'POST',
      token: yo.token,
      cuerpo: alta(otra.contexto, { nombre: `Colado ${RONDA}` }),
    });
    expect(r.estado).toBe(422);
  });

  it('PATCH archiva y cambia el estado; desde otra cuenta, 404', async () => {
    const ajeno = await llamar(perfume.PATCH, {
      metodo: 'PATCH',
      token: otra.token,
      params: { id: miPerfume },
      cuerpo: { archivado: true },
    });
    expect(ajeno.estado).toBe(404);
    const r = await llamar(perfume.PATCH, {
      metodo: 'PATCH',
      token: yo.token,
      params: { id: miPerfume },
      cuerpo: { estado: 'LO_TUVE', archivado: false },
    });
    expect(r.estado).toBe(200);
    const vuelta = await llamar(perfume.PATCH, {
      metodo: 'PATCH',
      token: yo.token,
      params: { id: miPerfume },
      cuerpo: { estado: 'LO_TENGO' },
    });
    expect(vuelta.estado).toBe(200);
    const vacio = await llamar(perfume.PATCH, { metodo: 'PATCH', token: yo.token, params: { id: miPerfume }, cuerpo: {} });
    expect(vacio.estado).toBe(400);
    const decant = await llamar(perfume.PATCH, {
      metodo: 'PATCH',
      token: yo.token,
      params: { id: miPerfume },
      cuerpo: { decantGastado: true },
    });
    expect(decant.estado).toBe(422);
  });

  it('PUT edita el perfume entero', async () => {
    const r = await llamar(perfume.PUT, {
      metodo: 'PUT',
      token: yo.token,
      params: { id: miPerfume },
      cuerpo: alta(yo.contexto, { estaciones: ['OTONO', 'INVIERNO'], valoracion: 4 }),
    });
    expect(r.estado).toBe(200);
    const { fichaDePerfume } = await import('@/servicios/consultas');
    const ficha = await fichaDePerfume(yo.id, miPerfume);
    expect(ficha?.perfume.valoracion).toBe(4);
  });

  it('registrar un uso es idempotente por id; se completa y se borra', async () => {
    const id = crypto.randomUUID();
    const datos = { id, perfumeId: miPerfume, fecha: '2026-12-01', momento: 'NOCHE', contextoId: yo.contexto };
    const r = await llamar(usos.POST, { metodo: 'POST', token: yo.token, cuerpo: datos });
    expect(r.estado).toBe(201);
    expect(r.datos.idoneidad).toBeDefined();
    const otraVez = await llamar(usos.POST, { metodo: 'POST', token: yo.token, cuerpo: datos });
    expect(otraVez.estado).toBe(200);
    expect(otraVez.datos.yaExistia).toBe(true);

    expect(
      (await llamar(uso.PATCH, { metodo: 'PATCH', token: yo.token, params: { id }, cuerpo: { valoracionDia: 5 } }))
        .estado,
    ).toBe(204);
    expect(
      (await llamar(uso.PATCH, { metodo: 'PATCH', token: otra.token, params: { id }, cuerpo: { valoracionDia: 1 } }))
        .estado,
    ).toBe(404);
    const malo = await llamar(uso.PATCH, {
      metodo: 'PATCH',
      token: yo.token,
      params: { id },
      cuerpo: { valoracionDia: 9 },
    });
    expect(malo.estado).toBe(400);

    const nuevoId = crypto.randomUUID();
    const ajuste = await llamar(uso.PUT, {
      metodo: 'PUT',
      token: yo.token,
      params: { id },
      cuerpo: { ...datos, id: nuevoId, momento: 'DIA' },
    });
    expect(ajuste.estado).toBe(201);
    expect((await llamar(uso.DELETE, { metodo: 'DELETE', token: yo.token, params: { id } })).estado).toBe(404);
    expect((await llamar(uso.DELETE, { metodo: 'DELETE', token: yo.token, params: { id: nuevoId } })).estado).toBe(204);
  });

  it('un uso sin id no se acepta: la app lo genera para poder reintentar', async () => {
    const r = await llamar(usos.POST, {
      metodo: 'POST',
      token: yo.token,
      cuerpo: { perfumeId: miPerfume, fecha: '2026-12-01', momento: 'NOCHE', contextoId: yo.contexto },
    });
    expect(r.estado).toBe(400);
  });

  it('descartar una sugerencia: la mía sí, la de otra cuenta no', async () => {
    expect(
      (await llamar(descartes.POST, { metodo: 'POST', token: yo.token, cuerpo: { perfumeId: miPerfume, para: 'manana' } }))
        .estado,
    ).toBe(204);
    expect(
      (await llamar(descartes.POST, { metodo: 'POST', token: otra.token, cuerpo: { perfumeId: miPerfume } })).estado,
    ).toBe(404);
  });

  it('wishlist: alta con aviso de solapamiento, edición y borrado', async () => {
    const r = await llamar(wishlist.POST, {
      metodo: 'POST',
      token: yo.token,
      cuerpo: { nombre: 'Deseo', marca: 'Casa', prioridad: 'LO_QUIERO', notasFondo: ['Vainilla', 'Ámbar', 'Pachulí'] },
    });
    expect(r.estado).toBe(201);
    expect(typeof r.datos.aviso).toBe('string');
    const id = r.datos.id;
    const editado = await llamar(deseo.PUT, {
      metodo: 'PUT',
      token: yo.token,
      params: { id },
      cuerpo: { nombre: 'Deseo 2', marca: 'Casa', prioridad: 'EN_EL_RADAR' },
    });
    expect(editado).toMatchObject({ estado: 200, datos: { id, aviso: null } });
    expect((await llamar(deseo.DELETE, { metodo: 'DELETE', token: otra.token, params: { id } })).estado).toBe(404);
    expect((await llamar(deseo.DELETE, { metodo: 'DELETE', token: yo.token, params: { id } })).estado).toBe(204);
  });

  it('lote y ya-tengo', async () => {
    const tengo = await llamar(yaTengo.POST, {
      metodo: 'POST',
      token: yo.token,
      cuerpo: [
        { nombre: `Api ${RONDA}`, marca: 'Casa Api', concentracion: 'EDP' },
        { nombre: 'Nunca visto', marca: 'Nadie' },
      ],
    });
    expect(tengo.datos.perfumes[0]).toMatchObject({ id: miPerfume });
    expect(tengo.datos.perfumes[1]).toBeNull();

    const r = await llamar(lote.POST, {
      metodo: 'POST',
      token: yo.token,
      cuerpo: [
        { destino: 'COLECCION', perfume: alta(yo.contexto, { nombre: `Lote api ${RONDA}` }) },
        { destino: 'COLECCION', perfume: alta(yo.contexto) },
        { destino: 'WISHLIST', deseo: { nombre: 'Lote deseo', marca: 'Casa' } },
      ],
    });
    expect(r.estado).toBe(200);
    expect(r.datos.resultados.map((x: { ok: boolean }) => x.ok)).toEqual([true, false, true]);
    expect(r.datos.resultados[1].duplicado).toBe(miPerfume);
    const vacio = await llamar(lote.POST, { metodo: 'POST', token: yo.token, cuerpo: [] });
    expect(vacio.estado).toBe(400);
  });
});
