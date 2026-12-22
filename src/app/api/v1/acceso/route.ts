/** GET → { google }: que formas de entrar hay, para que la app enseñe solo esas. */
import { json, publica } from '@/servicios/api-v1';
import { googleDisponible } from '@/servicios/google';

export const dynamic = 'force-dynamic';

export const GET = publica(async () => json({ google: googleDisponible() }));
