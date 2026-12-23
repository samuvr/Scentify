/** Tú: el indice de todo lo que no es el dia a dia, agrupado como los Ajustes de iOS. */
import { redirect } from 'next/navigation';
import { esAdmin } from '@/servicios/admin';
import { leerConfiguracion } from '@/servicios/ajustes';
import { datosDeUsuario, usuarioActual } from '@/servicios/auth';
import { BotonCerrarSesion } from '@/componentes/BotonCerrarSesion';
import { Cabecera } from '@/componentes/Cabecera';
import { FilaInstalar } from '@/componentes/InstalarEnIphone';
import { Fila, Grupo } from '@/componentes/Lista';
import { leerRecordatorio } from '@/servicios/recordatorio';
import type { Metadata } from 'next';

export const metadata: Metadata = { title: 'Tú' };

export const dynamic = 'force-dynamic';

/** «A las 21:00», o si esta apagado. */
const horaDeAviso = (r: { activo: boolean; hora: number }) =>
  r.activo ? `${String(r.hora).padStart(2, '0')}:00` : 'Desactivado';

export default async function PaginaTu() {
  const userId = await usuarioActual();
  if (!userId) redirect('/login');
  const [admin, usuario, recordatorio, { ubicacion, modoUbicacion }] = await Promise.all([
    esAdmin(userId),
    datosDeUsuario(userId),
    leerRecordatorio(userId),
    leerConfiguracion(userId),
  ]);

  return (
    <div className="space-y-6">
      <Cabecera titulo="Tú" />
      <Grupo>
        <Fila
          href="/mas/cuenta"
          icono="persona"
          titulo={usuario?.email ?? 'Tu cuenta'}
          subtitulo="Cuenta, privacidad y borrar la cuenta"
        />
      </Grupo>

      <Grupo titulo="Tu colección en números">
        <Fila
          href="/estadisticas"
          icono="grafico"
          titulo="Estadísticas"
          subtitulo="Qué te pones, cuándo y cuánto aciertas"
        />
        <Fila
          href="/mas/huecos"
          icono="rejilla"
          titulo="Análisis"
          subtitulo="Huecos que no cubres y dónde vas más cojo"
        />
        <Fila
          href="/mas/viaje"
          icono="avion"
          titulo="Modo viaje"
          subtitulo="El set mínimo de frascos para lo que viene"
        />
      </Grupo>

      <Grupo titulo="Ajustes">
        <Fila
          href="/mas/contextos"
          icono="maletin"
          titulo="Contextos"
          subtitulo="Tus ocasiones y cuánto usas cada una"
        />
        <Fila href="/mas/avisos" icono="campana" titulo="Aviso de la noche" valor={horaDeAviso(recordatorio)} />
        <Fila
          href="/mas/ubicacion"
          icono="pin"
          titulo="Ubicación"
          valor={modoUbicacion === 'auto' ? 'Automática' : ubicacion.etiqueta}
        />
      </Grupo>

      <Grupo titulo="Ayuda y datos">
        <FilaInstalar />
        <Fila href="/bienvenida" icono="ayuda" titulo="Cómo funciona" subtitulo="El tutorial del primer día" />
        <Fila
          href="/mas/datos"
          icono="descarga"
          titulo="Tus datos"
          subtitulo="La colección y los usos en CSV, y el JSON para IA"
        />
        <Fila href="/privacidad" icono="escudo" titulo="Política de privacidad" />
      </Grupo>

      {admin ? (
        <Grupo>
          <Fila
            href="/admin"
            icono="llave"
            titulo="Administración"
            subtitulo="Usuarios, actividad, fichas por revisar y fotos"
          />
        </Grupo>
      ) : null}

      <BotonCerrarSesion />
    </div>
  );
}
