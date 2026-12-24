/**
 * Alta de un uso.
 *
 * Es el endpoint que encola el service worker cuando no hay conexion, asi que
 * tiene que ser idempotente: el id lo genera el cliente y un reenvio del mismo
 * registro no duplica nada.
 */
import { NextResponse } from 'next/server';
import { revalidatePath } from 'next/cache';
import { z } from 'zod';
import { esquemaFecha } from '@/dominio/esquemas';
import { usuarioActual } from '@/servicios/auth';
import { ErrorValidacion } from '@/servicios/perfumes';
import { registrarUso } from '@/servicios/usos';
import { yaRegistradoEse } from '@/servicios/consultas';
import { esFechaIso, esUuid } from '@/dominio/navegacion';

const esquema = z.object({
  id: z.string().uuid(),
  /**
   * De que cuenta es, si lo sabe quien lo manda: en un navegador compartido la
   * cola de una persona no puede salir con la sesion de otra. Lo encolado antes
   * no lo trae.
   */
  usuarioId: z.string().uuid().optional(),
  perfumeId: z.string().uuid(),
  fecha: esquemaFecha,
  momento: z.enum(['DIA', 'NOCHE']),
  contextoId: z.string().uuid(),
  sprays: z.number().int().min(0).max(100).nullish(),
  duracionPercibida: z.enum(['MENOS_2H', 'DE_2_4H', 'DE_4_6H', 'DE_6_8H', 'MAS_8H']).nullish(),
  valoracionDia: z.number().int().min(1).max(5).nullish(),
  comentario: z.string().max(2000).nullish(),
  estacionesForzadas: z.array(z.enum(['PRIMAVERA', 'VERANO', 'OTONO', 'INVIERNO'])).optional(),
});

export async function POST(peticion: Request) {
  const userId = await usuarioActual();
  if (!userId) return NextResponse.json({ error: 'No autenticado' }, { status: 401 });

  const analisis = esquema.safeParse(await peticion.json().catch(() => null));
  if (!analisis.success) {
    return NextResponse.json({ error: 'Datos no válidos' }, { status: 400 });
  }

  const { usuarioId, ...datos } = analisis.data;
  if (usuarioId && usuarioId !== userId) {
    // Las dos colas (la pagina y el service worker) lo conservan con este codigo.
    return NextResponse.json(
      { error: 'Ese registro es de otra cuenta.', codigo: 'OTRA_CUENTA' },
      { status: 409 },
    );
  }

  let resultado;
  try {
    resultado = await registrarUso(userId, datos);
  } catch (error) {
    // Un perfume que no es de esta cuenta. Es un 4xx a proposito: el service
    // worker saca de la cola lo que no se arregla reintentando.
    if (error instanceof ErrorValidacion) {
      return NextResponse.json({ error: error.message }, { status: 404 });
    }
    throw error;
  }
  revalidatePath('/');
  revalidatePath('/recomendacion');
  revalidatePath('/estadisticas');

  return NextResponse.json(resultado, { status: resultado.yaExistia ? 200 : 201 });
}

/** Comprobacion de duplicado del mismo perfume en la misma fecha (seccion 6.1). */
export async function GET(peticion: Request) {
  const userId = await usuarioActual();
  if (!userId) return NextResponse.json({ error: 'No autenticado' }, { status: 401 });

  const parametros = new URL(peticion.url).searchParams;
  const perfumeId = parametros.get('perfumeId') ?? '';
  const fecha = parametros.get('fecha') ?? '';
  if (!esUuid(perfumeId) || !esFechaIso(fecha)) return NextResponse.json({ duplicado: false });

  return NextResponse.json({ duplicado: await yaRegistradoEse(userId, perfumeId, fecha) });
}
