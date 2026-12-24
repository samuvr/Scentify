-- Catalogo precargado: lote-046 (45 fichas).
-- Generado con `npm run catalogo -- lote-046` a partir de datos/catalogo/lote-046.json.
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
  "nombre": "Aire Fantasía",
  "marca": "Loewe",
  "clave": "aire fantasia loewe",
  "concentracion": "EDT",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 9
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
  "resumen": "Un Aire más cítrico y juguetón, con pomelo y naranja en primer plano. Las flores blancas son finas, casi transparentes, y el vetiver deja un final limpio y algo verde. Para mañanas de buen tiempo.",
  "fuentes": [
   "https://www.perfumesloewe.com/nl/en/women/loewe-aire/loewe-aire-fantasia-LW237.html",
   "https://www.perfumesloewe.com/int/en_MX/classic-bottles/women-classics/loewe-aire-fantasia-classic-LW59466.html",
   "https://nstperfume.com/2018/04/28/loewe-aire-fantasia-new-fragrance"
  ]
 },
 {
  "nombre": "Paula's Ibiza Eclectic",
  "marca": "Loewe",
  "clave": "paula's ibiza eclectic loewe",
  "concentracion": "EDT",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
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
   "floral",
   "amaderado",
   "gourmand",
   "resinoso"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "La versión más mística de Paula: flores blancas y coco envueltos en incienso. El sándalo y la vainilla lo vuelven cremoso sin caer en la crema solar. De atardecer en la playa más que de mediodía.",
  "fuentes": [
   "https://www.perfumesloewe.com/women/loewe-paulas-ibiza-eclectic-50ml-LW71864.html",
   "https://en.bloomingdales.com.kw/loewe-paulas-ibiza-eclectic-eau-de-toilette-BEA216519938.html",
   "https://www.parfumo.com/Perfumes/Loewe/paula-s-ibiza-eclectic/reviews/513955"
  ]
 },
 {
  "nombre": "Paula's Ibiza Cosmic",
  "marca": "Loewe",
  "clave": "paula's ibiza cosmic loewe",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "afrutado",
   "amaderado",
   "dulce",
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
  "resumen": "Mango y pera maduros con un corazón de coco que no empalaga gracias al punto resinoso del ciprés. El fondo de maderas cálidas le da más duración que a sus hermanos. Tropical, pero vestido de noche.",
  "fuentes": [
   "https://www.harrods.com/en-gb/p/x-paulas-ibiza-cosmic-eau-de-parfum-100ml-000000000007616439",
   "https://www.perfumesloewe.com/es/en_ES/fragrances/loewe-paulas-ibiza/loewe-paulas-ibiza-cosmic-50ml-LW80101.html",
   "https://harveynichols.com/loewe/paulas-ibiza-cosmic-eau-de-parfum-50ml-2245-189354",
   "https://scentverdict.com/perfume/loewe-paulas-ibiza-cosmic-eau-de-toilette"
  ]
 },
 {
  "nombre": "Solo Atlas",
  "marca": "Loewe",
  "clave": "solo atlas loewe",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Lentisco",
    "normalizado": "lentisco",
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
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "fresco",
   "citrico",
   "marino",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Azahar y neroli con brisa salada y un toque verde de lentisco, muy mediterráneo. El incienso y el vetiver le quitan cualquier aire de colonia infantil. Luminoso, pulcro y fácil de llevar a diario.",
  "fuentes": [
   "https://www.libertylondon.com/uk/solo-atlas-eau-de-parfum-50ml-000763000.html",
   "https://mcgrocer.com/products/solo-atlas-eau-de-parfum-100ml",
   "https://nstperfume.com/2021/08/04/loewe-solo-atlas-new-fragrance",
   "https://makeup.uk/product/569742"
  ]
 },
 {
  "nombre": "Esencia",
  "marca": "Loewe",
  "clave": "esencia loewe",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Pimienta roja",
    "normalizado": "pimienta roja",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pimienta verde",
    "normalizado": "pimienta verde",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Estragón",
    "normalizado": "estragon",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "aromatico",
   "amaderado",
   "especiado",
   "fougere"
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
  "resumen": "El clásico masculino de la casa en clave más densa y pimentada. Las hierbas y el enebro arrancan secos, y el pachulí con sándalo sostiene un fondo largo y serio. Traje, invierno y personalidad.",
  "fuentes": [
   "https://Selfridges.com/US/en/cat/loewe-esencia-eau-de-parfum_R03723739/",
   "https://www.parfumo.com/Perfumes/Loewe/Esencia_Eau_de_Parfum",
   "https://editorialist.com/p/esencia-eau-de-parfum-17-oz-loewe/",
   "https://www.notino.co.uk/loewe/esencia-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "001 Man",
  "marca": "Loewe",
  "clave": "001 man loewe",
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
    "nombre": "Lima",
    "normalizado": "lima",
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
    "nombre": "Pimienta roja",
    "normalizado": "pimienta roja",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "citrico",
   "amaderado",
   "especiado",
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
  "resumen": "Más ligero y cítrico que el eau de parfum, con limón y lima muy limpios. La canela y la lavanda lo templan y el sándalo deja un rastro de piel cálida. Discreto y muy de día a día.",
  "fuentes": [
   "https://www.libertylondon.com/uk/001-man-eau-de-toilette-50ml-000712214.html",
   "https://bloomingdales.ae/loewe-001-man-eau-de-toilette-spray-BEA211852960.html",
   "https://www.notino.co.uk/loewe/001-man-eau-de-toilette-for-men/"
  ]
 },
 {
  "nombre": "Agua Drop",
  "marca": "Loewe",
  "clave": "agua drop loewe",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Ajenjo",
    "normalizado": "ajenjo",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "verde",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una bergamota con azahar que gana cuerpo gracias a las especias frías. El ajenjo y el vetiver aportan un amargor herbal poco habitual en un perfume tan fresco. Unisex y muy de verano en ciudad.",
  "fuentes": [
   "https://www.harrods.com/en-gb/p/loewe-agua-drop-eau-de-parfum-50ml-000000000007574237",
   "https://www.loewe.com/apc/en/women/fragrance/loewe-agua-drop-eau-de-parfum-50-ml/P000011X85-0000.html",
   "https://www.parfumo.com/Perfumes/Loewe/agua-drop"
  ]
 },
 {
  "nombre": "Loewe 7 Elixir",
  "marca": "Loewe",
  "clave": "loewe 7 elixir loewe",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "amaderado",
   "resinoso",
   "especiado",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El incienso del 7 original, concentrado y con más madera. Pimienta y pachulí abren con fuerza y el vetiver lo mantiene seco hasta el final. Oscuro y elegante, para frío y noche.",
  "fuentes": [
   "https://www.harrods.com/en-ee/p/loewe-7-elixir-eau-de-parfum-100ml-000000000007645600",
   "https://www.perfumesloewe.com/int/en_SG/fragrances/loewe-7/loewe-7-elixir-7_Elixir.html",
   "https://www.fragrancenet.com/cologne/loewe/loewe-7-elixir/eau-de-parfum"
  ]
 },
 {
  "nombre": "Agua Fresca de Azahar",
  "marca": "Adolfo Domínguez",
  "clave": "agua fresca de azahar adolfo dominguez",
  "concentracion": "EDT",
  "anio": 2016,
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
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
  "resumen": "Azahar luminoso, como pasear por una calle con naranjos en abril. La grosella le da un punto ácido y el almizcle lo deja con olor a ropa limpia. Sencilla, alegre y muy fácil de regalar.",
  "fuentes": [
   "https://www.primor.eu/es_es/adolfo-dominguez-perfumes-de-mujer",
   "https://www.sephora.es/p/agua-fresca-de-azahar---eau-de-toilette-366657.html"
  ]
 },
 {
  "nombre": "Jazmín Tonka",
  "marca": "Adolfo Domínguez",
  "clave": "jazmin tonka adolfo dominguez",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "dulce",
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
  "resumen": "Jazmín suave con fruta madura al principio y una haba tonka que lo arropa. Dulce en su justa medida, cremoso y femenino. Funciona igual en la oficina que en una cena.",
  "fuentes": [
   "https://www.druni.es/estuche-jazmin-tonka-adolfo-dominguez",
   "https://www.primor.eu/es_es/adolfo-dominguez-jazmin-tonka-eau-de-parfum-112091.html",
   "https://www.marie-claire.es/belleza/68296.html"
  ]
 },
 {
  "nombre": "Iris Vainilla",
  "marca": "Adolfo Domínguez",
  "clave": "iris vainilla adolfo dominguez",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   "atalcado",
   "gourmand",
   "floral",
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
  "resumen": "Iris empolvado con un arranque de frambuesa y grosella que le quita seriedad. La vainilla y el sándalo cierran mullidos, como una prenda de punto. Cálido y muy agradecido en invierno.",
  "fuentes": [
   "https://www.paris.cl/set-perfume-iris-vainilla-edp-mujer-120ml-edp-10ml-locion-corporal-75ml-823819999.html",
   "https://www.nutritienda.com/es/iris-vainilla-edp",
   "https://www.elcorteingles.es/perfumeria/A43754280-eau-de-parfum-iris-vainilla-120-ml-adolfo-dominguez/"
  ]
 },
 {
  "nombre": "Fresia Solar",
  "marca": "Adolfo Domínguez",
  "clave": "fresia solar adolfo dominguez",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Sandía",
    "normalizado": "sandia",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Fresia transparente con un chorro de sandía y cítricos. El heliotropo le da un matiz empolvado muy leve y el cedro la mantiene ligera. Un floral de sol, para primavera y vacaciones.",
  "fuentes": [
   "https://simple.ripley.com.pe/perfume-adolfo-dominguez-fresia-solar-mujer-edp-120-ml-2014356062122p",
   "https://www.falabella.com.co/falabella-co/product/73341793/Perfume-Mujer-Adolfo-Dominguez-Fresia-Solar-120ml-120ml-Eau-d",
   "https://www.druni.es/fresia-solar-adolfo-dominguez-eau-parfum-mujer"
  ]
 },
 {
  "nombre": "ADN Rosa Spicy",
  "marca": "Adolfo Domínguez",
  "clave": "adn rosa spicy adolfo dominguez",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "especiado",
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
  "resumen": "Rosa seca y moderna, con pimienta rosa y maderas que la alejan de lo romántico. El ambroxán y el almizcle le dan una estela limpia y persistente. Unisex de verdad.",
  "fuentes": [
   "https://www.primor.eu/es_es/adolfo-dominguez-adn-rosa-spicy-eau-de-parfum-125866.html",
   "https://www.druni.es/rosa-spicy-adolfo-dominguez-eau-parfum-mujer"
  ]
 },
 {
  "nombre": "Ébano Salvia",
  "marca": "Adolfo Domínguez",
  "clave": "ebano salvia adolfo dominguez",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "especiado",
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
  "resumen": "Maderas oscuras con un golpe de pomelo que las despierta. La nuez moscada y el clavo calientan el corazón, y el cashmeran deja un fondo suave. Masculino clásico, apto para diario en meses frescos.",
  "fuentes": [
   "https://www.primor.eu/es_es/adolfo-dominguez-ebano-salvia-edp-112501.html",
   "https://www.paris.cl/perfume-ebano-salvia-edp-hombre-120-ml-518689999.html",
   "https://makeup.uk/product/670234/"
  ]
 },
 {
  "nombre": "LoveMe The Silver",
  "marca": "Tous",
  "clave": "loveme the silver tous",
  "concentracion": "PARFUM",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   "almizclado",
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
  "resumen": "Melocotón y mandarina sobre un ramo de rosa y jazmín muy pulido. El sándalo y el almizcle lo dejan suave, pegado a la piel. Más luminoso que The Onyx y más fácil para el día.",
  "fuentes": [
   "https://www.intenseoud.com/en-au/products/tous-loveme-the-silver-w-parfum-90ml-by-tous",
   "https://www.fragrancenet.com/perfume/tous/tous-loveme-the-silver/parfum",
   "https://www.perfumerflavorist.com/fragrance/fine-fragrance/news/22618557/tous-adds-the-silver-to-loveme-fragrance-line"
  ]
 },
 {
  "nombre": "LoveMe The Amethyst Elixir",
  "marca": "Tous",
  "clave": "loveme the amethyst elixir tous",
  "concentracion": "EXTRAIT",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Cereza negra",
    "normalizado": "cereza negra",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Seringa",
    "normalizado": "seringa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "afrutado",
   "floral",
   "amaderado",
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
  "resumen": "Cereza negra con chispa de jengibre, más adulta que golosa. La peonía la suaviza y el akigalawood aporta un punto especiado y amaderado. El fondo de tonka la hace cálida y de larga duración.",
  "fuentes": [
   "https://www.tous.com/gb-en/loveme-the-amethyst-elixir-90ml-perfume/p/2002382590",
   "https://www.tous.com/ca-en/loveme-the-amethyst-elixir-90ml-perfume/p/2002382590",
   "https://scentverdict.com/perfume/tous-loveme-the-amethyst-elixir-extrait-de-parfum"
  ]
 },
 {
  "nombre": "Man",
  "marca": "Tous",
  "clave": "man tous",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Pimienta de Sichuan",
    "normalizado": "pimienta de sichuan",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Campari",
    "normalizado": "campari",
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
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "citrico",
   "afrutado",
   "amaderado",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Tiene aire de aperitivo: pomelo, naranja y un amargor de Campari con ruibarbo. La piña y la manzana lo hacen jugoso, y las maderas lo cierran con calma. Alegre e informal.",
  "fuentes": [
   "https://www.delauz.es/detalle/-/producto/tous-man-eau-de-toilette-color-letters/8436603330756",
   "https://www.notino.co.uk/tous/man-eau-de-toilette-for-men/",
   "https://www.elcorteingles.es/perfumeria/A7253363-eau-de-toilette-100-ml-tous-man"
  ]
 },
 {
  "nombre": "Man Spritz",
  "marca": "Tous",
  "clave": "man spritz tous",
  "concentracion": "EDT",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "afrutado",
   "aromatico",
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
  "resumen": "Un cóctel de piña y naranja amarga con toque de enebro. La lavanda y el geranio lo mantienen masculino mientras el caramelo lo endulza. Fiestero, para tardes que se alargan.",
  "fuentes": [
   "https://www.primor.eu/es_es/tous-man-spritz-edt-112602.html",
   "https://www.druni.es/man-spritz-tous-eau-toilette-hombre",
   "https://www.galaxus.ch/en/s6/product/tous-man-spritz-eau-de-toilette-eau-de-toilette-50-ml-fragrances-46019954"
  ]
 },
 {
  "nombre": "Man Chill",
  "marca": "Tous",
  "clave": "man chill tous",
  "concentracion": "EDT",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Lima",
    "normalizado": "lima",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Maderas secas",
    "normalizado": "maderas secas",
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
   }
  ],
  "familias": [
   "fougere",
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
  "resumen": "Lima y cardamomo para empezar, y un corazón de lavanda y romero de barbería actual. El fondo de maderas secas con vetiver le da empaque. Un fougère sin complicaciones para todos los días.",
  "fuentes": [
   "https://www.primor.eu/es_es/tous-man-chill-edt-112498.html",
   "https://www.falabella.com.co/falabella-co/product/42775916/Perfume-Hombre-Tous-Man-Chill-100-ml-EDT",
   "https://www.parfumo.com/Perfumes/Tous/tous-man-chill"
  ]
 },
 {
  "nombre": "Happy Moments",
  "marca": "Tous",
  "clave": "happy moments tous",
  "concentracion": "EDT",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Clementina",
    "normalizado": "clementina",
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
    "nombre": "Margarita",
    "normalizado": "margarita",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Palomitas",
    "normalizado": "palomitas",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Chocolate blanco",
    "normalizado": "chocolate blanco",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "gourmand",
   "afrutado",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Clementina y piña con un guiño de palomitas, tan simpático como suena. El chocolate blanco lo deja dulce y cremoso sobre un cedro ligero. Juvenil y desenfadado.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Tous/Happy_Moments",
   "https://nstperfume.com/2015/10/14/tous-happy-moments-new-perfume/",
   "https://www.perfume.com/tous/tous-happy-moments/women-perfume"
  ]
 },
 {
  "nombre": "Your Powers",
  "marca": "Tous",
  "clave": "your powers tous",
  "concentracion": "EDT",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 12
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
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un batido de fresa, pera y mandarina con pétalos de rosa. El coco y la vainilla lo vuelven cremoso, con el pachulí poniendo algo de orden. Dulce, joven y muy alegre.",
  "fuentes": [
   "https://tous.com/us-en/eau-de-toilette-tous-your-powers-90-ml/p/297711070",
   "https://www.fragrancenet.com/fragrances/tous/tous-your-powers",
   "https://www.ferwer.com/your-powers-eau-de-toilette-for-women-28516"
  ]
 },
 {
  "nombre": "The Icon Elixir",
  "marca": "Antonio Banderas",
  "clave": "the icon elixir antonio banderas",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Sal",
    "normalizado": "sal",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "fresco-especiado",
   "amaderado",
   "aromatico",
   "marino"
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
  "resumen": "Cardamomo y jengibre con un toque salado en el centro que lo hace moderno. La lavanda aporta orden y el fondo de maderas ambaradas dura bastante. Mucho perfume para lo que cuesta.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Banderas/the-icon-elixir-for-men",
   "https://www.woolworths.co.za/prod/_/A-511969158",
   "https://scentverdict.com/perfume/antonio-banderas-the-icon-elixir-eau-de-parfum"
  ]
 },
 {
  "nombre": "The Icon Attitude",
  "marca": "Antonio Banderas",
  "clave": "the icon attitude antonio banderas",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
   "dulce",
   "aromatico",
   "afrutado",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El Icon más goloso: pera jugosa, lavanda y un fondo de caramelo con ámbar. El geranio y el musgo evitan que se vaya a postre. Pensado para salir y para noches frescas.",
  "fuentes": [
   "https://www.woolworths.co.za/prod/_/A-508183150",
   "https://www.parfumo.com/Perfumes/Banderas/the-icon-attitude"
  ]
 },
 {
  "nombre": "The Icon Supreme",
  "marca": "Antonio Banderas",
  "clave": "the icon supreme antonio banderas",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Eucalipto",
    "normalizado": "eucalipto",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cannabis",
    "normalizado": "cannabis",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Notas ahumadas",
    "normalizado": "notas ahumadas",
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
   "aromatico",
   "amaderado",
   "especiado",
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
  "resumen": "Verde y herbal, con ciprés, romero y un acorde de cannabis que le da carácter. El fondo es ahumado y ambarado, más oscuro que el resto de la familia. Sorprende dentro de su precio.",
  "fuentes": [
   "https://www.notino.fr/banderas/the-icon-supreme-eau-de-parfum-pour-homme/",
   "https://www.notino.co.uk/banderas/the-icon-supreme-eau-de-parfum-for-men/",
   "https://www.woolworths.co.za/prod/_/A-510052442",
   "https://scentverdict.com/perfume/antonio-banderas-the-icon-supreme-for-men-eau-de-toilette"
  ]
 },
 {
  "nombre": "The Icon Splendid",
  "marca": "Antonio Banderas",
  "clave": "the icon splendid antonio banderas",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Flor de guayaco",
    "normalizado": "flor de guayaco",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
   "floral",
   "dulce",
   "afrutado",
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
  "resumen": "La rama femenina de The Icon, con pera, azahar y un pellizco de pimienta. El praliné y la vainilla endulzan un fondo de sándalo cremoso. Vistoso, cálido y fácil de combinar.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Banderas/the-icon-splendid-eau-de-parfum-1",
   "https://fragplace.com/fragrances/16047/antonio-banderas/the-icon-splendid"
  ]
 },
 {
  "nombre": "The Secret Temptation",
  "marca": "Antonio Banderas",
  "clave": "the secret temptation antonio banderas",
  "concentracion": "EDT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
   }
  ],
  "familias": [
   "especiado",
   "amaderado",
   "aromatico"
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
  "resumen": "Especias frescas y hierbas sobre un fondo de cedro con vainilla. Es menos dulce que The Secret y tira más a lo aromático. Un masculino económico que cumple de sobra.",
  "fuentes": [
   "https://www.galaxus.ch/en/s6/product/antonio-banderas-the-secret-temptation-eau-de-toilette-100-ml-fragrances-8119700",
   "https://makeup.ie/product/317537/",
   "https://www.parfumo.com/Perfumes/Banderas/The_Secret_Temptation"
  ]
 },
 {
  "nombre": "Mediterráneo",
  "marca": "Antonio Banderas",
  "clave": "mediterraneo antonio banderas",
  "concentracion": "EDT",
  "anio": 2001,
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
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "fresco",
   "marino",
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
  "resumen": "Bergamota y jengibre con una brisa marina de las de principios de los dos mil. El vetiver y las maderas le dan un fondo seco. Colonia honesta y refrescante, de baño y verano.",
  "fuentes": [
   "https://www.ferwer.com/antonio-banderas_antonio-banderas-mediterraneo-eau-de-toilette-for-men",
   "https://makeup.uk/product/8394",
   "https://abc.cl/perfume-antonio-banderas-mediterraneo-edt-100-ml/3161560.html",
   "https://www.fragrancenet.com/cologne/antonio-banderas/mediterraneo/edt"
  ]
 },
 {
  "nombre": "Seduction in Black",
  "marca": "Antonio Banderas",
  "clave": "seduction in black antonio banderas",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
   "especiado",
   "afrutado",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Conocido también como Black Seduction: grosella negra con especias y un fondo de tonka y cedro. Afrutado al principio y más cálido después. Un básico barato para salir.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Banderas/Seduction_in_Black_Eau_de_Toilette",
   "https://www.woolworths.co.za/prod/_/A-505844902",
   "https://scentverdict.com/perfume/antonio-banderas-seduction-in-black-eau-de-toilette"
  ]
 },
 {
  "nombre": "De Beso en Beso",
  "marca": "Agatha Ruiz de la Prada",
  "clave": "de beso en beso agatha ruiz de la prada",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Frutos rojos y mandarina con un ramo claro de rosa y gardenia. El cedro y el musgo le dan más base de la que sugiere su frasco de colores. Alegre y para cualquier edad.",
  "fuentes": [
   "https://www.primor.eu/es_es/agatha-ruiz-de-la-prada-de-beso-en-beso-eau-de-toilette-95677.html",
   "https://www.druni.es/beso-en-beso-agatha-ruiz-de-la-prada-eau-toilette-mujer"
  ]
 },
 {
  "nombre": "Gotas de Color Entre Líneas",
  "marca": "Agatha Ruiz de la Prada",
  "clave": "gotas de color entre lineas agatha ruiz de la prada",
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
    "nombre": "Naranja sanguina",
    "normalizado": "naranja sanguina",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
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
  "resumen": "Naranja sanguina y manzana con un pellizco de jengibre que la hace chispear. El azahar y la fresia son ligeros y el fondo, limpio. Colonia de diario, de las de echarse sin medida.",
  "fuentes": [
   "https://www.druni.es/gotas-color-lineas-agatha-ruiz-de-la-prada-eau-toilette-mujer"
  ]
 },
 {
  "nombre": "Halloween Man Mystery",
  "marca": "Jesús del Pozo",
  "clave": "halloween man mystery jesus del pozo",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Flor de melocotón",
    "normalizado": "flor de melocoton",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Avellana",
    "normalizado": "avellana",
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
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "dulce",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Lavanda y avellana, una pareja que lo hace goloso sin dejar de ser masculino. El pachulí manda en el secado, terroso y persistente. Para otoño y planes de noche.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Halloween/halloween-man-mystery",
   "https://makeup.ie/product/783431/",
   "https://www.perfume.com/jesus-del-pozo/halloween-man-mystery/men-cologne",
   "https://www.druni.es/mystery-halloween-eau-parfum-hombre"
  ]
 },
 {
  "nombre": "Her & The Wild Flower",
  "marca": "Scalpers",
  "clave": "her & the wild flower scalpers",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Dalia",
    "normalizado": "dalia",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 9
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
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Frambuesa y grosella sobre flores con carácter, menos inocentes de lo habitual. El caramelo salado y el ambroxán le dan una estela moderna y adictiva. Atrevido, pero llevable a diario.",
  "fuentes": [
   "https://www.druni.es/her-the-wild-flower-scalpers-eau-parfum-mujer",
   "https://www.parfumo.com/Perfumes/Scalpers/her-the-wild-flower"
  ]
 },
 {
  "nombre": "The Band for Her",
  "marca": "Scalpers",
  "clave": "the band for her scalpers",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Affogato",
    "normalizado": "affogato",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Ambertonic",
    "normalizado": "ambertonic",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "gourmand",
   "floral",
   "especiado",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Rosa y pimienta con un corazón de affogato, café y helado de vainilla a la vez. El ládano y el sándalo le dan un fondo cálido y algo canalla. De concierto y chaqueta de cuero.",
  "fuentes": [
   "https://www.druni.es/the-band-scalpers-eau-parfum-mujer",
   "https://www.parfumo.com/Perfumes/Scalpers/the-band-for-her",
   "https://www.delauz.es/detalle/-/producto/scalpers-the-band-her-eau-de-parfum/8434853005189"
  ]
 },
 {
  "nombre": "The Speed Club",
  "marca": "Scalpers",
  "clave": "the speed club scalpers",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "cuero",
   "aromatico",
   "oriental",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Menta fría y pimienta que chocan con un cuero suavizado por la vainilla. El benjuí y el ládano lo hacen cálido y con peso. El más nocturno de los clubes de la marca.",
  "fuentes": [
   "https://www.primor.eu/es_es/scalpers-the-speed-club-eau-de-parfum-145649.html",
   "https://whatscent.app/perfume/the-speed-club-1784661296375",
   "https://www.cosmetify.com/ie/scalpers-the-speed-club-eau-de-parfum/"
  ]
 },
 {
  "nombre": "Bravo Monsieur",
  "marca": "El Ganso",
  "clave": "bravo monsieur el ganso",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Papiro",
    "normalizado": "papiro",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "atalcado",
   "especiado"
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
  "resumen": "Violeta e iris en clave masculina, con pomelo y cardamomo para abrir la ventana. El incienso y el papiro lo secan, y la madera de cachemira lo deja suave. Elegante sin ser formal.",
  "fuentes": [
   "https://www.druni.es/bravo-monsieur-el-ganso-eau-toilette-hombre",
   "https://www.paris.cl/perfume-bravo-monsieur-edt-75-ml-el-ganso-513227999.html"
  ]
 },
 {
  "nombre": "Fun & Free",
  "marca": "El Ganso",
  "clave": "fun & free el ganso",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Avellana",
    "normalizado": "avellana",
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
    "nombre": "Chocolate",
    "normalizado": "chocolate",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "gourmand",
   "floral",
   "dulce",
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
  "resumen": "Jazmín y azahar con avellana y un poco de chocolate, como un bombón con flores. La ciruela le da jugo al principio y el sándalo lo redondea. Goloso y bien resuelto.",
  "fuentes": [
   "https://www.druni.es/fun-free-el-ganso-eau-parfum-mujer",
   "https://www.primor.eu/es_es/el-ganso-fun-free-eau-de-parfum-124139.html",
   "https://scentadvice.com/fun-free-2025-el-ganso/"
  ]
 },
 {
  "nombre": "Fun & Chic",
  "marca": "El Ganso",
  "clave": "fun & chic el ganso",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Fruta de la pasión",
    "normalizado": "fruta de la pasion",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "chipre"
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
  "resumen": "Pera y fruta de la pasión sobre rosa y jazmín, con más brillo que azúcar. El pachulí y el musgo le dan un fondo de chipre moderno. Femenino, urbano y versátil.",
  "fuentes": [
   "https://www.primor.eu/es_es/el-ganso-fun-chic-edp-112185.html",
   "https://en.parfumdreams.de/EL-GANSO/Womens-fragrances/Fun-Chic/Eau-de-Parfum-Spray/index_132479.aspx",
   "https://www.galaxus.ch/en/s6/product/el-ganso-fun-chic-eau-de-parfum-eau-de-parfum-100-ml-fragrances-44890874"
  ]
 },
 {
  "nombre": "Limoncello Season",
  "marca": "El Ganso",
  "clave": "limoncello season el ganso",
  "concentracion": "EDT",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Notas ozónicas",
    "normalizado": "notas ozonicas",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "citrico",
   "fresco",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Limón helado con manzana y jengibre, tal como promete el nombre. El toque ozónico lo airea y la vainilla del fondo recuerda al licor. Puro verano en terraza.",
  "fuentes": [
   "https://www.druni.es/limoncello-season-el-ganso-eau-toilette-hombre",
   "https://www.parfumo.com/Perfumes/El_Ganso/limoncello-season",
   "https://en.parfumdreams.de/EL-GANSO/Mens-fragrances/Limoncello/Eau-de-Toilette-Spray/index_120365.aspx"
  ]
 },
 {
  "nombre": "Rouge Seduction",
  "marca": "Women'Secret",
  "clave": "rouge seduction women'secret",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "floral",
   "dulce",
   "chipre"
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
  "resumen": "Pera y frutos rojos sobre flores blancas, con un pachulí domesticado por la vainilla. Dulce y coqueto, en la línea de los grandes florales afrutados. Sale barato y luce mucho.",
  "fuentes": [
   "https://www.primor.eu/es_es/women-s-secret-secret-rouge-seduction-edp-86636.html",
   "https://makeup.uk/product/795589"
  ]
 },
 {
  "nombre": "Eau My Secret",
  "marca": "Women'Secret",
  "clave": "eau my secret women'secret",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "gourmand",
   "floral",
   "dulce",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Almendra y praliné con flores blancas y una entrada de pera. Es dulce, pero ligera, y la vainilla la deja mimosa. Para quien quiere oler a algo rico sin llenar la sala.",
  "fuentes": [
   "https://www.druni.es/estuche-eau-my-secret-woman-secret-eau-toilette-mujer",
   "https://www.fragrancenet.com/women'secret-eau-my-secret-perfume/Women'-Secret/womens-Fragrances/wf/en_US/30793/302755?mv",
   "https://www.parfumo.com/Perfumes/womensecret/Eau_My_Secret"
  ]
 },
 {
  "nombre": "London Calling for Her",
  "marca": "Pepe Jeans",
  "clave": "london calling for her pepe jeans",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Ginebra",
    "normalizado": "ginebra",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Pepino",
    "normalizado": "pepino",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "fresco",
   "afrutado",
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
  "resumen": "Un gin-tonic hecho perfume: ginebra, limón, jengibre y hasta pepino. Las flores blancas lo vuelven femenino y la vainilla lo endulza al secar. Divertido y muy de primavera.",
  "fuentes": [
   "https://www.primor.eu/es_es/pepe-jeans-london-calling-for-her-edp-52746.html",
   "https://www.druni.es/london-calling-her-pepe-jeans-eau-parfum-mujer",
   "https://www.parfumo.com/Perfumes/Pepe_Jeans/london-calling-for-her"
  ]
 },
 {
  "nombre": "In Red",
  "marca": "Armand Basi",
  "clave": "in red armand basi",
  "concentracion": "EDT",
  "anio": 2003,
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "especiado",
   "almizclado",
   "citrico"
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
  "resumen": "Rosa y jazmín avivados por jengibre y cardamomo, con mucho brillo. El almizcle blanco lo deja limpio y cercano. Un clásico español de los dos mil que sigue sentando bien.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Armand_Basi/In_Red_Eau_de_Toilette",
   "https://www.notino.co.uk/armand-basi/in-red-eau-de-toilette-for-women/",
   "https://www.intenseoud.com/en-gb/products/armand-basi-in-red-w-edt-100ml-by-armand-basi"
  ]
 },
 {
  "nombre": "Essential for Men",
  "marca": "Angel Schlesser",
  "clave": "essential for men angel schlesser",
  "concentracion": "EDT",
  "anio": 2006,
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
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "especiado",
   "fresco",
   "cuero"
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
  "resumen": "Manzana y bergamota al principio, café con canela después. El cuero y el cedro le dan un fondo sobrio que no pesa. Masculino tranquilo, de los que no fallan en la oficina.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Angel_Schlesser/Essential_for_Men",
   "https://www.notino.co.uk/angel-schlesser/essential-for-men-eau-de-toilette-for-men/",
   "https://scentverdict.com/perfume/angel-schlesser-angel-schlesser-essential-for-men-eau-de-toilette"
  ]
 },
 {
  "nombre": "Tabú",
  "marca": "Dana",
  "clave": "tabu dana",
  "concentracion": "EDC",
  "anio": 1932,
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   }
  ],
  "familias": [
   "oriental",
   "resinoso",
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
  "resumen": "Uno de los grandes orientales de la perfumería española, denso de pachulí, benjuí y musgo. Las flores asoman oscuras y maduras, sin nada de frescura moderna. Huele a otra época y no pide perdón.",
  "fuentes": [
   "https://danaclassics.com/pages/tabu-anniversary",
   "https://www.notino.co.uk/dana/tabu-cologne-water-for-women/",
   "https://cleopatrasboudoir.blogspot.com/2016/03/tabu-by-dana-c1932.html"
  ]
 },
 {
  "nombre": "Barbería",
  "marca": "Álvarez Gómez",
  "clave": "barberia alvarez gomez",
  "concentracion": "EDC",
  "anio": 2012,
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
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "amaderado",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Colonia de afeitado con limón y naranja amarga, puesta al día con jengibre y ruibarbo. El cedro y el almizcle la hacen durar algo más que la clásica de la casa. Limpia y castiza.",
  "fuentes": [
   "https://www.primor.eu/es_es/alvarez-gomez-barberia-agua-colonia-51152.html",
   "https://nstperfume.com/2012/09/18/alvarez-gomez-barberia-new-fragrance/"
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
