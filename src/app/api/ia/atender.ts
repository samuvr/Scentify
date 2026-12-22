/** Lo comun a los endpoints de IA: sesion, permiso, cuerpo y errores. */
import { NextResponse } from 'next/server';
import type { z } from 'zod';
import { esAdmin } from '@/servicios/admin';
import { usuarioActual } from '@/servicios/auth';
import { ErrorIa, puedeUsarIa } from '@/servicios/ia/config';

export async function atender<E extends z.ZodTypeAny>(
  peticion: Request,
  esquema: E,
  hacer: (userId: string, datos: z.output<E>) => Promise<unknown>,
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
    return NextResponse.json(await hacer(userId, analisis.data));
  } catch (error) {
    if (!(error instanceof ErrorIa)) throw error;
    // Los de configuracion (una clave, el saldo) solo le sirven a quien administra.
    const interno = error.codigo === 'PROVEEDOR' || error.codigo === 'APAGADA';
    const mensaje =
      interno && !(await esAdmin(userId))
        ? 'La IA no ha podido con esto ahora mismo. Prueba más tarde.'
        : error.message;
    return NextResponse.json({ error: mensaje, codigo: error.codigo }, { status: error.estadoHttp });
  }
}
