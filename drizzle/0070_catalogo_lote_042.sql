-- Catalogo precargado: lote-042 (45 fichas).
-- Generado con `npm run catalogo -- lote-042` a partir de datos/catalogo/lote-042.json.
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
  "nombre": "Acqua di Giò Elixir",
  "marca": "Giorgio Armani",
  "clave": "acqua di gio elixir giorgio armani",
  "concentracion": "PARFUM",
  "anio": 2025,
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "marino",
   "amaderado",
   "cuero",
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
  "resumen": "El Acqua di Giò más oscuro: el mar sigue ahí, pero apoyado en cuero y pachulí. La hoja de violeta le da un verdor metálico que lo aleja del frescor fácil. Aguanta la noche y el frío mejor que sus hermanos.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Giorgio_Armani/acqua-di-gio-elixir/reviews/455473",
   "https://www.tendance-parfums.com/en/acqua-di-gio-elixir-parfum-armani.html",
   "https://www.scento.com/fr/perfume-database/perfumes/armani-acqua-di-gio-elixir"
  ]
 },
 {
  "nombre": "In Love With You",
  "marca": "Giorgio Armani",
  "clave": "in love with you giorgio armani",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Cereza negra",
    "normalizado": "cereza negra",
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
    "nombre": "Davana",
    "normalizado": "davana",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "floral",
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
  "resumen": "La pareja femenina de Stronger With You, montada sobre una cereza negra jugosa. El jazmín la mantiene floral y el pachulí con vainilla le da cuerpo. Dulce y coqueta, para tardes y salidas.",
  "fuentes": [
   "https://nstperfume.com/2018/12/26/giorgio-armani-in-love-with-you-stronger-with-you-intensely-new-fragrances/",
   "https://www.lookfantastic.com/emporio-armani-in-love-with-you-eau-de-parfum-various-sizes/12020412.html",
   "https://www.notino.fr/armani/emporio-in-love-with-you-eau-de-parfum-pour-femme/"
  ]
 },
 {
  "nombre": "Stronger With You Tobacco",
  "marca": "Giorgio Armani",
  "clave": "stronger with you tobacco giorgio armani",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Castaña",
    "normalizado": "castana",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Chile",
    "normalizado": "chile",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "tabaco",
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
  "resumen": "La castaña dulce de la familia se cruza con un tabaco especiado y un punto picante. La vainilla y el benjuí redondean un fondo denso, casi de sobremesa. Muy de invierno y de noche.",
  "fuentes": [
   "https://moodnose.com/perfume/giorgio-armani-emporio-armani-stronger-with-you-tobacco-giorgio-armani-2024",
   "https://www.maxaroma.com/fragrance/unisex/emporio-armani-stronger-with-you-tobacco/pid/34451/4",
   "https://niceonesa.com/en/emporio-armani-stronger-with-you-tobacc-eau-de-parfum-n26740"
  ]
 },
 {
  "nombre": "Stronger With You Sandalwood",
  "marca": "Giorgio Armani",
  "clave": "stronger with you sandalwood giorgio armani",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Castaña",
    "normalizado": "castana",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "amaderado",
   "calido-especiado",
   "dulce",
   "fougere"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Edición centrada en el sándalo, cremoso y menos azucarado que el Stronger With You habitual. El azafrán abre con un toque de piel y la castaña conserva el parecido familiar. Cálido sin empalagar.",
  "fuentes": [
   "https://nstperfume.com/2025/02/05/giorgio-armani-stronger-with-you-sandalwood-new-fragrance/",
   "https://www.lookfantastic.com/p/emporio-armani-stronger-with-you-sandalwood-eau-de-parfum-100ml/16031770/",
   "https://scentverdict.com/perfume/giorgio-armani-emporio-armani-stronger-with-you-sandalwood-eau-de-parfum"
  ]
 },
 {
  "nombre": "My Way Nectar",
  "marca": "Giorgio Armani",
  "clave": "my way nectar giorgio armani",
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
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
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
   "afrutado",
   "dulce",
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
  "resumen": "My Way en versión frutal: pera jugosa con la acidez del ruibarbo sobre la tuberosa de siempre. La vainilla y el almizcle la dejan suave y limpia. Alegre y fácil para el día a día.",
  "fuentes": [
   "https://www.next.co.uk/style/su449238/af1757",
   "https://johnlewis.com/giorgio-armani-my-way-eau-de-parfum-nectar/p111836506",
   "https://nstperfume.com/2023/12/29/giorgio-armani-my-way-nectar-new-perfume/"
  ]
 },
 {
  "nombre": "My Way Ylang",
  "marca": "Giorgio Armani",
  "clave": "my way ylang giorgio armani",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Mango",
    "normalizado": "mango",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
  "resumen": "El lado vacacional de My Way, con mango y coco alrededor de un ylang-ylang solar. La vainilla lo hace cremoso y el cedro evita que se quede en postre. Pide sol y buen tiempo.",
  "fuentes": [
   "https://nstperfume.com/2024/12/13/giorgio-armani-my-way-ylang-new-perfume",
   "https://www.scento.com/perfumes/my-way-ylang-giorgio-armani.md",
   "https://www.sephora.com/product/my-way-ylang-eau-de-parfum-P515149"
  ]
 },
 {
  "nombre": "My Way Floral",
  "marca": "Giorgio Armani",
  "clave": "my way floral giorgio armani",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
  "resumen": "Más luminoso y ligero que el My Way original, con el azahar y el neroli por delante de la tuberosa. La mandarina le da chispa y el almizcle lo deja con aire de limpio. Muy cómodo en primavera.",
  "fuentes": [
   "https://www.johnlewis.com/giorgio-armani-my-way-floral-eau-de-parfum/p109073562",
   "https://www.lookfantastic.com/p/giorgio-armani-my-way-floral-eau-de-parfum-floral-50ml/13760624/"
  ]
 },
 {
  "nombre": "Armani Code Elixir",
  "marca": "Giorgio Armani",
  "clave": "armani code elixir giorgio armani",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Licor",
    "normalizado": "licor",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "cuero",
   "ambar",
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
  "resumen": "Code en clave licorosa: la mandarina dura poco y enseguida mandan un cuero ahumado y una nota de licor. El haba tonka tostada lo cierra dulce y envolvente. Nocturno y seductor.",
  "fuentes": [
   "https://www.theperfumeshop.com/armani/code-elixir/eau-de-parfum-spray/p/74010EDPJU",
   "https://www.parfumo.com/Perfumes/Giorgio_Armani/code-elixir"
  ]
 },
 {
  "nombre": "Armani Code",
  "marca": "Giorgio Armani",
  "clave": "armani code giorgio armani",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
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
  "resumen": "Una lectura sobria de Code, con mandarina verde y nuez moscada sobre el haba tonka de la casa. Va al grano, sin el iris del Parfum ni el tabaco del agua de tocador. Vale igual para la oficina que para cenar.",
  "fuentes": [
   "https://www.scento.com/perfumes/armani-code-eau-de-parfum-2024-giorgio-armani.md",
   "https://www.fragrancesline.com/collections/masculine/products/giorgio-armani-armani-code-eau-de-parfum-sample",
   "https://www.parfumo.com/Perfumes/Giorgio_Armani/armani-code-2024-eau-de-parfum/reviews/691085"
  ]
 },
 {
  "nombre": "Emporio Armani Diamonds",
  "marca": "Giorgio Armani",
  "clave": "emporio armani diamonds giorgio armani",
  "concentracion": "EDP",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "dulce",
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
  "resumen": "Rosa bañada en frambuesa y lichi, un clásico de los afrutados de los dos mil. El pachulí y la vainilla le dan un poso ambarado que la hace más de tarde que de playa. Femenina y con buena presencia.",
  "fuentes": [
   "https://www.osmoz.com/perfumes/armani/651/emporio-armani-diamonds",
   "https://eu.lookfantastic.com/p/armani-diamonds-eau-de-parfum-100ml/10165513/",
   "https://www.notino.co.uk/armani/emporio-diamonds-eau-de-parfum-for-women/"
  ]
 },
 {
  "nombre": "Sì",
  "marca": "Giorgio Armani",
  "clave": "si giorgio armani",
  "concentracion": "EDT",
  "anio": 2015,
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
  "resumen": "La grosella de Sì servida como un sorbete, con pera y mandarina que la refrescan. La rosa y la fresia son aquí más transparentes y el fondo pesa menos que en el agua de perfume. Buena opción para el calor.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Giorgio_Armani/Si_Eau_de_Toilette",
   "https://www.johnlewis.com/giorgio-armani-si-eau-de-toilette/p1897125",
   "https://www.lookfantastic.com/p/armani-si-eau-de-toilette-50ml/11210534"
  ]
 },
 {
  "nombre": "Bright Crystal",
  "marca": "Versace",
  "clave": "bright crystal versace",
  "concentracion": "PARFUM",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Yuzu",
    "normalizado": "yuzu",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Granada",
    "normalizado": "granada",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Loto",
    "normalizado": "loto",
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
    "nombre": "Caoba",
    "normalizado": "caoba",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "almizclado",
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
  "resumen": "El Bright Crystal de siempre con frutos rojos caramelizados y un fondo de maderas ambaradas más hondo. La peonía y el loto siguen en el centro, limpios y rosados. Dura más y admite también la noche.",
  "fuentes": [
   "https://escentual.com/products/versace-bright-crystal-parfum-spray-50ml",
   "https://pay.thefragranceshop.co.uk/versace/bright-crystal/parfum-spray/p/67850",
   "https://www.theperfumeshop.com/versace/bright-crystal/parfum-spray/p/1297023"
  ]
 },
 {
  "nombre": "Eros pour Femme",
  "marca": "Versace",
  "clave": "eros pour femme versace",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Grosella blanca",
    "normalizado": "grosella blanca",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "floral",
   "citrico",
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
  "resumen": "Versión veraniega de Eros pour Femme, con frambuesa y limón sobre una brisa ligeramente marina. Las flores blancas van aireadas y el fondo es de almizcle limpio. Más informal que el agua de perfume.",
  "fuentes": [
   "https://www.versace.com/mc/en/eros-pour-femme-edt-50-ml/R750130-R050MLS.html",
   "https://escentual.com/products/versace-eros-pour-femme-eau-de-toilette-spray",
   "https://www.tendance-parfums.com/en/marque/versace/parfum-femme/eros-femme"
  ]
 },
 {
  "nombre": "Blue Jeans",
  "marca": "Versace",
  "clave": "blue jeans versace",
  "concentracion": "EDT",
  "anio": 1994,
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
    "nombre": "Anís",
    "normalizado": "anis",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 18
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "atalcado",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Icono noventero dentro de su lata azul, entre barbería y polvos de talco. Lavanda y anís abren frescos, y la vainilla con haba tonka lo vuelve suave y dulzón. Informal, nostálgico y muy barato.",
  "fuentes": [
   "https://www.tendance-parfums.com/en/marque/versace/parfums-homme/blue-jeans",
   "https://moodnose.com/perfume/versace-blue-jeans-versace-1994",
   "https://vivir.com/article/versace-blue-jeans-edt"
  ]
 },
 {
  "nombre": "Light Blue",
  "marca": "Dolce&Gabbana",
  "clave": "light blue dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "citrico",
   "floral",
   "amaderado",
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
  "resumen": "Light Blue cambia la manzana y el cedro por un frangipani cremoso y solar. El limón siciliano mantiene la apertura reconocible y las maderas ambaradas le dan más duración. Verano, pero también de noche.",
  "fuentes": [
   "https://www.theperfumeshop.com/dolce-gabbana/light-blue/eau-de-parfum-spray/p/12650EDPJU",
   "https://www.lookfantastic.com/p/dolce-gabbana-light-blue-eau-de-parfum-50ml/17752637",
   "https://scentadvice.com/light-blue-edp-2026-dolce-gabbana/"
  ]
 },
 {
  "nombre": "Light Blue pour Homme",
  "marca": "Dolce&Gabbana",
  "clave": "light blue pour homme dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "aromatico",
   "marino",
   "amaderado",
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
  "resumen": "Mandarina amarilla y un ciprés con sal marina en pocas pinceladas. El cedro del fondo lo hace más firme y seco que el agua de tocador. Mediterráneo y muy versátil con buen tiempo.",
  "fuentes": [
   "https://www.theperfumeshop.com/dolce-gabbana/light-blue-pour-homme/eau-de-parfum-spray/p/71710EDPJU",
   "https://www.parfumo.com/Perfumes/Dolce_Gabbana/light-blue-pour-homme-eau-de-parfum",
   "https://www.dillards.com/p/dolce--gabbana-mens-light-blue-pour-homme-eau-de-parfum/521574375"
  ]
 },
 {
  "nombre": "Light Blue Forever",
  "marca": "Dolce&Gabbana",
  "clave": "light blue forever dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2021,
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
  "resumen": "Limón y manzana verde como en el original, pero con azahar y flores blancas en el corazón. El cashmeran lo deja más mullido y persistente. Fresco, limpio y luminoso.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dolce_Gabbana/light-blue-forever",
   "https://www.lookfantastic.com/p/dolce-gabbana-light-blue-forever-eau-de-parfum-50ml/12876147",
   "https://nstperfume.com/2021/04/07/dolce-gabbana-light-blue-forever-new-fragrances/"
  ]
 },
 {
  "nombre": "Light Blue Forever pour Homme",
  "marca": "Dolce&Gabbana",
  "clave": "light blue forever pour homme dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2021,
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Notas ozónicas",
    "normalizado": "notas ozonicas",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "citrico",
   "fresco",
   "amaderado",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Pomelo amargo y vibrante con el verdor de la hoja de violeta y un aire ozónico. El vetiver y el almizcle blanco lo mantienen seco y pulcro. De los masculinos de verano más fáciles de llevar.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/Dolce_Gabbana/light-blue-pour-homme-forever",
   "https://makeup.uk/product/572514/",
   "https://scentadvice.com/light-blue-pour-homme-forever-2021-dolce-gabbana/"
  ]
 },
 {
  "nombre": "Light Blue Capri in Love pour Homme",
  "marca": "Dolce&Gabbana",
  "clave": "light blue capri in love pour homme dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "afrutado",
   "especiado",
   "amaderado",
   "verde"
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
  "resumen": "Se aparta de los cítricos de la línea y apuesta por un higo verde y carnoso. La pimienta negra lo despierta al principio y el pachulí le da un fondo terroso. Estival, pero con más carácter que el clásico.",
  "fuentes": [
   "https://www.lookfantastic.com/p/dolce-gabbana-light-blue-capri-in-love-pour-homme-eau-de-parfum-50ml/16507658/?rctxt=fbt",
   "https://www.ulta.com/p/light-blue-capri-in-love-pour-homme-eau-de-parfum-pimprod2051155",
   "https://www.harrods.com/en-gb/p/dolceandgabbana-light-blue-capri-in-love-pour-homme-eau-de-parfum-100ml-0000000000078107",
   "https://world.dolcegabbana.com/beauty/dolce-gabbana-light-blue-vittoria-ceretti-theo-james-fragrances-man-woman-2025"
  ]
 },
 {
  "nombre": "K by Dolce&Gabbana Intense",
  "marca": "Dolce&Gabbana",
  "clave": "k by dolce&gabbana intense dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "especiado",
   "cuero",
   "amaderado",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Tres trazos bien marcados: azafrán, higo cremoso y cuero. Conserva la leche de higo del K, pero lo lleva a un terreno más oscuro y nocturno. Para cuando el agua de tocador se queda corta.",
  "fuentes": [
   "https://dolcegabbana.com/en-gb/beauty/perfumes-for-him/k-by-dolceandgabbana/k-by-dolceandgabbana-eau-de-parfum-intense--",
   "https://www.parfumo.com/Perfumes/Dolce_Gabbana/k-eau-de-parfum-intense",
   "https://www.sephora.com/product/dolce-gabbana-k-eau-de-parfum-intense-P513981"
  ]
 },
 {
  "nombre": "K by Dolce&Gabbana",
  "marca": "Dolce&Gabbana",
  "clave": "k by dolce&gabbana dolce&gabbana",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Regaliz",
    "normalizado": "regaliz",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "amaderado",
   "dulce",
   "calido-especiado",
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
  "resumen": "El K más goloso: una salida de regaliz que da paso a un higo caramelizado. El sándalo lo suaviza y le quita estridencia. Dulce, cálido y pensado para el frío.",
  "fuentes": [
   "https://www.dillards.com/p/dolce--gabbana-k-by-dolce--gabbana-parfum/519770781",
   "https://www.sephora.com/product/k-parfum-P515881",
   "https://theperfumeshop.com/dolce-gabbana/k-parfum/parfum-spray/p/61730PRFJU"
  ]
 },
 {
  "nombre": "The One for Men",
  "marca": "Dolce&Gabbana",
  "clave": "the one for men dolce&gabbana",
  "concentracion": "PARFUM",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "ambar",
   "tabaco",
   "calido-especiado",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "The One reducido a lo esencial: pimienta y naranja roja, labdanum y tabaco. Es más espeso y resinoso que las versiones anteriores, con menos jengibre y cardamomo a la vista. Elegante para noches de frío.",
  "fuentes": [
   "https://www.lookfantastic.com/p/dolce-gabbana-the-one-for-men-parfum-50ml/17632147",
   "https://www.ulta.com/p/one-men-parfum-pimprod2057234",
   "https://world.dolcegabbana.com/beauty/dolce-gabbana-the-one-campaign-beauty-fragrances-madonna-alberto-guerra-2026",
   "https://www.fashionsnap.com/article/2026-01-05/dolgabba-theone/"
  ]
 },
 {
  "nombre": "Pour Femme",
  "marca": "Dolce&Gabbana",
  "clave": "pour femme dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "gourmand",
   "atalcado"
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
  "resumen": "Azahar y jazmín envueltos en nube de azúcar, con una frambuesa breve al principio. El heliotropo y la vainilla lo vuelven empolvado y acogedor. Dulce, pero con porte de perfume clásico.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dolce_Gabbana/Dolce__Gabbana_pour_Femme",
   "https://escentual.com/products/dolce-gabbana-pour-femme-eau-de-parfum-spray",
   "https://boisdejasmin.com/2013/01/dolce-gabbana-pour-femme-2012-perfume-review.html"
  ]
 },
 {
  "nombre": "Boss Bottled Triumph Elixir",
  "marca": "Hugo Boss",
  "clave": "boss bottled triumph elixir hugo boss",
  "concentracion": "PARFUM",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "amaderado",
   "verde",
   "ambar",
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
  "resumen": "Un Bottled sin manzana: hoja de violeta verde y metálica sobre vetiver y pachulí. Resulta terroso, seco y más serio que el Elixir del que parte. Encaja con traje y con el tiempo fresco.",
  "fuentes": [
   "https://nstperfume.com/2024/03/29/boss-bottled-triumph-elixir-by-hugo-boss-new-fragrance",
   "https://www.notino.co.uk/hugo-boss/boss-bottled-triumph-elixir-eau-de-parfumintense-for-men/",
   "https://www.sephora.fr/p/boss-bottled-triumph-elixir---parfum-intense-720629.html"
  ]
 },
 {
  "nombre": "Boss Bottled Pacific",
  "marca": "Hugo Boss",
  "clave": "boss bottled pacific hugo boss",
  "concentracion": "EDT",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   "fresco",
   "citrico",
   "amaderado",
   "marino"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Bottled de vacaciones, con limón salado y un coco discreto junto al ciprés. El sándalo lo hace cremoso sin caer en la crema solar. Relajado y claramente de verano.",
  "fuentes": [
   "https://makeup.uk/product/732785/",
   "https://www.parfumo.com/Perfumes/Hugo_Boss/boss-bottled-pacific",
   "https://sofia.shopdutyfree.com/172/hugo-boss-bottled-pacific-for-men-100ml-eau-de-toilette-spray"
  ]
 },
 {
  "nombre": "Boss Bottled Unlimited",
  "marca": "Hugo Boss",
  "clave": "boss bottled unlimited hugo boss",
  "concentracion": "EDT",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "fresco",
   "aromatico",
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
  "resumen": "Menta fría y hoja de violeta con una piña dulce en el centro. La canela recuerda al Bottled clásico, pero todo es más deportivo y ligero. Bueno para el gimnasio, el calor y el diario.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/Hugo_Boss/Boss_Bottled_Unlimited",
   "https://www.selfridges.com/SA/en/cat/boss-boss-bottled-unlimited-eau-de-toilette-100ml_207-76001415-0737052766775/",
   "https://www.lookfantastic.com/p/hugo-boss-bottled-unlimited-eau-de-toilette-200ml/14581340/"
  ]
 },
 {
  "nombre": "The Scent Absolute",
  "marca": "Hugo Boss",
  "clave": "the scent absolute hugo boss",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Maninka",
    "normalizado": "maninka",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Raíz de mondia",
    "normalizado": "raiz de mondia",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "especiado",
   "dulce",
   "amaderado",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La fruta maninka de The Scent gana densidad con la raíz de mondia, de matiz dulce y terroso. El jengibre pica al principio y el vetiver seca el final. Una versión de cita, más grave que la original.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Hugo_Boss/the-scent-absolute",
   "https://theperfumeshop.com/hugo-boss/boss-the-scent-absolute/eau-de-parfum-spray/p/75060EDPJU",
   "https://id.fashionnetwork.com/news/A-couple-of-new-sensual-fragrances-make-their-debut-at-hugo-boss,1135161.html"
  ]
 },
 {
  "nombre": "The Scent Magnetic",
  "marca": "Hugo Boss",
  "clave": "the scent magnetic hugo boss",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Maninka",
    "normalizado": "maninka",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Trigo",
    "normalizado": "trigo",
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
   "ambar",
   "afrutado",
   "dulce",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Fruta maninka y vainilla oscura unidas por un absoluto de salvado, tostado y casi de pan. Es la versión más cálida y cercana de The Scent. Dulce sin exceso y de distancias cortas.",
  "fuentes": [
   "https://johnlewis.com/hugo-boss-boss-the-scent-magnetic-for-him-eau-de-parfum/p109880793",
   "https://www.theperfumeshop.com/hugo-boss/boss-the-scent-magnetic-for-him/eau-de-parfum-spray/p/61980EDPJU",
   "https://www.lookfantastic.com/p/hugo-boss-boss-the-scent-magnetic-eau-de-parfum-for-men-100ml/14231753"
  ]
 },
 {
  "nombre": "Boss Alive Intense",
  "marca": "Hugo Boss",
  "clave": "boss alive intense hugo boss",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "afrutado",
   "ambar",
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
  "resumen": "Frambuesa madura apoyada en vetiver, una pareja poco común en un femenino comercial. El benjuí la cierra cálida y balsámica. Más adulta y nocturna que la Alive original.",
  "fuentes": [
   "https://www.hugoboss.com/boss-alive-intense-eau-de-parfum-50ml/hbeu58103571.html",
   "https://m.johnlewis.com/hugo-boss-boss-alive-intense-eau-de-parfum/p6259402",
   "https://scentverdict.com/perfume/hugo-boss-boss-alive-intense-eau-de-parfum"
  ]
 },
 {
  "nombre": "Boss Orange",
  "marca": "Hugo Boss",
  "clave": "boss orange hugo boss",
  "concentracion": "EDT",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
    "nombre": "Madera de olivo",
    "normalizado": "madera de olivo",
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
   "afrutado",
   "floral",
   "dulce",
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
  "resumen": "Manzana roja y azahar sobre un fondo de vainilla con madera de olivo. Sencillo, dulce y luminoso, de los que se ponen sin pensar. Un femenino de diario con recuerdo de finales de los dos mil.",
  "fuentes": [
   "https://nstperfume.com/2009/04/30/boss-orange-by-hugo-boss-new-fragrance/",
   "https://www.tendance-parfums.com/en/marque/hugo-boss/parfum-femme/boss-orange",
   "https://www.notino.co.uk/hugo-boss/boss-orange-eau-de-toilette-for-women/"
  ]
 },
 {
  "nombre": "L.12.12 Blanc",
  "marca": "Lacoste",
  "clave": "l.12.12 blanc lacoste",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Caviar de lima",
    "normalizado": "caviar de lima",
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
    "nombre": "Pino",
    "normalizado": "pino",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Eucalipto",
    "normalizado": "eucalipto",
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
    "nombre": "Abeto",
    "normalizado": "abeto",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "aromatico",
   "amaderado",
   "verde",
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
  "resumen": "El polo blanco se va al bosque: pino y eucalipto donde antes había tuberosa y ante. La lima caviar da una acidez limpia y el abeto cierra resinoso. Fresco, verde y muy masculino.",
  "fuentes": [
   "https://www.lacoste.com/us/lacoste/men/accessories/fragrance/LC002A01.html",
   "https://www.dillards.com/p/lacoste--l.12.12-blanc-eau-de-parfum-natural-spray/512218789",
   "https://makeup.uk/product/591592/"
  ]
 },
 {
  "nombre": "L.12.12 Rose",
  "marca": "Lacoste",
  "clave": "l.12.12 rose lacoste",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "fresco",
   "almizclado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Rosa deportiva, aireada con menta y mandarina verde. El almizcle le da olor a algodón limpio y el ambroxán la prolonga. Informal, de zapatillas blancas y buen tiempo.",
  "fuentes": [
   "https://lacoste.com/gb/lacoste/women/accessories/fragrance/LC007A02.html",
   "https://nstperfume.com/2022/03/28/lacoste-l-12-12-rose-l-12-12-rose-eau-fraiche-new-fragrances/",
   "https://escentual.com/products/lacoste-l-12-12-rose-eau-de-parfum-spray"
  ]
 },
 {
  "nombre": "L'Homme",
  "marca": "Lacoste",
  "clave": "l'homme lacoste",
  "concentracion": "EDT",
  "anio": 2017,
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
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Membrillo",
    "normalizado": "membrillo",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
   "amaderado",
   "especiado",
   "citrico",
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
  "resumen": "Mandarina y ruibarbo ácidos con pimienta y jengibre detrás. El cedro con una vainilla discreta lo deja limpio y templado. Deportivo pero apto para vestir.",
  "fuentes": [
   "https://www.tendance-parfums.com/en/marque/lacoste/parfum-homme/l-homme-lacoste",
   "https://lacoste.com/us/fragrance/lhomme-lacoste.html",
   "https://www.lookfantastic.com/p/lacoste-l-homme-eau-de-toilette-150ml/11903243/"
  ]
 },
 {
  "nombre": "Original",
  "marca": "Lacoste",
  "clave": "original lacoste",
  "concentracion": "PARFUM",
  "anio": 2025,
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "fougere",
   "especiado",
   "amaderado",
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
  "resumen": "El Original se vuelve más grave con incienso entre la lavanda y un fondo de pachulí. El jengibre y el cardamomo animan una salida especiada. Más de otoño y de noche que el agua de perfume.",
  "fuentes": [
   "https://www.brownthomas.com/beauty/fragrance/men/original-parfum/2001224993.html",
   "https://escentual.com/products/lacoste-original-parfum",
   "https://www.parfumo.com/Perfumes/Lacoste/lacoste-original-parfum"
  ]
 },
 {
  "nombre": "Euphoria Men Intense",
  "marca": "Calvin Klein",
  "clave": "euphoria men intense calvin klein",
  "concentracion": "EDT",
  "anio": 2008,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Sudachi",
    "normalizado": "sudachi",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "especiado",
   "amaderado",
   "resinoso",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Más oscuro que Euphoria Men, con mirra, labdanum y pachulí donde aquel ponía ante. La salida de jengibre y pimienta conserva algo de frescor. Un nocturno potente a precio contenido.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Calvin_Klein/Euphoria_Men_Intense_Eau_de_Toilette",
   "https://www.notino.co.uk/calvin-klein/euphoria-men-intense-eau-de-toilette-for-men/",
   "https://klinq.com/en/calvin-klein-euphoria-intense-edt.html"
  ]
 },
 {
  "nombre": "Euphoria Solar Elixir",
  "marca": "Calvin Klein",
  "clave": "euphoria solar elixir calvin klein",
  "concentracion": "PARFUM",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Mango",
    "normalizado": "mango",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "floral",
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
  "resumen": "La orquídea de Euphoria al sol, precedida por un mango maduro. La vainilla lo hace cremoso y el cedro pone la estructura. Dulce, tropical y de rastro generoso.",
  "fuentes": [
   "https://www.theperfumeshop.com/calvin-klein/euphoria-solar-elixir/parfum-spray/p/17240PRFJU",
   "https://www.whowhatwear.com/beauty/fragrance/calvin-klein-euphoria-elixirs"
  ]
 },
 {
  "nombre": "Defy",
  "marca": "Calvin Klein",
  "clave": "defy calvin klein",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "cuero",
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
  "resumen": "Cambia la lavanda del agua de tocador por un cuero liso y seco. La mandarina con pimienta abre con energía y el vetiver lo deja terroso y formal. Sobrio y con más aplomo.",
  "fuentes": [
   "https://escentual.com/blog/2022/08/12/calvin-klein-defy-eau-de-parfum-review",
   "https://www.johnlewis.com/calvin-klein-defy-eau-de-parfum/p109155029",
   "https://scentverdict.com/perfume/calvin-klein-defy-eau-de-parfum"
  ]
 },
 {
  "nombre": "Eternity for Men",
  "marca": "Calvin Klein",
  "clave": "eternity for men calvin klein",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas ozónicas",
    "normalizado": "notas ozonicas",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Cipriol",
    "normalizado": "cipriol",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "aromatico",
   "fougere",
   "amaderado",
   "fresco"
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
  "resumen": "Helecho moderno, con salvia y pomelo sobre un aire ozónico muy limpio. El ante y el iris del fondo lo alejan del jabón del agua de tocador clásica. Formal y versátil.",
  "fuentes": [
   "https://www.calvinklein.us/en/eternity-for-men-eau-de-parfum/LX000725.html",
   "https://www.parfumo.com/Perfumes/Calvin_Klein/eternity-for-men-eau-de-parfum",
   "https://www.ulta.com/p/eternity-men-eau-de-parfum-pimprod2008939"
  ]
 },
 {
  "nombre": "CK IN2U Her",
  "marca": "Calvin Klein",
  "clave": "ck in2u her calvin klein",
  "concentracion": "EDT",
  "anio": 2007,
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
    "nombre": "Hoja de grosella",
    "normalizado": "hoja de grosella",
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
    "nombre": "Cactus",
    "normalizado": "cactus",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "dulce",
   "citrico",
   "ambar",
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
  "resumen": "Pomelo rosa chispeante que cae pronto en una orquídea azucarada. El ámbar y la vainilla lo vuelven dulce y sencillo, muy de su época. Juvenil, informal y económico.",
  "fuentes": [
   "https://nstperfume.com/2007/03/06/calvin-klein-ck-in2u-new-fragrances/",
   "https://escentual.com/products/calvin-klein-ckin2u-her-eau-de-toilette-spray",
   "https://www.parfumo.com/Perfumes/Calvin_Klein/CK_In_2U_Her"
  ]
 },
 {
  "nombre": "Polo Red",
  "marca": "Ralph Lauren",
  "clave": "polo red ralph lauren",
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
    "nombre": "Naranja sanguina",
    "normalizado": "naranja sanguina",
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
    "nombre": "Absenta",
    "normalizado": "absenta",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "ambar",
   "amaderado",
   "aromatico",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Polo Red deja el arándano y el café y se vuelve más elegante, con absenta e iris en el centro. La naranja sanguina pone el toque rojo y el opopónaco calienta el fondo. Buen compañero de otoño.",
  "fuentes": [
   "https://www.ralphlauren.com/men-accessories-fragrance/polo-red-parfum/650800.html",
   "https://www.dillards.com/p/ralph-lauren-polo-red-parfum-refillable-spray/516504715",
   "https://www.scento.com/perfumes/polo-red-parfum-ralph-lauren.md"
  ]
 },
 {
  "nombre": "Ralph's Club",
  "marca": "Ralph Lauren",
  "clave": "ralph's club ralph lauren",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "fougere",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El Club con más madera y un cardamomo que especia la manzana de salida. La lavanda y la salvia sostienen su perfil de fougère de esmoquin. Suave, pulido y muy de noche de ciudad.",
  "fuentes": [
   "https://www.theperfumeshop.com/ralph-lauren/ralphs-club-parfum/parfum-spray/p/74420PRFJU",
   "https://johnlewis.com/ralph-lauren-ralph-s-club-parfum-by-ralph-lauren/p109263993",
   "https://www.parfumo.com/Perfumes/Ralph_Lauren/ralph-s-club-parfum"
  ]
 },
 {
  "nombre": "Ralph's Club New York",
  "marca": "Ralph Lauren",
  "clave": "ralph's club new york ralph lauren",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Abeto",
    "normalizado": "abeto",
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
   "aromatico",
   "verde",
   "amaderado",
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
  "resumen": "Grosella y hojas verdes dan al Club una entrada más viva y ácida. El sándalo con musgo y abeto recuerda a un paseo por el parque, y la vainilla lo suaviza. Moderno y versátil.",
  "fuentes": [
   "https://www.theperfumeshop.com/ralph-lauren/ralphs-club-new-york/eau-de-parfum-spray/p/74440EDPJU",
   "https://www.ralphlauren.com/100080766.html",
   "https://www.dillards.com/p/ralph-lauren-ralphs-club-new-york-eau-de-parfum/520669232"
  ]
 },
 {
  "nombre": "Cool Water",
  "marca": "Davidoff",
  "clave": "cool water davidoff",
  "concentracion": "PARFUM",
  "anio": 2021,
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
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
   "amaderado",
   "citrico",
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
  "resumen": "Cool Water sin tanta agua: limón y pimienta rosa sobre un vetiver protagonista. El sándalo lo hace más cálido y adulto que la versión clásica. Sirve para casi todo el año.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Davidoff/cool-water-parfum",
   "https://www.decantx.com/products/davidoff-cool-water-parfum-for-men",
   "https://www.sweetcare.com/davidoff-cool-water-parfum-men-p-016619df"
  ]
 },
 {
  "nombre": "Hot Water",
  "marca": "Davidoff",
  "clave": "hot water davidoff",
  "concentracion": "EDT",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Absenta",
    "normalizado": "absenta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Pimentón",
    "normalizado": "pimenton",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Estoraque",
    "normalizado": "estoraque",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "calido-especiado",
   "ambar",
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
  "resumen": "El reverso ardiente de Cool Water: absenta y albahaca con un golpe de pimentón. El benjuí y el estoraque dejan un fondo resinoso y dulce. Económico, cálido y de noche.",
  "fuentes": [
   "https://www.next.co.uk/style/su482756/ae5348",
   "https://www.osmoz.com/perfumes/davidoff/5890/hot-water",
   "https://nstperfume.com/2009/05/29/davidoff-hot-water-new-fragrances/"
  ]
 },
 {
  "nombre": "Adventure",
  "marca": "Davidoff",
  "clave": "adventure davidoff",
  "concentracion": "EDT",
  "anio": 2008,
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Mate",
    "normalizado": "mate",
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
    "nombre": "Sésamo",
    "normalizado": "sesamo",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "amaderado",
   "especiado",
   "citrico",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Cítricos con hoja de mate y una nota de sésamo negro que le da un punto tostado. El cedro y el vetiver lo dejan seco y con aire de campo. Diario, discreto y de buen precio.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Davidoff/Adventure_Eau_de_Toilette",
   "https://www.notino.co.uk/davidoff/adventure-eau-de-toilette-for-men/p-64345/",
   "https://scentverdict.com/perfume/davidoff-adventure-eau-de-toilette"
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
