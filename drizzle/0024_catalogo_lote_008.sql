-- Catalogo precargado: lote-008 (40 fichas).
-- Generado con `npm run catalogo -- lote-008` a partir de datos/catalogo/lote-008.json.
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
  "nombre": "Cinéma",
  "marca": "Yves Saint Laurent",
  "clave": "cinema yves saint laurent",
  "concentracion": "EDP",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Clementina",
    "normalizado": "clementina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Flor de almendro",
    "normalizado": "flor de almendro",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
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
    "nombre": "Amarilis",
    "normalizado": "amarilis",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "ambar",
   "floral",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un floral ambarado que abre con clementina y flor de almendro y se asienta sobre un fondo cálido de benjuí, ámbar y vainilla. Tiene un aire glamuroso y envolvente, más de noche que de oficina.",
  "fuentes": [
   "https://www.theperfumeshop.com/yves-saint-laurent/cinema/eau-de-parfum-spray/p/1308874",
   "https://www.escentual.com/yves-saint-laurent/fragrance/cinema",
   "https://www.theperfumegirl.com/perfumes/fragrances/yves-saint-laurent/cinema/"
  ]
 },
 {
  "nombre": "Coco Mademoiselle",
  "marca": "Chanel",
  "clave": "coco mademoiselle chanel",
  "concentracion": "PARFUM",
  "anio": null,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "chipre",
   "floral",
   "ambar"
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
  "resumen": "La versión extracto del chipre moderno de Chanel: cítricos luminosos, un corazón de flores blancas y mimosa y un fondo de pachulí más denso y redondo que en el eau de parfum. Se lleva cerca de la piel y dura muchas horas.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/Coco_Mademoiselle_Parfum"
  ]
 },
 {
  "nombre": "Chance",
  "marca": "Chanel",
  "clave": "chance chanel",
  "concentracion": "EDT",
  "anio": 2002,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Jacinto",
    "normalizado": "jacinto",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "chipre",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un floral chispeante en el que la pimienta rosa y la piña dan un arranque vivo antes de un jazmín ligero. El fondo de pachulí y almizcle le aporta algo de estructura sin perder frescura.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/Chance_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Chance Eau Tendre",
  "marca": "Chanel",
  "clave": "chance eau tendre chanel",
  "concentracion": "EDT",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Membrillo",
    "normalizado": "membrillo",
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
    "nombre": "Jacinto",
    "normalizado": "jacinto",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
  "resumen": "La cara más suave de Chance: membrillo y pomelo jugosos sobre un ramo de jacinto y jazmín. Se apaga en un fondo limpio de almizcle e iris, cómodo para el día a día.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/Chance_Eau_Tendre_Eau_deToilette"
  ]
 },
 {
  "nombre": "Chance Eau Fraîche",
  "marca": "Chanel",
  "clave": "chance eau fraiche chanel",
  "concentracion": "EDT",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Jacinto",
    "normalizado": "jacinto",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   },
   {
    "nombre": "Madera de teca",
    "normalizado": "madera de teca",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "fresco",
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
  "resumen": "La variante más fresca y verde de Chance, con un arranque de limón y cedro algo húmedo. Debajo hay un jazmín acuoso y un fondo seco de maderas, vetiver y almizcle.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/Chance_Eau_Fraiche_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Chance",
  "marca": "Chanel",
  "clave": "chance chanel",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Jacinto",
    "normalizado": "jacinto",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "chipre",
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
  "resumen": "Comparte estructura con el eau de toilette, pero aquí el pachulí y la vainilla pesan más y restan chispa a la fruta. El resultado es más cálido, redondo y persistente.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/Chance"
  ]
 },
 {
  "nombre": "Chance Eau Tendre",
  "marca": "Chanel",
  "clave": "chance eau tendre chanel",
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
    "nombre": "Membrillo",
    "normalizado": "membrillo",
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
   }
  ],
  "familias": [
   "floral",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Versión más concentrada de Eau Tendre en la que la rosa gana protagonismo junto al jazmín. El membrillo y el pomelo le dan un toque frutal tierno; es un floral amable y fácil de llevar.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/Chance_Eau_Tendre_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "N°5",
  "marca": "Chanel",
  "clave": "n°5 chanel",
  "concentracion": "PARFUM",
  "anio": 1921,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 11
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
  "resumen": "El clásico aldehídico por excelencia en su forma más concentrada: un destello jabonoso de aldehídos que da paso a un ramo de jazmín, rosa e iris. El fondo de sándalo, vetiver y vainilla lo hace cremoso y empolvado.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/No_5"
  ]
 },
 {
  "nombre": "N°5 L'Eau",
  "marca": "Chanel",
  "clave": "n°5 l'eau chanel",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "citrico",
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
  "resumen": "Una lectura ligera y cítrica del N°5, con los aldehídos aireados por limón y mandarina. Queda un floral limpio, casi jabonoso, con un fondo suave de cedro y almizcle.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/N5_L_Eau"
  ]
 },
 {
  "nombre": "Coco",
  "marca": "Chanel",
  "clave": "coco chanel",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Angélica",
    "normalizado": "angelica",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Civeta",
    "normalizado": "civeta",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 18
   }
  ],
  "familias": [
   "oriental",
   "calido-especiado",
   "floral",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un oriental especiado y opulento, con especias cálidas y flores densas sobre un fondo de incienso, benjuí y miel. Es barroco y elegante, pensado para el frío y la noche.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/Coco"
  ]
 },
 {
  "nombre": "Gabrielle",
  "marca": "Chanel",
  "clave": "gabrielle chanel",
  "concentracion": "EDP",
  "anio": 2017,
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "afrutado",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un ramo de flores blancas luminoso, con tuberosa, jazmín y azahar aligerados por pomelo y mandarina. El fondo de almizcle y sándalo es discreto y lo mantiene limpio y radiante.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/Gabrielle_Chanel"
  ]
 },
 {
  "nombre": "Gabrielle Essence",
  "marca": "Chanel",
  "clave": "gabrielle essence chanel",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Mantiene el ramo de flores blancas de Gabrielle pero lo hace más cálido y envolvente. Los frutos rojos de salida y la vainilla del fondo le dan un tono más sensual y dulce.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/gabrielle-chanel-essence"
  ]
 },
 {
  "nombre": "Allure",
  "marca": "Chanel",
  "clave": "allure chanel",
  "concentracion": "EDP",
  "anio": 1999,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "floral",
   "atalcado",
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
  "resumen": "Un floral empolvado y abstracto, con mandarina al principio y una rosa suave que se funde en vainilla. Es cremoso, pulido y versátil, sin ninguna nota que destaque demasiado.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/Allure_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "Coco Noir",
  "marca": "Chanel",
  "clave": "coco noir chanel",
  "concentracion": "EDP",
  "anio": 2012,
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
   "chipre",
   "oriental",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un chipre oscuro en el que el pachulí y la rosa dominan tras una apertura cítrica. El incienso, la tonka y el sándalo le dan profundidad y un aire nocturno y sofisticado.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/Coco_Noir"
  ]
 },
 {
  "nombre": "N°19",
  "marca": "Chanel",
  "clave": "n°19 chanel",
  "concentracion": "EDP",
  "anio": 1971,
  "notas": [
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Jacinto",
    "normalizado": "jacinto",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Narciso",
    "normalizado": "narciso",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "verde",
   "chipre",
   "floral",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un chipre verde y algo austero, con gálbano amargo al principio y un iris empolvado como eje. El fondo de musgo, cuero y sándalo le da un carácter seco y elegante.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/N19_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "J'adore",
  "marca": "Dior",
  "clave": "j'adore dior",
  "concentracion": "EXTRAIT",
  "anio": null,
  "notas": [
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 0
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   }
  ],
  "familias": [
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
  "resumen": "La versión más concentrada de J'adore se centra en su trío floral de ylang-ylang, rosa y jazmín. Es densa, cremosa y algo dulce, y se queda pegada a la piel.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/J_Adore_Extrait_de_Parfum"
  ]
 },
 {
  "nombre": "J'adore L'Or",
  "marca": "Dior",
  "clave": "j'adore l'or dior",
  "concentracion": "EXTRAIT",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 0
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   }
  ],
  "familias": [
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Una esencia muy concentrada construida solo con absolutos florales de jazmín, azahar y rosa. Es un floral cremoso, rico y sin adornos, que se proyecta poco pero dura.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/j-adore-l-or-2023-essence-de-parfum"
  ]
 },
 {
  "nombre": "Miss Dior",
  "marca": "Dior",
  "clave": "miss dior dior",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un floral de rosa centifolia rodeado de peonía y lirio de los valles, con un toque empolvado de iris. El fondo de vainilla, benjuí y tonka lo vuelve suave y cremoso.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/miss-dior-2021-eau-de-parfum"
  ]
 },
 {
  "nombre": "Miss Dior Blooming Bouquet",
  "marca": "Dior",
  "clave": "miss dior blooming bouquet dior",
  "concentracion": "EDT",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Guisante de olor",
    "normalizado": "guisante de olor",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "floral",
   "almizclado",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un ramo ligero y tierno de peonía, rosa y guisante de olor con una chispa de bergamota. Termina en un almizcle blanco limpio; es delicado y muy fácil de llevar de día.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/miss-dior-blooming-bouquet-2023-eau-de-toilette"
  ]
 },
 {
  "nombre": "Miss Dior",
  "marca": "Dior",
  "clave": "miss dior dior",
  "concentracion": "PARFUM",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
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
   "chipre",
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
  "resumen": "Una interpretación frutal y oscura de Miss Dior, con fresa silvestre, melocotón y albaricoque sobre un fondo de pachulí y maderas ambaradas. Resulta más profunda y chipre que el eau de parfum.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/miss-dior-parfum-parfum"
  ]
 },
 {
  "nombre": "Hypnotic Poison",
  "marca": "Dior",
  "clave": "hypnotic poison dior",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "oriental",
   "gourmand",
   "dulce",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un oriental de almendra amarga y vainilla, con coco y fruta de hueso en la salida. El jazmín y el sándalo le dan un fondo cremoso y adictivo, muy reconocible.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/Hypnotic_Poison"
  ]
 },
 {
  "nombre": "Poison Girl",
  "marca": "Dior",
  "clave": "poison girl dior",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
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
   "dulce",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Una apertura de naranja amarga da paso a una rosa envuelta en tonka y vainilla. El conjunto es dulce y goloso, con un aire de postre tostado que gana en la piel.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/Poison_Girl_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "Dior Addict",
  "marca": "Dior",
  "clave": "dior addict dior",
  "concentracion": "EDP",
  "anio": 2002,
  "notas": [
   {
    "nombre": "Hoja de mandarino",
    "normalizado": "hoja de mandarino",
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
    "nombre": "Reina de la noche",
    "normalizado": "reina de la noche",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
   "dulce",
   "floral",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un oriental floral nocturno, con mora y hoja de mandarino al principio y flores blancas en el corazón. El fondo de vainilla, sándalo y tonka es denso, cálido y algo ahumado.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/Dior_Addict"
  ]
 },
 {
  "nombre": "Joy",
  "marca": "Dior",
  "clave": "joy dior",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "citrico",
   "almizclado",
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
  "resumen": "Un floral luminoso de rosa y jazmín abierto con mandarina y bergamota. Se asienta en un fondo de maderas y almizcle blanco limpio, ligeramente empolvado.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/Joy"
  ]
 },
 {
  "nombre": "Good Girl Suprême",
  "marca": "Carolina Herrera",
  "clave": "good girl supreme carolina herrera",
  "concentracion": "EDP",
  "anio": 2020,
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "gourmand",
   "floral",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Una variación más frutal de Good Girl, con frutos del bosque y jazmín en la salida. La tonka tostada y la tuberosa le dan un corazón goloso y floral, y el vetiver lo seca un poco al final.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/good-girl-eau-de-parfum-supreme"
  ]
 },
 {
  "nombre": "Very Good Girl",
  "marca": "Carolina Herrera",
  "clave": "very good girl carolina herrera",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Grosella roja",
    "normalizado": "grosella roja",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "afrutado",
   "floral",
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
  "resumen": "Un floral frutal de lichi y grosella roja centrado en una rosa jugosa. La vainilla y el vetiver del fondo lo hacen dulce pero con cierto contrapunto seco.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/very-good-girl-eau-de-parfum"
  ]
 },
 {
  "nombre": "Good Girl Blush",
  "marca": "Carolina Herrera",
  "clave": "good girl blush carolina herrera",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "floral",
   "dulce",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un floral rosado y empolvado, con almendra amarga y bergamota al inicio y peonía e ylang-ylang en el centro. La tonka y la vainilla lo cierran de forma suave y dulce.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/good-girl-blush-eau-de-parfum"
  ]
 },
 {
  "nombre": "Good Girl Légère",
  "marca": "Carolina Herrera",
  "clave": "good girl legere carolina herrera",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   }
  ],
  "familias": [
   "calido-especiado",
   "floral",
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
  "resumen": "Una versión más ligera de Good Girl, con pimienta y canela al principio y un corazón de tuberosa y geranio. El fondo de cedro, pachulí y sándalo le da un final amaderado y seco.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/Good_Girl_Eau_de_Parfum_Legere",
   "https://www.parfumo.com/Perfumes/Carolina_Herrera"
  ]
 },
 {
  "nombre": "212 VIP Rosé",
  "marca": "Carolina Herrera",
  "clave": "212 vip rose carolina herrera",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Champán rosado",
    "normalizado": "champan rosado",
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
    "nombre": "Flor de melocotón",
    "normalizado": "flor de melocoton",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un perfume festivo que abre con un acorde efervescente de champán rosado y pimienta rosa. La flor de melocotón y la rosa le dan un corazón frutal, sobre un fondo ligero de maderas y almizcle.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/212-vip-rose-eau-de-parfum"
  ]
 },
 {
  "nombre": "212 Sexy",
  "marca": "Carolina Herrera",
  "clave": "212 sexy carolina herrera",
  "concentracion": "EDP",
  "anio": 2005,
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Notas florales",
    "normalizado": "notas florales",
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
    "nombre": "Algodón de azúcar",
    "normalizado": "algodon de azucar",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
   "dulce",
   "floral",
   "calido-especiado",
   "almizclado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un floral dulce y especiado, con pimienta rosa en la salida y gardenia en el corazón. El algodón de azúcar, la vainilla y el almizcle le dan un fondo goloso y envolvente.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/212_Sexy"
  ]
 },
 {
  "nombre": "212",
  "marca": "Carolina Herrera",
  "clave": "212 carolina herrera",
  "concentracion": "EDT",
  "anio": 1997,
  "notas": [
   {
    "nombre": "Flor de cactus",
    "normalizado": "flor de cactus",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Camelia",
    "normalizado": "camelia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Lirio",
    "normalizado": "lirio",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "floral",
   "fresco",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un floral fresco y transparente, con flor de cactus y cítricos en la salida y un ramo de camelia, gardenia y fresia. Termina en almizcle y sándalo, limpio y urbano.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/212"
  ]
 },
 {
  "nombre": "Carolina Herrera",
  "marca": "Carolina Herrera",
  "clave": "carolina herrera carolina herrera",
  "concentracion": "EDT",
  "anio": 1988,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 0
   },
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "El primer perfume de la casa en su versión eau de toilette: un floral blanco de jazmín y lirio. El fondo de ámbar y sándalo le da calidez y un aire clásico.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/Carolina_Herrera_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "CH",
  "marca": "Carolina Herrera",
  "clave": "ch carolina herrera",
  "concentracion": "EDT",
  "anio": 2007,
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "floral",
   "gourmand",
   "ambar",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un floral cálido con un toque goloso de praliné y canela tras una salida cítrica. El fondo de ámbar, maderas y pachulí lo hace confortable y duradero.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/CH"
  ]
 },
 {
  "nombre": "La Bomba",
  "marca": "Carolina Herrera",
  "clave": "la bomba carolina herrera",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Pitaya",
    "normalizado": "pitaya",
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
    "nombre": "Frangipani",
    "normalizado": "frangipani",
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
   "afrutado",
   "floral",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un floral frutal con pitaya en la salida y un corazón de peonía y frangipani. La vainilla del fondo lo redondea con un toque dulce y alegre.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/la-bomba"
  ]
 },
 {
  "nombre": "Paradoxe Intense",
  "marca": "Prada",
  "clave": "paradoxe intense prada",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "ambar",
   "floral",
   "almizclado",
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
  "resumen": "Una versión más cálida de Paradoxe, con pera y bergamota al inicio y un corazón de neroli y jazmín con un matiz de musgo. El fondo de moléculas ambaradas y almizcladas con vainilla es luminoso y persistente.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Prada/paradoxe-intense"
  ]
 },
 {
  "nombre": "Candy",
  "marca": "Prada",
  "clave": "candy prada",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "resinoso",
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
  "resumen": "Una composición muy sencilla de almizcle blanco, benjuí y caramelo. Resulta golosa y resinosa a la vez, como un caramelo con un punto balsámico.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Prada/Candy_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "La Femme",
  "marca": "Prada",
  "clave": "la femme prada",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
    "nivel": "CORAZON",
    "orden": 0
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cera de abeja",
    "normalizado": "cera de abeja",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "dulce",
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
  "resumen": "Un floral blanco cremoso de frangipani, tuberosa e ylang-ylang con un matiz ceroso de cera de abeja. La vainilla y el vetiver le dan un fondo suave con algo de contraste seco.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Prada/La_Femme"
  ]
 },
 {
  "nombre": "Infusion d'Iris",
  "marca": "Prada",
  "clave": "infusion d'iris prada",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "atalcado",
   "floral",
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
  "resumen": "Un iris limpio y empolvado acompañado de neroli y mandarina, con un leve brillo aldehídico. El cedro, el benjuí y el almizcle le dan un fondo sereno y elegante para el día.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Prada/Infusion_d_Iris_Eau_de_Parfum_2015"
  ]
 },
 {
  "nombre": "Sì",
  "marca": "Giorgio Armani",
  "clave": "si giorgio armani",
  "concentracion": "EDP",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Maderas claras",
    "normalizado": "maderas claras",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "chipre",
   "afrutado",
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
  "resumen": "Un chipre frutal moderno dominado por la grosella negra, muy jugosa al principio. La rosa y el jazmín se funden en un fondo de vainilla, pachulí y maderas claras, dulce y persistente.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Giorgio_Armani/Si"
  ]
 },
 {
  "nombre": "Sì Passione",
  "marca": "Giorgio Armani",
  "clave": "si passione giorgio armani",
  "concentracion": "EDP",
  "anio": 2018,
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Una variante más vibrante de Sì, con pera, grosella negra y pimienta rosa en la salida. El corazón de rosa, jazmín y heliotropo descansa sobre vainilla y cedro.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Giorgio_Armani/S_Passione"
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
