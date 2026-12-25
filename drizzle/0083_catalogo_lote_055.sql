-- Catalogo precargado: lote-055 (19 fichas).
-- Generado con `npm run catalogo -- lote-055` a partir de datos/catalogo/lote-055.json.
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
  "nombre": "Brit Sheer",
  "marca": "Burberry",
  "clave": "brit sheer burberry",
  "concentracion": "EDT",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Yuzu",
    "normalizado": "yuzu",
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
    "nombre": "Hoja de piña",
    "normalizado": "hoja de pina",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Flor de melocotón",
    "normalizado": "flor de melocoton",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Pera nashi",
    "normalizado": "pera nashi",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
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
  "resumen": "La Brit más ligera cambia la almendra por lichi, yuzu y piña verde. La flor de melocotón y la peonía la mantienen delicada, con un almizcle blanco casi transparente. Fruta fresca para el calor.",
  "fuentes": [
   "https://www.fragrancenet.com/perfume/burberry/burberry-brit-sheer/edt",
   "https://www.lookfantastic.com/p/burberry-brit-sheer-eau-de-toilette-50ml/12586207",
   "https://www.qvc.com/p/burberry-brit-sheer-eau-de-toilette-spray-for-women-33-fl-o/A435769"
  ]
 },
 {
  "nombre": "Mr. Burberry",
  "marca": "Burberry",
  "clave": "mr. burberry burberry",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Estragón",
    "normalizado": "estragon",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "calido-especiado",
   "amaderado",
   "ambar",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Mr. Burberry sin pomelo: la canela y el estragón ocupan la salida y el pachulí llena el centro. El ámbar y el vetiver lo cierran cálido y seco. Más formal y nocturno que el agua de tocador.",
  "fuentes": [
   "https://escentual.com/products/burberry-mr-burberry-eau-de-parfum-spray",
   "https://johnlewis.com/burberry-mr-burberry-eau-de-parfum/p3206280",
   "https://www.parfumo.com/Perfumes/Burberry/Mr_Burberry_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "Bvlgari Man Terrae Essence",
  "marca": "Bvlgari",
  "clave": "bvlgari man terrae essence bvlgari",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Cidra",
    "normalizado": "cidra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Kalamansi",
    "normalizado": "kalamansi",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Notas terrosas",
    "normalizado": "notas terrosas",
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
   "amaderado",
   "citrico",
   "resinoso",
   "mineral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Homenaje a la tierra con el vetiver como protagonista. La cidra y el kalamansi iluminan el arranque, el iris lo empolva y el estoraque deja un rastro resinoso. Sobrio y elegante.",
  "fuentes": [
   "https://www.bulgari.com/en-au/product/41610",
   "https://www.scento.com/perfumes/bvlgari-man-terrae-essence-bvlgari.md",
   "https://www.woolworths.co.za/prod/_/A-505851506"
  ]
 },
 {
  "nombre": "Omnia Golden Citrine",
  "marca": "Bvlgari",
  "clave": "omnia golden citrine bvlgari",
  "concentracion": "EDT",
  "anio": 2020,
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "citrico",
   "afrutado",
   "ambar"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La Omnia más soleada: mandarina y melocotón blanco sobre ylang-ylang y jazmín. El benjuí le da un brillo dorado sin volverla pesada. Alegre y fácil para el día.",
  "fuentes": [
   "https://theperfumegirl.com/perfumes/fragrances/bulgari/omnia-golden-citrine/",
   "https://nstperfume.com/2020/02/10/bvlgari-omnia-golden-citrine-new-perfume",
   "https://en.parfumdreams.de/Bvlgari/Womens-fragrances/Omnia/Eau-de-Toilette-Spray/index_90002.aspx"
  ]
 },
 {
  "nombre": "BLV pour Homme",
  "marca": "Bvlgari",
  "clave": "blv pour homme bvlgari",
  "concentracion": "EDT",
  "anio": 2001,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Galanga",
    "normalizado": "galanga",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Madera de teca",
    "normalizado": "madera de teca",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ginkgo",
    "normalizado": "ginkgo",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "especiado",
   "amaderado",
   "tabaco",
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
  "resumen": "Cardamomo y jengibre en primer plano, con el picor limpio de la galanga y el enebro. La flor de tabaco y la teca lo asientan en una madera seca y tranquila. Un especiado fresco de los dos mil.",
  "fuentes": [
   "https://sephora.in/product/bvlgari-blv-pour-homme-eau-de-toilette-v-100ml",
   "https://www.maxaroma.com/fragrance/men-fragrances/bvlgari-blv-pour-homme-edt/pid/7717/3",
   "https://www.osmoz.com/perfumes/bulgari/429/blv-pour-homme"
  ]
 },
 {
  "nombre": "Spirit of the Brave",
  "marca": "Diesel",
  "clave": "spirit of the brave diesel",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Abeto",
    "normalizado": "abeto",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "fougere",
   "verde",
   "aromatico",
   "resinoso"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "El puño verde huele a bosque: gálbano y artemisa al abrir, ciprés y salvia en el centro. El bálsamo de abeto y el haba tonka lo endulzan lo justo. Fresco, pero con raíces.",
  "fuentes": [
   "https://eu.lookfantastic.com/p/diesel-spirit-of-the-brave-coffret/12650697/",
   "https://www.escentual.com/spiritofthebrave001",
   "https://theperfumeshop.com/diesel/spirit-of-the-brave/eau-de-toilette-spray/p/67550EDTJU"
  ]
 },
 {
  "nombre": "D Red",
  "marca": "Diesel",
  "clave": "d red diesel",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
    "nivel": "CORAZON",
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
   "aromatico",
   "amaderado",
   "citrico",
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
  "resumen": "Pomelo rojo y lavanda con el efecto de ropa recién lavada que dan los aldehídos. El sándalo aporta calor y suavidad al final. Unisex, sencillo y con más empuje que D by Diesel.",
  "fuentes": [
   "https://global.diesel.com/PL068900PRO01.html",
   "https://escentual.com/products/diesel-d-red-eau-de-parfum-spray",
   "https://www.ferwer.com/product/13033"
  ]
 },
 {
  "nombre": "Wood for Her",
  "marca": "Dsquared2",
  "clave": "wood for her dsquared2",
  "concentracion": "EDT",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Hoja de frambuesa",
    "normalizado": "hoja de frambuesa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Maderas blancas",
    "normalizado": "maderas blancas",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "amaderado",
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
  "resumen": "Flores claras de magnolia y jazmín con un matiz de albaricoque que pone el osmanthus. Las maderas blancas y el ambroxán la secan y le dan duración. Moderna, limpia y nada cursi.",
  "fuentes": [
   "https://escentual.com/products/dsquared2-wood-pour-femme-eau-de-toilette",
   "https://en.parfumdreams.de/Dsquared2/Womens-fragrances/Wood-Pour-Femme/Eau-de-Toilette-Spray/index_83098.aspx",
   "https://nstperfume.com/2018/09/18/dsquared2-wood-new-fragrances/"
  ]
 },
 {
  "nombre": "Icon pour Femme",
  "marca": "Dsquared2",
  "clave": "icon pour femme dsquared2",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "gourmand",
   "floral",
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
  "resumen": "Grosella y pera con un toque de pimienta que evita lo infantil. El praliné acompaña al jazmín y la vainilla con sándalo deja una estela cremosa. Golosa y nocturna.",
  "fuentes": [
   "https://www.parfumdreams.ie/Dsquared2/Womens-fragrances/ICON-Pour-Femme/Eau-de-Parfum-Spray/index_133151.aspx",
   "https://www.theperfumeshop.com/dsquared/icon-pour-femme/eau-de-parfum-spray/p/51680EDPJU",
   "https://www.notino.fr/dsquared2/icon-pour-femme-eau-de-parfum-pour-femme/"
  ]
 },
 {
  "nombre": "Kenzo Homme Marine",
  "marca": "Kenzo",
  "clave": "kenzo homme marine kenzo",
  "concentracion": "EDT",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   "marino",
   "fresco",
   "amaderado",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "El Kenzo Homme más soleado: mar con un ylang-ylang que recuerda a la piel tostada. El sándalo y el almizcle lo dejan suave y limpio. Para el verano y el día.",
  "fuentes": [
   "https://nstperfume.com/2023/03/16/kenzo-homme-marine-new-fragrance/",
   "https://www.fragrancex.com/products/kenzo/kenzo-homme-marine-cologne",
   "https://www.tendance-parfums.com/en/kenzo-homme-eau-de-toilette-marine.html"
  ]
 },
 {
  "nombre": "Flower by Kenzo L'Absolue",
  "marca": "Kenzo",
  "clave": "flower by kenzo l'absolue kenzo",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
   "atalcado",
   "especiado",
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
  "resumen": "La amapola se vuelve más intensa con azafrán y rosa damascena. El azahar ilumina el centro y la vainilla con almizcle blanco guarda el tacto empolvado de siempre. Cálida y elegante.",
  "fuentes": [
   "https://theperfumeshop.com/kenzo/flower-by-kenzo-labsolue/eau-de-parfum-spray/p/23760EDPJU",
   "https://www.dillards.com/p/kenzo-flower-by-kenzo-labsolue-eau-de-parfum-spray/515320717",
   "https://nstperfume.com/2022/06/14/flower-by-kenzo-labsolue-new-fragrance"
  ]
 },
 {
  "nombre": "Angel",
  "marca": "Mugler",
  "clave": "angel mugler",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Maderas claras",
    "normalizado": "maderas claras",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "gourmand",
   "afrutado",
   "amaderado",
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
  "resumen": "Un Angel con más aire: peonía y mandarina delante, manzana y frutos rojos junto al praliné. El pachulí sigue ahí, pero pesa menos. Buena puerta de entrada para quien teme al original.",
  "fuentes": [
   "https://www.mugler.com/fragrance/womens-fragrances/angel/angel-eau-de-toilette-perfume/M020604097.html",
   "https://escentual.com/products/mugler-angel-eau-de-toilette-spray",
   "https://theperfumeshop.com/mugler/angel/eau-de-toilette-spray/p/15800EDTJU"
  ]
 },
 {
  "nombre": "Alien",
  "marca": "Mugler",
  "clave": "alien mugler",
  "concentracion": "EDT",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ámbar blanco",
    "normalizado": "ambar blanco",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "floral",
   "ambar",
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
  "resumen": "El jazmín de Alien con una mandarina que lo aclara. El ámbar blanco y el cashmeran conservan la huella del original en un tono más suave. Para llevarlo de día o con calor.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/mugler/Alien_Eau_de_Toilette",
   "https://www.johnlewis.com/mugler-alien-eau-de-toilette/p334298",
   "https://www.fragrancenet.com/perfume/thierry-mugler/alien/edt"
  ]
 },
 {
  "nombre": "Narciso Cristal",
  "marca": "Narciso Rodriguez",
  "clave": "narciso cristal narciso rodriguez",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   "floral",
   "almizclado",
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
  "resumen": "Flores blancas recién lavadas: fresia y azahar con un golpe de bergamota. El almizcle de la casa ocupa el centro y el cedro lo deja nítido. Pulcra y luminosa, de blusa blanca.",
  "fuentes": [
   "https://www.theperfumeshop.com/narciso-rodriguez/cristal/eau-de-parfum-spray/p/12140EDPJU",
   "https://asos.com/narciso-rodriguez/narciso-cristal-eau-de-parfum-50ml/prd/204036487",
   "https://narcisorodriguezparfums.com/en/narciso-rodriguez-narciso/Narciso-Cristal.html"
  ]
 },
 {
  "nombre": "Narciso Ambrée",
  "marca": "Narciso Rodriguez",
  "clave": "narciso ambree narciso rodriguez",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "ambar",
   "floral",
   "almizclado",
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
  "resumen": "Ylang-ylang y frangipani dan calor tropical al almizcle de Narciso. El ámbar lo envuelve y el cedro pone orden al final. Solar y sensual, sin exceso de azúcar.",
  "fuentes": [
   "https://www.theperfumeshop.com/narciso-rodriguez/narciso-ambree/eau-de-parfum-spray/p/12760EDPJU",
   "https://www.notino.fr/narciso-rodriguez/narciso-ambree-eau-de-parfum-pour-femme/",
   "https://www.tendance-parfums.com/en/narciso-ambree.html"
  ]
 },
 {
  "nombre": "For Her Musc Noir",
  "marca": "Narciso Rodriguez",
  "clave": "for her musc noir narciso rodriguez",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "almizclado",
   "atalcado",
   "cuero",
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
  "resumen": "Ciruela oscura y heliotropo empolvado alrededor del almizcle de For Her. El ante del fondo le da un tacto mate y carnal. Íntima, envolvente y muy de otoño.",
  "fuentes": [
   "https://www.lookfantastic.com/p/narciso-rodriguez-for-her-musc-noir-eau-de-parfum-50ml/12876142",
   "https://Dillards.com/p/narciso-rodriguez-for-her-musc-noir-eau-de-parfum/512685773",
   "https://www.theperfumeshop.com/narciso-rodriguez/for-her-musc-noir/eau-de-parfum-spray/p/23740EDPJU"
  ]
 },
 {
  "nombre": "Luna Blossom",
  "marca": "Nina Ricci",
  "clave": "luna blossom nina ricci",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Pera nashi",
    "normalizado": "pera nashi",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
   "afrutado",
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
  "resumen": "Luna pierde el caramelo y florece con peonía y magnolia. La pera la hace jugosa y el almizcle con cedro la deja ligera. Dulzura mínima, muy de primavera.",
  "fuentes": [
   "https://nstperfume.com/2016/12/19/nina-ricci-luna-blossom-new-perfume/",
   "https://sephora.in/product/nina-ricci-luna-blossom-les-belles-de-nina-eau-de-toilette-v-os",
   "https://www.tirabeauty.com/product/nina-ricci-luna-blossom-edt-80ml-uwerl5mt1o"
  ]
 },
 {
  "nombre": "Moustache",
  "marca": "Rochas",
  "clave": "moustache rochas",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "amaderado",
   "oriental",
   "ambar",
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
  "resumen": "Recupera el nombre del clásico de Rochas, pero huele a hoy: mandarina con pimienta rosa y una rosa seca entre cedros. El benjuí y la vainilla lo redondean. Cálido y con clase.",
  "fuentes": [
   "https://www.scento.com/perfumes/moustache-rochas",
   "https://www.ferwer.com/product/14834",
   "https://www.rochas.com/en?p=5762"
  ]
 },
 {
  "nombre": "Pour L'Homme",
  "marca": "Cacharel",
  "clave": "pour l'homme cacharel",
  "concentracion": "EDT",
  "anio": 1981,
  "notas": [
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Clavel",
    "normalizado": "clavel",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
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
   "aromatico",
   "amaderado",
   "fougere"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La nuez moscada manda en este clásico de 1981, junto a la lavanda y la bergamota. El clavel y el geranio le dan aire de barbería y el cedro lo remata seco. Retro, pulcro y con mucho carácter.",
  "fuentes": [
   "https://www.osmoz.com/perfumes/cacharel/1512/cacharel-pour-homme",
   "https://www.lookfantastic.com/p/cacharel-pour-homme-eau-de-toilette/11210539/",
   "https://en.parfumdreams.de/Cacharel/Mens-fragrances/Pour-LHomme/Eau-de-Toilette-Spray/index_18486.aspx"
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
