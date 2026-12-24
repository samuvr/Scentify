-- Catalogo precargado: lote-047 (45 fichas).
-- Generado con `npm run catalogo -- lote-047` a partir de datos/catalogo/lote-047.json.
-- No editar a mano: se corrige el JSON y se vuelve a generar.
DO $catalogo$
DECLARE
  e jsonb;
  fid uuid;
  manual boolean;
  conc concentracion;
BEGIN
  FOR e IN SELECT * FROM jsonb_array_elements($datos$[
 {
  "nombre": "Acqua Uomo",
  "marca": "Saphir",
  "clave": "acqua uomo saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Algas",
    "normalizado": "algas",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "marino",
   "fresco",
   "verde",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Bergamota y hojas verdes con un corazón de violeta y algas que huele a costa. El cedro y el almizcle lo dejan limpio y sencillo. De los que se gastan sin pensar en los meses de calor.",
  "fuentes": [
   "https://www.ferwer.com/acqua-uomo-eau-de-parfum-for-men",
   "https://www.galaxus.ch/en/s6/product/saphir-acqua-uomo-men-eau-de-parfum-200ml-eau-de-parfum-200-ml-fragrances-32462044"
  ]
 },
 {
  "nombre": "Perfect Woman",
  "marca": "Saphir",
  "clave": "perfect woman saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "ambar",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Cítricos alegres que dan paso a flores blancas con una chispa de jengibre. El fondo de vainilla y ámbar es suave y mullido, dulce pero sin empalagar. Vale igual para la oficina que para salir a cenar.",
  "fuentes": [
   "https://www.primor.eu/es_es/saphir-saphir-perfect-woman-edp-54495.html",
   "https://www.primor.eu/es_es/saphir-perfect-woman-eau-de-parfum-111737.html"
  ]
 },
 {
  "nombre": "Due Amore Pour Femme",
  "marca": "Saphir",
  "clave": "due amore pour femme saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Casia",
    "normalizado": "casia",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "floral",
   "citrico",
   "almizclado",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un arranque lleno de cítricos, con grosella negra, que se abre a un ramo clásico de rosa, muguete y jazmín. Se asienta en almizcle y vainilla con algo de cedro. Femenino, luminoso y muy fácil de llevar.",
  "fuentes": [
   "https://www.druni.es/due-amore-saphir-eau-parfum-mujer",
   "https://www.primor.eu/es_es/saphir-due-amore-pour-femme-edp-51198.html"
  ]
 },
 {
  "nombre": "Pink Woman",
  "marca": "Saphir",
  "clave": "pink woman saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Espino",
    "normalizado": "espino",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "atalcado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Floral de los de siempre, con ylang-ylang cremoso y un corazón empolvado de violeta y rosa. La vainilla y el almizcle lo suavizan hasta dejarlo casi en tacto de talco. Tranquilo y arreglado.",
  "fuentes": [
   "https://www.primor.eu/es_es/saphir-pink-woman-eau-de-parfum-114156.html"
  ]
 },
 {
  "nombre": "Seduction Woman",
  "marca": "Saphir",
  "clave": "seduction woman saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Hoja de mandarino",
    "normalizado": "hoja de mandarino",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "dulce",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Frambuesa y melocotón maduros sobre violeta y rosa, con un punto marino que airea el conjunto. La miel, la vainilla y el pachulí lo llevan a un final dulce y pegajoso en el buen sentido. Mejor con fresco y de tarde.",
  "fuentes": [
   "https://www.primor.eu/es_es/saphir-seduction-woman-eau-de-parfum-114163.html"
  ]
 },
 {
  "nombre": "Velvet Mirage",
  "marca": "Saphir",
  "clave": "velvet mirage saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Castaña",
    "normalizado": "castana",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "oriental",
   "dulce",
   "gourmand",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Vainilla con castaña, tostada y cremosa, precedida por jazmín y una pizca de pimienta rosa. El sándalo y el ámbar le dan cuerpo sin hacerlo pesado. Un perfume de jersey y tarde fría.",
  "fuentes": [
   "https://www.primor.eu/es_es/saphir-woman-velvet-mirage-eau-de-parfum-126250.html"
  ]
 },
 {
  "nombre": "Blush Impact",
  "marca": "Saphir",
  "clave": "blush impact saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Pitaya",
    "normalizado": "pitaya",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Pitaya y fruta jugosa con peonía roja y un frangipani de aire tropical. La vainilla redondea el final y el pachulí evita que se quede en golosina. Vistoso, juvenil y de los que se notan.",
  "fuentes": [
   "https://www.druni.es/blush-impact-saphir-eau-parfum-mujer"
  ]
 },
 {
  "nombre": "Armonia Black Pour Homme",
  "marca": "Saphir",
  "clave": "armonia black pour homme saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Anís",
    "normalizado": "anis",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Flor de olivo",
    "normalizado": "flor de olivo",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "tabaco",
   "aromatico",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El anís marca el carácter, entre el limón de la entrada y la flor de olivo. Debajo hay tabaco y haba tonka, cálidos y algo dulces. Pensado para la noche y para cuando refresca.",
  "fuentes": [
   "https://www.primor.eu/es_es/saphir-armonia-black-pour-homme-eau-de-parfum-144011.html"
  ]
 },
 {
  "nombre": "Ancora Pour Homme",
  "marca": "Saphir",
  "clave": "ancora pour homme saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "oriental",
   "gourmand",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Limón y geranio abren verdes y limpios, y enseguida asoma un chocolate seco. La vainilla y el pachulí lo asientan en un dulce masculino sin exceso de azúcar. Se mueve bien entre el día y la noche.",
  "fuentes": [
   "https://www.primor.eu/es_es/saphir-ancora-pour-homme-eau-de-parfum-144010.html",
   "https://aio.lv/en/product--saphir-8424730003339--12498192.md"
  ]
 },
 {
  "nombre": "Excentric Man",
  "marca": "Saphir",
  "clave": "excentric man saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "amaderado",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un fougère de libro: lavanda y bergamota, geranio en el centro y un fondo cálido de haba tonka y vainilla. El sándalo y el pachulí lo hacen más serio según pasan las horas. Limpio, con buena presencia.",
  "fuentes": [
   "https://www.primor.eu/es_es/saphir-excentric-man-eau-de-parfum-144004.html"
  ]
 },
 {
  "nombre": "Excentric Man Elixir",
  "marca": "Saphir",
  "clave": "excentric man elixir saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "oriental",
   "aromatico",
   "dulce",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Más denso que Excentric Man, con piña y hierbabuena en la entrada y un corazón de lavanda y cacao. Benjuí, vainilla y haba tonka forman un fondo dulce y resinoso. Claramente de noche y de invierno.",
  "fuentes": [
   "https://www.primor.eu/es_es/saphir-excentric-man-elixir-eau-de-parfum-144009.html"
  ]
 },
 {
  "nombre": "Spectrum Men",
  "marca": "Saphir",
  "clave": "spectrum men saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "aromatico",
   "fresco-especiado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Manzana y limón sobre una lavanda que se queda de principio a fin. La salvia y las especias le dan un toque de barbería y el cedro cierra en seco. Práctico para el trabajo casi todo el año.",
  "fuentes": [
   "https://www.primor.eu/es_es/saphir-spectrum-men-eau-de-parfum-144012.html"
  ]
 },
 {
  "nombre": "Ironie For Him",
  "marca": "Saphir",
  "clave": "ironie for him saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Bálsamo de Perú",
    "normalizado": "balsamo de peru",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "resinoso",
   "amaderado",
   "floral",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Una rosa masculina, con geranio, envuelta en almizcle desde el primer minuto. El benjuí y el bálsamo de Perú la vuelven resinosa y suave, y la madera de gaiac aporta un matiz ahumado. Distinto dentro de los baratos.",
  "fuentes": [
   "https://www.primor.eu/es_es/saphir-ironie-for-him-eau-de-parfum-144008.html"
  ]
 },
 {
  "nombre": "Elite Woman Cherry Paradise",
  "marca": "Saphir",
  "clave": "elite woman cherry paradise saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Tres ideas y ninguna más: cereza, vainilla y sándalo. La fruta manda al principio y luego se funde en una base cremosa. Para quien busca un perfume de cereza directo.",
  "fuentes": [
   "https://www.primor.eu/es_es/saphir-elite-woman-cherry-paradise-131878.html"
  ]
 },
 {
  "nombre": "Utur Al-Yaqut Ruh",
  "marca": "Saphir",
  "clave": "utur al-yaqut ruh saphir",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "almizclado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Vainilla y caramelo de principio a fin, con el almizcle poniendo la suavidad. Es la propuesta más golosa de la línea de inspiración árabe de Saphir y la llevan tanto ellas como ellos. Pide frío.",
  "fuentes": [
   "https://arabicparfums.com/products/ruh-utur-al-yaqut-saphir"
  ]
 },
 {
  "nombre": "Dystopia",
  "marca": "Flor de Mayo",
  "clave": "dystopia flor de mayo",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Pera jugosa con un pellizco de pimienta rosa sobre jazmín. La vainilla y el ámbar la vuelven cálida al secar. Un floral afrutado agradable que combina con casi todo.",
  "fuentes": [
   "https://www.druni.es/dystopia-flor-de-mayo-eau-parfum-mujer",
   "https://www.primor.eu/es_es/flor-de-mayo-dystopia-eau-de-parfum-138980.html"
  ]
 },
 {
  "nombre": "Paranoia",
  "marca": "Flor de Mayo",
  "clave": "paranoia flor de mayo",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "afrutado",
   "gourmand",
   "dulce",
   "atalcado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Frambuesa y cereza con un heliotropo que recuerda a la almendra y un praliné bien presente. La haba tonka alarga el dulzor y las maderas lo sujetan. Goloso y nocturno.",
  "fuentes": [
   "https://www.primor.eu/es_es/flor-de-mayo-paranoia-eau-de-parfum-138981.html"
  ]
 },
 {
  "nombre": "Ice Cream",
  "marca": "Flor de Mayo",
  "clave": "ice cream flor de mayo",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Notas solares",
    "normalizado": "notas solares",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "afrutado",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Más floral de lo que promete el nombre: jazmín y azahar con ciruela, pera y un toque de canela. La vainilla y la haba tonka ponen la parte dulce y el pachulí le da fondo. Goloso, pero con forma de perfume.",
  "fuentes": [
   "https://www.primor.eu/es_es/flor-de-mayo-ice-cream-eau-de-parfum-145820.html"
  ]
 },
 {
  "nombre": "Ice Cream Pistacho",
  "marca": "Flor de Mayo",
  "clave": "ice cream pistacho flor de mayo",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pistacho",
    "normalizado": "pistacho",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "atalcado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Helado de pistacho y almendra, con jazmín y heliotropo para que no sea solo postre. Termina en vainilla azucarada. Dulce, alegre y de llevar a diario.",
  "fuentes": [
   "https://www.primor.eu/es_es/flor-de-mayo-ice-cream-pistacho-eau-de-parfum-143537.html"
  ]
 },
 {
  "nombre": "Ice Cream Vainilla",
  "marca": "Flor de Mayo",
  "clave": "ice cream vainilla flor de mayo",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Chocolate negro",
    "normalizado": "chocolate negro",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Coco con leche y piña, casi un batido tropical, con unas flores blancas discretas en medio. El fondo mezcla vainilla, almizcle y algo de chocolate. Desenfadado, con sabor a vacaciones.",
  "fuentes": [
   "https://www.primor.eu/es_es/flor-de-mayo-ice-cream-vainilla-eau-de-parfum-145943.html"
  ]
 },
 {
  "nombre": "Applejuice",
  "marca": "Zara",
  "clave": "applejuice zara",
  "concentracion": "EDT",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "citrico",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Manzana crujiente con pomelo, chispeante desde el primer momento. Las flores son ligeras y el fondo de cedro y almizcle, limpio. Un clásico de Zara para primavera y verano.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Zara/applejuice-zara-day-collection-05-applejuice-eau-de-toilette",
   "https://scentverdict.com/perfume/zara-applejuice-eau-de-toilette",
   "https://www.zara.com/uk/en/applejuice-90-ml---3-04%C2%A0oz-p20120804.html"
  ]
 },
 {
  "nombre": "Amalfi Sunray",
  "marca": "Zara",
  "clave": "amalfi sunray zara",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "citrico",
   "floral",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Sol y cítricos italianos: bergamota y mandarina con azahar, sobre un almizcle blanco muy fino. Firmado con Jo Malone, es de los más frescos de esa colección. Perfecto para el calor y para reaplicar.",
  "fuentes": [
   "https://www.zara.com/uk/en/amalfi-sunray-edp-100ml--3-4-fl-oz---p20110890.html",
   "https://www.parfumo.com/Perfumes/Zara/amalfi-sunray-eau-de-parfum-n-04-amalfi-sunray",
   "https://scentverdict.com/perfume/zara-amalfi-sunray-eau-de-parfum"
  ]
 },
 {
  "nombre": "Fashionably London",
  "marca": "Zara",
  "clave": "fashionably london zara",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "floral",
   "almizclado",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una rosa moderna y limpia entre bergamota y almizcle, sin nada que sobre. Es de la colaboración con Jo Malone y ha tenido mucho recorrido en redes. Discreta, elegante y fácil de combinar.",
  "fuentes": [
   "https://www.walmart.com/ip/16631270629",
   "https://www.zara.com/es/en/fashionably-london-edp-100ml--3-4-fl-oz---p20110988.html"
  ]
 },
 {
  "nombre": "Energetically New York",
  "marca": "Zara",
  "clave": "energetically new york zara",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "amaderado",
   "especiado",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Sándalo cremoso con cardamomo fresco y un jazmín que apenas asoma. Lo desarrolló Jo Malone con la ciudad de Nueva York como idea. Unisex, urbano y con aire de perfume más caro.",
  "fuentes": [
   "https://www.zara.com/nz/en/-p20110710.html",
   "https://www.parfumo.com/Perfumes/Zara/n-01-energetically-new-york"
  ]
 },
 {
  "nombre": "Vibrant Leather Oud",
  "marca": "Zara",
  "clave": "vibrant leather oud zara",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Kumquat",
    "normalizado": "kumquat",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Madera de roble",
    "normalizado": "madera de roble",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "oriental",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Conserva la entrada afrutada de la familia Vibrant Leather, con kumquat y manzana, pero la oscurece con incienso y oud. El roble y el pachulí le dan un fondo seco y ahumado. Más nocturno que el original.",
  "fuentes": [
   "https://aromatica.one/?p=39089",
   "https://www.zara.com/us/en/vibrant-leather-oud-vibrant-leather-60-ml-p20210726.html",
   "https://www.parfumo.com/Perfumes/Zara/Vibrant_Leather_Oud"
  ]
 },
 {
  "nombre": "Rose Gourmand",
  "marca": "Zara",
  "clave": "rose gourmand zara",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "gourmand",
   "dulce",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Rosa golosa, con peonía y el punto especiado del clavel. La vainilla y la haba tonka la envuelven sin taparla, y el almizcle la deja suave. Uno de los más queridos de Zara entre quienes buscan una rosa dulce.",
  "fuentes": [
   "https://scentverdict.com/perfume/zara-rose-gourmand-eau-de-parfum",
   "https://www.zara.com/uk/en/rose-gourmand-80-ml---2-71-oz-p20110243.html"
  ]
 },
 {
  "nombre": "Red Vanilla",
  "marca": "Zara",
  "clave": "red vanilla zara",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "dulce",
   "afrutado",
   "floral",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Mandarina y frambuesa sobre un iris empolvado, con peonía roja. La vainilla da nombre al perfume y manda en el secado, junto a la haba tonka y el pachulí. Lleva años entre los básicos de la marca.",
  "fuentes": [
   "https://www.zara.com/ie/en/red-vanilla-90-ml-p20120840.html",
   "https://www.pinkvilla.com/select/best-zara-perfume-1205648"
  ]
 },
 {
  "nombre": "Violet Blossom",
  "marca": "Zara",
  "clave": "violet blossom zara",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Flor de cerezo",
    "normalizado": "flor de cerezo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "gourmand",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Pese al nombre, lo que se nota son magnolia y flor de cerezo con algo de manzana. La almendra y la vainilla le dan un final cremoso y dulzón. Delicado, romántico y sencillo de llevar.",
  "fuentes": [
   "https://www.zara.com/nz/en/violet-blossom-edp-90-ml---3-04-oz-p20120927.html",
   "https://www.zara.com/ca/en/violet-blossom-edp-90-ml--3-04-fl--oz---p20120927.html",
   "https://www.parfumo.com/Perfumes/Zara/violet-blossom-eau-de-parfum"
  ]
 },
 {
  "nombre": "Romance d'Iris",
  "marca": "Zara",
  "clave": "romance d'iris zara",
  "concentracion": "PARFUM",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Arroz",
    "normalizado": "arroz",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "atalcado",
   "floral",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Iris empolvado con un acorde de arroz que lo vuelve suave y casi comestible. Violeta y heliotropo refuerzan el efecto polvo, y el vetiver le quita dulzor. De la serie Silent Flowers creada con Jo Malone.",
  "fuentes": [
   "https://scentadvice.com/romance-diris-2023-zara/",
   "https://www.zara.com/uk/en/romance-d-iris-parfum-100ml--3-4-fl-oz---p20110995.html"
  ]
 },
 {
  "nombre": "Mon Rouge",
  "marca": "Yves Rocher",
  "clave": "mon rouge yves rocher",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Ciruela y grosella negra, maduras y oscuras, sobre un iris elegante aligerado con neroli. El pachulí sostiene el conjunto y le da carácter. Un floral afrutado para arreglarse.",
  "fuentes": [
   "https://scentverdict.com/perfume/yves-rocher-mon-rouge-eau-de-parfum",
   "https://fraganty.ai/perfume/mon-rouge",
   "https://nstperfume.com/2020/08/07/yves-rocher-mon-rouge-new-fragrance"
  ]
 },
 {
  "nombre": "Cuir de Nuit",
  "marca": "Yves Rocher",
  "clave": "cuir de nuit yves rocher",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "gourmand",
   "ambar",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Aunque el nombre habla de cuero, lo que domina es la vainilla con café y cacao. La pimienta rosa le da un arranque especiado. Cálido, envolvente y nocturno.",
  "fuentes": [
   "https://www.yvesrocher.ca/en/women-s-fragrance/eau-de-parfum/cuir-de-nuit-eau-de-parfum/p/92364",
   "https://scentverdict.com/perfume/yves-rocher-cuir-de-nuit-eau-de-parfum",
   "https://www.parfumo.com/Perfumes/Yves_Rocher/cuir-de-nuit-eau-de-parfum"
  ]
 },
 {
  "nombre": "Quelques Notes d'Amour",
  "marca": "Yves Rocher",
  "clave": "quelques notes d'amour yves rocher",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Amyris",
    "normalizado": "amyris",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "amaderado",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Rosa damascena sobre un fondo de maderas inusualmente rico para su precio: gaiac, cedro y amyris. El benjuí la suaviza y la pimienta rosa le da un inicio vivo. Femenina y con cuerpo.",
  "fuentes": [
   "https://nstperfume.com/2014/06/22/yves-rocher-quelques-notes-damour-new-fragrance/",
   "https://scentadvice.com/quelques-notes-damour-leau-de-parfum-2014-yves-rocher/",
   "https://www.parfumo.com/Perfumes/Yves_Rocher/Quelques_Notes_d_Amour"
  ]
 },
 {
  "nombre": "Prodigieux Le Parfum",
  "marca": "Nuxe",
  "clave": "prodigieux le parfum nuxe",
  "concentracion": "EDP",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "El olor del aceite Prodigieux llevado a perfume: azahar, magnolia y vainilla con sensación de arena caliente. Cálido y solar, con unos cítricos breves al principio. Huele a piel después de la playa.",
  "fuentes": [
   "https://es.nuxe.com/products/prodigieux-le-parfum-50ml",
   "https://www.perfumesclub.co.uk/en/nuxe/prodigieux-le-parfum-eau-de-parfum-spray/p_05305/"
  ]
 },
 {
  "nombre": "Prodigieux Néroli Le Parfum",
  "marca": "Nuxe",
  "clave": "prodigieux neroli le parfum nuxe",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Verbena",
    "normalizado": "verbena",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "floral",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La cara más fresca de Prodigieux, con petit grain, bergamota y verbena. El azahar se junta con lavandín, más aromático que dulce, y acaba en almizcle limpio. Recuerda a una buena colonia mediterránea.",
  "fuentes": [
   "https://uk.nuxe.com/products/prodigieux-neroli-le-parfum-50ml",
   "https://www.lookfantastic.com/p/nuxe-prodigieux-neroli-le-parfum-50ml/14230137",
   "https://www.parfumo.com/Perfumes/Nuxe/prodigieux-neroli-le-parfum"
  ]
 },
 {
  "nombre": "Terre de Lumière",
  "marca": "L'Occitane",
  "clave": "terre de lumiere l'occitane",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Acacia",
    "normalizado": "acacia",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "aromatico",
   "gourmand",
   "dulce",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Lavanda de Provenza endulzada con miel, un gourmand aromático poco habitual. La almendra amarga y la haba tonka le dan un final tostado y acogedor. Evoca la luz del atardecer y funciona en ambos sexos.",
  "fuentes": [
   "https://www.loccitane.com/en-us/terre-de-lumiere-eau-de-parfum-23EP050TLR25.html",
   "https://www.parfumo.com/Perfumes/LOccitane_en_Provence/Terre_de_Lumiere_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "Terre de Lumière L'Eau",
  "marca": "L'Occitane",
  "clave": "terre de lumiere l'eau l'occitane",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La versión ligera cambia la lavanda por peonía rosa y suma grosella negra. Mantiene el fondo de almendra y haba tonka, más transparente. Para quien encuentra el original demasiado denso.",
  "fuentes": [
   "https://uk.loccitane.com/terre-de-lumiere-l-eau-eau-de-toilette-23ET050TLR25.html",
   "https://ie.loccitane.com/terre-de-lumiere-l-eau-eau-de-toilette-23ET050TLR25.html"
  ]
 },
 {
  "nombre": "Herbae",
  "marca": "L'Occitane",
  "clave": "herbae l'occitane",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Ortiga blanca",
    "normalizado": "ortiga blanca",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Zarza",
    "normalizado": "zarza",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Hierba",
    "normalizado": "hierba",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "verde",
   "floral",
   "aromatico",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Hierbas silvestres, ortiga blanca y rosa de campo, con un verde natural y nada dulce. El almizcle y el cashmeran la dejan suave sobre la piel. La marca la vende ahora con el nombre de Ortie Blanche.",
  "fuentes": [
   "https://davidjones.com/product/loccitane-herbae-eau-de-parfum-50ml-23465240",
   "https://ie.loccitane.com/herbae-par-l-occitane-eau-de-parfum-11EP050H21.html",
   "https://uk.loccitane.com/ortie-blanche-formerly-herbae-eau-de-parfum-11EP050HR25.html"
  ]
 },
 {
  "nombre": "Néroli & Orchidée",
  "marca": "L'Occitane",
  "clave": "neroli & orchidee l'occitane",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "floral",
   "citrico",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Neroli luminoso con un golpe de limón y una orquídea que lo hace más cremoso. La vainilla del fondo es un velo, no un postre. Limpio, delicado y muy de primavera.",
  "fuentes": [
   "https://www.loccitane.com/en-us/neroli-orchidee-eau-de-toilette-12ET075NO23.html",
   "https://sg.loccitane.com/neroli-orchidee-eau-de-toilette-12ET050NOR25.html",
   "https://ie.loccitane.com/neroli-orchidee-eau-de-toilette-12ET050NOR25.html"
  ]
 },
 {
  "nombre": "White Musk",
  "marca": "The Body Shop",
  "clave": "white musk the body shop",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Estoraque",
    "normalizado": "estoraque",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Notas animales",
    "normalizado": "notas animales",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "almizclado",
   "floral",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Almizcle blanco en primer plano: aldehídos limpios, muguete y jazmín sobre una piel suave. Huele a ropa recién lavada con un fondo algo sensual. Sigue siendo el emblema de la casa.",
  "fuentes": [
   "https://www.lookfantastic.com/p/the-body-shop-edt-white-musk-60ml/17886996/",
   "https://us.thebodyshop.com/products/white-musk-r-eau-de-toilette"
  ]
 },
 {
  "nombre": "Nuit de l'Himalaya",
  "marca": "Rituals",
  "clave": "nuit de l'himalaya rituals",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "chipre",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Rosa y peonía con un inicio ácido de limón y grosella negra. El pachulí, el almizcle y el musgo le dan un fondo de chipre moderno. La opción más nocturna de los florales de Rituals.",
  "fuentes": [
   "https://www.rituals.com/fr-fr/nuit-de-lhimalaya-50ml-1118053.html",
   "https://www.parfumo.com/Perfumes/Rituals/nuit-de-l-himalaya"
  ]
 },
 {
  "nombre": "Fleurs de l'Himalaya",
  "marca": "Rituals",
  "clave": "fleurs de l'himalaya rituals",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "floral",
   "almizclado",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Peonía y orquídea blanca sobre un almizcle de algodón, limpio y algo empolvado. Es sencillo y muy pulcro, como salir de la ducha. Para diario y para quien huye de lo intenso.",
  "fuentes": [
   "https://www.lookfantastic.com/p/rituals-fleurs-de-l-himalaya-women-s-eau-de-parfum/12262505",
   "https://www.parfumo.com/Perfumes/Rituals/Oriental_Essences__Fleurs_de_L_Himalaya"
  ]
 },
 {
  "nombre": "Far Away",
  "marca": "Avon",
  "clave": "far away avon",
  "concentracion": "EDP",
  "anio": 1994,
  "notas": [
   {
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Karo karounde",
    "normalizado": "karo karounde",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "oriental",
   "floral",
   "dulce",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Melocotón y coco cremosos con un gran ramo de flores blancas, muy de los noventa. La vainilla y el sándalo lo alargan durante horas. El superventas histórico de Avon, exótico y nada tímido.",
  "fuentes": [
   "https://www.perfume.com/avon/avon-far-away/women-perfume",
   "https://www.avon.ca/product/far-away-eau-de-parfum-spray-3317"
  ]
 },
 {
  "nombre": "Little Black Dress",
  "marca": "Avon",
  "clave": "little black dress avon",
  "concentracion": "EDP",
  "anio": 2001,
  "notas": [
   {
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Flor de albaricoque",
    "normalizado": "flor de albaricoque",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "floral",
   "amaderado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Gardenia y jazmín con una entrada especiada de jengibre y cilantro. La ciruela y el sándalo le dan un fondo aterciopelado. Pensado, como el vestido, para servir en cualquier ocasión.",
  "fuentes": [
   "https://scentverdict.com/perfume/avon-little-black-dress-eau-de-parfum",
   "https://makeup.uk/product/307137",
   "https://vivir.com/article/avon-little-black-dress"
  ]
 },
 {
  "nombre": "Giordani Gold Essenza",
  "marca": "Oriflame",
  "clave": "giordani gold essenza oriflame",
  "concentracion": "PARFUM",
  "anio": null,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "citrico",
   "ambar",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Azahar italiano en el centro, con cítricos de Calabria y jazmín alrededor. El ámbar y las maderas lo hacen más denso y elegante que una colonia de azahar. Clásico, soleado y de vestir.",
  "fuentes": [
   "https://www.notino.fr/oriflame/giordani-gold-essenza-parfum-pour-femme/",
   "https://ie.oriflame.com/products/product?code=42503"
  ]
 },
 {
  "nombre": "Suddenly Madame Glamour",
  "marca": "Lidl",
  "clave": "suddenly madame glamour lidl",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "chipre",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "El perfume que hizo famosa la perfumería de Lidl: naranja y bergamota brillantes sobre rosa y jazmín. El pachulí con vainilla le da un final elegante. Aparece por temporadas en tienda.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Lidl/Suddenly_Madame_Glamour",
   "https://scentverdict.com/perfume/lidl-suddenly-madam-glamour-eau-de-toilette",
   "https://vivir.com/article/lidl-suddenly-madame-glamour"
  ]
 }
]$datos$::jsonb) LOOP
    conc := (e->>'concentracion')::concentracion;
    SELECT id, NOT de_catalogo INTO fid, manual
      FROM ficha
     WHERE busqueda_normalizada = e->>'clave'
       AND concentracion IS NOT DISTINCT FROM conc;

    IF fid IS NOT NULL AND manual THEN
      UPDATE ficha SET
        estaciones_sugeridas = coalesce(estaciones_sugeridas, ARRAY(SELECT jsonb_array_elements_text(e->'estaciones'))::estacion[]),
        momentos_sugeridos = coalesce(momentos_sugeridos, ARRAY(SELECT jsonb_array_elements_text(e->'momentos'))::momento[]),
        resumen = coalesce(resumen, e->>'resumen'),
        fuentes = coalesce(fuentes, ARRAY(SELECT jsonb_array_elements_text(e->'fuentes'))),
        anio_lanzamiento = coalesce(anio_lanzamiento, (e->>'anio')::integer)
      WHERE id = fid;
      CONTINUE;
    END IF;

    IF fid IS NULL THEN
      INSERT INTO ficha (nombre, marca, busqueda_normalizada, concentracion, de_catalogo)
      VALUES (e->>'nombre', e->>'marca', e->>'clave', conc, true)
      RETURNING id INTO fid;
    END IF;

    UPDATE ficha SET
      nombre = e->>'nombre',
      marca = e->>'marca',
      anio_lanzamiento = (e->>'anio')::integer,
      estaciones_sugeridas = ARRAY(SELECT jsonb_array_elements_text(e->'estaciones'))::estacion[],
      momentos_sugeridos = ARRAY(SELECT jsonb_array_elements_text(e->'momentos'))::momento[],
      resumen = e->>'resumen',
      fuentes = ARRAY(SELECT jsonb_array_elements_text(e->'fuentes')),
      actualizado_en = now()
    WHERE id = fid;

    INSERT INTO nota (nombre, nombre_normalizado)
    SELECT DISTINCT ON (n->>'normalizado') n->>'nombre', n->>'normalizado'
      FROM jsonb_array_elements(e->'notas') n
    ON CONFLICT (nombre_normalizado) DO NOTHING;

    DELETE FROM ficha_nota WHERE ficha_id = fid;
    INSERT INTO ficha_nota (ficha_id, nota_id, nivel, orden)
    SELECT fid, nota.id, (n->>'nivel')::nivel_piramide, (n->>'orden')::smallint
      FROM jsonb_array_elements(e->'notas') n
      JOIN nota ON nota.nombre_normalizado = n->>'normalizado'
    ON CONFLICT DO NOTHING;

    DELETE FROM ficha_familia WHERE ficha_id = fid;
    INSERT INTO ficha_familia (ficha_id, familia_id, orden)
    SELECT fid, familia.id, (s.orden - 1)::smallint
      FROM jsonb_array_elements_text(e->'familias') WITH ORDINALITY s(slug, orden)
      JOIN familia ON familia.slug = s.slug
    ON CONFLICT DO NOTHING;
  END LOOP;
END
$catalogo$;
