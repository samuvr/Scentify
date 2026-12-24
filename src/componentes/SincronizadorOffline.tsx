'use client';

/**
 * Registra el service worker y vacia la cola de usos pendientes al recuperar
 * conexion. Si hay algo encolado lo dice, para que nunca haya duda de si el
 * registro de esta mañana llego o no.
 *
 * Vive en el layout, no en una pantalla: el service worker tiene que estar
 * registrado entre en la pantalla que entre (el aviso de recordatorio lo
 * espera), y la cola se vacia en cuanto se abre la app con conexion, no solo
 * cuando la conexion vuelve con la app abierta.
 */
import { useEffect, useState } from 'react';
import Link from 'next/link';
import { usePathname, useRouter } from 'next/navigation';
import { EVENTO_COLA, usosPendientes, vaciarCola, type UsoDescartado } from '@/cliente/cola-offline';
import { COOKIE_ZONA, zonaValida } from '@/dominio/zona';

/** Pantallas sin sesion: no hay que pedir que se entre, ya se esta en ello. */
const SIN_SESION = ['/login', '/registro', '/recuperar', '/restablecer'];

export function SincronizadorOffline() {
  const router = useRouter();
  const ruta = usePathname();
  const [pendientes, setPendientes] = useState(0);
  const [sinConexion, setSinConexion] = useState(false);
  const [sinSesion, setSinSesion] = useState(false);
  const [deOtraCuenta, setDeOtraCuenta] = useState(0);
  const [descartados, setDescartados] = useState<UsoDescartado[]>([]);
  const enPantallaDeAcceso = SIN_SESION.includes(ruta);

  /**
   * En el login se acaba de cerrar sesion, o ha caducado: se borran las
   * paginas y datos guardados por el service worker, que no distinguen de
   * quien son.
   */
  useEffect(() => {
    if (!enPantallaDeAcceso) return;
    // Al volver a entrar hay que guardar otra vez las pantallas de la cuenta.
    try {
      sessionStorage.removeItem('scentify-precacheado');
    } catch {
      // Sin sessionStorage no hay marca que quitar.
    }
    navigator.serviceWorker?.ready
      .then((registro) => registro.active?.postMessage({ tipo: 'olvidar-datos' }))
      .catch(() => undefined);
  }, [enPantallaDeAcceso]);

  /**
   * Ya con sesion, una vez por sesion del navegador: el service worker se
   * instala en la primera visita, que es el login, y entonces no pudo guardar
   * las pantallas de la cuenta. Se las pide ahora para poder abrirlas sin red.
   */
  useEffect(() => {
    if (enPantallaDeAcceso) return;
    try {
      if (sessionStorage.getItem('scentify-precacheado')) return;
      sessionStorage.setItem('scentify-precacheado', '1');
    } catch {
      // Sin sessionStorage se pide igual; es barato.
    }
    navigator.serviceWorker?.ready
      .then((registro) => registro.active?.postMessage({ tipo: 'precachear' }))
      .catch(() => undefined);
  }, [enPantallaDeAcceso]);

  /**
   * La zona horaria del movil, para que el servidor calcule «hoy» y el
   * momento del dia con el mismo reloj que ve el usuario. Si cambia (primera
   * visita, un viaje), se repinta para que la pantalla ya la use.
   */
  useEffect(() => {
    const zona = zonaValida(Intl.DateTimeFormat().resolvedOptions().timeZone);
    if (!zona) return;
    const actual = document.cookie
      .split('; ')
      .find((c) => c.startsWith(`${COOKIE_ZONA}=`))
      ?.slice(COOKIE_ZONA.length + 1);
    if (actual && decodeURIComponent(actual) === zona) return;
    document.cookie = `${COOKIE_ZONA}=${encodeURIComponent(zona)}; path=/; max-age=31536000; samesite=lax`;
    if (!enPantallaDeAcceso) router.refresh();
  }, [router, enPantallaDeAcceso]);

  useEffect(() => {
    navigator.serviceWorker?.register('/sw.js').catch(() => undefined);

    const contar = () => usosPendientes().then((lista) => setPendientes(lista.length));

    const sincronizar = async () => {
      setSinConexion(false);
      const resultado = await vaciarCola();
      setSinSesion(resultado.sinSesion);
      setDeOtraCuenta(resultado.deOtraCuenta);
      if (resultado.descartados.length > 0) setDescartados((d) => [...d, ...resultado.descartados]);
      if (resultado.enviados > 0) router.refresh();
      contar();
    };

    const desconectar = () => setSinConexion(true);

    // El service worker avisa cuando ha vaciado la cola con Background Sync.
    const desdeWorker = (evento: MessageEvent) => {
      if (evento.data?.tipo === 'usos-sincronizados') {
        contar();
        const suyos = evento.data.descartados as UsoDescartado[] | undefined;
        if (suyos?.length) setDescartados((d) => [...d, ...suyos]);
        router.refresh();
      }
      if (evento.data?.tipo === 'sesion-caducada') setSinSesion(true);
    };
    navigator.serviceWorker?.addEventListener('message', desdeWorker);

    setSinConexion(!navigator.onLine);
    // Al abrir la app con conexion se envia lo que quedara de otro dia.
    usosPendientes().then((lista) => {
      setPendientes(lista.length);
      if (lista.length > 0 && navigator.onLine && !enPantallaDeAcceso) void sincronizar();
    });

    window.addEventListener('online', sincronizar);
    window.addEventListener('offline', desconectar);
    const alCambiarLaCola = (evento: Event) => {
      if ((evento as CustomEvent<{ sinSesion?: boolean }>).detail?.sinSesion) setSinSesion(true);
      contar();
    };
    window.addEventListener(EVENTO_COLA, alCambiarLaCola);
    return () => {
      window.removeEventListener('online', sincronizar);
      window.removeEventListener('offline', desconectar);
      window.removeEventListener(EVENTO_COLA, alCambiarLaCola);
      navigator.serviceWorker?.removeEventListener('message', desdeWorker);
    };
  }, [router, enPantallaDeAcceso]);

  const rechazados =
    descartados.length > 0 ? (
      <p role="alert" className="franja-estado">
        No se ha podido guardar{' '}
        {descartados.map((d) => `${diaCorto(d.fecha)} · ${d.momento === 'DIA' ? 'Día' : 'Noche'} (${d.motivo.replace(/\.$/, '')})`).join(', ')}.{' '}
        <button type="button" className="text-texto underline" onClick={() => setDescartados([])}>
          Entendido
        </button>
      </p>
    ) : null;
  // Lo de otra cuenta solo se sabe con sesion y tras intentar enviarlo.
  const ajenos = enPantallaDeAcceso || sinSesion ? 0 : Math.min(deOtraCuenta, pendientes);
  const propios = pendientes - ajenos;
  if (pendientes === 0 && !sinConexion) return rechazados;

  const uno = pendientes === 1;

  return (
    <>
      {rechazados}
      <p role="status" className="franja-estado">
        {pendientes > 0 && (sinSesion || enPantallaDeAcceso) ? (
          <>
            {pendientes} {uno ? 'registro guardado' : 'registros guardados'} en este móvil.{' '}
            {enPantallaDeAcceso ? (
              uno ? 'Se enviará al entrar.' : 'Se enviarán al entrar.'
            ) : (
              <>
                Tu sesión ha caducado:{' '}
                <Link href={`/login?siguiente=${encodeURIComponent(ruta)}`} className="text-texto underline">
                  entra
                </Link>
                {uno ? ' y se enviará solo.' : ' y se enviarán solos.'}
              </>
            )}
          </>
        ) : propios > 0 ? (
          `${propios} ${propios === 1 ? 'registro pendiente' : 'registros pendientes'} de enviar. Se sincronizan solos al volver la cobertura.`
        ) : ajenos > 0 ? (
          `${ajenos} ${ajenos === 1 ? 'registro' : 'registros'} de otra cuenta en este navegador. Se enviará${ajenos === 1 ? '' : 'n'} cuando entre esa cuenta.`
        ) : (
          'Sin conexión. Puedes registrar igual: se enviará al volver la cobertura.'
        )}
      </p>
    </>
  );
}

/** «2026-12-24» → «24/12». */
const diaCorto = (iso: string) => iso.slice(5).split('-').reverse().join('/');
