/** «Todavía no» a «¿Se ha acabado el decant?»: una sola clave, con tope. */
import AsyncStorage from '../stubs/async-storage';
import { expect, it } from 'vitest';
import { cargar } from './entorno-app';

it('recoge las claves de antes, guarda los últimos 50 y se borra al salir', async () => {
  await AsyncStorage.setItem('scentify.decant-sigue.viejo', '1');
  const decants = await cargar('~/pantallas/hoy/decants');
  expect(await decants.decantSigue('viejo')).toBe(true);
  expect(await AsyncStorage.getItem('scentify.decant-sigue.viejo')).toBeNull();
  for (let i = 0; i < 50; i += 1) await decants.apuntarDecantSigue(`u${i}`);
  expect(await decants.decantSigue('viejo')).toBe(false);
  expect(await decants.decantSigue('u0')).toBe(true);
  await decants.olvidarDecants();
  expect(await decants.decantSigue('u49')).toBe(false);
});
