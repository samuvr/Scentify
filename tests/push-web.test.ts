import { describe, expect, it } from 'vitest';
import { esEndpointDePush } from '@/dominio/push-web';

describe('esEndpointDePush', () => {
  it.each([
    'https://fcm.googleapis.com/fcm/send/abc:def',
    'https://jmt17.google.com/fcm/send/abc',
    'https://updates.push.services.mozilla.com/wpush/v2/abc',
    'https://web.push.apple.com/abc',
    'https://wns2-par02p.notify.windows.com/w/?token=abc',
  ])('acepta %s', (url) => expect(esEndpointDePush(url)).toBe(true));

  it.each([
    'http://fcm.googleapis.com/x',
    'javascript:alert(1)',
    'https://127.0.0.1/x',
    'https://2130706433/x',
    'https://0x7f.1/x',
    'https://[::1]/x',
    'https://localhost/x',
    'https://servicio.internal/x',
    'https://servicio.internal./x',
    'https://fcm.googleapis.com:8443/x',
    'https://yo:clave@fcm.googleapis.com/x',
    'no es una url',
  ])('rechaza %s', (url) => expect(esEndpointDePush(url)).toBe(false));
});
