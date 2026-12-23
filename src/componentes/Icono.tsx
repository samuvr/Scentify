/**
 * Los iconos de la web, de trazo fino como los del sistema en iOS (los SF
 * Symbols no se pueden usar fuera de las apps nativas). Los de la barra tienen
 * version rellena para la pestaña activa.
 */
const TRAZOS = {
  sol: 'M12 3v1.5M12 19.5v1.5M3 12h1.5M19.5 12H21M5.64 5.64l1.06 1.06M17.3 17.3l1.06 1.06M5.64 18.36l1.06-1.06M17.3 6.7l1.06-1.06M12 7.75a4.25 4.25 0 1 1 0 8.5 4.25 4.25 0 0 1 0-8.5z',
  destellos:
    'M10 5l1.7 4.8L16.5 11.5l-4.8 1.7L10 18l-1.7-4.8L3.5 11.5l4.8-1.7zM18 3l.8 2.2L21 6l-2.2.8L18 9l-.8-2.2L15 6l2.2-.8zM18.5 15.5l.7 1.8 1.8.7-1.8.7-.7 1.8-.7-1.8-1.8-.7 1.8-.7z',
  rejilla:
    'M5.5 4h4A1.5 1.5 0 0 1 11 5.5v4A1.5 1.5 0 0 1 9.5 11h-4A1.5 1.5 0 0 1 4 9.5v-4A1.5 1.5 0 0 1 5.5 4zM14.5 4h4A1.5 1.5 0 0 1 20 5.5v4a1.5 1.5 0 0 1-1.5 1.5h-4A1.5 1.5 0 0 1 13 9.5v-4A1.5 1.5 0 0 1 14.5 4zM5.5 13h4a1.5 1.5 0 0 1 1.5 1.5v4A1.5 1.5 0 0 1 9.5 20h-4A1.5 1.5 0 0 1 4 18.5v-4A1.5 1.5 0 0 1 5.5 13zM14.5 13h4a1.5 1.5 0 0 1 1.5 1.5v4a1.5 1.5 0 0 1-1.5 1.5h-4a1.5 1.5 0 0 1-1.5-1.5v-4a1.5 1.5 0 0 1 1.5-1.5z',
  corazon:
    'M12 20.2C7.5 16.9 3.5 13.5 3.5 9.3A4.6 4.6 0 0 1 8.1 4.6c1.6 0 3 .8 3.9 2.1.9-1.3 2.3-2.1 3.9-2.1a4.6 4.6 0 0 1 4.6 4.7c0 4.2-4 7.6-8.5 10.9z',
  persona:
    'M12 3a9 9 0 1 1 0 18 9 9 0 0 1 0-18zM12 6.8a3 3 0 1 1 0 6 3 3 0 0 1 0-6zM6.3 18.8c1-2.3 3.1-3.5 5.7-3.5s4.7 1.2 5.7 3.5',
  calendario: 'M6 5h12a2 2 0 0 1 2 2v11a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V7a2 2 0 0 1 2-2zM4 10h16M8 3v4M16 3v4',
  mas: 'M12 5v14M5 12h14',
  filtros: 'M4 7h16M7 12h10M10 17h4',
  atras: 'M14.5 5l-7 7 7 7',
  cerrar: 'M6 6l12 12M18 6L6 18',
  adelante: 'M9.5 6l6 6-6 6',
  buscar: 'M10.5 4a6.5 6.5 0 1 1 0 13 6.5 6.5 0 0 1 0-13zM15.3 15.3L20 20',
  compartir: 'M12 15V3.5M8 7l4-3.5L16 7M8 10.5H6.5A1.5 1.5 0 0 0 5 12v7a1.5 1.5 0 0 0 1.5 1.5h11A1.5 1.5 0 0 0 19 19v-7a1.5 1.5 0 0 0-1.5-1.5H16',
  grafico: 'M5 20v-7M12 20V4M19 20v-10',
  avion: 'M10.5 13.5L3.5 11l17-7-7 17-3-7.5zM10.5 13.5l4-4',
  maletin: 'M5 8h14a1.5 1.5 0 0 1 1.5 1.5v8A1.5 1.5 0 0 1 19 19H5a1.5 1.5 0 0 1-1.5-1.5v-8A1.5 1.5 0 0 1 5 8zM9 8V6.5A1.5 1.5 0 0 1 10.5 5h3A1.5 1.5 0 0 1 15 6.5V8M3.5 13h17',
  campana: 'M6 16.5V11a6 6 0 0 1 12 0v5.5l1.5 1.5h-15zM10 20.5h4',
  pin: 'M12 21c4-4.3 6.5-7.5 6.5-11a6.5 6.5 0 0 0-13 0c0 3.5 2.5 6.7 6.5 11zM12 7.8a2.3 2.3 0 1 1 0 4.6 2.3 2.3 0 0 1 0-4.6z',
  ayuda: 'M12 3a9 9 0 1 1 0 18 9 9 0 0 1 0-18zM9.7 9.5a2.4 2.4 0 1 1 3.5 2.1c-.8.4-1.2.9-1.2 1.9M12 16.5v.01',
  descarga: 'M12 4v11M8 11.5l4 3.5 4-3.5M5 19.5h14',
  escudo: 'M12 3l7.5 2.7v5.8c0 4.5-3 7.9-7.5 9.5-4.5-1.6-7.5-5-7.5-9.5V5.7zM9 12l2.2 2.2L15.3 10',
  salir: 'M10 4H6.5A1.5 1.5 0 0 0 5 5.5v13A1.5 1.5 0 0 0 6.5 20H10M9.5 12H20M16.5 8.5L20 12l-3.5 3.5',
  editar: 'M4.5 19.5l.8-4L16 4.8a1.7 1.7 0 0 1 2.4 0l.8.8a1.7 1.7 0 0 1 0 2.4L8.5 18.7z',
  bolsa: 'M6 8h12l-.8 12H6.8zM9 10V7a3 3 0 0 1 6 0v3',
  movil: 'M8.5 3h7A1.5 1.5 0 0 1 17 4.5v15a1.5 1.5 0 0 1-1.5 1.5h-7A1.5 1.5 0 0 1 7 19.5v-15A1.5 1.5 0 0 1 8.5 3zM11 18h2',
  llave: 'M8 11.5a4.5 4.5 0 1 1 3.6-1.8L20 18v2.5h-3V18h-2.5v-2.5L11 13',
  subir: 'M12 19V5M6.5 10.5L12 5l5.5 5.5',
  bajar: 'M12 5v14M6.5 13.5L12 19l5.5-5.5',
  repetir: 'M5 11V9.5A2.5 2.5 0 0 1 7.5 7H19M16 4l3 3-3 3M19 13v1.5a2.5 2.5 0 0 1-2.5 2.5H5M8 20l-3-3 3-3',
  otro: 'M19 12a7 7 0 1 1-2-4.9M19.5 4v4h-4',
  estrella: 'M12 3.5l2.6 5.4 5.9.8-4.3 4.1 1 5.9L12 16.9l-5.2 2.8 1-5.9L3.5 9.7l5.9-.8z',
  puntos: 'M5.5 12h.01M12 12h.01M18.5 12h.01',
} as const;

export type NombreIcono = keyof typeof TRAZOS;

export function Icono({
  nombre,
  relleno = false,
  className = 'h-6 w-6',
  grosor = 1.8,
}: {
  nombre: NombreIcono;
  relleno?: boolean;
  className?: string;
  grosor?: number;
}) {
  // La persona rellena es un disco con la figura calada: rellenar el trazo
  // entero la taparia.
  const calado = relleno && nombre === 'persona';
  const [disco, ...figura] = TRAZOS.persona.split(/(?=M)/);
  return (
    <svg
      viewBox="0 0 24 24"
      className={`shrink-0 ${className}`}
      fill={relleno && !calado ? 'currentColor' : 'none'}
      stroke="currentColor"
      strokeWidth={grosor}
      strokeLinecap="round"
      strokeLinejoin="round"
      aria-hidden="true"
    >
      {calado ? (
        <>
          <path d={disco} fill="currentColor" />
          <path d={figura.join('')} stroke="#1c1814" />
        </>
      ) : (
        <path d={TRAZOS[nombre]} />
      )}
    </svg>
  );
}
