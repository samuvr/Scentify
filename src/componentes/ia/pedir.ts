/** Llama a un endpoint de IA y devuelve sus datos, o lanza con un mensaje que enseñar. */
export async function pedirIa<T>(ruta: string, cuerpo: unknown): Promise<T> {
  let r: Response;
  try {
    r = await fetch(`/api/ia/${ruta}`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(cuerpo),
    });
  } catch {
    throw new Error(
      navigator.onLine ? 'Se ha cortado la conexión. Inténtalo otra vez.' : 'Sin conexión.',
    );
  }
  const datos = await r.json().catch(() => null);
  if (!r.ok || !datos) {
    throw new Error(datos?.error ?? 'No se ha podido completar. Inténtalo otra vez.');
  }
  return datos as T;
}
