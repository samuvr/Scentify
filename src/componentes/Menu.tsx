'use client';

/**
 * El menu de acciones de iOS (y sus confirmaciones), como el de la app movil:
 * `abrirMenu` desde cualquier sitio y una sola hoja montada en el layout.
 */
import { useRouter } from 'next/navigation';
import { useCallback, useSyncExternalStore } from 'react';
import { pedirPantalla } from '@/cliente/historial';
import { Hoja } from './Hoja';
import { Icono, type NombreIcono } from './Icono';

export interface Opcion {
  texto: string;
  destructiva?: boolean;
  /** Marcada, en los menus que eligen uno. */
  elegida?: boolean;
  accion: () => void;
}

interface Menu {
  titulo?: string;
  mensaje?: string;
  opciones: Opcion[];
  cancelar?: string;
  alCancelar?: () => void;
}

let abierto: Menu | null = null;
const oyentes = new Set<() => void>();
const poner = (menu: Menu | null) => {
  abierto = menu;
  oyentes.forEach((o) => o());
};

export const abrirMenu = (menu: Menu) => poner(menu);

export function confirmar({
  titulo,
  mensaje,
  boton,
  cancelar,
  destructiva = true,
}: {
  titulo: string;
  mensaje?: string;
  boton: string;
  cancelar?: string;
  destructiva?: boolean;
}): Promise<boolean> {
  return new Promise((resolver) =>
    poner({
      titulo,
      mensaje,
      cancelar,
      opciones: [{ texto: boton, destructiva, accion: () => resolver(true) }],
      alCancelar: () => resolver(false),
    }),
  );
}

export function HojaMenu() {
  const menu = useSyncExternalStore(
    (o) => {
      oyentes.add(o);
      return () => oyentes.delete(o);
    },
    () => abierto,
    () => null,
  );
  const cerrar = useCallback(() => {
    const m = abierto;
    poner(null);
    m?.alCancelar?.();
  }, []);

  return (
    <Hoja compacta abierta={menu !== null} alCerrar={cerrar}>
      <div className="overflow-hidden rounded-2xl bg-superficie-alta" role="group" aria-label={menu?.titulo ?? 'Opciones'}>
        {menu?.titulo || menu?.mensaje ? (
          <div className="border-b border-texto/10 px-4 py-3 text-center text-sm">
            {menu.titulo ? <p className="font-semibold">{menu.titulo}</p> : null}
            {menu.mensaje ? <p className="text-texto-tenue">{menu.mensaje}</p> : null}
          </div>
        ) : null}
        {menu?.opciones.map((o) => (
          <button
            key={o.texto}
            type="button"
            aria-pressed={o.elegida}
            onClick={() => {
              poner(null);
              o.accion();
            }}
            className={`opcion-menu ${o.destructiva ? 'text-id-nula' : 'text-acento'}`}
          >
            {o.texto}
            {o.elegida ? <span aria-hidden="true"> ✓</span> : null}
          </button>
        ))}
      </div>
      <button type="button" onClick={cerrar} className="opcion-menu rounded-2xl bg-superficie-alta font-semibold text-acento">
        {menu?.cancelar ?? 'Cancelar'}
      </button>
    </Hoja>
  );
}

/** Un icono de la cabecera que abre un menu de enlaces. */
export function MenuCabecera({
  icono,
  etiqueta,
  titulo,
  opciones,
}: {
  icono: NombreIcono;
  etiqueta: string;
  titulo?: string;
  opciones: { texto: string; href: string }[];
}) {
  const router = useRouter();
  return (
    <button
      type="button"
      aria-label={etiqueta}
      aria-haspopup="dialog"
      className="accion-cabecera"
      onClick={() =>
        abrirMenu({ titulo, opciones: opciones.map((o) => ({ texto: o.texto, accion: () => {
              pedirPantalla();
              router.push(o.href);
            } })) })
      }
    >
      <Icono nombre={icono} grosor={2} />
    </button>
  );
}
