-- Catalogo precargado: lote-049 (44 fichas).
-- Generado con `npm run catalogo -- lote-049` a partir de datos/catalogo/lote-049.json.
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
  "nombre": "Odyssey Marshmallow",
  "marca": "Armaf",
  "clave": "odyssey marshmallow armaf",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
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
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Mascarpone",
    "normalizado": "mascarpone",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   }
  ],
  "familias": [
   "gourmand",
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
  "resumen": "Una nube de azúcar con fruta de verano por dentro: fresa, melocotón y albaricoque sobre malvavisco. El mascarpone y el praliné espesan el fondo sin que pierda ligereza. Goloso y juvenil, para quien busca dulce sin rodeos.",
  "fuentes": [
   "https://leparfum.ae/?p=5837",
   "https://www.aurafragrance.com/products/odyssey-marshmallow-gourmand-unisex-by-armaf-edp",
   "https://www.notino.co.uk/-/pd/ARF04117",
   "https://www.parfumo.com/Perfumes/Armaf/odyssey-marshmallow"
  ]
 },
 {
  "nombre": "Odyssey Eau de Montagne",
  "marca": "Armaf",
  "clave": "odyssey eau de montagne armaf",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas lácteas",
    "normalizado": "notas lacteas",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "amaderado",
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
  "resumen": "Almendra con leche y una pizca de especias, como una bebida caliente en un refugio. Las flores blancas pasan de puntillas y el sándalo con cacao deja un fondo mullido. Suave, acogedor y muy de invierno.",
  "fuentes": [
   "https://emiratesoud.co.uk/products/odyssey-eau-de-montagne-armaf",
   "https://www.scento.com/perfume-database/perfumes/armaf-odyssey-eau-de-montagne",
   "https://scentverdict.com/perfume/armaf-odyssey-eau-de-montagne-eau-de-parfum"
  ]
 },
 {
  "nombre": "Odyssey Nexus",
  "marca": "Armaf",
  "clave": "odyssey nexus armaf",
  "concentracion": "EDP",
  "anio": 2026,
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Notas balsámicas",
    "normalizado": "notas balsamicas",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "marino",
   "aromatico",
   "amaderado",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "El Odyssey marino: cítricos con brisa de mar y un corazón de hierbas donde se notan la salvia y el romero. El incienso y el pachulí le dan una base más seria que la de un acuático cualquiera. Limpio y fácil para el calor.",
  "fuentes": [
   "https://www.scento.com/perfumes/odyssey-nexus-armaf",
   "https://www.parfumo.com/Perfumes/Armaf/odyssey-nexus",
   "https://www.notino.co.uk/armaf/odyssey-nexus-eau-de-parfum-for-men/",
   "https://www.intenseoud.com/en-gb/products/odyssey-nexus-eau-de-parfum-spray-100ml-3-4-oz-by-armaf"
  ]
 },
 {
  "nombre": "Odyssey Soda Pop",
  "marca": "Armaf",
  "clave": "odyssey soda pop armaf",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cola",
    "normalizado": "cola",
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
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Té negro",
    "normalizado": "te negro",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "gourmand",
   "especiado",
   "citrico",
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
  "resumen": "Refresco de cola recién abierto, con su burbuja de jengibre, menta y cítricos. La canela y el té negro lo vuelven más adulto, y al secarse queda una tonka avainillada. Divertido y con mucha personalidad.",
  "fuentes": [
   "https://arabicparfums.com/en/products/odyssey-soda-pop-armaf",
   "https://www.intenseoud.com/en-gb/products/odyssey-soda-pop-eau-de-parfum-spray-100ml-3-4-oz-by-armaf",
   "https://vivir.com/article/armaf-odyssey-soda-pop",
   "https://scentadvice.com/odyssey-soda-pop-2026-armaf/"
  ]
 },
 {
  "nombre": "Odyssey Wild One Gold Edition",
  "marca": "Armaf",
  "clave": "odyssey wild one gold edition armaf",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "fresco-especiado",
   "aromatico",
   "amaderado",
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
  "resumen": "Pimienta y limón con un golpe de menta para empezar con energía. El vetiver y el jengibre mantienen el centro seco y vivo, y las maderas rematan sin dulzor. Masculino versátil, de oficina y de salir.",
  "fuentes": [
   "https://www.bjutip.com/armaf-odyssey-wild-one-gold-edition-edp-m-100-ml",
   "https://arabicparfums.com/en/collections/armaf/products/odyssey-wild-one-gold-edition-armaf",
   "https://scentverdict.com/perfume/armaf-odyssey-wild-one-gold-edition-eau-de-parfum",
   "https://www.scento.com/perfume-database/perfumes/armaf-odyssey-wild-one"
  ]
 },
 {
  "nombre": "Odyssey Pink Pop",
  "marca": "Armaf",
  "clave": "odyssey pink pop armaf",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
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
  "resumen": "Macedonia de frutas rojas y tropicales con acabado de chuche. El coco y las flores blancas la redondean antes de un fondo de vainilla y almizcle. Alegre, rosa por dentro y por fuera, y muy de primavera.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/armaf-odyssey-pink-pop",
   "https://www.notino.co.uk/armaf/odyssey-pink-pop-eau-de-parfum-for-women/",
   "https://vivir.com/article/armaf-pink-pop",
   "https://scentadvice.com/odyssey-pink-pop-2026-armaf/"
  ]
 },
 {
  "nombre": "Odyssey Li'chi Lush",
  "marca": "Armaf",
  "clave": "odyssey li'chi lush armaf",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "dulce",
   "gourmand"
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
  "resumen": "El lichi manda desde el primer segundo, jugoso y algo rosado, con melocotón y frambuesa alrededor. Le sigue un ramo muy lleno y un fondo acaramelado. Femenino, vistoso y sin complicaciones.",
  "fuentes": [
   "https://www.scento.com/fr/perfume-database/perfumes/armaf-odyssey-lichi-lush",
   "https://www.notino.co.uk/armaf/odyssey-lichi-lush-eau-de-parfum-unisex/",
   "https://www.giftexpress.com/odyssey-lichi-lush-gxp-16705.html"
  ]
 },
 {
  "nombre": "Beach Party",
  "marca": "Armaf",
  "clave": "beach party armaf",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Frutas tropicales",
    "normalizado": "frutas tropicales",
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
    "nombre": "Guayaba",
    "normalizado": "guayaba",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
   "afrutado",
   "marino",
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
  "resumen": "Guayaba, pomelo y agua de mar: vacaciones en frasco. La sal corta el dulzor de la fruta y el fondo almizclado es discreto. Para playa, terraza y días de mucho calor.",
  "fuentes": [
   "https://rackhams.com/armaf-beach-party-edp-100ml",
   "https://www.scento.com/perfumes/beach-party-armaf",
   "https://www.ferwer.com/product/12607",
   "https://scentverdict.com/perfume/armaf-beach-party-eau-de-parfum"
  ]
 },
 {
  "nombre": "Hunter Killer",
  "marca": "Armaf",
  "clave": "hunter killer armaf",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pimienta roja",
    "normalizado": "pimienta roja",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   }
  ],
  "familias": [
   "calido-especiado",
   "tabaco",
   "amaderado",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Especias calientes, incienso y un mordisco de manzana verde que las aligera. La lavanda ordena el centro y el fondo es de tabaco avainillado con humo de gaiac. Potente, para noches frías.",
  "fuentes": [
   "https://www.scento.com/fr/perfume-database/perfumes/armaf-hunter-killer-man",
   "https://www.notino.co.uk/armaf/hunter-killer-eau-de-parfum-for-men/",
   "https://filledwithbarakah.com/fr/products/hunter-killer-eau-de-parfum-100ml-by-armaf"
  ]
 },
 {
  "nombre": "Léonie",
  "marca": "Maison Alhambra",
  "clave": "leonie maison alhambra",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "floral",
   "aromatico",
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
  "resumen": "Lavanda y azahar en un juego muy femenino, entre lo limpio y lo sensual. La grosella y la mandarina le ponen chispa al principio, y la vainilla lo calienta después. Elegante, reconocible y de diario.",
  "fuentes": [
   "https://arabicparfums.com/products/leonie-maison-alhambra-100ml-2",
   "https://www.fragrancex.com/products/maison-alhambra/maison-alhambra-leonie-perfume",
   "https://www.anabis.com/es/Alhambra-L%C3%A9onie.html",
   "https://www.bjutip.com/women-perfumes/alhambra-leonie-edp-w-100-ml"
  ]
 },
 {
  "nombre": "Jean Lowe Nouveau",
  "marca": "Maison Alhambra",
  "clave": "jean lowe nouveau maison alhambra",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "oriental",
   "cuero",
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
  "resumen": "Oud y cacao amargo en una salida oscura desde el minuto uno. La rosa con azafrán le da brillo, el caramelo lo suaviza lo justo y el cuero con incienso se queda horas. Denso y con presencia, mejor de noche.",
  "fuentes": [
   "https://www.superdrug.com/fragrance/fragrance-for-him/mens-aftershave/maison-alhambra-jean-lowe-nouveau-100ml-edp-men/p/",
   "https://llmperfume.pages.dev/perfumes/maison-alhambra/jean-lowe-nouveau/",
   "https://arabicparfums.com/en/collections/perfumes-de-hombre/products/jean-lowe-fraiche-antiguo-nouveau-maison-alhambra"
  ]
 },
 {
  "nombre": "Baroque Satin Oud",
  "marca": "Maison Alhambra",
  "clave": "baroque satin oud maison alhambra",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "oriental",
   "especiado",
   "amaderado",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Azafrán, canela y cardamomo abren paso a un oud pulido, más satén que madera bruta. El iris y la rosa lo suavizan y el cuero avainillado lo cierra. Vestido de fiesta para el frío.",
  "fuentes": [
   "https://gush.com/f/baroque-satin-oud",
   "https://scentverdict.com/perfume/maison-alhambra-baroque-satin-oud-eau-de-parfum",
   "https://bloomperfume.com/blogs/new-similar/baroque-satin-oud-by-maison-alhambra"
  ]
 },
 {
  "nombre": "Fabulo Intense",
  "marca": "Maison Alhambra",
  "clave": "fabulo intense maison alhambra",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Maderas blancas",
    "normalizado": "maderas blancas",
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
   }
  ],
  "familias": [
   "cuero",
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
  "resumen": "Cuero suave con almendra amarga y un velo de lavanda. El iris y la vainilla le quitan aspereza, y el cashmeran deja una estela cálida y aterciopelada. También se vende con el nombre de Fusion Intense.",
  "fuentes": [
   "https://www.fragrancex.com/products/maison-alhambra/maison-alhambra-fabulo-intense-cologne",
   "https://www.perfume.com/maison-alhambra/maison-alhambra-fabulo-intense/men-cologne",
   "https://scentverdict.com/perfume/maison-alhambra-fabulo-intense-eau-de-parfum",
   "https://perfumebox.com/collections/lattafa/products/wp-latfus"
  ]
 },
 {
  "nombre": "Sceptre Malachite",
  "marca": "Maison Alhambra",
  "clave": "sceptre malachite maison alhambra",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "fresco",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Mandarina verde y grosella negra en una apertura brillante y algo ácida. La lavanda y la pimienta rosa le dan nervio y el vetiver lo seca al final. Fresco con carácter, buena opción para diario.",
  "fuentes": [
   "https://www.superdrug.com/fragrance/unisex-perfume/maison-alhambra-sceptre-malachite-100ml-edp-unisex/p/mp-00442949",
   "https://fragplace.com/fragrances/1426/maison-alhambra/sceptre-malachite",
   "https://www.intenseoud.com/blogs/news/sceptre-malachite",
   "https://scentverdict.com/perfume/maison-alhambra-sceptre-malachite-eau-de-parfum"
  ]
 },
 {
  "nombre": "Sceptre Bronzite",
  "marca": "Maison Alhambra",
  "clave": "sceptre bronzite maison alhambra",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "citrico",
   "fresco-especiado",
   "ambar",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Tres notas y ninguna de relleno: pomelo amargo, jengibre picante y ambroxán. Huele a limpio moderno, transparente y con más duración de la que aparenta. De los que se ponen sin pensar cuando hace calor.",
  "fuentes": [
   "https://www.fragrancenet.com/fragrances/maison-alhambra/maison-alhambra-sceptre-bronzite/eau-de-parfum",
   "https://scentverdict.com/perfume/maison-alhambra-sceptre-bronzite-eau-de-parfum",
   "https://www.intenseoud.com/en-gb/products/sceptre-malachite-sceptre-amazonite-sceptre-oceana-sceptre-bronzite-sceptre-de"
  ]
 },
 {
  "nombre": "Dark Door Sport",
  "marca": "Maison Alhambra",
  "clave": "dark door sport maison alhambra",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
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
   "citrico",
   "amaderado",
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
  "resumen": "Limón y pomelo con jengibre, afilados y muy limpios. El cedro y el vetiver le dan estructura y las hierbas del fondo mantienen el tono deportivo. Cumple en el trabajo, en el gimnasio y en verano.",
  "fuentes": [
   "https://perfumania.com/products/dark-door-sport-cologne",
   "https://emiratesoud.co.uk/products/dark-door-sport-maison-alhambra",
   "https://arabicparfums.com/en/collections/frasco-original/products/dark-door-sport-maison-alhambra",
   "https://scentverdict.com/perfume/maison-alhambra-dark-door-sport-eau-de-parfum"
  ]
 },
 {
  "nombre": "Luminous Sahara",
  "marca": "Maison Alhambra",
  "clave": "luminous sahara maison alhambra",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Almendra confitada",
    "normalizado": "almendra confitada",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "gourmand",
   "calido-especiado",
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
  "resumen": "Canela y cardamomo sobre una vainilla densa, con el azahar poniendo luz arriba. El praliné y la almendra garrapiñada lo llevan hacia la repostería. Cálido, envolvente y con buena estela.",
  "fuentes": [
   "https://vivir.com/article/maison-alhambra-luminous-sahara",
   "https://filledwithbarakah.com/products/luminous-sahara-eau-de-parfum-100ml-by-maison-alhambra-copy",
   "https://www.fragrancenet.com/fragrances/maison-alhambra/maison-alhambra-luminous-sahara/eau-de-parfum",
   "https://perfumesdupes.com/perfume/maison-alhambra/luminous-sahara-maison-alhambra-for-women-and-men"
  ]
 },
 {
  "nombre": "Sugar Me Carrot Cake",
  "marca": "Maison Alhambra",
  "clave": "sugar me carrot cake maison alhambra",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Zanahoria",
    "normalizado": "zanahoria",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Bizcocho",
    "normalizado": "bizcocho",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Avellana",
    "normalizado": "avellana",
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
    "nombre": "Tarta de queso",
    "normalizado": "tarta de queso",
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
   "gourmand",
   "dulce",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Tarta de zanahoria casi literal, con sus frutos secos, su canela y su cobertura de queso. El sándalo y el almizcle evitan que se quede en la cocina. Gourmand de capricho para días fríos.",
  "fuentes": [
   "https://arabicparfums.com/en/collections/all/products/sugar-me-carrot-cake-maison-alhambra",
   "https://emiratesoud.co.uk/products/sugar-me-carrot-cake-maison-alhambra",
   "https://www.kruidvat.nl/maison-alhambra-sugar-me-carrot-cake-100-ml/p/mp-00063608"
  ]
 },
 {
  "nombre": "Philos Rosso",
  "marca": "Maison Alhambra",
  "clave": "philos rosso maison alhambra",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "almizclado",
   "floral"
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
  "resumen": "Frambuesa madura con un chorro de limón que la despierta. Las flores apenas asoman y enseguida llega una base de vainilla y almizcle que se agarra a la piel. Afrutado, alegre y de mucha proyección.",
  "fuentes": [
   "https://www.tjhughes.co.uk/collections/fragrance/products/maison-alhambra-philos-rosso-eau-de-parfum-100ml",
   "https://fragplace.com/fragrances/73803/maison-alhambra/philos-rosso",
   "https://www.fragrancenet.com/fragrances/maison-alhambra/maison-alhambra-philos-rosso"
  ]
 },
 {
  "nombre": "Philos Centro",
  "marca": "Maison Alhambra",
  "clave": "philos centro maison alhambra",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Jacinto",
    "normalizado": "jacinto",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "afrutado",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Piña dulce con el punto verde del jacinto, una pareja poco vista. El iris y la pimienta rosa lo hacen más arreglado, y el fondo mezcla pachulí con vainilla. Llamativo sin ser empalagoso.",
  "fuentes": [
   "https://perfumania.com/products/philos-centro-unisex-fragrance",
   "https://www.tjhughes.co.uk/collections/fragrance/products/maison-alhambra-philos-centro-eau-de-parfum-100ml"
  ]
 },
 {
  "nombre": "La Vivacité",
  "marca": "Maison Alhambra",
  "clave": "la vivacite maison alhambra",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Pera y grosella negra que se funden pronto con un iris empolvado. El praliné y la vainilla lo endulzan y el pachulí lo sostiene. Femenino, elegante y goloso a partes iguales.",
  "fuentes": [
   "https://arabicparfums.com/products/la-vivacite-maison-alhambra-100ml",
   "https://www.anabis.com/uk/Alhambra-La-Vivacit%C3%A9.html",
   "https://www.fragrancenet.com/perfume/maison-alhambra/maison-alhambra-la-vivacite/eau-de-parfum"
  ]
 },
 {
  "nombre": "Veneno",
  "marca": "French Avenue",
  "clave": "veneno french avenue",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Humo",
    "normalizado": "humo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 6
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
  "resumen": "Manzana asada con canela y un hilo de humo. El tabaco ocupa el centro, algo terroso por el musgo, y la vainilla lo va endulzando. Oscuro pero cómodo, hecho para el otoño.",
  "fuentes": [
   "https://www.justmylook.com/products/french-avenue-veneno-eau-de-parfum-100ml",
   "https://www.giftexpress.com/veneno-gxp-14929.html",
   "https://lyko.com/de/french-avenue/french-avenue-veneno-edp-u-100-ml",
   "https://www.notino.co.uk/french-avenue/veneno-eau-de-parfum-unisex/"
  ]
 },
 {
  "nombre": "Veneno Scarlet",
  "marca": "French Avenue",
  "clave": "veneno scarlet french avenue",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "gourmand",
   "afrutado",
   "cuero",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Fresa y mora bañadas en caramelo, con un fondo de cuero que lo cambia todo. La canela y el cedro le dan calor y aspereza. Dulce con mala intención, para salir de noche.",
  "fuentes": [
   "https://www.fragrancehub.co.uk/products/veneno-scarlet-by-french-avenue-eau-de-parfum-100ml",
   "https://www.notino.co.uk/french-avenue/veneno-scarlet-eau-de-parfum-unisex/",
   "https://www.anabis.com/us/French-Avenue-Veneno-Scarlet-EdP-100ml.html",
   "https://www.myroyalmusk.com/collections/sweet/products/fragrance-world-french-avenue-veneno-scarlet-eau-de-parfum-100ml"
  ]
 },
 {
  "nombre": "Chocola Addict",
  "marca": "French Avenue",
  "clave": "chocola addict french avenue",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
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
   "resinoso",
   "cuero",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Chocolate con mandarina, pero servido entre incienso y cuero. La mirra lo oscurece y la vainilla lo deja suave al final. Menos postre de lo que sugiere el nombre y bastante más interesante.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/french-avenue/chocola-addict",
   "https://lyko.com/en/french-avenue/french-avenue-chocola-addict-edp-u-100-ml",
   "https://www.bjutip.com/french-avenue-chocola-addict-edp-u-100-ml",
   "https://www.druni.es/chocola-addict-french-avenue-eau-parfum-unisex"
  ]
 },
 {
  "nombre": "Cocolatte Lassi",
  "marca": "French Avenue",
  "clave": "cocolatte lassi french avenue",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Yogur",
    "normalizado": "yogur",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Notas lácteas",
    "normalizado": "notas lacteas",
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
    "nombre": "Ron",
    "normalizado": "ron",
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
   "gourmand",
   "dulce",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Batido de chocolate y yogur con vainilla por encima. El ron y el pachulí le dan un final algo canalla que compensa tanta crema. Algunas tiendas lo escriben Chocolatte Lassi.",
  "fuentes": [
   "https://www.bjutip.com/french-avenue-cocolatte-lassi-edp-u-80-ml",
   "https://www.notino.co.uk/french-avenue/chocolatte-lassi-eau-de-parfum-unisex/",
   "https://www.notino.fr/french-avenue/chocolatte-lassi-eau-de-parfum-mixte/",
   "https://zaoud.it/products/french-avenue-cocolatte-lassi-edp"
  ]
 },
 {
  "nombre": "Fierte Luna",
  "marca": "French Avenue",
  "clave": "fierte luna french avenue",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "tabaco",
   "dulce",
   "aromatico",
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
  "resumen": "Lavanda y cítricos al principio, miel con canela enseguida. El tabaco rubio y la haba tonka hacen un fondo dulce y seco a la vez. Cálido y elegante, con hechuras de barbería moderna.",
  "fuentes": [
   "https://lyko.com/de/french-avenue/french-avenue-fierte-luna-edp-u-80-ml",
   "https://www.bjutip.com/french-avenue-fierte-luna-edp-u-80-ml",
   "https://www.notino.co.uk/french-avenue/fierte-luna-eau-de-parfum-unisex/"
  ]
 },
 {
  "nombre": "Royal Blend Bourbon",
  "marca": "French Avenue",
  "clave": "royal blend bourbon french avenue",
  "concentracion": "EXTRAIT",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Whisky",
    "normalizado": "whisky",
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
    "nombre": "Roble",
    "normalizado": "roble",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Bálsamo de Perú",
    "normalizado": "balsamo de peru",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "amaderado",
   "calido-especiado",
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
  "resumen": "Un vaso de bourbon con canela y hojas de menta. La lavanda lo afina y la madera de roble recuerda a la barrica, con el bálsamo de Perú endulzando el poso. Muy licoroso: conviene probarlo antes.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/french-avenue/royal-blend-bourbon",
   "https://www.ferwer.com/product/13310",
   "https://zaoud.it/products/royal-blend-bourbon-extrait-de-parfum",
   "https://www.bjutip.com/unisex-perfumes/french-avenue-royal-blend-bourbon-exp-u-100-ml"
  ]
 },
 {
  "nombre": "Venus de Milo",
  "marca": "French Avenue",
  "clave": "venus de milo french avenue",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Néctar",
    "normalizado": "nectar",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "gourmand",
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
  "resumen": "Pera caramelizada con un corazón de jazmín y leche tibia. El benjuí y la vainilla lo vuelven cremoso, y el ambroxán le da aire y alcance. Femenino, luminoso y muy ponible.",
  "fuentes": [
   "https://lyko.com/en/fragrance/womens-perfume/eau-de-parfum/french-avenue-venus-de-milo-edp-100-ml",
   "https://www.notino.co.uk/french-avenue/venus-de-milo-eau-de-parfum-for-women/",
   "https://perfumesdupes.com/perfume/french-avenue/venus-de-milo-french-avenue-for-women",
   "https://scentadvice.com/venus-de-milo-2025-french-avenue/"
  ]
 },
 {
  "nombre": "Axis",
  "marca": "French Avenue",
  "clave": "axis french avenue",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
   "ambar",
   "dulce",
   "oriental",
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
  "resumen": "Ciruela y fresia sobre un ámbar espeso y redondo. El labdanum aporta el lado resinoso y la vainilla lo suaviza hasta dejarlo pegado a la piel. Sencillo de estructura, muy agradable en frío.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/french-avenue/axis",
   "https://www.notino.co.uk/french-avenue/axis-eau-de-parfum-unisex/",
   "https://emiratesoud.co.uk/products/axis-french-avenue",
   "https://perfumesdupes.com/perfume/french-avenue/axis-french-avenue-for-women-and-men"
  ]
 },
 {
  "nombre": "Star Men Nebula",
  "marca": "Fragrance World",
  "clave": "star men nebula fragrance world",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Whisky",
    "normalizado": "whisky",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Malta",
    "normalizado": "malta",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Turba",
    "normalizado": "turba",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "amaderado",
   "gourmand",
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
  "resumen": "Whisky de malta con café y un toque ahumado de turba. La fruta de la salida lo hace accesible y la vainilla lo redondea abajo. Masculino, contundente y de noche de invierno.",
  "fuentes": [
   "https://belvish.com/products/fragrance-world-star-men-nebula-edp-for-men",
   "https://scentverdict.com/perfume/fragrance-world-star-men-nebula-eau-de-parfum",
   "https://emiratesoud.co.uk/products/star-men-nebula-fragrance-world"
  ]
 },
 {
  "nombre": "Mocha Wood",
  "marca": "Fragrance World",
  "clave": "mocha wood fragrance world",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Avellana",
    "normalizado": "avellana",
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
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "gourmand",
   "amaderado",
   "oriental",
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
  "resumen": "Café con avellana y una hebra de azafrán, más de madera que de cafetería. El tabaco y la rosa le dan profundidad y el oud con gaiac deja un final ahumado. Intenso y con mucho fondo.",
  "fuentes": [
   "https://perfumebox.com/products/mc-framca",
   "https://fragplace.com/en/fragrances/35318/fragrance-world/mocha-wood",
   "https://opulensi.com/products/mocha-wood-perfume-100ml-edp-by-fragrance-world"
  ]
 },
 {
  "nombre": "Emir Fire Your Desire",
  "marca": "Paris Corner",
  "clave": "emir fire your desire paris corner",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Coñac",
    "normalizado": "conac",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Roble",
    "normalizado": "roble",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
   "gourmand",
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
  "resumen": "Un sorbo de coñac que enseguida se llena de canela y haba tonka. El fondo de praliné y vainilla es goloso, con el roble y el sándalo poniendo madera. Muy de noche y de abrigo.",
  "fuentes": [
   "https://www.notino.co.uk/emir/fire-your-desire-eau-de-parfum-unisex/",
   "https://www.bjutip.com/emir-fire-your-desire-edp-u-100-ml",
   "https://www.intenseoud.com/en-ca/products/fire-your-desire-emir-eau-de-parfum-spray-100ml-3-4-oz-by-paris-corner",
   "https://scentverdict.com/perfume/paris-corner-emir-fire-your-desire-eau-de-toilette"
  ]
 },
 {
  "nombre": "Emir Wild and Tobacco",
  "marca": "Paris Corner",
  "clave": "emir wild and tobacco paris corner",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "tabaco",
   "calido-especiado",
   "amaderado",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un torrente de especias, incienso y oud con algo de fruta para respirar. Debajo espera un tabaco avainillado, grande y cálido. Potente de verdad: dos pulverizaciones bastan.",
  "fuentes": [
   "https://pariscornerperfumes.com/products/wild-and-tobacco-emir",
   "https://www.parfumo.com/Perfumes/emir/wild-and-tobacco",
   "https://fraganty.ai/perfume/wild-and-tobacco"
  ]
 },
 {
  "nombre": "Emir Arcana",
  "marca": "Paris Corner",
  "clave": "emir arcana paris corner",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Maracuyá",
    "normalizado": "maracuya",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "dulce",
   "almizclado",
   "floral"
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
  "resumen": "Maracuyá y melocotón a tope, con frambuesa y grosella de acompañamiento. El heliotropo y la vainilla le dan un fondo cremoso que dura mucho. Fruta exuberante, para quien quiere que se note.",
  "fuentes": [
   "https://perfumebox.com/products/mc-pcarcn",
   "https://www.aromaconcepts.com/products/arcana-emir",
   "https://perfumeoriental.com/en/products/perfume-arcana-emir-paris-corner",
   "https://tripletraders.com/en-ca/collections/fragrance/products/arcana-eau-de-parfum-by-emir-paris-corner-100ml-3-4-fl-oz"
  ]
 },
 {
  "nombre": "Taskeen Lactéa Divina",
  "marca": "Paris Corner",
  "clave": "taskeen lactea divina paris corner",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Leche",
    "normalizado": "leche",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "gourmand",
   "floral",
   "dulce",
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
  "resumen": "Cacao e incienso para empezar, flores blancas en el centro y leche con vainilla al final. La tuberosa le da un aire adulto que lo separa de otros lácteos. Suave, denso y muy de piel.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/paris-corner/taskeen-lactea-divina",
   "https://www.anabis.com/uk/Paris-Corner-Taskeen-Lactea-Divina-EdP-100ml.html",
   "https://www.notino.co.uk/paris-corner/taskeen-lactea-eau-de-parfum-unisex/",
   "https://lyko.com/en/paris-corner/paris-corner-taskeen-lactea-divina-edp-u-100-ml"
  ]
 },
 {
  "nombre": "Qissa Gala",
  "marca": "Paris Corner",
  "clave": "qissa gala paris corner",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Notas dulces",
    "normalizado": "notas dulces",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "almizclado",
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
  "resumen": "Gardenia y tuberosa cremosas, con almendra y coco como si llevaran crema solar. La ciruela aporta jugo y la vainilla lo alarga. Un floral blanco generoso y bastante festivo.",
  "fuentes": [
   "https://www.anabis.com/us/Paris-Corner-Qissa-Gala-EdP-100ml.html",
   "https://www.notino.fr/paris-corner/qissa-gala-eau-de-parfum-pour-femme/",
   "https://scentverdict.com/perfume/paris-corner-qissa-gala-eau-de-parfum"
  ]
 },
 {
  "nombre": "Qissa Blue",
  "marca": "Paris Corner",
  "clave": "qissa blue paris corner",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Notas florales",
    "normalizado": "notas florales",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Notas atalcadas",
    "normalizado": "notas atalcadas",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 17
   }
  ],
  "familias": [
   "citrico",
   "floral",
   "amaderado",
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
  "resumen": "Cítricos con artemisa y un cuero apenas esbozado. El centro mezcla naranja, jengibre y magnolia, y el fondo es atalcado y con musgo. Fresco pero con más capas que un cítrico corriente.",
  "fuentes": [
   "https://arabicparfums.com/en/collections/perfumes-unisex/products/qissa-blue-paris-corner-100ml",
   "https://www.notino.co.uk/paris-corner/oriental-collection-qissa-eau-de-parfum-unisex",
   "https://scentverdict.com/perfume/paris-corner-qissa-blue-eau-de-parfum"
  ]
 },
 {
  "nombre": "Shiyaaka Gold",
  "marca": "Khadlaj",
  "clave": "shiyaaka gold khadlaj",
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
    "nombre": "Gardenia",
    "normalizado": "gardenia",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
   "DIA"
  ],
  "resumen": "Gardenia y almizcle limpio con pera y melocotón al lado. El sándalo y el ámbar lo cierran sin peso. Femenino, amable y de los que no molestan en ninguna parte.",
  "fuentes": [
   "https://www.justmylook.com/products/khadlaj-shiyaaka-gold-eau-de-parfum-100ml",
   "https://emiratesoud.co.uk/products/shiyaaka-gold-khadlaj",
   "https://www.notino.co.uk/khadlaj/shiyaaka-gold-eau-de-parfum-unisex/"
  ]
 },
 {
  "nombre": "Karus Secret Musk",
  "marca": "Khadlaj",
  "clave": "karus secret musk khadlaj",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "gourmand",
   "almizclado",
   "dulce",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Almizcle azucarado con frutos rojos y una punta de azafrán. El chocolate y la haba tonka lo hacen denso, y la rosa evita que sea solo dulce. Se nota a distancia y dura mucho.",
  "fuentes": [
   "https://www.anabis.com/uk/Khadlaj-Karus-Secret-Musk-EdP-100ml.html",
   "https://www.fragrancehub.co.uk/products/khalaj-karus-secret-musk-eau-de-parfum-100ml",
   "https://scentverdict.com/perfume/khadlaj-perfumes-karus-secret-musk-eau-de-parfum"
  ]
 },
 {
  "nombre": "Karus Oud Fire",
  "marca": "Khadlaj",
  "clave": "karus oud fire khadlaj",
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
    "nombre": "Davana",
    "normalizado": "davana",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
   "calido-especiado",
   "amaderado",
   "oriental",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Cardamomo con el matiz licoroso de la davana y una rosa muy especiada. El fondo es de maderas ambaradas y vainilla, cálido y con cuerpo. Oriental de noche, más de especia que de oud.",
  "fuentes": [
   "https://filledwithbarakah.com/sv/products/karus-oud-fire-eau-de-parfum-100ml-by-khadlaj",
   "https://take.app/perfumepalacekenya/p/clzqjxk6e000r142r94fqim68",
   "https://scentadvice.com/karus-oud-fire-2024-khadlaj/"
  ]
 },
 {
  "nombre": "Karus Amber Gold",
  "marca": "Khadlaj",
  "clave": "karus amber gold khadlaj",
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
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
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
    "nombre": "Narciso",
    "normalizado": "narciso",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "oriental",
   "resinoso",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Rosa oscura con grosella negra, casi de terciopelo. El narciso le da un punto animal y el fondo de oud e incienso lo hace solemne. Para quien disfruta de los orientales con flores.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Khadlaj/karus-amber-gold",
   "https://www.oasisfashion.com/product/khadlaj-perfumes-karus-amber-gold-100ml-eau-de-parfum-fragrance-for-men-and-women_p",
   "https://beautyhouse.com/products/khadlaj-karus-amber-gold-eau-de-parfum-for-everyone"
  ]
 },
 {
  "nombre": "Casabella Al Hub",
  "marca": "Le Chameau",
  "clave": "casabella al hub le chameau",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 11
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
  "resumen": "Rosa con lichi y el toque ácido del ruibarbo, fresca y muy pulida. La peonía y el almizcle la hacen esponjosa y las maderas del fondo le dan recorrido. Romántico y fácil de regalar.",
  "fuentes": [
   "https://www.notino.co.uk/le-chameau/casabella-al-hub-eau-de-parfum-for-women/",
   "https://filledwithbarakah.com/products/casabell-al-hub-eau-de-parfum-100ml-by-le-chameau",
   "https://scentverdict.com/perfume/le-chameau-casabella-al-hub-eau-de-parfum"
  ]
 },
 {
  "nombre": "Arabia The Beauty",
  "marca": "Le Chameau",
  "clave": "arabia the beauty le chameau",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "dulce",
   "amaderado",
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
  "resumen": "Piña y coco, pero con jengibre y ciprés para que no parezca un cóctel. La haba tonka y el sándalo lo vuelven cremoso y cálido. Tropical con abrigo, va bien también fuera del verano.",
  "fuentes": [
   "https://fraganty.ai/perfume/arabia-the-beauty",
   "https://filledwithbarakah.com/sv/products/arabia-the-beauty-eau-de-parfum-25ml-by-le-chameau",
   "https://arabicparfums.com/en/products/arabia-the-beauty-le-chameau-emper-100ml"
  ]
 },
 {
  "nombre": "Better Rouge",
  "marca": "Milestone",
  "clave": "better rouge milestone",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Abeto",
    "normalizado": "abeto",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "ambar",
   "amaderado",
   "especiado",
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
  "resumen": "Azafrán y jazmín sobre ámbar aéreo, ese dulzor de azúcar tostado que se huele de lejos. La rosa lo humaniza y el abeto con cedro lo seca. Moderno, difusivo y sin género.",
  "fuentes": [
   "https://underyours.com/products/milestone-better-rouge-eau-de-parfum-vaporisateur-spray-long-lasting-edp-100-ml",
   "https://wholesale55.com/?p=191001",
   "https://oasisperfumesusa.com/products/emper-milestone-better-rouge-u-edp-3-4oz"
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
