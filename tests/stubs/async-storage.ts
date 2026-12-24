/** AsyncStorage en memoria. */
const datos = new Map<string, string>();

export default {
  getItem: async (clave: string) => datos.get(clave) ?? null,
  setItem: async (clave: string, valor: string) => void datos.set(clave, valor),
  removeItem: async (clave: string) => void datos.delete(clave),
};
