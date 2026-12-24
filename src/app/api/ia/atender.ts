/** Lo comun a los endpoints de IA: sesion, permiso, cuerpo y errores. */
import { NextResponse } from 'next/server';
import type { z } from 'zod';
import { usuarioActual } from '@/servicios/auth';
import { ipDe } from '@/servicios/intentos';
import { ErrorIa, mensajeDeErrorIa, puedeUsarIa } from '@/servicios/ia/config';

export async function atender<E extends z.ZodTypeAny>(
  peticion: Request,
  esquema: E,
  hacer: (userId: string, datos: z.output<E>, ip: string | null) => Promise<unknown>,
): Promise<Response> {
  const userId = await usuarioActual();
  if (!userId) return NextResponse.json({ error: 'No autenticado' }, { status: 401 });
  // Antes que nada mas: a quien no puede usarla no se le cuenta que existe.
  if (!(await puedeUsarIa(userId))) {
    return NextResponse.json({ error: 'No encontrado' }, { status: 404 });
  }
  const analisis = esquema.safeParse(await peticion.json().catch(() => null));
  if (!analisis.success) {
    return NextResponse.json(
      { error: analisis.error.issues[0]?.message ?? 'Datos no válidos.' },
      { status: 400 },
    );
  }
  try {
    return NextResponse.json(await hacer(userId, analisis.data, ipDe((n) => peticion.headers.get(n))));
  } catch (error) {
    if (!(error instanceof ErrorIa)) throw error;
    const mensaje = await mensajeDeErrorIa(error, userId);
    return NextResponse.json({ error: mensaje, codigo: error.codigo }, { status: error.estadoHttp });
  }
}
