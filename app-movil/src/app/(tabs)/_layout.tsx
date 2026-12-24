/**
 * Las cinco pestañas con la barra nativa de cada sistema (UITabBar en iOS,
 * la de Material en Android): Hoy · Sugerir · Colección · Wishlist · Tú.
 */
import { NativeTabs } from 'expo-router/native-tabs';
import { ICONOS } from '~/iconos-pestanas';
import { color } from '~/tema';

/** Al entrar (o con una URL que no es de ninguna pestaña) se abre Hoy. */
export const unstable_settings = { initialRouteName: 'hoy' };

export default function Pestanas() {
  return (
    <NativeTabs
      backgroundColor={color.superficie}
      tintColor={color.acento}
      iconColor={{ default: color.textoTenue, selected: color.acento }}
      labelStyle={{ default: { color: color.textoTenue }, selected: { color: color.acento } }}
      indicatorColor={color.superficieAlta}
      rippleColor={color.superficieAlta}
      minimizeBehavior="onScrollDown"
    >
      <NativeTabs.Trigger name="hoy">
        <NativeTabs.Trigger.Label>Hoy</NativeTabs.Trigger.Label>
        <NativeTabs.Trigger.Icon {...ICONOS.hoy} />
      </NativeTabs.Trigger>
      <NativeTabs.Trigger name="sugerir">
        <NativeTabs.Trigger.Label>Sugerir</NativeTabs.Trigger.Label>
        <NativeTabs.Trigger.Icon {...ICONOS.sugerir} />
      </NativeTabs.Trigger>
      <NativeTabs.Trigger name="coleccion">
        <NativeTabs.Trigger.Label>Colección</NativeTabs.Trigger.Label>
        <NativeTabs.Trigger.Icon {...ICONOS.coleccion} />
      </NativeTabs.Trigger>
      <NativeTabs.Trigger name="wishlist">
        <NativeTabs.Trigger.Label>Wishlist</NativeTabs.Trigger.Label>
        <NativeTabs.Trigger.Icon {...ICONOS.wishlist} />
      </NativeTabs.Trigger>
      <NativeTabs.Trigger name="tu">
        <NativeTabs.Trigger.Label>Tú</NativeTabs.Trigger.Label>
        <NativeTabs.Trigger.Icon {...ICONOS.tu} />
      </NativeTabs.Trigger>
    </NativeTabs>
  );
}
