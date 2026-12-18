/**
 * El recordatorio de la noche: un interruptor nativo, la hora y si pregunta
 * qué tal fue el día. El permiso de avisos se pide al activarlo (no antes),
 * que es cuando se entiende para qué; si se deniega, se explica cómo darlo.
 */
import { Platform, View } from 'react-native';
import { useEffect, useState } from 'react';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Cargando, ErrorConReintento } from '~/componentes/ui';
import { activarAvisos, avisosPermitidos } from '~/avisos/avisos';
import { abrirMenu, avisarConAlerta, mensajeDeEscritura } from '~/pantallas/tu/acciones';
import { guardarRecordatorio, useAjustes } from '~/pantallas/tu/datos';
import { abrirAjustesDelSistema, useAvisosPermitidos } from '~/pantallas/tu/local';
import { Fila, FilaSwitch, Grupo, Lienzo } from '~/pantallas/tu/piezas';
import { horaLegible } from '~/pantallas/tu/textos';
import type { Recordatorio as TipoRecordatorio } from '~/pantallas/tu/tipos';
import { espacio } from '~/tema';

const enWeb = Platform.OS === 'web';

export default function Recordatorio() {
  const ajustes = useAjustes();
  const { permitidos, releer } = useAvisosPermitidos();
  const servidor = ajustes.data?.recordatorio;
  const [local, setLocal] = useState<TipoRecordatorio | null>(null);
  const [ocupado, setOcupado] = useState(false);
  const [denegado, setDenegado] = useState(false);

  useEffect(() => {
    if (servidor && !ocupado) setLocal({ activo: servidor.activo, hora: servidor.hora, cierre: servidor.cierre });
  }, [servidor, ocupado]);

  if (!local || !servidor) {
    return (
      <Lienzo>
        {ajustes.isError ? (
          <ErrorConReintento error={ajustes.error} alReintentar={() => void ajustes.refetch()} />
        ) : (
          <Cargando />
        )}
      </Lienzo>
    );
  }

  async function cambiar(cambios: Partial<TipoRecordatorio>) {
    const antes = local!;
    setLocal({ ...antes, ...cambios });
    setOcupado(true);
    try {
      await guardarRecordatorio(cambios);
      haptico.exito();
    } catch (e) {
      setLocal(antes);
      haptico.error();
      avisarConAlerta('No se ha podido guardar', mensajeDeEscritura(e, 'Inténtalo de nuevo.'));
    } finally {
      setOcupado(false);
    }
  }

  async function alternar(activo: boolean) {
    if (!activo) {
      setDenegado(false);
      await cambiar({ activo: false });
      return;
    }
    if (!enWeb) {
      setOcupado(true);
      // Pide el permiso (si hace falta) y registra el movil en el servidor.
      await activarAvisos().catch(() => false);
      const concedido = await avisosPermitidos().catch(() => false);
      setOcupado(false);
      releer();
      if (!concedido) {
        haptico.error();
        setDenegado(true);
        return;
      }
    }
    setDenegado(false);
    await cambiar({ activo: true });
  }

  function elegirHora() {
    abrirMenu({
      titulo: 'Hora del aviso',
      mensaje: `Como tarde, a las ${horaLegible(servidor!.horaMaxima)}.`,
      opciones: Array.from({ length: servidor!.horaMaxima + 1 }, (_, h) => servidor!.horaMaxima - h).map((h) => ({
        texto: horaLegible(h),
        elegida: h === local!.hora,
        accion: () => void cambiar({ hora: h }),
      })),
    });
  }

  const sinPermisoAqui = !enWeb && local.activo && permitidos === false;

  return (
    <Lienzo>
      <Grupo
        pie="Un aviso cada noche para apuntar qué te has puesto. Desde el propio aviso puedes repetir el de ayer o lo de siempre sin abrir la app."
      >
        <FilaSwitch
          icono="notifications-outline"
          titulo="Recordarme por la noche"
          valor={local.activo}
          desactivado={ocupado}
          alCambiar={(v) => void alternar(v)}
        />
      </Grupo>

      {denegado ? (
        <View style={{ gap: espacio.m }}>
          <Aviso tipo="error">
            Sin permiso para avisos no te puedo recordar nada. Dale permiso a Scentify en los ajustes del móvil
            (Notificaciones) y vuelve a activarlo.
          </Aviso>
          <Boton titulo="Abrir los ajustes del móvil" variante="secundario" alPulsar={abrirAjustesDelSistema} />
        </View>
      ) : null}

      {sinPermisoAqui ? (
        <View style={{ gap: espacio.m }}>
          <Aviso>
            Está activado, pero este móvil no tiene permiso para mostrar avisos. Permítelos en los ajustes del móvil para
            recibirlo aquí.
          </Aviso>
          <Boton titulo="Abrir los ajustes del móvil" variante="secundario" alPulsar={abrirAjustesDelSistema} />
        </View>
      ) : null}

      {enWeb ? <Aviso>En la vista web los avisos no llegan: se guardan los ajustes y llegarán al móvil.</Aviso> : null}

      <Grupo titulo="Cómo" pie="La hora es la de la zona horaria del móvil.">
        <Fila titulo="Hora del aviso" valor={horaLegible(local.hora)} desactivada={ocupado} alPulsar={elegirHora} />
        <FilaSwitch
          titulo="Preguntar qué tal"
          subtitulo="Duración y valoración, si ya he registrado algo"
          valor={local.cierre}
          desactivado={ocupado}
          alCambiar={(cierre) => void cambiar({ cierre })}
        />
      </Grupo>
    </Lienzo>
  );
}
