/**
 * Los dos recordatorios: elegir qué me pongo a continuación (lo programa este
 * móvil, `avisos/siguiente`) y apuntar por la noche qué me he puesto (lo manda
 * el servidor). El permiso ya se ha pedido al abrir la app; si no se dio, se
 * vuelve a pedir al activar uno, y si está denegado se explica cómo darlo.
 */
import { Platform, View } from 'react-native';
import { useEffect, useState } from 'react';
import { haptico } from '~/componentes/hapticos';
import { Aviso, Boton, Cargando, ErrorConReintento } from '~/componentes/ui';
import { activarAvisos, avisosPermitidos } from '~/avisos/avisos';
import { guardarSiguiente, HORA_PROPUESTA, useSiguiente, type AvisoSiguiente } from '~/avisos/siguiente';
import { abrirMenu, avisarConAlerta, mensajeDeEscritura } from '~/pantallas/tu/acciones';
import { guardarRecordatorio, useAjustes } from '~/pantallas/tu/datos';
import { abrirAjustesDelSistema, useAvisosPermitidos } from '~/pantallas/tu/local';
import { FilaHora, horaYMinuto } from '~/pantallas/tu/FilaHora';
import { Fila, FilaSwitch, Grupo, Lienzo } from '~/pantallas/tu/piezas';
import { horaLegible } from '~/pantallas/tu/textos';
import type { Recordatorio as TipoRecordatorio } from '~/pantallas/tu/tipos';
import { espacio } from '~/tema';

const enWeb = Platform.OS === 'web';

const PARA_QUE_DIA = { hoy: 'Ese mismo día', manana: 'El día siguiente' } as const;

export default function Recordatorio() {
  const ajustes = useAjustes();
  const { permitidos, releer } = useAvisosPermitidos();
  const { ajuste: siguiente, setAjuste: setSiguiente } = useSiguiente();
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

  /** Pide el permiso (si hace falta) y registra el movil. Devuelve si se puede avisar. */
  async function conPermiso(): Promise<boolean> {
    if (enWeb) return true;
    setOcupado(true);
    await activarAvisos().catch(() => false);
    const concedido = await avisosPermitidos().catch(() => false);
    setOcupado(false);
    releer();
    setDenegado(!concedido);
    if (!concedido) haptico.error();
    return concedido;
  }

  async function alternar(activo: boolean) {
    if (!activo) {
      setDenegado(false);
      await cambiar({ activo: false });
      return;
    }
    if (!(await conPermiso())) return;
    setDenegado(false);
    await cambiar({ activo: true });
  }

  async function cambiarSiguiente(cambios: Partial<AvisoSiguiente>) {
    const antes = siguiente!;
    const nuevo = { ...antes, ...cambios };
    if (cambios.activo && !(await conPermiso())) return;
    setSiguiente(nuevo);
    try {
      await guardarSiguiente(nuevo);
      haptico.exito();
    } catch {
      setSiguiente(antes);
      haptico.error();
      avisarConAlerta('No se ha podido programar el aviso', 'Inténtalo de nuevo.');
    }
  }

  function elegirDia() {
    const opcion = (para: AvisoSiguiente['para']) => ({
      texto: PARA_QUE_DIA[para],
      elegida: siguiente!.para === para,
      accion: () => {
        // Sin tocar la hora propuesta para un día, se pasa a la del otro.
        const deFabrica = siguiente!.minuto === 0 && siguiente!.hora === HORA_PROPUESTA[siguiente!.para];
        void cambiarSiguiente({ para, ...(deFabrica ? { hora: HORA_PROPUESTA[para] } : {}) });
      },
    });
    abrirMenu({ titulo: '¿Para cuándo eliges el perfume?', opciones: [opcion('hoy'), opcion('manana')] });
  }

  function elegirHora() {
    abrirMenu({
      titulo: '¿A qué hora lo apuntas?',
      mensaje: `Como tarde, a las ${horaLegible(servidor!.horaMaxima)}.`,
      opciones: Array.from({ length: servidor!.horaMaxima + 1 }, (_, h) => servidor!.horaMaxima - h).map((h) => ({
        texto: horaLegible(h),
        elegida: h === local!.hora,
        accion: () => void cambiar({ hora: h }),
      })),
    });
  }

  const sinPermisoAqui = !enWeb && (local.activo || siguiente?.activo) && permitidos === false && !denegado;

  return (
    <Lienzo>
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

      {siguiente && !enWeb ? (
        <Grupo
          titulo="Qué me pongo a continuación"
          pie={
            siguiente.para === 'manana'
              ? `Cada día a las ${horaYMinuto(siguiente.hora, siguiente.minuto)} te aviso para que elijas el perfume de mañana. Al tocarlo se abre Sugerir.`
              : `Cada día a las ${horaYMinuto(siguiente.hora, siguiente.minuto)} te aviso para que elijas el perfume de ese día. Al tocarlo se abre Sugerir.`
          }
        >
          <FilaSwitch
            icono="sparkles-outline"
            titulo="Recordarme elegir perfume"
            valor={siguiente.activo}
            desactivado={ocupado}
            alCambiar={(activo) => void cambiarSiguiente({ activo })}
          />
          <Fila titulo="Elijo para" valor={PARA_QUE_DIA[siguiente.para]} desactivada={ocupado} alPulsar={elegirDia} />
          <FilaHora
            titulo="Hora del aviso"
            hora={siguiente.hora}
            minuto={siguiente.minuto}
            desactivada={ocupado}
            alCambiar={(hora, minuto) => void cambiarSiguiente({ hora, minuto })}
          />
        </Grupo>
      ) : null}

      <Grupo
        titulo="Qué me he puesto"
        pie="Un aviso por la noche para apuntar lo del día. Desde el propio aviso puedes repetir el de ayer o lo de siempre. Cuanto más apuntes, mejor te conozco y mejor te sugiero."
      >
        <FilaSwitch
          icono="notifications-outline"
          titulo="Recordarme apuntarlo"
          valor={local.activo}
          desactivado={ocupado}
          alCambiar={(v) => void alternar(v)}
        />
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
