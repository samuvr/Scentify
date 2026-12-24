-- Catalogo precargado: lote-026 (41 fichas).
-- Generado con `npm run catalogo -- lote-026` a partir de datos/catalogo/lote-026.json.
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
  "nombre": "Badee Al Oud Honor & Glory",
  "marca": "Lattafa",
  "clave": "badee al oud honor & glory lattafa",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Crème brûlée",
    "normalizado": "creme brulee",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Cúrcuma",
    "normalizado": "curcuma",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "gourmand",
   "afrutado",
   "calido-especiado",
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
  "resumen": "Piña caramelizada con aire de crème brûlée, dorada y muy golosa. La cúrcuma, la canela y la pimienta le quitan empalago antes de un fondo cremoso de vainilla, cashmeran y sándalo. Pese a su nombre, no declara oud.",
  "fuentes": [
   "https://lattafa.com/product/badee-al-oud-honor-and-glory/",
   "https://www.lattafa-usa.com/products/badee-al-oud-honor-and-glory",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Bade-e-Al-Oud-Honor-Glory-84302.html"
  ]
 },
 {
  "nombre": "Badee Al Oud Noble Blush",
  "marca": "Lattafa",
  "clave": "badee al oud noble blush lattafa",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Almendra",
    "normalizado": "almendra",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Merengue",
    "normalizado": "merengue",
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
   "gourmand",
   "floral",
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
  "resumen": "Rosa bañada en leche, suave y sonrosada desde el primer momento. La almendra y el merengue la llevan a la repostería y el sándalo con vainilla la deja cremosa sobre la piel. Dulce y delicada.",
  "fuentes": [
   "https://lattafa.com/product/badee-al-oud-noble-blush/",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Badee-Al-Oud-Noble-Blush-122812.html",
   "https://www.parfumo.com/Perfumes/Lattafa/noble-blush-eau-de-parfum"
  ]
 },
 {
  "nombre": "Fakhar Platin",
  "marca": "Lattafa",
  "clave": "fakhar platin lattafa",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Guayaba",
    "normalizado": "guayaba",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Palo santo",
    "normalizado": "palo santo",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
   "fresco-especiado",
   "aromatico",
   "afrutado",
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
  "resumen": "Aromático moderno que combina bergamota, cardamomo y pimienta rosa con una guayaba jugosa. La lavanda y el jengibre mantienen el pulso fresco, y el palo santo con incienso aporta un cierre seco y ligeramente ahumado.",
  "fuentes": [
   "https://lattafa.com/product/fakhar-lattafa-platin/",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Fakhar-Platin-107363.html",
   "https://www.parfumo.com/Perfumes/Lattafa/fakhar-lattafa-platin-platin"
  ]
 },
 {
  "nombre": "Ana Abiyedh Rouge",
  "marca": "Lattafa",
  "clave": "ana abiyedh rouge lattafa",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Pera nashi",
    "normalizado": "pera nashi",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "dulce",
   "ambar",
   "afrutado",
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
  "resumen": "La pera nashi y el kumquat dan una salida afrutada y chispeante que se funde pronto con el caramelo. El ámbar gris, el almizcle y el musgo le dan un rastro aéreo y mineral, dulce sin resultar pesado.",
  "fuentes": [
   "https://lattafa.com/product/ana-abiyedh-rouge/",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Ana-Abiyedh-Rouge-63062.html"
  ]
 },
 {
  "nombre": "Ana Abiyedh Poudrée",
  "marca": "Lattafa",
  "clave": "ana abiyedh poudree lattafa",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "almizclado",
   "atalcado",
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
   "DIA"
  ],
  "resumen": "La vertiente empolvada de Ana Abiyedh: lirio de los valles con un toque de cilantro sobre ambroxán limpio. La vainilla y el almizcle forman una nube suave, de ropa recién lavada. Discreta y cómoda para diario.",
  "fuentes": [
   "https://lattafa.com/product/ana-abiyedh-poudree/",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Ana-Abiyedh-Poudree-84590.html"
  ]
 },
 {
  "nombre": "Ameer Al Oudh Intense Oud",
  "marca": "Lattafa",
  "clave": "ameer al oudh intense oud lattafa",
  "concentracion": "EDP",
  "anio": 2021,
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "amaderado",
   "oriental",
   "calido-especiado",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Maderas oscuras con azafrán y nuez moscada, densas y algo ahumadas. El labdanum y la vainilla endulzan el oud y el cuero hasta dejarlos redondos y fáciles de llevar. Para frío y noche.",
  "fuentes": [
   "https://lattafa.com/product/ameer-al-oudh-intense/",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Ameer-Al-Oudh-Intense-Oud-64947.html"
  ]
 },
 {
  "nombre": "Qaed Al Fursan Unlimited",
  "marca": "Lattafa",
  "clave": "qaed al fursan unlimited lattafa",
  "concentracion": "EDP",
  "anio": 2022,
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
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
  "resumen": "Coco y piña con un golpe cítrico: la versión playera de Qaed Al Fursan. Las flores blancas tropicales recuerdan a la crema solar y el fondo de vainilla y sándalo queda cremoso. Hecha para el calor.",
  "fuentes": [
   "https://lattafa.com/product/qaed-al-fursan-unlimited/",
   "https://www.lattafa-usa.com/products/qaed-al-fursan-unlimited-1",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Qaed-Al-Fursan-Unlimited-82590.html",
   "https://www.perfume.com/lattafa/lattafa-qaed-al-fursan-unlimited/men-cologne"
  ]
 },
 {
  "nombre": "Ishq Al Shuyukh Silver",
  "marca": "Lattafa",
  "clave": "ishq al shuyukh silver lattafa",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "citrico",
   "amaderado",
   "fresco-especiado",
   "afrutado"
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
  "resumen": "Cítricos nítidos con piña y pimienta negra, en un registro mucho más fresco que el Gold. El fondo de maderas ambaradas, cedro y pachulí le da firmeza y la vainilla lima las aristas. Versátil y con presencia.",
  "fuentes": [
   "https://lattafa.com/product/ishq-al-shuyukh-silver/",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Ishq-Al-Shuyukh-Silver-81099.html",
   "https://www.parfumo.com/Perfumes/lattafa-pride/ishq-al-shuyukh-silver"
  ]
 },
 {
  "nombre": "Maahir",
  "marca": "Lattafa",
  "clave": "maahir lattafa",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   }
  ],
  "familias": [
   "oriental",
   "amaderado",
   "especiado",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Rosa y azafrán en clave oriental, con un corazón de maderas especiadas y cuero. El oud se apoya en vainilla y almizcle, de modo que resulta cálido y pulido antes que animal.",
  "fuentes": [
   "https://lattafa.com/product/maahir/",
   "https://www.parfumo.com/Perfumes/Lattafa/maahir",
   "https://www.lattafa-usa.com/products/maahir"
  ]
 },
 {
  "nombre": "Maahir Black Edition",
  "marca": "Lattafa",
  "clave": "maahir black edition lattafa",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cade",
    "normalizado": "cade",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Bálsamo de gurjún",
    "normalizado": "balsamo de gurjun",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "cuero",
   "amaderado",
   "especiado",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Cuero ahumado con pimientas y azafrán, de carácter seco y rotundo. El cade y las resinas dan un aire de hoguera que el ruibarbo corta con un punto ácido. Oscuro, amaderado y para quien busca algo con personalidad.",
  "fuentes": [
   "https://lattafa.com/product/maahir-black-edition/",
   "https://www.lattafa-usa.com/products/maahir-black-edition",
   "https://www.parfumo.com/Parfums/Lattafa/maahir-black-edition"
  ]
 },
 {
  "nombre": "Emeer",
  "marca": "Lattafa",
  "clave": "emeer lattafa",
  "concentracion": "EDP",
  "anio": 2024,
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Té blanco",
    "normalizado": "te blanco",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "aromatico",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Salida cítrica y herbal de limón, salvia y enebro, con aire de colonia elegante. El té blanco y el cardamomo la serenan antes de un fondo amaderado de cedro, cashmeran y ámbar gris. Pulido y fácil para la oficina.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Emeer-89761.html",
   "https://www.parfumo.com/Perfumes/Lattafa/emeer",
   "https://scentverdict.com/perfume/lattafa-emeer-eau-de-parfum"
  ]
 },
 {
  "nombre": "Opulent Musk",
  "marca": "Lattafa",
  "clave": "opulent musk lattafa",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Acorde gourmand",
    "normalizado": "acorde gourmand",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "ambar",
   "almizclado",
   "dulce",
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
  "resumen": "Azafrán y naranja sobre un ámbar seco con guiño goloso. El almizcle y el musgo de roble lo vuelven más limpio y difuso, con un dulzor que flota alrededor. Agradable y de buena estela.",
  "fuentes": [
   "https://lattafa.com/product/opulent-musk/",
   "https://www.parfumo.com/Perfumes/Lattafa/Opulent_Musk",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Opulent-Musk-67940.html"
  ]
 },
 {
  "nombre": "Opulent Oud",
  "marca": "Lattafa",
  "clave": "opulent oud lattafa",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
   "oriental",
   "amaderado",
   "calido-especiado",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El trío clásico de rosa, oud y azafrán, calentado con canela. El cedro y el ámbar redondean un fondo amaderado y tradicional, de aire muy árabe. Para noches frías.",
  "fuentes": [
   "https://lattafa.com/product/opulent-oud/",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Opulent-Oud-66012.html",
   "https://www.parfumo.com/Perfumes/Lattafa/Opulent_Oud"
  ]
 },
 {
  "nombre": "Sheikh Al Shuyukh Luxe Edition",
  "marca": "Lattafa",
  "clave": "sheikh al shuyukh luxe edition lattafa",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "oriental",
   "calido-especiado",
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
  "resumen": "Rosa especiada con canela y azafrán que se vuelve caramelo en pocos minutos. El pachulí le da cuerpo y el fondo de ámbar, vainilla y maderas es cálido y persistente. Oriental dulce de corte clásico.",
  "fuentes": [
   "https://www.lattafa-usa.com/products/sheikh-al-shuyukh-luxe",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Sheikh-Al-Shuyukh-Luxe-Edition-31327.html",
   "https://lattafa.com/product/sheikh-al-shuyukh-luxe-edtion/"
  ]
 },
 {
  "nombre": "Al Noble Ameer",
  "marca": "Lattafa",
  "clave": "al noble ameer lattafa",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Notas florales",
    "normalizado": "notas florales",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "especiado",
   "aromatico",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Manzana, romero y pimienta rosa abren un amaderado especiado de porte serio. El clavo marca el centro y el oud, el vetiver y el labdanum lo oscurecen poco a poco. Sobrio y elegante.",
  "fuentes": [
   "https://lattafa.com/product/al-noble-ameer/",
   "https://www.lattafa-usa.com/products/al-noble-ameer",
   "https://www.parfumo.com/Perfumes/Lattafa/al-noble-ameer"
  ]
 },
 {
  "nombre": "Al Noble Wazeer",
  "marca": "Lattafa",
  "clave": "al noble wazeer lattafa",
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
    "nombre": "Coñac",
    "normalizado": "conac",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Whisky",
    "normalizado": "whisky",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Roble",
    "normalizado": "roble",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "amaderado",
   "calido-especiado",
   "dulce",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Manzana en coñac con nuez moscada y azafrán, como un licor servido junto a la barrica. El whisky y el roble mantienen el tono alcohólico hasta un fondo de mirra, vainilla y ambroxán. De noche y con frío.",
  "fuentes": [
   "https://lattafa.com/product/al-noble-wazeer/",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Wazeer-82796.html",
   "https://www.parfumo.com/Perfumes/Lattafa/al-noble-wazeer"
  ]
 },
 {
  "nombre": "Ramz Gold",
  "marca": "Lattafa",
  "clave": "ramz gold lattafa",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "dulce",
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
  "resumen": "Macedonia de naranja, grosella, pera y melocotón, muy jugosa al principio. Las flores blancas y la rosa la vuelven más femenina y el pachulí con vainilla le da un fondo dulce y limpio. Alegre y sin complicaciones.",
  "fuentes": [
   "https://lattafa.com/product/ramz-lattafa-gold/",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Ramz-Lattafa-Gold-70368.html"
  ]
 },
 {
  "nombre": "Sakeena",
  "marca": "Lattafa",
  "clave": "sakeena lattafa",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Fruta de la pasión",
    "normalizado": "fruta de la pasion",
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
    "nombre": "Notas ozónicas",
    "normalizado": "notas ozonicas",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "afrutado",
   "gourmand",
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
  "resumen": "Fruta de la pasión ácida con mandarina y una brisa salada que la hace original. La frambuesa y la rosa la endulzan hasta un fondo de caramelo, praliné y vainilla. Pasa de lo refrescante a lo goloso.",
  "fuentes": [
   "https://lattafa.com/product/sakeena/",
   "https://www.lattafa-usa.com/products/sakeena",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Sakeena-85094.html"
  ]
 },
 {
  "nombre": "Angham",
  "marca": "Lattafa",
  "clave": "angham lattafa",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
   "gourmand",
   "dulce",
   "aromatico",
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
  "resumen": "Vainilla gourmand con una chispa inicial de jengibre, mandarina y pimienta rosa. La lavanda equilibra el cacao y el praliné, y el fondo de ámbar y almizcle queda sedoso. Dulce, pero con frescura.",
  "fuentes": [
   "https://www.lattafa-usa.com/products/angham",
   "https://www.parfumo.com/Perfumes/Lattafa/angham-eau-de-parfum",
   "https://www.scento.com/perfumes/angham-lattafa.md"
  ]
 },
 {
  "nombre": "Her Confession",
  "marca": "Lattafa",
  "clave": "her confession lattafa",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Mystikal",
    "normalizado": "mystikal",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Mahonial",
    "normalizado": "mahonial",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "dulce",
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
  "resumen": "Tuberosa y jazmín envueltos en canela e incienso, con un aire cremoso casi lácteo. La vainilla, la haba tonka y el almizcle dominan el secado y lo dejan pegado a la piel. Cálida, sensual y nocturna.",
  "fuentes": [
   "https://lattafa.com/product/her-confession/",
   "https://www.lattafa-usa.com/products/her-confession",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Her-Confession-96864.html"
  ]
 },
 {
  "nombre": "His Confession",
  "marca": "Lattafa",
  "clave": "his confession lattafa",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Mahonial",
    "normalizado": "mahonial",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "atalcado",
   "dulce",
   "aromatico",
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
  "resumen": "Iris empolvado con lavanda y canela, arreglado y ligeramente dulce. El benjuí y la vainilla lo hacen acogedor, mientras el cedro y el incienso le dan estructura. Buena opción para una cita o para ir de traje.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/His-Confession-96866.html",
   "https://www.parfumo.com/Perfumes/Lattafa/his-confession",
   "https://www.lattafa-usa.com/products/his-confession"
  ]
 },
 {
  "nombre": "Victoria",
  "marca": "Lattafa",
  "clave": "victoria lattafa",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Merengue",
    "normalizado": "merengue",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
   "citrico",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Tarta de limón y merengue convertida en perfume. El neroli añade un toque floral y limpio, y la vainilla recoge la acidez en un final cremoso. Simple, luminosa y muy golosa.",
  "fuentes": [
   "https://lattafa.com/product/victoria/",
   "https://www.lattafa-usa.com/products/victoria",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Victoria-102906.html"
  ]
 },
 {
  "nombre": "Afeef",
  "marca": "Lattafa",
  "clave": "afeef lattafa",
  "concentracion": "EDP",
  "anio": 2024,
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
   "dulce",
   "afrutado",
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
  "resumen": "Melocotón y pimienta rosa dan paso rápido a un ramo de tuberosa, azahar y jazmín. El praliné y el ámbar endulzan las flores blancas sobre una base de sándalo y pachulí. Opulento y con estela.",
  "fuentes": [
   "https://lattafa.com/product/afeef/",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Afeef-100126.html",
   "https://www.parfumo.com/Perfumes/Lattafa/afeef"
  ]
 },
 {
  "nombre": "Mayar Natural Intense",
  "marca": "Lattafa",
  "clave": "mayar natural intense lattafa",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Higo",
    "normalizado": "higo",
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
    "nombre": "Melón",
    "normalizado": "melon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Agua de coco",
    "normalizado": "agua de coco",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Loto",
    "normalizado": "loto",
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
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "fresco",
   "verde",
   "afrutado",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Higo y melón refrescados con agua de coco y mandarina, en un tono verde y acuoso. El loto y el nenúfar prolongan la sensación de estanque a la sombra y el almizcle la deja limpia. Muy agradable en verano.",
  "fuentes": [
   "https://lattafa.com/product/mayar-natural-intense/",
   "https://www.lattafa-usa.com/products/mayar-natural-intense",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Mayar-Natural-Intense-89759.html"
  ]
 },
 {
  "nombre": "Mayar Cherry Intense",
  "marca": "Lattafa",
  "clave": "mayar cherry intense lattafa",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "gourmand",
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
  "resumen": "Fresa y mermelada de cereza sobre cacao, como un bombón relleno. El pachulí evita que se quede en caramelo y el ámbar con vainilla le da calor. Golosa y pensada para el frío.",
  "fuentes": [
   "https://www.superdrug.com/fragrance/perfume-for-women/womens-perfume/lattafa-mayar-cherry-intense-100ml-edp/p/mp-0041331",
   "https://www.notino.co.uk/lattafa/mayar-cherry-intense-eau-de-parfum-unisex/",
   "https://scentverdict.com/perfume/lattafa-mayar-cherry-intense-eau-de-parfum"
  ]
 },
 {
  "nombre": "Nasheet",
  "marca": "Lattafa",
  "clave": "nasheet lattafa",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   "amaderado",
   "calido-especiado",
   "aromatico"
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
  "resumen": "Amaderado sobrio construido sobre guayaco y nuez moscada. El olíbano le aporta un frescor resinoso y el cashmeran con sándalo lo vuelve suave. Seco, limpio y fácil de llevar a diario.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Nasheet-84310.html",
   "https://www.parfumo.com/Perfumes/Lattafa/nasheet",
   "https://lyko.com/en/lattafa/lattafa-nasheet-edp-u-100-ml"
  ]
 },
 {
  "nombre": "Liam Grey",
  "marca": "Lattafa",
  "clave": "liam grey lattafa",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Té negro",
    "normalizado": "te negro",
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
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "atalcado",
   "especiado",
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
  "resumen": "Té negro con cardamomo e higo, templado y algo especiado. El iris y el vetiver le dan una textura empolvada y terrosa, y el sándalo con haba tonka lo cierra cremoso. Refinado y tranquilo, ideal para el otoño.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Liam-85097.html",
   "https://www.parfumo.com/Perfumes/Lattafa/liam-grey",
   "https://www.scento.com/perfumes/liam-grey-lattafa"
  ]
 },
 {
  "nombre": "Winners Trophy Gold",
  "marca": "Lattafa Pride",
  "clave": "winners trophy gold lattafa pride",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Ciruela y pimienta rosa sobre un corazón clásico de rosa y jazmín. El pachulí, la vainilla y el almizcle lo dejan suave y bien ensamblado, sin que ninguna nota mande. Floral afrutado amable.",
  "fuentes": [
   "https://lattafa.com/product/al-khas-winners-trophy-gold/",
   "https://www.lattafa-usa.com/products/winners-trophy-gold",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Winners-Trophy-Gold-82621.html"
  ]
 },
 {
  "nombre": "Eclaire Pistache",
  "marca": "Lattafa",
  "clave": "eclaire pistache lattafa",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Pistacho",
    "normalizado": "pistacho",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Nata montada",
    "normalizado": "nata montada",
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
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Leche",
    "normalizado": "leche",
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
   "gourmand",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Crema de pistacho tostado con nata, cacao y coco: el Eclaire en versión frutos secos. La leche y la vainilla mantienen el tono de pastelería hasta el final. Denso, cremoso y para muy golosos.",
  "fuentes": [
   "https://lattafa.com/product/eclaire-pistache/",
   "https://www.lattafa-usa.com/products/eclaire-pistache",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Eclaire-Pistache-113777.html"
  ]
 },
 {
  "nombre": "Eclaire Banoffi",
  "marca": "Lattafa",
  "clave": "eclaire banoffi lattafa",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Plátano",
    "normalizado": "platano",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Dulce de leche",
    "normalizado": "dulce de leche",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Nata montada",
    "normalizado": "nata montada",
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
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Galleta",
    "normalizado": "galleta",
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
   "gourmand",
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
  "resumen": "El postre banoffee en frasco: crema de plátano y dulce de leche con nata montada por encima. El fondo de praliné y galleta lo vuelve más tostado y menos afrutado. Divertido y dulcísimo.",
  "fuentes": [
   "https://lattafa.com/product/eclaire-banoffi/",
   "https://www.lattafa-usa.com/products/eclaire-banoffi",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Eclaire-Banoffi-113778.html"
  ]
 },
 {
  "nombre": "Shaheen Gold",
  "marca": "Lattafa Pride",
  "clave": "shaheen gold lattafa pride",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Higo",
    "normalizado": "higo",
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
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "afrutado",
   "aromatico",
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
  "resumen": "Piña y pomelo con un corazón de lavanda e higo que lo mantiene fresco. La haba tonka y la vainilla lo endulzan al secar, con el pachulí de contrapunto. Moderno, animado y versátil.",
  "fuentes": [
   "https://lattafa.com/product/shaheen-gold/",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Shaheen-Gold-82814.html",
   "https://www.parfumo.com/Perfumes/lattafa-pride/shaheen-gold"
  ]
 },
 {
  "nombre": "Al Qiam Gold",
  "marca": "Lattafa Pride",
  "clave": "al qiam gold lattafa pride",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "cuero",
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
  "resumen": "Frambuesa y azafrán sobre cuero, una mezcla oscura con destello afrutado. El oud, el guayaco y el benjuí lo hacen más hondo y ahumado con las horas. Intenso, de noche y de invierno.",
  "fuentes": [
   "https://lattafa.com/product/al-qiam-gold/",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Al-Qiam-Gold-82816.html",
   "https://www.parfumo.com/Perfumes/lattafa-pride/al-qiam-gold"
  ]
 },
 {
  "nombre": "Tharwah Gold",
  "marca": "Lattafa Pride",
  "clave": "tharwah gold lattafa pride",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "aromatico",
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
  "resumen": "Lavanda y azahar en un floral con traje aromático. El jazmín da volumen y la vainilla ambarada lo calienta, mientras el vetiver evita el exceso de azúcar. Elegante y con carácter.",
  "fuentes": [
   "https://lattafa.com/product/tharwah-gold/",
   "https://www.lattafa-usa.com/products/tharwah-gold",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/Tharwah-Gold-82004.html"
  ]
 },
 {
  "nombre": "La Collection D'Antiquités 1910",
  "marca": "Lattafa Pride",
  "clave": "la collection d'antiquites 1910 lattafa pride",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Davana",
    "normalizado": "davana",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "floral",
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
  "resumen": "Rosa y manzana con davana, que añade un matiz licoroso y afrutado. El osmanthus recuerda al albaricoque y el fondo de haba tonka, vainilla y pachulí lo hace cálido y meloso.",
  "fuentes": [
   "https://lattafa.com/product/la-collection-1910/",
   "https://www.fragrantica.com/perfume/Lattafa-Perfumes/La-Collection-D-antiquites-1910-92036.html",
   "https://www.parfumo.com/Perfumes/lattafa-pride/la-collection-d-antiquites-1910"
  ]
 },
 {
  "nombre": "9am",
  "marca": "Afnan",
  "clave": "9am afnan",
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
    "nombre": "Cidra",
    "normalizado": "cidra",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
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
   }
  ],
  "familias": [
   "citrico",
   "fresco-especiado",
   "aromatico",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Mandarina y cidra con cardamomo y pimienta rosa, para empezar la mañana con energía. La manzana verde y la lavanda siguen en la línea fresca y el cedro con musgo pone un fondo limpio. La cara diurna de 9pm.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Afnan_Perfumes/9am",
   "https://theskinfit.com/products/afnan-9am-eau-de-parfum-100ml"
  ]
 },
 {
  "nombre": "9am pour Femme",
  "marca": "Afnan",
  "clave": "9am pour femme afnan",
  "concentracion": "EDP",
  "anio": 2022,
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "citrico",
   "afrutado",
   "almizclado",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Cítricos soleados con frambuesa y grosella negra, directa y muy jugosa. El almizcle y el ámbar le dan un secado suave en el que la naranja sigue presente. Alegre y perfecta para el día.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Afnan/9am-pour-Femme-78541.html",
   "https://scentverdict.com/perfume/afnan-9am-pour-femme-eau-de-parfum"
  ]
 },
 {
  "nombre": "9pm pour Femme",
  "marca": "Afnan",
  "clave": "9pm pour femme afnan",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Pino",
    "normalizado": "pino",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "amaderado",
   "ambar"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Frambuesa y manzana con violeta, en una apertura afrutada y coqueta. La rosa, la peonía y el iris forman un ramo empolvado que descansa sobre maderas de conífera y ámbar. Para arreglarse y salir.",
  "fuentes": [
   "https://be.afnan.com/en/products/9-pm-pour-femme",
   "https://www.fragrantica.com/perfume/Afnan/9pm-pour-Femme-78544.html",
   "https://www.parfumo.com/Perfumes/Afnan_Perfumes/9pm-pour-femme"
  ]
 },
 {
  "nombre": "Supremacy Silver",
  "marca": "Afnan",
  "clave": "supremacy silver afnan",
  "concentracion": "EDP",
  "anio": 2013,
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "afrutado",
   "amaderado",
   "chipre",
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
  "resumen": "Manzana, bergamota y piña en un chipre afrutado de corte masculino. El abedul le da un leve humo y el musgo con ámbar gris lo mantiene seco y con presencia. Muy versátil.",
  "fuentes": [
   "https://afnan.com/products/supremacy-silver",
   "https://www.fragrantica.com/perfume/Afnan/Supremacy-Silver-27352.html"
  ]
 },
 {
  "nombre": "Supremacy Noir",
  "marca": "Afnan",
  "clave": "supremacy noir afnan",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Pino",
    "normalizado": "pino",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
   "cuero",
   "amaderado",
   "aromatico",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Bosque de pino y enebro que se adentra en cuero y pachulí. El labdanum y el ámbar le dan calor resinoso, con la salvia de fondo herbal. Oscuro, seco y con mucho carácter.",
  "fuentes": [
   "https://uae.afnan.com/products/supremacy-noir",
   "https://www.parfumo.com/Perfumes/Afnan_Perfumes/Supremacy_Noir",
   "https://www.fragrantica.com/perfume/Afnan/Supremacy-Noir-40683.html"
  ]
 },
 {
  "nombre": "Supremacy Incense",
  "marca": "Afnan",
  "clave": "supremacy incense afnan",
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
    "nombre": "Orégano",
    "normalizado": "oregano",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "resinoso",
   "ambar",
   "especiado",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Orégano y pimienta abren un ámbar resinoso de aire austero, casi de templo. El labdanum y el opopónaco dan la sensación de incienso, y el oud con cuero oscurece el fondo. Intenso y para el frío.",
  "fuentes": [
   "https://us.afnan.com/products/supremacy-incense",
   "https://www.fragrantica.com/perfume/Afnan/Supremacy-Incense-64372.html"
  ]
 },
 {
  "nombre": "Supremacy in Oud",
  "marca": "Afnan",
  "clave": "supremacy in oud afnan",
  "concentracion": "EXTRAIT",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Notas dulces",
    "normalizado": "notas dulces",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "amaderado",
   "oriental",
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
  "resumen": "Oud endulzado con entrada de azafrán, lavanda y nuez moscada. El pachulí lo hace terroso y el almizcle lo alarga sin volverlo áspero. Potente, de noche y para climas fríos.",
  "fuentes": [
   "https://uae.afnan.com/products/supremacy-oud",
   "https://www.fragrantica.com/perfume/Afnan/Supremacy-in-Oud-68283.html",
   "https://www.parfumo.com/Perfumes/Afnan_Perfumes/supremacy-in-oud"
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
