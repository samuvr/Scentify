-- Catalogo precargado: lote-013 (40 fichas).
-- Generado con `npm run catalogo -- lote-013` a partir de datos/catalogo/lote-013.json.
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
  "nombre": "Miu Miu",
  "marca": "Miu Miu",
  "clave": "miu miu miu miu",
  "concentracion": "EDP",
  "anio": 2015,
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
   "floral",
   "verde",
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
  "resumen": "Un muguete luminoso y algo verde abre paso a un ramillete de rosa y jazmín con un toque frutal. El fondo de akigalawood, un derivado del pachulí, le da una sequedad amaderada y ligeramente especiada poco habitual en un floral tan fresco.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Miu_Miu/Miu_Miu_Eau_de_Parfum",
   "https://www.miumiu.com/eu/en/miumiu-club/fragrances/miumiu-eau-de-parfum.html",
   "https://www.mightyape.co.nz/product/miu-miu-miu-miu-perfume-edp-50ml/31430705"
  ]
 },
 {
  "nombre": "Izia",
  "marca": "Sisley",
  "clave": "izia sisley",
  "concentracion": "EDP",
  "anio": 2017,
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
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Angélica",
    "normalizado": "angelica",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "floral",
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
  "resumen": "Una rosa fresca y brillante, realzada por aldehídos y un pellizco de pimienta rosa. Bajo las flores blancas queda un fondo suave de cedro, ámbar y almizcle que la hace limpia y elegante.",
  "fuentes": [
   "https://www.sisley-paris.com/en-SG/izia-100156.html",
   "https://www.johnlewis.com/sisley-izia-eau-de-parfum/p3136226?size=50ml",
   "https://en.parfumdreams.de/SISLEY/Fragrances/Womens-fragrances/Eau-de-Parfum-Spray/index_63623.aspx"
  ]
 },
 {
  "nombre": "Eau du Soir",
  "marca": "Sisley",
  "clave": "eau du soir sisley",
  "concentracion": "EDP",
  "anio": 1990,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Seringa",
    "normalizado": "seringa",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "chipre",
   "floral",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un chipre floral de corte clásico, con cítricos especiados que dan entrada a un corazón denso de flores blancas y rosa. El fondo de musgo de roble, pachulí y labdanum lo vuelve profundo y señorial, muy de noche.",
  "fuentes": [
   "https://www.sisley-paris.com/en-GB/eau-du-soir-50-ml-196100.html",
   "https://www.parfumo.com/Parfums/Sisley/Eau_du_Soir",
   "https://www.tendance-parfums.com/en/sisley-eau-du-soir.html"
  ]
 },
 {
  "nombre": "First",
  "marca": "Van Cleef & Arpels",
  "clave": "first van cleef & arpels",
  "concentracion": "EDP",
  "anio": 1976,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   }
  ],
  "familias": [
   "floral",
   "atalcado",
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
  "resumen": "Un floral aldehídico de los setenta, chispeante al principio y muy pulido. Rosa, jazmín y tuberosa forman un bouquet opulento que reposa sobre musgo, ámbar y sándalo, con un aire empolvado y clásico.",
  "fuentes": [
   "https://www.vancleefarpels.com/ru/en/collections/fragrances/first/vcarpqo400---first.html",
   "https://www.parfumo.com/Perfumes/Van_Cleef_Arpels/First_Eau_de_Parfum",
   "https://www.tendance-parfums.com/en/first-eau-de-parfum-van-cleef-arpels.html"
  ]
 },
 {
  "nombre": "Carat",
  "marca": "Cartier",
  "clave": "carat cartier",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Tulipán",
    "normalizado": "tulipan",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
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
    "nombre": "Jacinto",
    "normalizado": "jacinto",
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
    "nombre": "Madreselva",
    "normalizado": "madreselva",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Narciso",
    "normalizado": "narciso",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "floral",
   "verde",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un floral transparente que reúne muchas flores sin que ninguna domine, como los destellos de un diamante. Entra con pera y verdor, y se asienta en un fondo suave de mimosa y almizcle blanco.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Cartier/carat-eau-de-parfum",
   "https://www.notino.co.uk/cartier/carat-eau-de-parfum-for-women/",
   "https://www.vperfumes.com/ae-en/product/cartier-carat-edp-for-women-100ml"
  ]
 },
 {
  "nombre": "Red Door",
  "marca": "Elizabeth Arden",
  "clave": "red door elizabeth arden",
  "concentracion": "EDT",
  "anio": 1989,
  "notas": [
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "chipre"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un gran ramo floral de finales de los ochenta, con la rosa roja como protagonista. La miel y el sándalo del fondo le dan calidez y un punto meloso que lo hace intenso y nocturno.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Elizabeth_Arden/Red_Door",
   "https://www.ulta.com/p/red-door-eau-de-toilette-2629",
   "https://eu.lookfantastic.com/p/elizabeth-arden-red-door-eau-de-toilette-50ml/10026225/"
  ]
 },
 {
  "nombre": "5th Avenue",
  "marca": "Elizabeth Arden",
  "clave": "5th avenue elizabeth arden",
  "concentracion": "EDP",
  "anio": 1996,
  "notas": [
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Lila",
    "normalizado": "lila",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Tilo",
    "normalizado": "tilo",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 18
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "ambar"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un floral luminoso de flores primaverales con un toque de melocotón y especias suaves. El fondo de ámbar, almizcle y sándalo lo deja cálido y cómodo, de los que valen para la oficina.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Elizabeth_Arden/5th_Avenue_Eau_de_Parfum",
   "https://www.elizabetharden.com/fragrance/5th-avenue",
   "https://www.lookfantastic.com/elizabeth-arden-5th-avenue-edp-spray/11032896.html"
  ]
 },
 {
  "nombre": "Green Tea",
  "marca": "Elizabeth Arden",
  "clave": "green tea elizabeth arden",
  "concentracion": "EDT",
  "anio": 1999,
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
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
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
    "nombre": "Té verde",
    "normalizado": "te verde",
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
    "nombre": "Semilla de apio",
    "normalizado": "semilla de apio",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Hinojo",
    "normalizado": "hinojo",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Alcaravea",
    "normalizado": "alcaravea",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "citrico",
   "verde",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una colonia ligera de cítricos y té verde con un matiz herbal de menta y ruibarbo. Es fresca, sencilla y muy ponible, pensada para el calor y el día a día.",
  "fuentes": [
   "https://theperfumeshop.com/elizabeth-arden/green-tea/eau-de-toilette-spray/p/11300EDTJU",
   "https://www.fragrancenet.com/fn/perfume/elizabeth-arden/green-tea/edt",
   "https://en.parfumdreams.de/Elizabeth-Arden/Womens-fragrances/Green-Tea/Eau-de-Toilette-Spray-Scent/index_21638.aspx"
  ]
 },
 {
  "nombre": "Ô de Lancôme",
  "marca": "Lancôme",
  "clave": "o de lancome lancome",
  "concentracion": "EDT",
  "anio": 1969,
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Madreselva",
    "normalizado": "madreselva",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "chipre"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una colonia chipre de los sesenta, burbujeante de cítricos y hierbas mediterráneas. Albahaca y romero le dan un aire verde, y un fondo discreto de musgo y vetiver la mantiene elegante.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Lancome/o-de-lancome-eau-de-toilette",
   "https://www.lancome.co.uk/perfume/women-s-perfume/the-world-of-o/o-de-lancome/077035-LAC.html",
   "https://www.macys.com/shop/product/lancome-o-de-lancome-eau-de-toilette-2.5-oz?ID=552677"
  ]
 },
 {
  "nombre": "Absolu Aventus",
  "marca": "Creed",
  "clave": "absolu aventus creed",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "afrutado",
   "calido-especiado",
   "amaderado",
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
  "resumen": "Una versión más cálida y especiada del célebre Aventus, con la piña y los cítricos arropados por cardamomo, canela y jengibre. El fondo de vetiver, labdanum y musgo le da cuerpo para los meses frescos.",
  "fuentes": [
   "https://www.dillards.com/p/-/520305228",
   "https://www.parfumo.com/Parfums/Creed/absolu-aventus",
   "https://www.selfridges.com/ES/en/cat/creed-absolu-aventus-limited-edition-eau-de-parfum-75ml_R04228860/"
  ]
 },
 {
  "nombre": "Green Irish Tweed",
  "marca": "Creed",
  "clave": "green irish tweed creed",
  "concentracion": "EDP",
  "anio": 1985,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Verbena",
    "normalizado": "verbena",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "verde",
   "fougere",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un clásico verde y aromático que recuerda a hierba recién cortada y hoja de violeta. Limpio y masculino, se asienta en un fondo amaderado con ambroxán que le da buena estela.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/Creed/Green_Irish_Tweed",
   "https://harveynichols.com/creed/green-irish-tweed-eau-de-parfum-250ml-136731-72673",
   "https://Johnlewis.com/creed-green-irish-tweed-eau-de-parfum/p3311377"
  ]
 },
 {
  "nombre": "Silver Mountain Water",
  "marca": "Creed",
  "clave": "silver mountain water creed",
  "concentracion": "EDP",
  "anio": 1995,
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
    "nombre": "Gálbano",
    "normalizado": "galbano",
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
    "nombre": "Té verde",
    "normalizado": "te verde",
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
   "fresco",
   "verde",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Fresco y metálico como el agua de deshielo, combina cítricos y grosella negra con un corazón de té ozónico. El fondo de almizcle y sándalo lo deja limpio y luminoso.",
  "fuentes": [
   "https://JohnLewis.com/creed-silver-mountain-water-eau-de-parfum/p3255814",
   "https://www.parfumo.com/Perfumes/Creed/Silver_Mountain_Water",
   "https://www.spacenk.com/uk/fragrance/personal-fragrance/fragrance/silver-mountain-water-eau-de-parfum-UK200053295.html"
  ]
 },
 {
  "nombre": "Viking",
  "marca": "Creed",
  "clave": "viking creed",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "fresco-especiado",
   "aromatico",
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
  "resumen": "Una apertura cítrica y picante de pimienta rosa y menta que da paso a una rosa especiada. El fondo de vetiver y sándalo es seco y viril, con un carácter enérgico.",
  "fuentes": [
   "https://www.dillards.com/p/creed-viking/511111849",
   "https://bluemercury.com/collections/perfume/products/creed-viking",
   "https://www.chemistwarehouse.com.au/buy/92231/creed-viking-eau-de-parfum-100ml"
  ]
 },
 {
  "nombre": "Royal Oud",
  "marca": "Creed",
  "clave": "royal oud creed",
  "concentracion": "EDP",
  "anio": 2011,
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Gálbano",
    "normalizado": "galbano",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Angélica",
    "normalizado": "angelica",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
   "amaderado",
   "fresco-especiado",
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
  "resumen": "Un oud de estilo occidental, nada pesado, abierto con cítricos y pimienta rosa. Cedro, angélica y gálbano lo mantienen seco y verde antes de un fondo suave de sándalo y almizcle.",
  "fuentes": [
   "https://Johnlewis.com/creed-royal-oud-eau-de-parfum/p3360206",
   "https://www.libertylondon.com/uk/royal-oud-100ml-R172899006.html",
   "https://www.notino.co.uk/creed/royal-oud-eau-de-parfum-unisex/p-15683947/"
  ]
 },
 {
  "nombre": "Millésime Impérial",
  "marca": "Creed",
  "clave": "millesime imperial creed",
  "concentracion": "EDP",
  "anio": 1995,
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Sal",
    "normalizado": "sal",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "marino",
   "citrico",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un fresco salino y frutal, con cítricos dorados y un corazón de iris envuelto en brisa marina. El fondo amaderado y almizclado le da un acabado limpio y luminoso.",
  "fuentes": [
   "https://www.creedfragrances.co.uk/products/millesime-imperial",
   "https://harrods.com/en-gb/p/creed-millesime-imperial-eau-de-parfum-100ml-000000000005758688",
   "https://www.dillards.com/p/-/511113715"
  ]
 },
 {
  "nombre": "Himalaya",
  "marca": "Creed",
  "clave": "himalaya creed",
  "concentracion": "EDP",
  "anio": 2002,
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 11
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
  "resumen": "Cítricos frescos y bayas de enebro evocan aire frío de montaña. Un corazón de maderas especiadas desemboca en un fondo suave de ámbar gris, almizcle y tonka.",
  "fuentes": [
   "https://www.johnlewis.com/creed-himalaya-eau-de-parfum/p3232024",
   "https://www.harveynichols.com/creed/himalaya-eau-de-parfum-50ml-646800-153336/",
   "https://www.libertylondon.com/uk/himalaya-eau-de-parfum-50ml-000569731.html"
  ]
 },
 {
  "nombre": "Original Vetiver",
  "marca": "Creed",
  "clave": "original vetiver creed",
  "concentracion": "EDP",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Pimienta blanca",
    "normalizado": "pimienta blanca",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "CORAZON",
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
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
   "amaderado",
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
  "resumen": "Un vetiver limpio y chispeante, iluminado por cítricos y pimientas. Sin rastro de humo ni tierra, resulta fresco y elegante, ideal para el día en meses templados.",
  "fuentes": [
   "https://harryrosen.com/en/product/20011923",
   "https://m.johnlewis.com/creed-original-vetiver-eau-de-parfum/p3297668",
   "https://www.worldbrand.co.nz/products/creedoriginalvetiver100ml"
  ]
 },
 {
  "nombre": "Aventus for Her",
  "marca": "Creed",
  "clave": "aventus for her creed",
  "concentracion": "EDP",
  "anio": 2016,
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Lila",
    "normalizado": "lila",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "chipre"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Manzana verde y pimienta rosa abren paso a una rosa jugosa con lila. El fondo de pachulí y almizcle le da un perfil chipre moderno, enérgico y femenino.",
  "fuentes": [
   "https://www.parfumo.com/perfumes/creed/aventus_for_her",
   "https://www.dillards.com/p/-/511111880",
   "https://spacenk.com/uk/fragrance/personal-fragrance/fragrance/aventus-for-her-eau-de-parfum-MUK200053311.html"
  ]
 },
 {
  "nombre": "Virgin Island Water",
  "marca": "Creed",
  "clave": "virgin island water creed",
  "concentracion": "EDP",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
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
    "nombre": "Hibisco",
    "normalizado": "hibisco",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "citrico",
   "dulce",
   "floral"
  ],
  "estaciones": [
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Lima y coco evocan un cóctel caribeño junto al mar. Las flores tropicales y un fondo cremoso de tonka y almizcle blanco lo hacen soleado y desenfadado.",
  "fuentes": [
   "https://johnlewis.com/creed-virgin-island-water-eau-de-parfum/p3297675",
   "https://www.parfumo.com/Perfumes/Creed/Virgin_Island_Water",
   "https://www.libertylondon.com/uk/virgin-island-water-100ml-R172813006.html"
  ]
 },
 {
  "nombre": "Wind Flowers",
  "marca": "Creed",
  "clave": "wind flowers creed",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "FONDO",
    "orden": 9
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
  "resumen": "Un floral blanco soleado de jazmín, azahar y tuberosa con un toque jugoso de melocotón. El praliné y el iris del fondo le dan dulzura suave y un acabado empolvado.",
  "fuentes": [
   "https://www.harveynichols.com/creed/wind-flowers-eau-de-parfum-75ml-897365-90226/",
   "https://harrods.com/en-ua/p/creed-wind-flowers-eau-de-parfum-75ml-000000000007162491",
   "https://www.spacenk.com/uk/fragrance/personal-fragrance/fragrance/wind-flowers-eau-de-parfum-MUK200053324.html"
  ]
 },
 {
  "nombre": "Love in White",
  "marca": "Creed",
  "clave": "love in white creed",
  "concentracion": "EDP",
  "anio": 2005,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Arroz",
    "normalizado": "arroz",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Narciso",
    "normalizado": "narciso",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
   "floral",
   "atalcado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un floral limpio y luminoso, con un matiz de arroz e iris que evoca ropa blanca recién lavada. La vainilla y el sándalo del fondo le aportan suavidad sin restarle frescura.",
  "fuentes": [
   "https://JohnLewis.com/creed-love-in-white-eau-de-parfum/p231836082",
   "https://www.dillards.com/p/CREED-LOVE-IN-WHITE/511113754",
   "https://www.libertylondon.com/uk/love-in-white-75ml-189573.html"
  ]
 },
 {
  "nombre": "Baccarat Rouge 540",
  "marca": "Maison Francis Kurkdjian",
  "clave": "baccarat rouge 540 maison francis kurkdjian",
  "concentracion": "EXTRAIT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   },
   {
    "nombre": "Etil maltol",
    "normalizado": "etil maltol",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "ambar",
   "amaderado",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La versión extrait acentúa el lado almendrado y cálido del original. Azafrán y jazmín se funden con almendra amarga y un fondo ambarado y azucarado muy envolvente y de larga estela.",
  "fuentes": [
   "https://www.dillards.com/p/maison-francis-kurkdjian-baccarat-rouge-540-extrait-de-parfum/519043435",
   "https://www.parfumo.com/Perfumes/Maison_Francis_Kurkdjian/Baccarat_Rouge_540_Extrait_de_Parfum",
   "https://www.mecca.com/maison-francis-kurkdjian/baccarat-rouge-extrait-de-parfum-70ml-I-030120"
  ]
 },
 {
  "nombre": "Grand Soir",
  "marca": "Maison Francis Kurkdjian",
  "clave": "grand soir maison francis kurkdjian",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "ambar",
   "resinoso",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un ámbar rotundo construido sobre labdanum, con un hilo aromático de lavandín y hoja de canela. El fondo de vainilla y ámbar es cálido, resinoso y pensado para noches de invierno.",
  "fuentes": [
   "https://www.dillards.com/p/maison-francis-kurkdjian-grand-soir-eau-de-parfum/519060320",
   "https://www.brownthomas.com/grand-soir-eau-de-parfum/2001178731.html",
   "https://www.niche-beauty.com/en-us/products/maison-francis-kurkdjian-paris-grand-soir/863-075"
  ]
 },
 {
  "nombre": "Oud Satin Mood",
  "marca": "Maison Francis Kurkdjian",
  "clave": "oud satin mood maison francis kurkdjian",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "oriental",
   "floral",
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
  "resumen": "Rosa y violeta envuelven un oud suavizado por benjuí y vainilla, con una textura aterciopelada. Es opulento y dulce, de los que dejan estela en una velada.",
  "fuentes": [
   "https://harrods.com/en-gb/p/maison-francis-kurkdjian-oud-satin-mood-eau-de-parfum-70ml-000000000004846350",
   "https://www.niche-beauty.com/en-us/produkte/maison-francis-kurkdjian-paris-oud-satin-mood/863-096",
   "https://www.dillards.com/p/-/519050792"
  ]
 },
 {
  "nombre": "Gentle Fluidity Gold",
  "marca": "Maison Francis Kurkdjian",
  "clave": "gentle fluidity gold maison francis kurkdjian",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
   "almizclado",
   "ambar",
   "dulce"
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
  "resumen": "La cara cálida del dúo: comparte ingredientes con Silver pero pone el acento en los almizcles, las maderas ambarinas y la vainilla. Resulta envolvente, suave y de piel.",
  "fuentes": [
   "https://www.luckyscent.com/products/gentle-fluidity-gold-by-maison-francis-kurkdjian",
   "https://mecca.com/en-au/maison-francis-kurkdjian/gentle-fluidity-gold-eau-de-parfum-V-065126",
   "https://www.pressreader.com/indonesia/da-man/20190401/281715500979363"
  ]
 },
 {
  "nombre": "Gentle Fluidity Silver",
  "marca": "Maison Francis Kurkdjian",
  "clave": "gentle fluidity silver maison francis kurkdjian",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 5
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
  "resumen": "La cara fresca del dúo, donde dominan el enebro, la nuez moscada y el cilantro. Las maderas ambarinas y el almizcle del fondo le dan una estela limpia y vibrante.",
  "fuentes": [
   "https://mecca.com/en-nz/maison-francis-kurkdjian/gentle-fluidity-silver-eau-de-parfum-I-072404",
   "https://luckyscent.com/product/49887/gentle-fluidity-silver-by-maison-francis-kurkdjian?sku=49887_R",
   "https://www.pressreader.com/indonesia/da-man/20190401/281715500979363"
  ]
 },
 {
  "nombre": "Aqua Universalis",
  "marca": "Maison Francis Kurkdjian",
  "clave": "aqua universalis maison francis kurkdjian",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Una fragancia de limpieza absoluta: cítricos chispeantes, flores blancas aireadas y almizcles ligeros. Discreta y luminosa, funciona en cualquier momento del día.",
  "fuentes": [
   "https://www.dillards.com/p/maison-francis-kurkdjian-aqua-universalis-eau-de-toilette/519059255",
   "https://www.niche-beauty.com/en-gb/produkte/maison-francis-kurkdjian-paris-aqua-universalis/863-038"
  ]
 },
 {
  "nombre": "Aqua Celestia",
  "marca": "Maison Francis Kurkdjian",
  "clave": "aqua celestia maison francis kurkdjian",
  "concentracion": "EDT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Lima",
    "normalizado": "lima",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
    "nivel": "CORAZON",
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
   "citrico",
   "verde",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Lima y menta dan una frescura casi de cóctel, matizada por la grosella negra. La mimosa aporta un toque floral suave y el almizcle cierra con limpieza.",
  "fuentes": [
   "https://dillards.com/p/maison-francis-kurkdjian-aqua-celestia-eau-de-toilette/519059222",
   "https://premiereavenue.fr/en/products/aqua-celestia-1",
   "https://www.perfume.com/maison-francis-kurkdjian/aqua-celestia/women-perfume"
  ]
 },
 {
  "nombre": "À la Rose",
  "marca": "Maison Francis Kurkdjian",
  "clave": "a la rose maison francis kurkdjian",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Guisante de olor",
    "normalizado": "guisante de olor",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "almizclado",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una rosa fresca y femenina, rociada de cítricos y suavizada por violeta y magnolia. El fondo de almizcle y un poco de cedro la mantiene ligera y luminosa.",
  "fuentes": [
   "https://www.dillards.com/p/maison-francis-kurkdjian-a-la-rose-eau-de-parfum/519068264",
   "https://johnlewis.com/maison-francis-kurkdjian-a-la-rose-eau-de-parfum/p1923298",
   "https://www.harrods.com/en-gb/p/a-la-rose-eau-de-parfum-000000000006419764"
  ]
 },
 {
  "nombre": "Amyris Homme",
  "marca": "Maison Francis Kurkdjian",
  "clave": "amyris homme maison francis kurkdjian",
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
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Amyris",
    "normalizado": "amyris",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "amaderado",
   "citrico",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un amaderado cítrico de corte elegante: mandarina y romero abren paso a iris y azafrán. El amyris y la tonka del fondo le dan una calidez cremosa y discreta.",
  "fuentes": [
   "https://www.printemps.com/uk/en/maison-francis-kurkdjian-amyris-man-eau-de-toilette-8913857",
   "https://www.dillards.com/p/maison-francis-kurkdjian-amyris-homme-eau-de-toilette/519066310",
   "https://harrods.com/en-sg/p/maison-francis-kurkdjian-amyris-homme-eau-de-toilette-000000000006419761"
  ]
 },
 {
  "nombre": "724",
  "marca": "Maison Francis Kurkdjian",
  "clave": "724 maison francis kurkdjian",
  "concentracion": "EDP",
  "anio": null,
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Guisante de olor",
    "normalizado": "guisante de olor",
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
  "resumen": "Un floral blanco aireado y luminoso, con aldehídos y bergamota que le dan sensación de aire limpio. El fondo de sándalo y almizcle blanco lo hace suave y ponible a cualquier hora.",
  "fuentes": [
   "https://www.harveynichols.com/maison-francis-kurkdjian/724-eau-de-parfum-70ml-920994-85626/",
   "https://www.dillards.com/p/maison-francis-kurkdjian-724-eau-de-parfum/519060237",
   "https://www.parfumo.com/Perfumes/Maison_Francis_Kurkdjian/724"
  ]
 },
 {
  "nombre": "Petit Matin",
  "marca": "Maison Francis Kurkdjian",
  "clave": "petit matin maison francis kurkdjian",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Litsea cubeba",
    "normalizado": "litsea cubeba",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Espino",
    "normalizado": "espino",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "citrico",
   "floral",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una colonia de primera hora del día, con litsea, limón y azahar muy chispeantes. El espino añade un toque floral tierno y el fondo de almizcles y ambroxán prolonga la frescura.",
  "fuentes": [
   "https://www.mecca.com/en-nz/maison-francis-kurkdjian/petit-matin-eau-de-parfum-V-058094/",
   "https://www.harrods.com/en-gb/p/maison-francis-kurkdjian-petit-matin-eau-de-parfum-70ml-000000000005424777",
   "https://www.printemps.com/uk/en/maison-francis-kurkdjian-petit-matin-eau-de-parfum-7801697"
  ]
 },
 {
  "nombre": "L'Homme À la Rose",
  "marca": "Maison Francis Kurkdjian",
  "clave": "l'homme a la rose maison francis kurkdjian",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 5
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
  "resumen": "Una rosa reinterpretada en clave masculina, con pomelo jugoso y salvia aromática. Las maderas ambarinas y el labdanum le dan un fondo seco y luminoso.",
  "fuentes": [
   "https://www.dillards.com/p/maison-francis-kurkdjian-lhomme-a-la-rose-eau-de-parfum/519068275",
   "https://johnlewis.com/maison-francis-kurkdjian-lhomme-a-la-rose-eau-de-parfum/p5106665",
   "https://www.bloomingdales.com/shop/product/p?ID=4097723"
  ]
 },
 {
  "nombre": "Layton",
  "marca": "Parfums de Marly",
  "clave": "layton parfums de marly",
  "concentracion": "EDP",
  "anio": null,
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   "aromatico",
   "dulce",
   "calido-especiado",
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
  "resumen": "Manzana y lavanda abren un aromático cálido que pronto se vuelve dulce y especiado. La vainilla, la pimienta y el guayaco del fondo le dan una estela potente, muy de otoño e invierno.",
  "fuentes": [
   "https://parfums-de-marly.com/products/layton",
   "https://www.spacenk.com/uk/fragrance/personal-fragrance/fragrance/layton-eau-de-parfum-UK200058320.html",
   "https://escentual.com/products/parfums-de-marly-layton-eau-de-parfum-spray"
  ]
 },
 {
  "nombre": "Herod",
  "marca": "Parfums de Marly",
  "clave": "herod parfums de marly",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
   "tabaco",
   "calido-especiado",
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
  "resumen": "Hoja de tabaco y canela forman el núcleo de este perfume cálido y especiado. El incienso y el osmanthus añaden matices, y la vainilla del fondo lo vuelve meloso y envolvente.",
  "fuentes": [
   "https://parfums-de-marly.com/perfumes/men/herod"
  ]
 },
 {
  "nombre": "Pegasus",
  "marca": "Parfums de Marly",
  "clave": "pegasus parfums de marly",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "dulce",
   "aromatico",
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
  "resumen": "Almendra amarga y heliotropo dan a este aromático un carácter cremoso y algo gourmand. La lavanda lo aligera y el fondo de vainilla y sándalo lo hace muy envolvente.",
  "fuentes": [
   "https://parfums-de-marly.com/perfumes/men/pegasus",
   "https://www.parfumo.com/Perfumes/Parfums_de_Marly/Pegasus",
   "https://www.spacenk.com/uk/fragrance/personal-fragrance/fragrance/pegasus-eau-de-parfum-UK200058332.html"
  ]
 },
 {
  "nombre": "Delina",
  "marca": "Parfums de Marly",
  "clave": "delina parfums de marly",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una rosa turca jugosa y moderna, avivada por ruibarbo y lichi. El fondo de cashmeran y almizcle le da suavidad y una estela envolvente y femenina.",
  "fuentes": [
   "https://parfums-de-marly.com/products/delina",
   "https://us.parfums-de-marly.com/products/delina"
  ]
 },
 {
  "nombre": "Delina Exclusif",
  "marca": "Parfums de Marly",
  "clave": "delina exclusif parfums de marly",
  "concentracion": "PARFUM",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Versión más densa y oscura de Delina, con la rosa rodeada de pera y lichi y un hilo de incienso. La vainilla y el almizcle del fondo la hacen opulenta y nocturna.",
  "fuentes": [
   "https://us.parfums-de-marly.com/products/delina-exclusif",
   "https://www.parfumo.com/Perfumes/Parfums_de_Marly/Delina_Exclusif",
   "https://JohnLewis.com/parfums-de-marly-delina-exclusif-parfum/p110425902"
  ]
 },
 {
  "nombre": "Sedley",
  "marca": "Parfums de Marly",
  "clave": "sedley parfums de marly",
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
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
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
    "nombre": "Pino",
    "normalizado": "pino",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
   "fresco",
   "aromatico",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Hierbabuena y bergamota sobre un fondo acuático para una frescura muy verde y limpia. Lavanda, geranio y pino aportan un toque aromático, y el fondo amaderado lo asienta.",
  "fuentes": [
   "https://parfums-de-marly.com/perfumes/men/sedley",
   "https://www.spacenk.com/uk/fragrance/personal-fragrance/fragrance/sedley-eau-de-parfum-UK200058322.html",
   "https://www.dillards.com/p/parfums-de-marly-sedley-eau-de-parfum/513057369"
  ]
 },
 {
  "nombre": "Percival",
  "marca": "Parfums de Marly",
  "clave": "percival parfums de marly",
  "concentracion": "EDP",
  "anio": 2018,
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Abeto balsámico",
    "normalizado": "abeto balsamico",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Notas especiadas",
    "normalizado": "notas especiadas",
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
  "resumen": "Un aromático fresco y versátil: cítricos y pimienta rosa sobre lavanda y cardamomo. El abeto balsámico y la tonka del fondo le dan un acabado suave y limpio.",
  "fuentes": [
   "https://uk.parfums-de-marly.com/products/percival",
   "https://johnlewis.com/parfums-de-marly-percival-eau-de-parfum/p110425904",
   "https://www.spacenk.com/uk/fragrance/personal-fragrance/fragrance/percival-eau-de-parfum-UK200058337.html"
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
