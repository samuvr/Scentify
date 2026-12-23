/** Seccion 10.4 — El aviso de la noche. */
import { redirect } from 'next/navigation';
import { AvisosDiarios } from '@/componentes/AvisosDiarios';
import { Cabecera } from '@/componentes/Cabecera';
import { usuarioActual } from '@/servicios/auth';
import { HORA_MAXIMA_RECORDATORIO, leerRecordatorio } from '@/servicios/recordatorio';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Aviso de la noche' };

export const dynamic = 'force-dynamic';

export default async function PaginaAvisos() {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');

  return (
    <div className="space-y-5">
      <Cabecera titulo="Aviso de la noche" volver="/mas" />
      <AvisosDiarios
        clavePublica={process.env.NEXT_PUBLIC_VAPID_PUBLIC_KEY ?? ''}
        ajuste={await leerRecordatorio(userId)}
        horaMaxima={HORA_MAXIMA_RECORDATORIO}
      />
    </div>
  );
}
