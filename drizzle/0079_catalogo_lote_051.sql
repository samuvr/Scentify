-- Catalogo precargado: lote-051 (45 fichas).
-- Generado con `npm run catalogo -- lote-051` a partir de datos/catalogo/lote-051.json.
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
  "nombre": "Afán",
  "marca": "Deliplus (Mercadona)",
  "clave": "afan deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "aromatico",
   "fougere",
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
  "resumen": "Colonia masculina de corte clásico, con la lavanda y el romero por delante. La salvia y el geranio le dan aire de barbería y la madera la deja seca y limpia. De las de ponerse sin pensar para ir a trabajar.",
  "fuentes": [
   "https://www.cronista.com/espana/actualidad-es/mercadona-vende-un-perfume-a-8-euros-que-es-identico-a-este-de-chanel-de-1",
   "https://www.parfumo.com/Perfumes/Mercadona/Afan"
  ]
 },
 {
  "nombre": "Verissime Touch",
  "marca": "Deliplus (Mercadona)",
  "clave": "verissime touch deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2021,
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "afrutado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Floral luminoso que empieza con cítricos y grosella y se abre en un ramo de jazmín, rosa y muguete. El fondo de almizcle, ámbar y vainilla lo vuelve suave y limpio. Va bien para diario y oficina.",
  "fuentes": [
   "https://www.marie-claire.es/?p=502137",
   "https://www.marie-claire.es/?p=501255"
  ]
 },
 {
  "nombre": "Verissime Style",
  "marca": "Deliplus (Mercadona)",
  "clave": "verissime style deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "citrico",
   "amaderado",
   "fresco-especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Masculino sencillo y moderno: cítricos al principio, un pellizco de pimienta rosa y maderas ambaradas de fondo. Limpio y fácil, sin nada que chirríe. Sirve casi para cualquier día.",
  "fuentes": [
   "https://www.trendencias.com/belleza/estos-perfumes-mercadona-que-se-inspiran-firma-lujo-que-todo-mundo-habla",
   "https://www.parfumo.com/Perfumes/Mercadona/verissime-style"
  ]
 },
 {
  "nombre": "Verissime Spirit",
  "marca": "Deliplus (Mercadona)",
  "clave": "verissime spirit deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "citrico",
   "verde",
   "especiado",
   "ambar"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Los cítricos se cruzan con el verdor de la hoja de violeta y unas especias discretas. El musgo y el ámbar le dan un secado más serio. Masculino, fresco y con algo de carácter.",
  "fuentes": [
   "https://www.trendencias.com/belleza/estos-perfumes-mercadona-que-se-inspiran-firma-lujo-que-todo-mundo-habla",
   "https://officialpress.es/perfume-mercadona/"
  ]
 },
 {
  "nombre": "Monogotas Candy",
  "marca": "Deliplus (Mercadona)",
  "clave": "monogotas candy deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Nata",
    "normalizado": "nata",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Fresas con nata en versión colonia, con naranja al abrir y vainilla al final. Golosa y juvenil, más divertida que elegante. Salió como edición limitada de verano.",
  "fuentes": [
   "https://www.trendencias.com/belleza/mercadona-celebra-llegada-verano-nuevo-perfume-edicion-limitada-solo-4-euros",
   "https://www.marie-claire.es/?p=501694"
  ]
 },
 {
  "nombre": "9.60 Sport Water Woman",
  "marca": "Deliplus (Mercadona)",
  "clave": "9.60 sport water woman deliplus (mercadona)",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Flor de loto",
    "normalizado": "flor de loto",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "fresco",
   "citrico",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La versión femenina de la gama deportiva: limón y grosella al salir y un corazón acuático de jazmín y loto. El almizcle blanco la deja con sensación de recién duchada. Pensada para el calor y el gimnasio.",
  "fuentes": [
   "https://postal.pt/lifestyle/este-perfume-da-mercadona-lembra-um-classico-da-calvin-klein-e-esta-a-venda-por-apenas-390e"
  ]
 },
 {
  "nombre": "9.60 Sport Water Bloom",
  "marca": "Deliplus (Mercadona)",
  "clave": "9.60 sport water bloom deliplus (mercadona)",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La más dulce y florida de las 9.60: mandarina, magnolia y un toque de frambuesa. La vainilla del fondo la suaviza sin quitarle ligereza. Para mañanas de primavera y ropa cómoda.",
  "fuentes": [
   "https://postal.pt/lifestyle/este-perfume-da-mercadona-lembra-um-classico-da-calvin-klein-e-esta-a-venda-por-apenas-390e"
  ]
 },
 {
  "nombre": "Simply Flowers Azahar",
  "marca": "Deliplus (Mercadona)",
  "clave": "simply flowers azahar deliplus (mercadona)",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Madreselva",
    "normalizado": "madreselva",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "fresco",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Azahar con todas las letras, acompañado de jazmín y madreselva y con un arranque verde. El almizcle y el sándalo la sostienen sin robarle protagonismo a la flor. Huele a calle con naranjos en abril.",
  "fuentes": [
   "https://www.trendencias.com/belleza/esta-colonia-azahar-mercadona-que-se-ha-convertido-top-ventas-perfecta-para-primaver"
  ]
 },
 {
  "nombre": "Aqua Royale Wonder",
  "marca": "Deliplus (Mercadona)",
  "clave": "aqua royale wonder deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Frutos rojos jugosos, jazmín y una vainilla suave, sin más vueltas. Es ligera y golosa a la vez, en frasco grande para usarla sin miedo. Algunas compradoras dicen que toca repetir a media tarde.",
  "fuentes": [
   "https://www.marie-claire.es/?p=646588"
  ]
 },
 {
  "nombre": "Aqua Royale Verdant",
  "marca": "Deliplus (Mercadona)",
  "clave": "aqua royale verdant deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Hoja de higuera",
    "normalizado": "hoja de higuera",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "verde",
   "afrutado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La higuera entera en una colonia: la hoja verde al principio, la fruta en medio y madera al final. Fresca y algo cremosa, distinta de las típicas aguas cítricas. Muy de verano a la sombra.",
  "fuentes": [
   "https://www.marie-claire.es/belleza/nueva-colonia-mercadona-mujer-olor-freso.html",
   "https://www.marie-claire.es/?p=629292"
  ]
 },
 {
  "nombre": "Meilyn",
  "marca": "Flor de Mayo",
  "clave": "meilyn flor de mayo",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Crème brûlée",
    "normalizado": "creme brulee",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "gourmand",
   "afrutado",
   "floral",
   "almizclado"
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
  "resumen": "Mini perfume que se encuentra en Mercadona y mezcla cereza y grosella con flores limpias. Al secar aparece un postre de crema tostada con benjuí y almizcle. Dulce, pero lo bastante aseado para la oficina.",
  "fuentes": [
   "https://www.marie-claire.es/?p=649447",
   "https://www.marie-claire.es/belleza/perfume-olor-limpio-mercadona-nuevo-tendencia-septiembre-otono-barato-oficina.html"
  ]
 },
 {
  "nombre": "Daily Red",
  "marca": "Flor de Mayo",
  "clave": "daily red flor de mayo",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Pera y melocotón para empezar, peonía y jazmín en el centro y un fondo suave de almizcle y sándalo. Es el floral afrutado cómodo que no molesta a nadie. El nombre lo dice: para todos los días.",
  "fuentes": [
   "https://www.primor.eu/es_es/flor-de-mayo-daily-red-eau-de-parfum-147434.html"
  ]
 },
 {
  "nombre": "Aire de Sevilla",
  "marca": "Aire de Sevilla",
  "clave": "aire de sevilla aire de sevilla",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   "citrico",
   "floral",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La original de la casa, de esas que han pasado por muchos baños españoles. Cítricos alegres, jazmín y un fondo de maderas suaves y almizcle. Fresca, sencilla y para echarse sin medida.",
  "fuentes": [
   "https://www.primor.eu/es_es/aire-de-sevilla-i-eau-de-toilette-130991.html"
  ]
 },
 {
  "nombre": "Agua Fresca de Azahar",
  "marca": "Aire de Sevilla",
  "clave": "agua fresca de azahar aire de sevilla",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Clementina",
    "normalizado": "clementina",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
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
  "resumen": "Mandarina y clementina abren paso a un azahar limpio, arropado por jazmín y muguete. El fondo es ligero, apenas ámbar y almizcle. Una colonia de primavera sevillana en toda regla.",
  "fuentes": [
   "https://www.druni.es/azahar-aire-sevilla-eau-toilette-mujer",
   "https://www.primor.eu/es_es/aire-de-sevilla-agua-fresca-de-azahar-eau-de-toilette-140559.html"
  ]
 },
 {
  "nombre": "Bella",
  "marca": "Aire de Sevilla",
  "clave": "bella aire de sevilla",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "gourmand",
   "floral",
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
  "resumen": "La más golosa de la familia: pera y grosella sobre flores blancas, con iris y praliné en el centro. El pachulí y el haba tonka le dan peso al final. Mejor de tarde y con fresco.",
  "fuentes": [
   "https://www.ferwer.com/aire-de-sevilla-bella-eau-de-toilette-for-women",
   "https://makeup.uk/product/337885/"
  ]
 },
 {
  "nombre": "Peonía",
  "marca": "Aire de Sevilla",
  "clave": "peonia aire de sevilla",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La peonía manda desde el principio, con rosa, melocotón y grosella dándole jugo. La vainilla y el almizcle la terminan en suave. Rosada, juvenil y ligera.",
  "fuentes": [
   "https://www.druni.es/peonia-aire-de-sevilla-eau-de-toilette-para-mujer",
   "https://www.nutritienda.com/pt/aire-sevilla/aire-de-sevilla-peonia-edt-150-ml"
  ]
 },
 {
  "nombre": "Alegría",
  "marca": "Aire de Sevilla",
  "clave": "alegria aire de sevilla",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "especiado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Empieza con mandarina y bergamota y enseguida asoma la canela entre rosa, jazmín y violeta. El pachulí y el sándalo la hacen algo más cálida que sus hermanas. Buena para el entretiempo.",
  "fuentes": [
   "https://makeup.uk/product/518625/"
  ]
 },
 {
  "nombre": "Paradise",
  "marca": "Aire de Sevilla",
  "clave": "paradise aire de sevilla",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "ambar"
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
  "resumen": "Pera y mandarina con un corazón de jazmín y neroli que huele a sol. El benjuí, la vainilla y el ámbar gris la vuelven cálida al secar. Aguanta bien el paso de la playa a la cena.",
  "fuentes": [
   "https://makeup.ie/product/800346"
  ]
 },
 {
  "nombre": "Azul Fresh",
  "marca": "Aire de Sevilla",
  "clave": "azul fresh aire de sevilla",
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
    "nombre": "Jacinto",
    "normalizado": "jacinto",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "fresco",
   "floral",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Bergamota y jacinto en una colonia fresca y algo verde, con rosa en segundo plano. El cedro y el ámbar la sujetan sin cargarla. De las que apetecen al salir de la ducha en agosto.",
  "fuentes": [
   "https://www.cosmetify.com/ie/instituto-espanol-aire-de-sevilla-azul-fresh-eau-de-toilette/",
   "https://www.diezminutos.es/moda-belleza/belleza/a61528572/colonia-espanola-mujer-fresca-verano/"
  ]
 },
 {
  "nombre": "Primavera",
  "marca": "Aire de Sevilla",
  "clave": "primavera aire de sevilla",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "floral",
   "ambar"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un ramo de flores blancas: azahar, gardenia y jazmín. El ámbar y el sándalo lo templan para que no quede agudo. Femenina, clara y muy de su nombre.",
  "fuentes": [
   "https://www.parfumo.net/Perfumes/Instituto_Espanol/Aire_de_Sevilla_Primavera"
  ]
 },
 {
  "nombre": "Chicca Bonita",
  "marca": "Aire de Sevilla",
  "clave": "chicca bonita aire de sevilla",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Jazmín y nardo con melocotón, grosella y una chispa de pimienta rosa. Tiene más cuerpo que las otras de la gama, gracias al ámbar y a las maderas. Coqueta y con ganas de salir.",
  "fuentes": [
   "https://www.primor.eu/es_es/aire-de-sevilla-chicca-bonita-eau-de-toilette-140557.html"
  ]
 },
 {
  "nombre": "Si Quiero",
  "marca": "Aire de Sevilla",
  "clave": "si quiero aire de sevilla",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Flor de jengibre",
    "normalizado": "flor de jengibre",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "floral",
   "gourmand"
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
  "resumen": "Manzana y frutos rojos que se van volviendo caramelo y vainilla. En medio, unas flores limpias evitan que empalague. Alegre y dulzona, para quien disfruta oliendo a chuchería.",
  "fuentes": [
   "https://www.ferwer.com/aire-de-sevilla-si-quiero-eau-de-toilette-for-women",
   "https://makeup.uk/product/468578/"
  ]
 },
 {
  "nombre": "Rose",
  "marca": "Aire de Sevilla",
  "clave": "rose aire de sevilla",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Narciso",
    "normalizado": "narciso",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "amaderado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Pese al nombre, las notas publicadas no hablan de rosa sino de azahar, jazmín, narciso y muguete. El fondo de sándalo, pachulí y almizcle le da un aire de colonia clásica. Floral y aseada.",
  "fuentes": [
   "https://www.ferwer.com/aire-de-sevilla-rose-eau-de-toilette-for-women",
   "https://fragplace.com/en/fragrances/18347/instituto-espanol/aire-de-sevilla-rose"
  ]
 },
 {
  "nombre": "Experience",
  "marca": "Aire de Sevilla",
  "clave": "experience aire de sevilla",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Granada",
    "normalizado": "granada",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Loto",
    "normalizado": "loto",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Caoba",
    "normalizado": "caoba",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "amaderado",
   "ambar"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Granada al abrir, con loto y orquídea detrás: menos cítrica y más misteriosa que la original. La caoba y el ámbar la llevan hacia un terreno cálido. Funciona bien de tarde.",
  "fuentes": [
   "https://fragplace.com/fragrances/35493/instituto-espanol/aire-de-sevilla-experience"
  ]
 },
 {
  "nombre": "Varon Dandy",
  "marca": "Parera",
  "clave": "varon dandy parera",
  "concentracion": "EDC",
  "anio": 1924,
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "fougere",
   "especiado",
   "amaderado",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La colonia del abuelo por excelencia, en las droguerías españolas desde los años veinte. Lavanda y cítricos, especias de barbería y un fondo dulce de musgo, benjuí y haba tonka. Antigua en el mejor sentido.",
  "fuentes": [
   "https://www.fragrancex.com/products/parera/varon-dandy-cologne",
   "https://makeup.uk/product/469445/",
   "https://www.parfumo.com/Perfumes/Parera/Varon_Dandi_Varon_Dandy_Eau_de_Cologne"
  ]
 },
 {
  "nombre": "Tabac Original",
  "marca": "Tabac",
  "clave": "tabac original tabac",
  "concentracion": "EDC",
  "anio": 1959,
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
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Manzanilla",
    "normalizado": "manzanilla",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "aromatico",
   "especiado",
   "atalcado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Barbería alemana de toda la vida: cítricos, lavanda, clavel y un fondo empolvado de sándalo y ámbar. Huele a jabón de afeitar y a camisa planchada. Muy barata y muy reconocible.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Maeurer_Wirtz/Tabac_Original_Eau_de_Cologne",
   "https://en.parfumdreams.de/Tabac/Mens-fragrances/Tabac-Original/Eau-de-Cologne-Spray/index_22740.aspx"
  ]
 },
 {
  "nombre": "Tabac Man",
  "marca": "Tabac",
  "clave": "tabac man tabac",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "aromatico",
   "fresco-especiado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La hermana moderna de la Tabac de siempre, más fresca y menos empolvada. Naranja y menta al salir, cardamomo y geranio en el centro y maderas con vainilla al final. Discreta y de diario.",
  "fuentes": [
   "https://makeup.uk/product/448254"
  ]
 },
 {
  "nombre": "Tabac Man Fire Power",
  "marca": "Tabac",
  "clave": "tabac man fire power tabac",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "calido-especiado",
   "tabaco",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La más caliente de la gama: clavo y cardamomo sobre tabaco y lavanda. El benjuí y la vainilla le dan un final dulce y resinoso. Para noches de frío sin gastar mucho.",
  "fuentes": [
   "https://www.m-w.de/en/news/detail/tabac-man-fire-power-1"
  ]
 },
 {
  "nombre": "Old Spice Original",
  "marca": "Old Spice",
  "clave": "old spice original old spice",
  "concentracion": "EDC",
  "anio": 1938,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Anís estrellado",
    "normalizado": "anis estrellado",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "calido-especiado",
   "oriental",
   "atalcado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "El after shave del barquito, con su mezcla de naranja, nuez moscada, clavel y canela. Se seca empolvado y dulce, con vainilla y benjuí. Un trozo de historia de la perfumería masculina a precio de súper.",
  "fuentes": [
   "https://www.fragrancex.com/products/old-spice/old-spice-cologne",
   "https://bespokeunit.com/articles/fragrance/old-spice-aftershave-review/",
   "https://www.parfumo.com/Perfumes/Procter__Gamble/Old_Spice_Cologne"
  ]
 },
 {
  "nombre": "Echt Kölnisch Wasser",
  "marca": "4711",
  "clave": "echt kolnisch wasser 4711",
  "concentracion": "EDC",
  "anio": 1792,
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "El agua de Colonia nacida en Colonia, con receta de finales del XVIII. Cítricos, romero, lavanda y neroli en un golpe de frescor que dura poco y sienta de maravilla. Se usa a chorros y se repite.",
  "fuentes": [
   "https://4711.com/en/pages/duftaufbau-4711",
   "https://www.parfumo.com/Perfumes/4711/4711_Echt_Koelnisch_Wasser"
  ]
 },
 {
  "nombre": "Acqua Colonia Lemon & Ginger",
  "marca": "4711",
  "clave": "acqua colonia lemon & ginger 4711",
  "concentracion": "EDC",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "citrico",
   "fresco-especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Limón vivo con el picante del jengibre y un poco de cardamomo. Espabila más que una colonia cítrica normal y se va dejando un rastro suave de almizcle. Ideal para guardarla en la nevera en verano.",
  "fuentes": [
   "https://www.perfume.com/4711/4711-acqua-colonia-lemon-ginger/women-perfume",
   "https://nstperfume.com/2009/02/04/4711-acqua-colonia-collection-new-fragrances/"
  ]
 },
 {
  "nombre": "Acqua Colonia Blood Orange & Basil",
  "marca": "4711",
  "clave": "acqua colonia blood orange & basil 4711",
  "concentracion": "EDC",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Naranja sanguina",
    "normalizado": "naranja sanguina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Naranja sanguina jugosa con el verde de la albahaca, casi de ensalada mediterránea. El fondo de almizcle y maderas claras apenas se nota. Alegre, breve y unisex.",
  "fuentes": [
   "https://nstperfume.com/2010/04/20/4711-acqua-colonia-blood-orange-basil-rhubarb-clary-sage-new-fragrances/",
   "https://www.perfume.com/4711/4711-acqua-colonia-blood-orange-basil/women-perfume"
  ]
 },
 {
  "nombre": "Acqua Colonia White Peach & Coriander",
  "marca": "4711",
  "clave": "acqua colonia white peach & coriander 4711",
  "concentracion": "EDC",
  "anio": null,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "afrutado",
   "aromatico",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Melocotón blanco con el toque especiado del cilantro, una pareja rara que funciona. Las flores blancas la redondean y el almizcle la deja en la piel un rato. Más suave que las cítricas de la colección.",
  "fuentes": [
   "https://www.fragrancex.com/products/4711/4711-acqua-colonia-white-peach-and-coriander-perfume",
   "https://www.myperfumeshop.com.au/products/no-4711-acqua-colonia-white-peach-and-coriander-edc"
  ]
 },
 {
  "nombre": "Farala Original",
  "marca": "Farala",
  "clave": "farala original farala",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Eucalipto",
    "normalizado": "eucalipto",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Hinojo",
    "normalizado": "hinojo",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "aromatico",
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
  "resumen": "La colonia fresca de las chicas de los ochenta en España. Naranja y eucalipto le dan chispa, el hinojo un toque anisado y las flores la hacen amable. Nostalgia pura en frasco de droguería.",
  "fuentes": [
   "https://www.druni.es/original-farala-eau-toilette-mujer",
   "https://www.primor.eu/es_es/farala-original-woman-edt-85732.html"
  ]
 },
 {
  "nombre": "Cabochard",
  "marca": "Grès",
  "clave": "cabochard gres",
  "concentracion": "EDT",
  "anio": 1959,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Estragón",
    "normalizado": "estragon",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 18
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 19
   }
  ],
  "familias": [
   "cuero",
   "chipre",
   "verde"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un chipre de cuero con mucho carácter, cabezota como su nombre en francés. Abre verde y especiado, pasa por flores secas y acaba en cuero, tabaco y musgo. Un clásico muy asequible para quien huye de lo dulce.",
  "fuentes": [
   "https://theperfumeshop.com/gres/cabochard/eau-de-toilette-spray/p/20550EDTJU",
   "https://www.superdrug.com/p/mp-00032525"
  ]
 },
 {
  "nombre": "Cabotine",
  "marca": "Grès",
  "clave": "cabotine gres",
  "concentracion": "EDT",
  "anio": 1990,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Flor de jengibre",
    "normalizado": "flor de jengibre",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Jacinto",
    "normalizado": "jacinto",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 17
   }
  ],
  "familias": [
   "floral",
   "verde",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Floral verde de los noventa, con la flor de jengibre rodeada de jacinto, fresia y nardo. La grosella y la pera la hacen chispeante y el fondo es cálido y discreto. Sale en muchas perfumerías de barrio.",
  "fuentes": [
   "https://www.notino.co.uk/gres/cabotine-eau-de-toilette-for-women/",
   "https://www.ferwer.com/gres-cabotine-eau-de-toilette-for-women"
  ]
 },
 {
  "nombre": "L'Aimant",
  "marca": "Coty",
  "clave": "l'aimant coty",
  "concentracion": "EDT",
  "anio": 1927,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "floral",
   "atalcado",
   "amaderado"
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
  "resumen": "Floral aldehídico de los años veinte que nunca costó una fortuna. Rosa y jazmín con melocotón y un secado empolvado de vainilla y sándalo. Suena a tocador antiguo y tiene mucho encanto.",
  "fuentes": [
   "https://theperfumeshop.com/coty-laimant/laimant/eau-de-toilette-spray/p/16050EDTJU",
   "https://www.fragrancex.com/products/coty/l-aimant-perfume",
   "https://cleopatrasboudoir.blogspot.com/2024/06/laimant-by-coty-c1927.html"
  ]
 },
 {
  "nombre": "Vanilla Fields",
  "marca": "Coty",
  "clave": "vanilla fields coty",
  "concentracion": "EDC",
  "anio": 1993,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "dulce",
   "oriental",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Vainilla noventera, cremosa pero con flores que la airean. El coco y el melocotón asoman al principio y el sándalo le da apoyo al final. Cálida, sencilla y muy ponible en invierno.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Coty/vanilla-fields-cologne",
   "https://www.fragrancex.com/products/coty/vanilla-fields-perfume"
  ]
 },
 {
  "nombre": "Exclamation",
  "marca": "Coty",
  "clave": "exclamation coty",
  "concentracion": "EDC",
  "anio": 1988,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "El frasco en forma de signo de exclamación que medio instituto llevó en los noventa. Melocotón y albaricoque sobre rosa y heliotropo, con un fondo empolvado de vainilla y canela. Dulce y descarada.",
  "fuentes": [
   "https://perfumania.com/products/coty-exclamation-womens-cologne-spray",
   "https://www.fragrancenet.com/perfume/coty/exclamation/cologne"
  ]
 },
 {
  "nombre": "Vanilla Musk",
  "marca": "Coty",
  "clave": "vanilla musk coty",
  "concentracion": "EDC",
  "anio": 1994,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Mora",
    "normalizado": "mora",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "almizclado",
   "dulce",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Almizcle y vainilla en primer plano, con una entrada de mora y melocotón. Las flores son un velo y las maderas evitan el empacho. Barata, cómoda y de las que gustan de cerca.",
  "fuentes": [
   "https://www.fragrancex.com/products/coty/vanilla-musk-perfume",
   "https://www.parfumo.com/Perfumes/Coty/Vanilla_Musk"
  ]
 },
 {
  "nombre": "L'Échappée Belle",
  "marca": "Eau Jeune",
  "clave": "l'echappee belle eau jeune",
  "concentracion": "EDT",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "citrico",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Pomelo y cardamomo para arrancar, fresia y osmanto en el medio y un final suave de cachemira y vainilla. Tiene algo de fin de semana improvisado. Colonia francesa de supermercado con buen gusto.",
  "fuentes": [
   "https://www.nocibe.fr/fr/p/5010658003",
   "https://fragplace.com/fragrances/13702/eau-jeune/lechappee-belle"
  ]
 },
 {
  "nombre": "Démon",
  "marca": "Eau Jeune",
  "clave": "demon eau jeune",
  "concentracion": "EDT",
  "anio": 1992,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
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
   "afrutado",
   "floral",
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
  "resumen": "Grosella y melocotón con un corazón de muguete y jazmín, y vainilla con almizcle al fondo. Menos diabólica de lo que promete, pero golosa y cálida. Un clásico joven de los noventa franceses.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Eau_Jeune/Demon",
   "https://maisondesfragrances.fr/en/products/eau-jeune-demon-edt-spray-75ml-1"
  ]
 },
 {
  "nombre": "Dark Temptation",
  "marca": "Axe",
  "clave": "dark temptation axe",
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
    "nombre": "Membrillo",
    "normalizado": "membrillo",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "aromatico",
   "amaderado",
   "afrutado",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "La Axe más conocida, aquí en frasco de colonia y no en desodorante. Mandarina y membrillo, un toque de salvia y un fondo cálido de sándalo y ámbar. Dulzona y directa, muy de primera colonia.",
  "fuentes": [
   "https://www.primor.eu/es_es/axe-set-dark-temptation-eau-de-toilette-132733.html",
   "https://www.druni.es/estuche-dark-temptation-axe-eau-toilette-hombre"
  ]
 },
 {
  "nombre": "Musti",
  "marca": "Mustela",
  "clave": "musti mustela",
  "concentracion": "EDC",
  "anio": null,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Lila",
    "normalizado": "lila",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "floral",
   "citrico",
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
  "resumen": "El perfume de bebé que también usan muchas madres. Cítricos suaves, rosa y lila sobre un ámbar muy ligero. Huele a ropa de cuna limpia.",
  "fuentes": [
   "https://www.mustela.es/products/musti-eau-de-soin-perfume-bebe",
   "https://www.mustela.es/content/Musti-Eau-de-Soin"
  ]
 },
 {
  "nombre": "Brummel",
  "marca": "Puig",
  "clave": "brummel puig",
  "concentracion": "EDT",
  "anio": 1975,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Hoja de naranjo",
    "normalizado": "hoja de naranjo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Tomillo",
    "normalizado": "tomillo",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "aromatico",
   "especiado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una colonia de caballero de los setenta que sigue en las droguerías españolas. Lavanda, limón y hierbas al abrir, canela y geranio en el centro, y un fondo seco de tabaco, musgo y sándalo.",
  "fuentes": [
   "https://www.druni.es/brummel-brummel-eau-toilette-hombre",
   "https://www.parfumo.com/Perfumes/De_Ruy/Brummel_Eau_de_Cologne"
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
