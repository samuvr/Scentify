-- Catalogo precargado: lote-036 (48 fichas).
-- Generado con `npm run catalogo -- lote-036` a partir de datos/catalogo/lote-036.json.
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
  "nombre": "Coach for Men",
  "marca": "Coach",
  "clave": "coach for men coach",
  "concentracion": "EDT",
  "anio": 2017,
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
    "nombre": "Kumquat",
    "normalizado": "kumquat",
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
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "fresco-especiado",
   "aromatico",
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
  "resumen": "Abre jugoso, con pera y cítricos, y enseguida entra un cardamomo limpio. El fondo de ante y vetiver le da un acabado pulcro y urbano. Fácil de llevar a la oficina o a diario.",
  "fuentes": [
   "https://www.scento.com/es/perfume-database/perfumes/coach-coach-for-men",
   "https://www.druni.es/coach-for-man-eau-toilette-hombre"
  ]
 },
 {
  "nombre": "Coach Floral",
  "marca": "Coach",
  "clave": "coach floral coach",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 10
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
  "resumen": "Un ramo de rosa y gardenia con un toque de piña y cítricos que lo mantiene alegre. Seca suave y almizclado, sin pesar. Un floral de día para el buen tiempo.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Coach/Coach-Floral-Eau-The-Parfum-48115.html",
   "https://www.parfumo.com/Perfumes/Coach/Coach_Floral",
   "https://scentverdict.com/perfume/coach-floral-eau-de-parfum"
  ]
 },
 {
  "nombre": "Coach Love",
  "marca": "Coach",
  "clave": "coach love coach",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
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
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
   "afrutado",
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
  "resumen": "Fresa silvestre y rosa roja en primer plano, con un tono dulce pero no empalagoso. El cedro y el benjuí lo asientan en un fondo cálido. Romántico y muy ponible.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Coach/Coach-Love-Eau-de-Parfum-83465.html",
   "https://www.parfumo.com/Perfumes/Coach/coach-love-2023",
   "https://scentverdict.com/perfume/coach-love-eau-de-parfum"
  ]
 },
 {
  "nombre": "Coach Platinum",
  "marca": "Coach",
  "clave": "coach platinum coach",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "cuero",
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
  "resumen": "Pimienta y enebro con una pizca de piña que lo aligera al principio. Después gana peso con cuero, vainilla y maderas suaves. Más elegante y nocturno que el Coach masculino original.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Coach/Coach-Platinum-50777.html",
   "https://www.parfumo.com/Perfumes/Coach/Coach_Platinum",
   "https://scentverdict.com/perfume/coach-platinum-eau-de-parfum"
  ]
 },
 {
  "nombre": "Fever",
  "marca": "Jimmy Choo",
  "clave": "fever jimmy choo",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Orquídea vainilla",
    "normalizado": "orquidea vainilla",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Avellana",
    "normalizado": "avellana",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "afrutado",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Ciruela negra madura sobre una base golosa de haba tonka, café y avellana. El heliotropo pone un punto empolvado que lo redondea. Denso y pensado para salir de noche.",
  "fuentes": [
   "https://www.notino.co.uk/jimmy-choo/fever-eau-de-parfum-for-women/p-15821697/",
   "https://www.dillards.com/p/jimmy-choo-fever-eau-de-parfum-spray/508301462",
   "https://fq.co.nz/jimmy-choo-fever-fragrance-new-release/"
  ]
 },
 {
  "nombre": "I Want Choo Forever",
  "marca": "Jimmy Choo",
  "clave": "i want choo forever jimmy choo",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cereza negra",
    "normalizado": "cereza negra",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   }
  ],
  "familias": [
   "dulce",
   "afrutado",
   "gourmand",
   "chipre"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Licor de cereza negra con almendra amarga y una rosa jugosa alrededor. La vainilla y el haba tonka lo endulzan, mientras el musgo le da algo de sombra. Es la versión más oscura de I Want Choo.",
  "fuentes": [
   "https://www.lookfantastic.com/p/jimmy-choo-i-want-choo-forever-eau-de-parfum-100ml/13949741",
   "https://www.very.co.uk/jimmy-choo-i-want-choo-forever-100ml-eau-de-parfum/1600791831.prd"
  ]
 },
 {
  "nombre": "Jimmy Choo Man Blue",
  "marca": "Jimmy Choo",
  "clave": "jimmy choo man blue jimmy choo",
  "concentracion": "EDT",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "aromatico",
   "amaderado",
   "fresco-especiado",
   "cuero"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Salvia y pimienta en una salida aromática y seca. Luego asoman un cuero ligero y maderas suavizadas con vainilla. Discreto y correcto para el día a día.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Jimmy-Choo/Jimmy-Choo-Man-Blue-49723.html",
   "https://www.parfumo.com/Perfumes/Jimmy_Choo/Jimmy_Choo_Man_Blue"
  ]
 },
 {
  "nombre": "Urban Hero",
  "marca": "Jimmy Choo",
  "clave": "urban hero jimmy choo",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Caviar de lima",
    "normalizado": "caviar de lima",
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
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "amaderado",
   "cuero",
   "fresco-especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un chispazo cítrico y pimentado da paso a un palo de rosa seco y suave. El cuero del fondo es limpio, sin aspereza. Moderno y versátil, tanto para el trabajo como para salir.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Jimmy-Choo/Urban-Hero-56740.html",
   "https://www.parfumo.com/Perfumes/Jimmy_Choo/urban-hero"
  ]
 },
 {
  "nombre": "Tommy Girl",
  "marca": "Tommy Hilfiger",
  "clave": "tommy girl tommy hilfiger",
  "concentracion": "EDT",
  "anio": 1996,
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
    "nombre": "Flor de manzano",
    "normalizado": "flor de manzano",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Camelia",
    "normalizado": "camelia",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Madreselva",
    "normalizado": "madreselva",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "fresco",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un floral luminoso y crujiente, con flor de manzano, cítricos y un toque de menta. Huele a limpio y a ropa recién puesta. Icono de los noventa que sigue funcionando en primavera.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Tommy_Hilfiger/Tommy_Girl",
   "https://www.scento.com/perfume-database/perfumes/tommy-hilfiger-tommy-girl",
   "https://www.fragrantica.com/perfume/Tommy-Hilfiger/Tommy-Girl-3016.html"
  ]
 },
 {
  "nombre": "Tommy",
  "marca": "Tommy Hilfiger",
  "clave": "tommy tommy hilfiger",
  "concentracion": "EDT",
  "anio": 1995,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Arándano rojo",
    "normalizado": "arandano rojo",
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
    "nombre": "Flor de algodón",
    "normalizado": "flor de algodon",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Cactus",
    "normalizado": "cactus",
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
   "fresco",
   "citrico",
   "aromatico",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Menta y pomelo al abrir, con una manzana verde ácida en el centro. El fondo es limpio y discreto, como de algodón. Un clásico informal para el calor y el fin de semana.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Tommy-Hilfiger/Tommy-6314.html",
   "https://farma2go.com/products/tommy-hilfiger-tommy-edt-spray-100ml"
  ]
 },
 {
  "nombre": "Decadence",
  "marca": "Marc Jacobs",
  "clave": "decadence marc jacobs",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Papiro",
    "normalizado": "papiro",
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
   "ambar",
   "afrutado",
   "amaderado",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Ciruela oscura con azafrán y un iris que le da textura empolvada. La base de papiro y ámbar es cálida y algo ahumada. Mucho más nocturno que la familia Daisy.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Marc-Jacobs/Decadence-31226.html",
   "https://www.parfumo.com/Perfumes/Marc_Jacobs/Decadence",
   "https://www.scento.com/perfume-database/perfumes/marc-jacobs-decadence"
  ]
 },
 {
  "nombre": "Perfect Intense",
  "marca": "Marc Jacobs",
  "clave": "perfect intense marc jacobs",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Narciso",
    "normalizado": "narciso",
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
    "nombre": "Almendra",
    "normalizado": "almendra",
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
  "resumen": "Narciso y jazmín con una almendra tostada que lo acerca a lo goloso. El sándalo lo deja cremoso y envolvente. Más cálido y con más cuerpo que Perfect.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Marc-Jacobs/Perfect-Intense-68534.html",
   "https://www.fragrantica.com/news/Marc-Jacobs-Perfect-Intense-15320.html"
  ]
 },
 {
  "nombre": "Daisy Eau So Intense",
  "marca": "Marc Jacobs",
  "clave": "daisy eau so intense marc jacobs",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "floral",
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
  "resumen": "La Daisy de siempre con más azúcar: fresa y pera sobre un corazón de miel y rosas. El benjuí y la vainilla alargan el dulzor. Juvenil y con más presencia que la original.",
  "fuentes": [
   "https://www.druni.es/daisy-so-intense-marc-jacobs-eau-parfum-mujer",
   "https://www.fragrantica.com/perfume/Marc-Jacobs/Daisy-Eau-So-Intense-65666.html"
  ]
 },
 {
  "nombre": "Be Delicious Fresh Blossom",
  "marca": "DKNY",
  "clave": "be delicious fresh blossom dkny",
  "concentracion": "EDP",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 7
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
  "resumen": "La manzana de Be Delicious en clave rosa: pomelo, albaricoque y un ramillete de flores ligeras. Es fresco, sencillo y muy primaveral. Para el día y sin complicaciones.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Donna-Karan/DKNY-Be-Delicious-Fresh-Blossom-5609.html",
   "https://www.parfumo.com/Perfumes/DKNY/be-delicious-fresh-blossom-eau-de-parfum"
  ]
 },
 {
  "nombre": "Tiffany & Co",
  "marca": "Tiffany & Co.",
  "clave": "tiffany & co tiffany & co.",
  "concentracion": "EDP",
  "anio": 2017,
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
    "nombre": "Iris",
    "normalizado": "iris",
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
   }
  ],
  "familias": [
   "floral",
   "atalcado",
   "almizclado",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un iris limpio y pulido, encendido al principio por mandarina verde. El almizcle le da un acabado de piel cuidada. Sobrio y elegante, muy de oficina.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Tiffany/Tiffany-Co-46039.html",
   "https://www.parfumo.com/Perfumes/Tiffany_Co/Tiffany__Co_"
  ]
 },
 {
  "nombre": "Girl of Now Forever",
  "marca": "Elie Saab",
  "clave": "girl of now forever elie saab",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   "afrutado",
   "dulce",
   "gourmand"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Frambuesa y rosa con el fondo almendrado que identifica a Girl of Now. Resulta más frutal y vivo que el original. Dulce, femenino y fácil de llevar.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Elie-Saab/Girl-of-Now-Forever-53027.html",
   "https://www.parfumo.com/Perfumes/Elie_Saab/Girl_of_Now_Forever",
   "https://www.lookfantastic.com/p/elie-saab-girl-of-now-forever-eau-de-parfum-90ml/12262864"
  ]
 },
 {
  "nombre": "Santos de Cartier",
  "marca": "Cartier",
  "clave": "santos de cartier cartier",
  "concentracion": "EDT",
  "anio": 1981,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Verbena",
    "normalizado": "verbena",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "FONDO",
    "orden": 18
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 19
   }
  ],
  "familias": [
   "aromatico",
   "especiado",
   "amaderado",
   "fougere"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Lavanda, enebro y especias secas al estilo de los masculinos de los ochenta. La nuez moscada marca el corazón y el sándalo lo cierra con calidez. Clásico, serio y con carácter.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Cartier/Santos-de-Cartier-316.html",
   "https://www.parfumo.com/Perfumes/Cartier/Santos"
  ]
 },
 {
  "nombre": "Pasha de Cartier Édition Noire",
  "marca": "Cartier",
  "clave": "pasha de cartier edition noire cartier",
  "concentracion": "EDT",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "amaderado",
   "fresco-especiado",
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
  "resumen": "Cítricos y menta sobre un cedro oscuro y pulido. El ámbar y el iris lo suavizan sin endulzarlo. Versión más moderna y limpia del Pasha original.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Cartier/Pasha-de-Cartier-Edition-Noire-22861.html",
   "https://www.parfumo.com/Perfumes/Cartier/pasha-de-cartier-edition-noire-eau-de-toilette"
  ]
 },
 {
  "nombre": "Au Masculin",
  "marca": "Lolita Lempicka",
  "clave": "au masculin lolita lempicka",
  "concentracion": "EDT",
  "anio": 2000,
  "notas": [
   {
    "nombre": "Anís",
    "normalizado": "anis",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Regaliz",
    "normalizado": "regaliz",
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
    "nombre": "Hiedra",
    "normalizado": "hiedra",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ajenjo",
    "normalizado": "ajenjo",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "aromatico",
   "gourmand",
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
  "resumen": "Regaliz y anís con hojas de violeta y un fondo de almendra, ron y praliné. Es goloso, pero el toque verde lo mantiene masculino. Reconocible desde lejos y muy de tiempo frío.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Lolita-Lempicka/Lolita-Lempicka-Au-Masculin-458.html",
   "https://www.parfumo.com/Perfumes/Lolita_Lempicka/Lolita_Lempicka_Au_Masculin"
  ]
 },
 {
  "nombre": "White Tea",
  "marca": "Elizabeth Arden",
  "clave": "white tea elizabeth arden",
  "concentracion": "EDT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Helecho",
    "normalizado": "helecho",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Té blanco",
    "normalizado": "te blanco",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Mate",
    "normalizado": "mate",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "fresco",
   "almizclado",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Té blanco con una brisa salina muy suave y almizcle limpio. Transmite calma, como ropa de cama recién lavada. Ligero y cómodo para cualquier día de calor.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Elizabeth-Arden/White-Tea-42439.html",
   "https://www.parfumo.com/Perfumes/Elizabeth_Arden/White_Tea",
   "https://www.fragrantica.com/news/Elizabeth-Arden-White-Tea-9063.html"
  ]
 },
 {
  "nombre": "Sunflowers",
  "marca": "Elizabeth Arden",
  "clave": "sunflowers elizabeth arden",
  "concentracion": "EDT",
  "anio": 1993,
  "notas": [
   {
    "nombre": "Melón",
    "normalizado": "melon",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 16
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
  "resumen": "Melón y melocotón sobre flores soleadas, con el osmanthus muy presente. El musgo del fondo le deja un aire noventero. Alegre, fresco y muy económico para el verano.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Elizabeth-Arden/Sunflowers-1701.html",
   "https://www.parfumo.com/Perfumes/Elizabeth_Arden/Sunflowers"
  ]
 },
 {
  "nombre": "Happy for Men",
  "marca": "Clinique",
  "clave": "happy for men clinique",
  "concentracion": "EDT",
  "anio": 1999,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "citrico",
   "fresco",
   "marino"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un golpe de mandarina y lima con un fondo marino muy limpio. Dura poco, pero refresca de verdad. Perfecto para el verano, el gimnasio o la oficina.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Clinique/Clinique-Happy-For-Men-373.html",
   "https://www.parfumo.com/Perfumes/Clinique/Happy_for_Men_Eau_de_Toilette",
   "https://www.primor.eu/es_es/clinique-happy-for-men-edt-112271.html"
  ]
 },
 {
  "nombre": "Modern Muse",
  "marca": "Estée Lauder",
  "clave": "modern muse estee lauder",
  "concentracion": "EDP",
  "anio": 2013,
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
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Madreselva",
    "normalizado": "madreselva",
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
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
   "amaderado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Jazmín y madreselva luminosos frente a un pachulí suave y amaderado. El contraste entre flor y madera lo hace elegante sin ser antiguo. Buen perfume de trabajo que aguanta hasta la noche.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Estee-Lauder/Modern-Muse-18319.html",
   "https://www.parfumo.com/Perfumes/Estee_Lauder/Modern_Muse"
  ]
 },
 {
  "nombre": "Beautiful Magnolia",
  "marca": "Estée Lauder",
  "clave": "beautiful magnolia estee lauder",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Mate",
    "normalizado": "mate",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Loto",
    "normalizado": "loto",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Notas solares",
    "normalizado": "notas solares",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 9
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
  "resumen": "Una magnolia fresca y acuosa, con el mate dándole un punto verde. La gardenia solar la calienta sin volverla densa. Femenina, limpia y muy de primavera.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Estee-Lauder/Beautiful-Magnolia-66053.html",
   "https://www.fragrantica.com/news/Estee-Lauder-Beautiful-Magnolia-14756.html",
   "https://scentverdict.com/perfume/estee-lauder-beautiful-magnolia-eau-de-parfum"
  ]
 },
 {
  "nombre": "First Instinct",
  "marca": "Abercrombie & Fitch",
  "clave": "first instinct abercrombie & fitch",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Melón",
    "normalizado": "melon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ginebra",
    "normalizado": "ginebra",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Tónica",
    "normalizado": "tonica",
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
    "nombre": "Pimienta de Sichuan",
    "normalizado": "pimienta de sichuan",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "fresco",
   "afrutado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un gin-tonic con melón que abre frío y chispeante. Después queda un ante suave con almizcle, fácil de gustar. Informal y juvenil, bueno para tardes de verano.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Abercrombie-Fitch/First-Instinct-37753.html",
   "https://www.parfumo.com/Perfumes/Abercrombie_Fitch/First_Instinct_Man_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Wave for Her",
  "marca": "Hollister",
  "clave": "wave for her hollister",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Carambola",
    "normalizado": "carambola",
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
    "nombre": "Hibisco",
    "normalizado": "hibisco",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Amapola",
    "normalizado": "amapola",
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
    "nombre": "Notas solares",
    "normalizado": "notas solares",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "fresco"
  ],
  "estaciones": [
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Carambola y grosella con flores tropicales y un aire de crema solar. Es playero y desenfadado, sin pretensiones. Pide calor y vacaciones.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Hollister/Hollister-Wave-For-Her-38892.html",
   "https://www.parfumo.com/Perfumes/Hollister/wave-for-her-eau-de-parfum"
  ]
 },
 {
  "nombre": "Seductive",
  "marca": "Guess",
  "clave": "seductive guess",
  "concentracion": "EDT",
  "anio": 2010,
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
   "floral",
   "dulce",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Pera y grosella que dan paso a flores blancas suaves. La vainilla con un hilo de incienso lo deja cálido y dulzón. Agradable, asequible y sin riesgos.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Guess/Guess-Seductive-9453.html",
   "https://www.parfumo.com/Perfumes/Guess/seductive-eau-de-toilette",
   "https://www.scento.com/perfume-database/perfumes/guess-seductive"
  ]
 },
 {
  "nombre": "Donna",
  "marca": "Trussardi",
  "clave": "donna trussardi",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Yuzu",
    "normalizado": "yuzu",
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
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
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
    "nombre": "Loto",
    "normalizado": "loto",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "amaderado",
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
  "resumen": "El yuzu abre brillante y pronto se funde con azahar y jazmín. La vainilla y el sándalo le dan una base cremosa y sedosa. Un floral luminoso que sirve de día y de noche.",
  "fuentes": [
   "https://www.druni.es/donna-trussardi-eau-parfum-mujer",
   "https://www.fragrantica.com/perfume/Trussardi/Trussardi-Donna-2011-13066.html",
   "https://www.parfumo.com/Perfumes/Trussardi/Donna"
  ]
 },
 {
  "nombre": "Uomo",
  "marca": "Trussardi",
  "clave": "uomo trussardi",
  "concentracion": "EDT",
  "anio": 2011,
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "cuero",
   "aromatico",
   "chipre"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Cítricos con nuez moscada sobre geranio y salvia. El cuero del fondo recuerda a la casa que lo firma, pero en tono ligero. Italiano, sobrio y apto para la oficina.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Trussardi/Uomo-Trussardi-2011-13067.html",
   "https://www.parfumo.com/Perfumes/Trussardi/Trussardi_Uomo_2011_Eau_de_Toilette",
   "https://www.scento.com/perfume-database/perfumes/trussardi-trussardi-uomo"
  ]
 },
 {
  "nombre": "Signorina Misteriosa",
  "marca": "Salvatore Ferragamo",
  "clave": "signorina misteriosa salvatore ferragamo",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Mora",
    "normalizado": "mora",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Notas lácteas",
    "normalizado": "notas lacteas",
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
   "dulce",
   "gourmand",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Mora silvestre y flores blancas sobre una espuma de leche avainillada. El pachulí lo oscurece lo justo. Es la Signorina de noche, dulce y envolvente.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Salvatore-Ferragamo/Signorina-Misteriosa-32646.html",
   "https://www.scento.com/perfume-database/perfumes/salvatore-ferragamo-signorina-misteriosa",
   "https://www.parfumo.com/Perfumes/Salvatore_Ferragamo/Signorina_Misteriosa"
  ]
 },
 {
  "nombre": "Signorina Eleganza",
  "marca": "Salvatore Ferragamo",
  "clave": "signorina eleganza salvatore ferragamo",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "chipre",
   "floral",
   "afrutado",
   "cuero"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Pera y pomelo que se abren a un osmanthus con almendra. El cuero blanco del fondo es suave, casi de guante. Un chipre moderno, pulcro y con clase.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Salvatore-Ferragamo/Signorina-Eleganza-21977.html",
   "https://www.parfumo.com/Perfumes/Salvatore_Ferragamo/Signorina_Eleganza"
  ]
 },
 {
  "nombre": "Roberto Cavalli",
  "marca": "Roberto Cavalli",
  "clave": "roberto cavalli roberto cavalli",
  "concentracion": "EDP",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 4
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
  "resumen": "Azahar carnoso con una chispa de pimienta rosa. El benjuí y el haba tonka lo vuelven cálido, dulce y pegado a la piel. Sensual, con buena presencia para la noche.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Roberto-Cavalli/Roberto-Cavalli-Eau-de-Parfum-13675.html",
   "https://www.parfumo.com/Perfumes/Roberto_Cavalli/Roberto_Cavalli"
  ]
 },
 {
  "nombre": "Sun",
  "marca": "Jil Sander",
  "clave": "sun jil sander",
  "concentracion": "EDT",
  "anio": 1989,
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Clavel",
    "normalizado": "clavel",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Estoraque",
    "normalizado": "estoraque",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 17
   }
  ],
  "familias": [
   "ambar",
   "floral",
   "dulce",
   "atalcado"
  ],
  "estaciones": [
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Heliotropo e ylang-ylang sobre vainilla y benjuí, con aire de crema solar clásica. Es cálido y empolvado más que fresco. Un veraniego de los de siempre.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Jil-Sander/Sun-618.html",
   "https://www.parfumo.com/Perfumes/Jil_Sander/sun-eau-de-toilette"
  ]
 },
 {
  "nombre": "Ari",
  "marca": "Ariana Grande",
  "clave": "ari ariana grande",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Orquídea vainilla",
    "normalizado": "orquidea vainilla",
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
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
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
    "nombre": "Maderas claras",
    "normalizado": "maderas claras",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "dulce",
   "afrutado",
   "gourmand",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Frambuesa y pera espolvoreadas de azúcar, con el malvavisco ganando terreno al secar. Dulce, juguetón y sin dobleces. El primero de la cantante y una entrada fácil a los golosos.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Ariana-Grande/Ari-31661.html",
   "https://www.parfumo.com/Perfumes/Ariana_Grande/Ari_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "Mod Vanilla",
  "marca": "Ariana Grande",
  "clave": "mod vanilla ariana grande",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "atalcado",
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
  "resumen": "Una vainilla suave con praliné y manteca de cacao, empolvada por el iris. La ciruela le pone una nota frutal discreta. Cremosa y acogedora, para tiempo fresco.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Ariana-Grande/Mod-Vanilla-77799.html",
   "https://www.parfumo.com/Perfumes/Ariana_Grande/mod-vanilla-eau-de-parfum"
  ]
 },
 {
  "nombre": "Cloud Pink",
  "marca": "Ariana Grande",
  "clave": "cloud pink ariana grande",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Pitaya",
    "normalizado": "pitaya",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Frutos del bosque",
    "normalizado": "frutos del bosque",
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
    "nombre": "Agua de coco",
    "normalizado": "agua de coco",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Orquídea vainilla",
    "normalizado": "orquidea vainilla",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "CORAZON",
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
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
   "afrutado",
   "gourmand",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "La nube de Cloud pasada por fruta tropical: pitaya, piña y agua de coco. El praliné del fondo conserva el parentesco. Más veraniego y festivo que el original.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Ariana-Grande/Cloud-Pink-83995.html",
   "https://www.parfumo.com/Perfumes/Ariana_Grande/cloud-pink-eau-de-parfum",
   "https://scentverdict.com/perfume/ariana-grande-cloud-pink-eau-de-parfum"
  ]
 },
 {
  "nombre": "God Is a Woman",
  "marca": "Ariana Grande",
  "clave": "god is a woman ariana grande",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "almizclado",
   "floral",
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
  "resumen": "Pera jugosa y ambreta sobre una rosa muy ligera. La vainilla y la madera lo dejan suave, como piel limpia. Más contenido y natural que otros de la cantante.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Ariana-Grande/God-Is-A-Woman-68664.html",
   "https://scentverdict.com/perfume/ariana-grande-god-is-a-woman-eau-de-parfum",
   "https://www.parfumo.com/Perfumes/Ariana_Grande/god-is-a-woman-eau-de-parfum"
  ]
 },
 {
  "nombre": "Eilish No. 2",
  "marca": "Billie Eilish",
  "clave": "eilish no. 2 billie eilish",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Flor de manzano",
    "normalizado": "flor de manzano",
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
    "nombre": "Papiro",
    "normalizado": "papiro",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Amapola",
    "normalizado": "amapola",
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
    "nombre": "Ébano",
    "normalizado": "ebano",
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
   "amaderado",
   "especiado",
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
  "resumen": "Palo santo y ébano con pimienta y un velo húmedo de amapola. Deja atrás el dulzor del primer Eilish y se va a lo seco y ahumado. Unisex, íntimo y otoñal.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Billie-Eilish/Eilish-No-2-76532.html",
   "https://scentverdict.com/perfume/billie-eilish-eilish-no-2-eau-de-parfum",
   "https://www.parfumo.com/Perfumes/billie-eilish/eilish-no-2"
  ]
 },
 {
  "nombre": "Sweet Tooth",
  "marca": "Sabrina Carpenter",
  "clave": "sweet tooth sabrina carpenter",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Nata montada",
    "normalizado": "nata montada",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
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
  "resumen": "Malvavisco cubierto de chocolate con leche de coco y mucha vainilla. La nata del fondo lo hace blando y cremoso, sin filo. Un postre para quien busca dulce de principio a fin.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Sabrina-Carpenter/Sweet-Tooth-76824.html",
   "https://www.parfumo.com/Perfumes/sabrina-carpenter/sweet-tooth-eau-de-parfum"
  ]
 },
 {
  "nombre": "Curious",
  "marca": "Britney Spears",
  "clave": "curious britney spears",
  "concentracion": "EDP",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Loto",
    "normalizado": "loto",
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
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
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
    "nombre": "Maderas blancas",
    "normalizado": "maderas blancas",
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
   "fresco",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Magnolia y pera con un fondo acuático muy de los dos mil. Las flores blancas son limpias y la vainilla apenas endulza. Fresco, nostálgico y de precio amable.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Britney-Spears/Curious-141.html",
   "https://www.parfumo.com/Perfumes/Britney_Spears/Curious"
  ]
 },
 {
  "nombre": "Mercedes-Benz for Men",
  "marca": "Mercedes-Benz",
  "clave": "mercedes-benz for men mercedes-benz",
  "concentracion": "EDT",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "amaderado",
   "citrico",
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
  "resumen": "Cítricos y hoja verde sobre un vetiver limpio y seco. Las especias son un detalle, no el tema. Sobrio y versátil, de los que no molestan en ningún sitio.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Mercedes-Benz/Mercedes-Benz-13496.html",
   "https://www.parfumo.com/Perfumes/Mercedes_Benz/Mercedes_Benz_for_Men_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Bentley for Men",
  "marca": "Bentley",
  "clave": "bentley for men bentley",
  "concentracion": "EDT",
  "anio": 2013,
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
    "nombre": "Laurel",
    "normalizado": "laurel",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Ron",
    "normalizado": "ron",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "cuero",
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
  "resumen": "Ron y canela sobre cuero y maderas, con un laurel aromático al abrir. Es más ligero y fresco que la versión Intense, sin su incienso. Varonil y con porte por poco dinero.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Bentley/Bentley-for-Men-17665.html",
   "https://scentverdict.com/perfume/bentley-fragrances-bentley-for-men-eau-de-toilette",
   "https://www.parfumo.com/Perfumes/Bentley/Bentley_for_Men"
  ]
 },
 {
  "nombre": "Noir Extreme",
  "marca": "Tom Ford",
  "clave": "noir extreme tom ford",
  "concentracion": "PARFUM",
  "anio": 2022,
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
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Kulfi",
    "normalizado": "kulfi",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "ambar",
   "calido-especiado",
   "gourmand",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El helado indio de Noir Extreme con más jengibre y una base de cuero y ante. Resulta más especiado y oscuro que el eau de parfum. Denso, elegante y claramente nocturno.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Tom-Ford/Noir-Extreme-Parfum-75489.html",
   "https://www.fragrantica.com/news/Tom-Ford-Noir-Extreme-Parfum-16836.html",
   "https://www.scento.com/perfumes/noir-extreme-parfum-tom-ford"
  ]
 },
 {
  "nombre": "Black Orchid",
  "marca": "Tom Ford",
  "clave": "black orchid tom ford",
  "concentracion": "PARFUM",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Trufa",
    "normalizado": "trufa",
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
    "nombre": "Orquídea negra",
    "normalizado": "orquidea negra",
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
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "CORAZON",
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
   "oriental",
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
  "resumen": "Trufa y ciruela negra con un ylang-ylang bañado en ron. Es más floral y meloso que el Black Orchid clásico, pero igual de teatral. Para la noche y en dosis pequeñas.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Tom-Ford/Black-Orchid-Parfum-62199.html",
   "https://www.parfumo.com/Perfumes/Tom_Ford/black-orchid-parfum",
   "https://www.fragrantica.com/news/Tom-Ford-Black-Orchid-Parfum-13898.html"
  ]
 },
 {
  "nombre": "Bois Pacifique",
  "marca": "Tom Ford",
  "clave": "bois pacifique tom ford",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Cúrcuma",
    "normalizado": "curcuma",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Roble",
    "normalizado": "roble",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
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
  "resumen": "Sándalo y cedro cremosos con cardamomo y un pellizco de cúrcuma. El ámbar los une en un fondo suave y soleado. Un amaderado sereno, fácil de usar todo el año.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Tom-Ford/Bois-Pacifique-100411.html",
   "https://scentverdict.com/perfume/tom-ford-bois-pacifique-eau-de-parfum",
   "https://www.scento.com/perfume-database/perfumes/tom-ford-bois-pacifique"
  ]
 },
 {
  "nombre": "Comme une Évidence",
  "marca": "Yves Rocher",
  "clave": "comme une evidence yves rocher",
  "concentracion": "EDP",
  "anio": 2003,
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
   "floral",
   "chipre",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Rosa y lirio de los valles con una salida verde y un fondo de musgo y pachulí. Es un chipre floral limpio, de corte clásico pero ligero. El gran superventas de la casa, discreto y de diario.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Yves_Rocher/Comme_une_Evidence_L_Eau_de_Parfum",
   "https://scentadvice.com/comme-une-evidence-leau-de-parfum-2003-yves-rocher/"
  ]
 },
 {
  "nombre": "Dance",
  "marca": "Shakira",
  "clave": "dance shakira",
  "concentracion": "EDT",
  "anio": 2016,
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
   },
   {
    "nombre": "Maderas preciosas",
    "normalizado": "maderas preciosas",
    "nivel": "FONDO",
    "orden": 11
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
  "resumen": "Pera y cítricos que acaban en un caramelo avainillado muy fácil de querer. Las flores hacen de puente sin destacar demasiado. Alegre, juvenil y de precio de supermercado.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Shakira/Dance-40058.html",
   "https://www.fragrantica.com/news/Shakira-Dance-8273.html",
   "https://www.parfumo.com/Perfumes/Shakira/Dance"
  ]
 },
 {
  "nombre": "Colors de Benetton Pink",
  "marca": "Benetton",
  "clave": "colors de benetton pink benetton",
  "concentracion": "EDT",
  "anio": 2016,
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 10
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
  "resumen": "Fruta de la pasión y mandarina sobre una rosa sencilla. El fondo de vainilla y almizcle lo deja dulce y suave. Fresco y desenfadado para el día a día.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Benetton/Colors-de-Benetton-Pink-42566.html",
   "https://www.fragrantica.com/news/United-Colors-of-Benetton-Colors-de-Benetton-Pink-Blue-8831.html"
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
