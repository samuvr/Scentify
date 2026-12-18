-- Catalogo precargado: lote-019 (39 fichas).
-- Generado con `npm run catalogo -- lote-019` a partir de datos/catalogo/lote-019.json.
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
  "nombre": "Wonder Rose Summer",
  "marca": "Zara",
  "clave": "wonder rose summer zara",
  "concentracion": "EDT",
  "anio": 2021,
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
    "nombre": "Agua de coco",
    "normalizado": "agua de coco",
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
    "nombre": "Hibisco",
    "normalizado": "hibisco",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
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
   "afrutado",
   "floral",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Versión veraniega de Wonder Rose que cambia la rosa por un arranque de grosella y melocotón. El corazón tiene un aire tropical de coco y flores blancas, y se asienta sobre sándalo y vainilla cremosos. Ligera y fácil para el calor.",
  "fuentes": [
   "https://www.zara.com/th/en/wonder-rose-summer-wonder-rose-edt-2-x-90-ml---3-04-fl-oz-p20120515.html",
   "https://www.perfumemaster.com/zara/wonder-rose-summer-womens-perfume"
  ]
 },
 {
  "nombre": "Sunrise on the Red Sand Dunes",
  "marca": "Zara",
  "clave": "sunrise on the red sand dunes zara",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "citrico",
   "fresco-especiado",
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
  "resumen": "Cítrico especiado de Mylène Alran que abre con bergamota y jengibre luminosos. El azahar y la grosella aportan un punto floral afrutado antes de un fondo cálido de ámbar y almizcle. Versátil y de carácter soleado.",
  "fuentes": [
   "https://www.zara.com/us/en/sunrise-on-the-red-sand-dunes-edp-100-ml--3-4-fl--oz--p20220240.html",
   "https://www.parfumo.com/Perfumes/Zara/sunrise-on-the-red-sand-dunes-eau-de-parfum",
   "https://basenotes.com/fragrances/sunrise-on-the-red-sand-dunes-by-zara.26252732"
  ]
 },
 {
  "nombre": "Vetiver Pamplemousse",
  "marca": "Zara",
  "clave": "vetiver pamplemousse zara",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "citrico",
   "amaderado",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Dúo sencillo de pomelo jugoso y vetiver terroso, creado dentro de la colaboración de Zara con Jo Malone. La mandarina suaviza la salida y el fondo queda limpio y ligeramente amaderado. Muy fresco y cómodo para diario.",
  "fuentes": [
   "https://www.silloria.com/en/perfumes/zara/vetiver-pamplemousse",
   "https://thescentbase.com/perfumes/zara/vetiver-pamplemousse",
   "https://vivir.com/article/zara-vetiver-pamplemousse"
  ]
 },
 {
  "nombre": "Khamrah Qahwa",
  "marca": "Lattafa",
  "clave": "khamrah qahwa lattafa",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Frutas confitadas",
    "normalizado": "frutas confitadas",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "gourmand",
   "calido-especiado",
   "dulce",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Variante de Khamrah centrada en el café tostado. Las especias cálidas de la salida dan paso a praliné y frutas confitadas, y el fondo de café, vainilla y benjuí lo vuelve denso y dulce. Pensado para noches frías.",
  "fuentes": [
   "https://lattafa.com/product/khamrah-qahwa/",
   "https://basenotes.com/fragrances/khamrah-qahwa-by-lattafa.26265790"
  ]
 },
 {
  "nombre": "Asad",
  "marca": "Lattafa",
  "clave": "asad lattafa",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Maderas secas",
    "normalizado": "maderas secas",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "calido-especiado",
   "ambar",
   "amaderado",
   "tabaco"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Especiado ambarado de pimienta negra con un toque de piña y tabaco. El corazón de café, pachulí e iris lleva a un fondo resinoso de vainilla, labdanum y maderas secas. Intenso y con mucha estela.",
  "fuentes": [
   "https://basenotes.com/fragrances/asad-by-lattafa.26190300",
   "https://www.lattafa-usa.com/products/asad"
  ]
 },
 {
  "nombre": "Asad Zanzibar",
  "marca": "Lattafa",
  "clave": "asad zanzibar lattafa",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Lavanda marina",
    "normalizado": "lavanda marina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Agua de coco",
    "normalizado": "agua de coco",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "fresco-especiado",
   "marino",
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
  "resumen": "Flanker de Asad con un giro costero: pimienta y lavanda marina dan paso a agua de coco salada e iris. El fondo de vainilla e incienso lo mantiene cálido. Más luminoso y playero que el original.",
  "fuentes": [
   "https://lattafa.com/product/asad-zanzibar/",
   "https://basenotes.com/fragrances/asad-zanzibar-by-lattafa.26269905"
  ]
 },
 {
  "nombre": "Yara",
  "marca": "Lattafa",
  "clave": "yara lattafa",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Frutas tropicales",
    "normalizado": "frutas tropicales",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Acorde gourmand",
    "normalizado": "acorde gourmand",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   "dulce",
   "atalcado",
   "afrutado",
   "gourmand"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Dulce cremoso con salida de mandarina, heliotropo y orquídea que le da un tacto atalcado. Las frutas tropicales y un acorde goloso conducen a un fondo suave de vainilla, sándalo y almizcle. Muy acogedor y fácil de llevar.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/yara",
   "https://www.beautybase.com/products/lattafa-yara-eau-de-parfum-100ml-spray",
   "https://www.giftexpress.com/yara-lattafa-gxp-12075.html"
  ]
 },
 {
  "nombre": "Yara Moi",
  "marca": "Lattafa",
  "clave": "yara moi lattafa",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   "dulce",
   "floral",
   "ambar",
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
  "resumen": "Variante más cálida de Yara: jazmín y melocotón abren sobre un corazón de ámbar y caramelo. El sándalo y el pachulí del fondo le dan cuerpo y algo de profundidad. Dulce pero menos atalcado que el original.",
  "fuentes": [
   "https://basenotes.com/fragrances/yara-moi-by-lattafa.26192827",
   "https://www.beautybase.com/lattafa-yara-moi-eau-de-parfum-100ml-spray-p80869"
  ]
 },
 {
  "nombre": "Yara Tous",
  "marca": "Lattafa",
  "clave": "yara tous lattafa",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Mango",
    "normalizado": "mango",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Maracuyá",
    "normalizado": "maracuya",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   "afrutado",
   "dulce",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Versión tropical de la línea Yara con coco, mango y maracuyá en la salida. Un corazón floral de jazmín, heliotropo y azahar se funde con vainilla, cashmeran y almizcle. Alegre y muy veraniego.",
  "fuentes": [
   "https://lattafa.com/product/yara-tous/",
   "https://basenotes.com/fragrances/yara-tous-by-lattafa.26259199",
   "https://www.parfumo.com/Perfumes/Lattafa/yara-tous-eau-de-parfum"
  ]
 },
 {
  "nombre": "Badee Al Oud Oud for Glory",
  "marca": "Lattafa",
  "clave": "badee al oud oud for glory lattafa",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "amaderado",
   "oriental",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oud oscuro y especiado en el que el azafrán y la nuez moscada abren paso a una madera de agar densa. El pachulí y el almizcle prolongan un fondo seco y potente. Muy proyectivo, para frío y noche.",
  "fuentes": [
   "https://www.skincarisma.com/fragrances/lattafa-perfumes-bade-e-al-oud-oud-for-glory",
   "https://parfumstaaltjes.be/en/products/lattafa-badee-al-oud-oud-for-glory-eau-de-parfum-voor-dames-en-heren"
  ]
 },
 {
  "nombre": "Badee Al Oud Amethyst",
  "marca": "Lattafa",
  "clave": "badee al oud amethyst lattafa",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
   }
  ],
  "familias": [
   "floral",
   "oriental",
   "amaderado",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Rosa y oud con una salida chispeante de pimienta rosa y bergamota. El corazón de rosas y jazmín se apoya en un fondo de oud, ámbar y vainilla. Floral oriental elegante para la noche.",
  "fuentes": [
   "https://lattafa.com/product/badee-al-oud-amethyest/",
   "https://www.fragrancex.com/products/lattafa/lattafa-badee-al-oud-amethyst-perfume"
  ]
 },
 {
  "nombre": "Ana Abiyedh",
  "marca": "Lattafa",
  "clave": "ana abiyedh lattafa",
  "concentracion": "EDP",
  "anio": 2016,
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
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   }
  ],
  "familias": [
   "almizclado",
   "citrico",
   "dulce"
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
  "resumen": "Almizcle limpio con un arranque cítrico de bergamota y naranja. La pera y la vainilla suavizan el centro antes de un fondo de almizcle y ámbar. Sencillo, de piel limpia y apto para cualquier día.",
  "fuentes": [
   "https://lattafa.com/product/ana-abiyedh/",
   "https://scentapedia.com/perfumes/ana-abiyedh"
  ]
 },
 {
  "nombre": "Fakhar Black",
  "marca": "Lattafa",
  "clave": "fakhar black lattafa",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "aromatico",
   "fougere",
   "fresco-especiado",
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
  "resumen": "Fougère moderno con salida de manzana, bergamota y jengibre. Lavanda, salvia y enebro dan un corazón aromático que reposa en haba tonka, cedro y vetiver. Masculino y versátil.",
  "fuentes": [
   "https://www.scento.com/perfumes/fakhar-black-lattafa",
   "https://www.olfastory.com/en/perfume/lattafa-fakhar-black"
  ]
 },
 {
  "nombre": "Fakhar Rose",
  "marca": "Lattafa",
  "clave": "fakhar rose lattafa",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Granada",
    "normalizado": "granada",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 11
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Floral blanco opulento que abre con frutas, granada y un brillo aldehídico. La tuberosa, el jazmín y la gardenia dominan el corazón, sobre un fondo cremoso de vainilla, almizcle blanco y sándalo. Femenino y luminoso.",
  "fuentes": [
   "https://www.scento.com/perfumes/fakhar-rose-lattafa",
   "https://www.misk-perfumes.com/products/fakhar-lattafa-1",
   "https://perfumeloftstore.com/products/lattafa-fakhar-rose-edp"
  ]
 },
 {
  "nombre": "Ajwad",
  "marca": "Lattafa",
  "clave": "ajwad lattafa",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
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
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "afrutado",
   "floral",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Afrutado floral con lichi y bergamota en la salida. La rosa y el jazmín forman un corazón jugoso que se seca sobre vainilla, ámbar, almizcle y cedro. Dulce y alegre sin ser pesado.",
  "fuentes": [
   "https://thescentbase.com/perfumes/lattafa-perfumes/ajwad",
   "https://www.fragrancex.com/products/lattafa/lattafa-ajwad-perfume",
   "https://www.oriental-style.de/en/products/lattafa-ajwad-eau-de-parfum-spray-60ml"
  ]
 },
 {
  "nombre": "Raghba",
  "marca": "Lattafa",
  "clave": "raghba lattafa",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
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
   }
  ],
  "familias": [
   "dulce",
   "oriental",
   "gourmand",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Vainilla azucarada con un corazón de incienso que le da un velo ahumado. El oud, el sándalo y el almizcle del fondo lo hacen denso y envolvente. Muy dulce y de larga duración, para el frío.",
  "fuentes": [
   "https://lattafa.com/product/raghba/",
   "https://sillageandsmoke.com/reviews/lattafa-raghba"
  ]
 },
 {
  "nombre": "Qaed Al Fursan",
  "marca": "Lattafa",
  "clave": "qaed al fursan lattafa",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Abeto balsámico",
    "normalizado": "abeto balsamico",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "afrutado",
   "amaderado",
   "calido-especiado"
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
  "resumen": "Abre con piña jugosa y un matiz de azafrán. El abeto balsámico y el jazmín dan un corazón resinoso y verde, y el fondo de ámbar, cedro y oud lo vuelve amaderado. Afrutado con carácter.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/lattafa-qaed-al-fursan",
   "https://dubaiparfumerie.com/en/produits/fr-lattafa-qaed-al-fursan/",
   "https://thescentbase.com/perfumes/lattafa-perfumes/qaed-al-fursan"
  ]
 },
 {
  "nombre": "Nebras",
  "marca": "Lattafa",
  "clave": "nebras lattafa",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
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
    "nombre": "Azúcar",
    "normalizado": "azucar",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "gourmand",
   "dulce",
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
  "resumen": "Gourmand de cacao y vainilla con un arranque de frutos rojos y mandarina. La rosa suaviza el corazón y el fondo de azúcar, haba tonka y ámbar lo hace muy goloso. Ideal para el frío.",
  "fuentes": [
   "https://lattafa.com/product/nebras/",
   "https://basenotes.com/fragrances/nebras-by-lattafa.26192828"
  ]
 },
 {
  "nombre": "Eclaire",
  "marca": "Lattafa",
  "clave": "eclaire lattafa",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
   "dulce",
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
  "resumen": "Gourmand de pastelería con caramelo, leche y azúcar desde la salida. La miel y las flores blancas aligeran el centro antes de un fondo de vainilla y praliné. Cremoso y muy dulce.",
  "fuentes": [
   "https://basenotes.com/fragrances/eclaire-by-lattafa.26269910",
   "https://www.perfumenz.co.nz/products/eclaire-by-lattafa-100ml-edp"
  ]
 },
 {
  "nombre": "Mayar",
  "marca": "Lattafa",
  "clave": "mayar lattafa",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "afrutado",
   "floral",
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
  "resumen": "Afrutado floral de frambuesa, lichi y grosella negra. La rosa y la magnolia, con un toque de benjuí, conducen a un fondo de ámbar y pachulí. Femenino, jugoso y de día.",
  "fuentes": [
   "https://lattafa.com/product/mayar/",
   "https://www.fragrancex.com/products/lattafa/lattafa-mayar-perfume"
  ]
 },
 {
  "nombre": "Ishq Al Shuyukh Gold",
  "marca": "Lattafa",
  "clave": "ishq al shuyukh gold lattafa",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "dulce",
   "cuero",
   "ambar",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Caramelo y azafrán abren este oriental goloso. El corazón une haba tonka y una gamuza suave, y el fondo de vainilla, ámbar y almizcle lo hace cálido y envolvente. Para noches de invierno.",
  "fuentes": [
   "https://www.giftexpress.com/ishq-al-shuyukh-gold-lattafa-gxp-14150.html",
   "https://arabicperfumes.com/unisex/lattafa-ishq-al-shuyukh-gold",
   "https://www.intenseoud.com/products/ishq-al-shuyukh-gold-edp-100ml-3-4-oz-by-lattafa-pride"
  ]
 },
 {
  "nombre": "Atheeri",
  "marca": "Lattafa",
  "clave": "atheeri lattafa",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Pasiflora",
    "normalizado": "pasiflora",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "ambar",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Floral ambarado con una salida de pasiflora y gotas de rocío. Orquídea y jazmín forman el corazón y la vainilla con maderas ambaradas cierran de forma cálida. Suave y femenino.",
  "fuentes": [
   "https://lattafa.com/product/atheeri/",
   "https://www.jomashop.com/lattafa-ladies-atheeri-edp-spray-3-4-oz-fragrances-6290360598918.html",
   "https://www.jeansmellgood.com/products/lattafa-atheeri-eau-de-parfum-3-4-oz"
  ]
 },
 {
  "nombre": "Teriaq",
  "marca": "Lattafa",
  "clave": "teriaq lattafa",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "gourmand",
   "cuero",
   "dulce",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Firma de Quentin Bisch que mezcla caramelo, almendra amarga y albaricoque con un toque de pimienta rosa. Miel, ruibarbo y rosa dan un corazón agridulce y el fondo de cuero, labdanum y vainilla lo hace oscuro. Gourmand con nervio.",
  "fuentes": [
   "https://lattafa.com/product/teriaq/",
   "https://www.fregranzo.com/fragrance/lattafa-perfumes/teriaq/"
  ]
 },
 {
  "nombre": "Haya",
  "marca": "Lattafa",
  "clave": "haya lattafa",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Champán",
    "normalizado": "champan",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Naranja sanguina",
    "normalizado": "naranja sanguina",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Orquídea vainilla",
    "normalizado": "orquidea vainilla",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Castaña",
    "normalizado": "castana",
    "nivel": "FONDO",
    "orden": 10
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
  "resumen": "Afrutado festivo con champán, fresa y cítricos en la salida. Gardenia y jazmín llenan el corazón y el fondo de ámbar, sándalo y castaña le da calidez. Alegre y femenino.",
  "fuentes": [
   "https://fragranzy.com/products/lattafa-haya-eau-de-parfum",
   "https://www.fragrancex.com/products/lattafa/lattafa-haya-perfume",
   "https://lattafa.com/product/haya/"
  ]
 },
 {
  "nombre": "Badee Al Oud Sublime",
  "marca": "Lattafa",
  "clave": "badee al oud sublime lattafa",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "dulce",
   "chipre"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Afrutado de manzana y lichi con una rosa fresca en la salida. Ciruela y jazmín dan un centro jugoso y el fondo de vainilla, musgo y pachulí lo redondea. Dulce y fácil de llevar.",
  "fuentes": [
   "https://shangrilaperfumes.com/products/lataffa-sublime-u-edp-3-4oz",
   "https://perfumebox.com/products/mc-latsub"
  ]
 },
 {
  "nombre": "Musamam",
  "marca": "Lattafa",
  "clave": "musamam lattafa",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "resinoso",
   "calido-especiado"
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
  "resumen": "Amaderado aromático con mandarina, lavanda y azafrán en la apertura. Geranio y cedro sostienen el centro, y el incienso con akigalawood y cistus dejan un fondo resinoso y seco. Elegante y sobrio.",
  "fuentes": [
   "https://lattafa.com/product/musamam/",
   "https://www.chaosfragrances.com/products/lattafa-musamam-edp",
   "https://www.fragindex.com/fragrance/lattafa-perfumes-musamam"
  ]
 },
 {
  "nombre": "Art of Universe",
  "marca": "Lattafa Pride",
  "clave": "art of universe lattafa pride",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "citrico",
   "fresco",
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
  "resumen": "Fresco cítrico con mandarina, bergamota, jengibre y menta. La pera y el azahar dan un centro suave y el fondo de almizcle, ámbar y cedro lo mantiene limpio. Muy apto para el calor.",
  "fuentes": [
   "https://perfumes.la/en-us/products/pride-art-of-universe-by-lattafa-for-unisex-3-4-oz-edp-spray",
   "https://www.bjutip.com/lattafa-pride-art-of-universe-edp-u-100-ml",
   "https://luxurious-fragrances.com/en/product/eau-de-parfum-art-of-univers/"
  ]
 },
 {
  "nombre": "Hayaati Gold Elixir",
  "marca": "Lattafa",
  "clave": "hayaati gold elixir lattafa",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "afrutado",
   "cuero",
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
  "resumen": "Abre con pomelo, bergamota y grosella negra. Un corazón de melocotón, azafrán y cuero suave da paso a vainilla, ámbar y vetiver. Afrutado con fondo cálido y algo de piel.",
  "fuentes": [
   "https://lattafa.com/product/hayaati-gold-elixir/",
   "https://www.fragrancex.com/products/lattafa/lattafa-hayaati-gold-elixir-perfume"
  ]
 },
 {
  "nombre": "9pm",
  "marca": "Afnan",
  "clave": "9pm afnan",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "dulce",
   "ambar",
   "calido-especiado",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oriental dulce con manzana, canela y lavanda en la salida. Azahar y lirio de los valles pasan rápido hacia un fondo potente de vainilla, haba tonka y ámbar. Pensado para salir de noche.",
  "fuentes": [
   "https://www.chaosfragrances.com/products/afnan-9pm",
   "https://www.olfastory.com/en/perfume/afnan-9pm"
  ]
 },
 {
  "nombre": "9am Dive",
  "marca": "Afnan",
  "clave": "9am dive afnan",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "fresco",
   "aromatico",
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
  "resumen": "Fresco limpio con limón, menta y pimienta rosa. La manzana, el incienso y el cedro dan un centro claro, y el fondo de pachulí, jengibre y sándalo lo hace persistente. Para el día en verano.",
  "fuentes": [
   "https://uae.afnan.com/products/9-am-dive",
   "https://www.afnanperfumesusa.com/products/9-am-dive"
  ]
 },
 {
  "nombre": "Supremacy Not Only Intense",
  "marca": "Afnan",
  "clave": "supremacy not only intense afnan",
  "concentracion": "EXTRAIT",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "afrutado",
   "chipre",
   "amaderado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Extracto afrutado de manzana, bergamota y grosella negra. Lavanda, pachulí y musgo de roble le dan un corazón chipre, y el fondo de azafrán, almizcle y ámbar gris lo hace muy duradero. Masculino y versátil.",
  "fuentes": [
   "https://us.afnan.com/products/supremacy-not-only-intense-luxury-collection-150-ml",
   "https://www.olfastory.com/en/perfume/afnan-supremacy-not-only-intense",
   "https://parfoom.com/perfumes/afnan/supremacy-not-only-intense"
  ]
 },
 {
  "nombre": "Turathi Blue",
  "marca": "Afnan",
  "clave": "turathi blue afnan",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "citrico",
   "ambar",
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
  "resumen": "Cítrico ambarado de bergamota y mandarina chispeantes. El corazón de ámbar y maderas lleva a un fondo de almizcle, pachulí y especias. Luminoso y con buena estela para el día.",
  "fuentes": [
   "https://scentapedia.com/perfumes/turathi-blue",
   "https://www.perfume.com/afnan/afnan-turathi-blue/men-cologne",
   "https://www.scento.com/perfumes/turathi-blue-afnan"
  ]
 },
 {
  "nombre": "9pm Rebel",
  "marca": "Afnan",
  "clave": "9pm rebel afnan",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Maderas secas",
    "normalizado": "maderas secas",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
   "dulce",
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
  "resumen": "Afrutado jugoso de piña, manzana verde y mandarina. Un corazón de cedro, musgo y vainilla conduce a un fondo de caramelo, ámbar gris y maderas secas. Más fresco y frutal que el 9pm original.",
  "fuentes": [
   "https://basenotes.com/fragrances/9pm-rebel-by-afnan.26274635",
   "https://perfumelibrary.com.au/blogs/fragrance-journal/afnan-9pm-rebel-edp-review"
  ]
 },
 {
  "nombre": "Supremacy Collector's Edition",
  "marca": "Afnan",
  "clave": "supremacy collector's edition afnan",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "afrutado",
   "chipre",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Afrutado con piña, bergamota y manzana sobre un toque floral blanco. El abedul ahumado y el azahar dan carácter al centro, y el fondo de musgo de roble, almizcle y ámbar gris lo asienta. Masculino y elegante.",
  "fuentes": [
   "https://us.afnan.com/products/supremacy-collectors-edition",
   "https://basenotes.com/fragrances/supremacy-collecor-s-edition-by-afnan.26280039",
   "https://www.parfumo.com/Perfumes/Afnan_Perfumes/supremacy-collector-s-edition"
  ]
 },
 {
  "nombre": "Hawas for Him",
  "marca": "Rasasi",
  "clave": "hawas for him rasasi",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Madera flotante",
    "normalizado": "madera flotante",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "marino",
   "afrutado",
   "fresco",
   "ambar"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Acuático afrutado con manzana, bergamota y un toque de canela. Ciruela, azahar y cardamomo forman un centro dulzón y el fondo de ámbar gris y madera flotante evoca el mar. Muy popular para el calor.",
  "fuentes": [
   "https://fragnatique.app/blog/rasasi-hawas-ice",
   "https://whatscent.app/magazine/must-haves-of-rasasi"
  ]
 },
 {
  "nombre": "Hawas Ice",
  "marca": "Rasasi",
  "clave": "hawas ice rasasi",
  "concentracion": "EDP",
  "anio": 2023,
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "fresco",
   "afrutado",
   "marino"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Versión helada de Hawas con bergamota, limón y menta. El azahar, el cardamomo y la ciruela dan un corazón afrutado y el fondo de pachulí, ámbar y sándalo lo alarga. Muy refrescante.",
  "fuentes": [
   "https://basenotes.com/fragrances/hawas-ice-by-rasasi.26257819",
   "https://www.walmart.com/ip/RASASI-HAWAS-ICE-MEN-100ML-EDP-SPRAY/5105915729"
  ]
 },
 {
  "nombre": "Shuhrah Pour Homme",
  "marca": "Rasasi",
  "clave": "shuhrah pour homme rasasi",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Hoja de tomate",
    "normalizado": "hoja de tomate",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "amaderado",
   "verde",
   "cuero",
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
  "resumen": "Abre de forma verde y floral con hoja de tomate, fresia y rosa. Sándalo y cedro dan un centro cremoso, y el fondo de oud, cuero y musgo de roble lo vuelve oscuro. Masculino y con personalidad.",
  "fuentes": [
   "https://basenotes.com/fragrances/shuhrah-pour-homme-by-rasasi.26158834",
   "https://www.fragrancenet.com/cologne/rasasi/rasasi-shuhrah-pour-homme/eau-de-parfum"
  ]
 },
 {
  "nombre": "Club de Nuit Woman",
  "marca": "Armaf",
  "clave": "club de nuit woman armaf",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "chipre",
   "floral",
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
  "resumen": "Chipre afrutado con cítricos y melocotón en la salida. La rosa, el jazmín y el lichi forman el corazón, y el pachulí con vetiver y vainilla le da un fondo elegante. Femenino y con bastante presencia.",
  "fuentes": [
   "https://armaf.com/products/club-de-nuit-woman2",
   "https://basenotes.com/fragrances/club-de-nuit-for-women-by-armaf.26154882"
  ]
 },
 {
  "nombre": "Club de Nuit Sillage",
  "marca": "Armaf",
  "clave": "club de nuit sillage armaf",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Lima",
    "normalizado": "lima",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   }
  ],
  "familias": [
   "citrico",
   "fresco",
   "almizclado",
   "afrutado"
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
  "resumen": "Fresco cítrico con grosella negra, limones y jengibre en la apertura. Un centro floral ligero de rosa, iris y jazmín reposa en ambroxán, almizcle y maderas claras. Limpio y luminoso para cualquier época.",
  "fuentes": [
   "https://basenotes.com/fragrances/club-de-nuit-sillage-by-armaf.26163081",
   "https://www.fragrancenet.com/cologne/armaf/armaf-club-de-nuit-sillage/eau-de-parfum"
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
