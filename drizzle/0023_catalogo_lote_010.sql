-- Catalogo precargado: lote-010 (39 fichas).
-- Generado con `npm run catalogo -- lote-010` a partir de datos/catalogo/lote-010.json.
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
  "nombre": "Light Blue Eau Intense",
  "marca": "Dolce&Gabbana",
  "clave": "light blue eau intense dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2017,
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Caléndula",
    "normalizado": "calendula",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "citrico",
   "afrutado",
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
  "resumen": "Versión más concentrada del clásico veraniego de la casa, con el limón y la manzana verde en primer plano. Un toque floral de caléndula y jazmín lo suaviza antes de asentarse en un fondo de maderas ambarinas y almizcle que dura más que el original.",
  "fuentes": [
   "https://www.lookfantastic.com/p/dolce-gabbana-light-blue-eau-intense-eau-de-parfum-25ml/11883193",
   "https://www.parfumo.com/Perfumes/Dolce_Gabbana/Light_Blue_Eau_Intense"
  ]
 },
 {
  "nombre": "The One",
  "marca": "Dolce&Gabbana",
  "clave": "the one dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2006,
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
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Azucena",
    "normalizado": "azucena",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "ambar",
   "afrutado",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Floral cálido de salida frutal, con lichi y melocotón que dan paso a lirios y jazmín. El fondo de vainilla y ámbar lo vuelve envolvente y elegante, más adecuado para la noche y los meses fríos.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dolce_Gabbana/The_One_Eau_de_Parfum",
   "https://www.theperfumeshop.com/dolce-gabbana/the-one/eau-de-parfum-spray/p/12710EDPJU"
  ]
 },
 {
  "nombre": "Devotion",
  "marca": "Dolce&Gabbana",
  "clave": "devotion dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Cítricos confitados",
    "normalizado": "citricos confitados",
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
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "floral",
   "citrico"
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
  "resumen": "Gourmand luminoso construido sobre tres pilares: cítricos confitados, azahar y vainilla. Resulta dulce y cremoso sin perder un punto fresco gracias a la flor de naranjo.",
  "fuentes": [
   "https://www.sephora.com/product/devotion-eau-de-parfum-P508461",
   "https://www.parfumo.com/Parfums/Dolce_Gabbana/devotion-eau-de-parfum"
  ]
 },
 {
  "nombre": "Dolce",
  "marca": "Dolce&Gabbana",
  "clave": "dolce dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Flor de papaya",
    "normalizado": "flor de papaya",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Amarilis",
    "normalizado": "amarilis",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Narciso",
    "normalizado": "narciso",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 7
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
  "resumen": "Floral blanco limpio y delicado, abierto con neroli y flor de papaya. Las flores acuáticas del corazón y el fondo de cashmeran y almizcle le dan una sensación suave y luminosa para el día a día.",
  "fuentes": [
   "https://www.notino.co.uk/dolce-gabbana/dolce-eau-de-parfum-for-women/p-420597/",
   "https://nstperfume.com/2014/01/06/dolce-by-dolce-gabbana-new-fragrance"
  ]
 },
 {
  "nombre": "Dolce Garden",
  "marca": "Dolce&Gabbana",
  "clave": "dolce garden dolce&gabbana",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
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
    "nombre": "Leche de almendras",
    "normalizado": "leche de almendras",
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
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Floral tropical y cremoso, con coco y frangipani en el centro tras una salida de mandarina. La leche de almendras y la vainilla del fondo le dan un aire gourmand soleado.",
  "fuentes": [
   "https://www.brownthomas.com/beauty/fragrance/women/dolce-garden-edp/2000794077.html",
   "https://www.parfumo.com/Perfumes/Dolce_Gabbana/Dolce_Garden"
  ]
 },
 {
  "nombre": "Q",
  "marca": "Dolce&Gabbana",
  "clave": "q dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2023,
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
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
   "afrutado",
   "floral",
   "almizclado",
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
  "resumen": "Afrutado jugoso centrado en la cereza, con una apertura cítrica de limón y naranja sanguina. El heliotropo aporta un matiz almendrado y el cedro con almizcle lo deja limpio y moderno.",
  "fuentes": [
   "https://www.johnlewis.com/dolce-gabbana-q-by-dolce-gabbana-eau-de-parfum/p109824415",
   "https://nstperfume.com/2023/01/16/q-by-dolce-gabbana-new-fragrance/"
  ]
 },
 {
  "nombre": "Her",
  "marca": "Burberry",
  "clave": "her burberry",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Arándano",
    "normalizado": "arandano",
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
    "nombre": "Maderas blancas",
    "normalizado": "maderas blancas",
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
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Perfume de frutos rojos y bayas oscuras muy presente desde la salida. Un corazón ligero de jazmín y violeta y un fondo de maderas blancas y almizcle lo hacen desenfadado y fácil de llevar.",
  "fuentes": [
   "https://Dillards.com/p/burberry-her-eau-de-parfum-spray/508298553",
   "https://www.parfumo.com/Perfumes/Burberry/her-eau-de-parfum"
  ]
 },
 {
  "nombre": "Goddess",
  "marca": "Burberry",
  "clave": "goddess burberry",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "aromatico"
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
  "resumen": "Un estudio de la vainilla en varias facetas, aligerado por la lavanda de salida. El jengibre y el cacao le añaden calidez y un punto especiado sin volverlo empalagoso.",
  "fuentes": [
   "https://www.theperfumeshop.com/burberry/burberry-goddess/eau-de-parfum-refillable-spray/p/17880EDPJU",
   "https://www.parfumo.com/Perfumes/Burberry/goddess-eau-de-parfum",
   "https://fashionmagazine.com/beauty-grooming/fragrance-and-nails/emma-mackey-burberry-goddess/"
  ]
 },
 {
  "nombre": "Her Elixir de Parfum",
  "marca": "Burberry",
  "clave": "her elixir de parfum burberry",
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
    "nombre": "Mora",
    "normalizado": "mora",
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
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "gourmand",
   "afrutado",
   "ambar",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Versión más intensa y oscura de Her, con fresa y mora sobre un jazmín discreto. La vainilla, el ámbar y el sándalo del fondo la convierten en una opción cálida para la noche.",
  "fuentes": [
   "https://www.theperfumeshop.com/burberry/burberry-her-elixir/eau-de-parfum-spray/p/39354EDPJU",
   "https://www.bloomingdales.com/shop/product/?ID=4483893"
  ]
 },
 {
  "nombre": "Classic",
  "marca": "Burberry",
  "clave": "classic burberry",
  "concentracion": "EDP",
  "anio": 1995,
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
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
   "DIA"
  ],
  "resumen": "Afrutado clásico de los noventa con melocotón, albaricoque y pera muy reconocibles. Se apoya en jazmín y maderas suaves y termina en vainilla y almizcle, resultando cómodo y versátil.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Burberry/Burberry_for_Women",
   "https://www.lookfantastic.com/p/burberry-classic-eau-de-parfum-50ml/12044907/"
  ]
 },
 {
  "nombre": "Brit for Her",
  "marca": "Burberry",
  "clave": "brit for her burberry",
  "concentracion": "EDT",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Lima",
    "normalizado": "lima",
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
    "nombre": "Almendra verde",
    "normalizado": "almendra verde",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Almendra confitada",
    "normalizado": "almendra confitada",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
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
    "nombre": "Caoba",
    "normalizado": "caoba",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "afrutado",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Gourmand ligero en el que la almendra es protagonista, desde la verde de la salida hasta la confitada del corazón. La peonía lo aclara y el fondo de vainilla y tonka lo deja suave y acogedor.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Burberry/Brit_for_Women_Eau_de_Toilette",
   "https://www.notino.co.uk/burberry/brit-eau-de-toilette-for-women/"
  ]
 },
 {
  "nombre": "Boss Alive",
  "marca": "Hugo Boss",
  "clave": "boss alive hugo boss",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Tomillo",
    "normalizado": "tomillo",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "floral",
   "amaderado"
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
  "resumen": "Afrutado cálido que abre con manzana y ciruela salpicadas de canela. El jazmín sambac da paso a un fondo de vainilla y maderas que lo hace envolvente y fácil de llevar.",
  "fuentes": [
   "https://www.hugoboss.com/boss-alive-eau-de-parfum-80ml/hbeu58087617_999.html",
   "https://www.fragrancenet.com/fn/perfume/hugo-boss/hugo-boss-alive/eau-de-parfum",
   "https://www.selfridges.com/HK/en/cat/hugo-boss-alive-eau-de-parfum_R03829357/"
  ]
 },
 {
  "nombre": "Boss The Scent for Her",
  "marca": "Hugo Boss",
  "clave": "boss the scent for her hugo boss",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "afrutado",
   "floral",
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
  "resumen": "Composición minimalista de tres notas: melocotón jugoso, osmanthus de matiz albaricoque y almizcle blanco. Resulta suave, afrutada y piel, fácil de llevar a cualquier hora.",
  "fuentes": [
   "https://www.myer.com.au/p/boss-the-scent-eau-de-parfum",
   "https://lookfantastic.com/p/hugo-boss-boss-the-scent-eau-de-parfum-for-her-50ml/15742049"
  ]
 },
 {
  "nombre": "Boss Ma Vie Pour Femme",
  "marca": "Hugo Boss",
  "clave": "boss ma vie pour femme hugo boss",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Flor de cactus",
    "normalizado": "flor de cactus",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "fresco",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Floral fresco y luminoso que gira en torno a la flor de cactus. Fresia, rosa y jazmín le dan un corazón delicado y el cedro lo asienta con un fondo seco y limpio.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Hugo_Boss/Ma_Vie_pour_Femme",
   "https://nstperfume.com/2014/05/08/hugo-boss-ma-vie-pour-femme-new-perfume/",
   "https://www.hugoboss.com/boss-ma-vie-pour-femme-eau-de-parfum-30ml/737052802749.html"
  ]
 },
 {
  "nombre": "Shalimar",
  "marca": "Guerlain",
  "clave": "shalimar guerlain",
  "concentracion": "EDP",
  "anio": 1925,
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "oriental",
   "ambar",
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
  "resumen": "Uno de los orientales fundacionales de la perfumería, con un contraste marcado entre la bergamota fresca y un fondo denso de vainilla, incienso y bálsamos. Es cálido, sensual y de gran estela.",
  "fuentes": [
   "https://www.guerlain.com/sg/en-sg/p/shalimar-eau-de-parfum-G011354.html",
   "https://Dillards.com/p/guerlain-shalimar-eau-de-parfum-spray/502417851",
   "https://en.parfumdreams.de/GUERLAIN/Womens-fragrances/Shalimar/Eau-de-Parfum-Spray/index_14404.aspx"
  ]
 },
 {
  "nombre": "Mon Guerlain",
  "marca": "Guerlain",
  "clave": "mon guerlain guerlain",
  "concentracion": "EDP",
  "anio": 2017,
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
    "nombre": "Iris",
    "normalizado": "iris",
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
   },
   {
    "nombre": "Regaliz",
    "normalizado": "regaliz",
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
   "oriental",
   "dulce",
   "aromatico",
   "floral"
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
  "resumen": "Une la frescura aromática de la lavanda con un fondo cremoso de vainilla y sándalo. El iris y el jazmín del corazón le dan elegancia y lo alejan de lo puramente dulce.",
  "fuentes": [
   "https://www.theperfumeshop.com/guerlain/mon-guerlain/eau-de-parfum-spray/p/22010EDPJU",
   "https://theperfumegirl.com/perfumes/fragrances/guerlain/mon-guerlain",
   "https://www.scento.com/perfumes/mon-guerlain-guerlain.md"
  ]
 },
 {
  "nombre": "La Petite Robe Noire",
  "marca": "Guerlain",
  "clave": "la petite robe noire guerlain",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Cereza negra",
    "normalizado": "cereza negra",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Té negro",
    "normalizado": "te negro",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "gourmand",
   "chipre"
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
  "resumen": "Rosa vestida de cereza negra, golosa y desenfadada. El pachulí y el té negro del fondo le dan un contrapunto oscuro que equilibra el dulzor de la tonka.",
  "fuentes": [
   "https://openers.jp/en/beauty/beauty_news/19070",
   "https://www.guerlain.com/int/en-int/p/la-petite-robe-noire-eau-de-parfum-G018105.html"
  ]
 },
 {
  "nombre": "Aqua Allegoria Mandarine Basilic",
  "marca": "Guerlain",
  "clave": "aqua allegoria mandarine basilic guerlain",
  "concentracion": "EDT",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Clementina",
    "normalizado": "clementina",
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
    "nombre": "Té verde",
    "normalizado": "te verde",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Manzanilla",
    "normalizado": "manzanilla",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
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
  "resumen": "Cítrico soleado de mandarina y clementina con un giro aromático de albahaca y té verde. Ligero y chispeante, pensado para el calor y el uso diario.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Guerlain/Aqua_Allegoria_Mandarine_Basilic",
   "https://www.scento.com/at/perfumes/aqua-allegoria-mandarine-basilic-guerlain",
   "https://www.escentual.com/blog/2014/06/18/guerlain-aqua-allegoria-collection-review/"
  ]
 },
 {
  "nombre": "Aqua Allegoria Pera Granita",
  "marca": "Guerlain",
  "clave": "aqua allegoria pera granita guerlain",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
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
   "afrutado",
   "citrico",
   "fresco",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Pera jugosa y helada sobre una base cítrica muy refrescante. El azahar y el osmanthus aportan un toque floral y el almizcle blanco lo deja limpio y ligero.",
  "fuentes": [
   "https://nstperfume.com/2016/02/05/guerlain-pera-granita-new-fragrance",
   "https://www.scento.com/perfumes/aqua-allegoria-pera-granita-guerlain.md",
   "https://www.sephora.co.uk/p/guerlain-aqua-allegoria-pera-granita-eau-de-toilette"
  ]
 },
 {
  "nombre": "Samsara",
  "marca": "Guerlain",
  "clave": "samsara guerlain",
  "concentracion": "EDP",
  "anio": 1989,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "amaderado",
   "oriental",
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
  "resumen": "Oriental amaderado en el que el sándalo cremoso es el gran protagonista. El jazmín y el ylang-ylang le dan opulencia floral y la vainilla redondea un fondo cálido y duradero.",
  "fuentes": [
   "https://www.scento.com/perfumes/samsara-eau-de-parfum-guerlain.md",
   "https://makeup.uk/product/2563",
   "https://nstperfume.com/2010/07/05/guerlain-samsara-perfume-review/"
  ]
 },
 {
  "nombre": "L'Heure Bleue",
  "marca": "Guerlain",
  "clave": "l'heure bleue guerlain",
  "concentracion": "EDP",
  "anio": 1912,
  "notas": [
   {
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "atalcado",
   "oriental",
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
  "resumen": "Clásico melancólico y atalcado que abre con anís y bergamota. El clavel y el neroli dan paso a un fondo empolvado de iris, vainilla y benjuí, suave y nostálgico.",
  "fuentes": [
   "https://www.guerlain.com/uk/en-uk/p/les-legendaires-lheure-bleue-1912---eau-de-parfum-P025108.html"
  ]
 },
 {
  "nombre": "Mitsouko",
  "marca": "Guerlain",
  "clave": "mitsouko guerlain",
  "concentracion": "EDP",
  "anio": 1919,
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
   "chipre",
   "afrutado",
   "amaderado",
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
  "resumen": "Chipre afrutado de referencia, donde el melocotón se funde con rosa y jazmín. El musgo de roble, el vetiver y las especias le dan un fondo seco, sombrío y muy elegante.",
  "fuentes": [
   "https://Www.Wikipedia.org/wiki/Mitsouko",
   "https://www.guerlain.com/uk/en-uk/p/les-legendaires-mitsouko---eau-de-parfum-P024104.html",
   "https://www.scento.com/perfumes/mitsouko-eau-de-parfum-guerlain.md"
  ]
 },
 {
  "nombre": "Twilly d'Hermès",
  "marca": "Hermès",
  "clave": "twilly d'hermes hermes",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
   "especiado",
   "floral",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Floral especiado y juvenil donde el jengibre confitado da chispa a la tuberosa. El sándalo lácteo del fondo lo suaviza y le da un acabado cremoso.",
  "fuentes": [
   "https://www.hermes.com/us/en/product/twilly-d-hermes-eau-de-parfum-V107265V0/",
   "https://nstperfume.com/2017/07/26/twilly-dhermes-new-perfume/"
  ]
 },
 {
  "nombre": "Un Jardin sur la Lagune",
  "marca": "Hermès",
  "clave": "un jardin sur la lagune hermes",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Sal",
    "normalizado": "sal",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Pitosporo",
    "normalizado": "pitosporo",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Azucena",
    "normalizado": "azucena",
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
   "floral",
   "marino",
   "fresco",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Jardín de flores blancas junto al agua, con magnolia, pitosporo y azucena. Un matiz salino y acuático y un fondo amaderado ligero le dan un aire luminoso y sereno.",
  "fuentes": [
   "https://www.hermes.com/us/en/product/un-jardin-sur-la-lagune-eau-de-toilette-V100082V0",
   "https://nstperfume.com/2019/02/15/hermes-un-jardin-sur-la-lagune-new-fragrance/"
  ]
 },
 {
  "nombre": "Eau des Merveilles",
  "marca": "Hermès",
  "clave": "eau des merveilles hermes",
  "concentracion": "EDT",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "ambar",
   "amaderado",
   "mineral",
   "especiado"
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
  "resumen": "Ámbar luminoso y salino, muy diferente de los ámbares densos habituales. La naranja y el elemí abren con brillo y el fondo de maderas, abeto y musgo le da un carácter seco y resinoso.",
  "fuentes": [
   "https://www.tendance-parfums.com/en/hermes-eau-des-merveilles.html?variante=193154",
   "https://perfumania.com/products/eau-des-merveilles-by-hermes-for-women-eau-de-toilette-spray",
   "https://www.hermes.com/au/en/product/eau-des-merveilles-eau-de-toilette-V107291V0/"
  ]
 },
 {
  "nombre": "Barénia",
  "marca": "Hermès",
  "clave": "barenia hermes",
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
    "nombre": "Baya milagrosa",
    "normalizado": "baya milagrosa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Lirio mariposa",
    "normalizado": "lirio mariposa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Roble",
    "normalizado": "roble",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "chipre",
   "amaderado",
   "afrutado",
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
  "resumen": "Chipre contemporáneo que combina una fruta jugosa con una flor blanca especiada. El pachulí y las maderas de roble le dan un fondo seco y refinado.",
  "fuentes": [
   "https://www.woolworths.co.za/prod/_/A-509105406",
   "https://www.hermes.com/au/en/product/barenia-eau-de-parfum-V110436V0/",
   "https://nstperfume.com/2024/08/15/hermes-barenia-new-perfume"
  ]
 },
 {
  "nombre": "Euphoria",
  "marca": "Calvin Klein",
  "clave": "euphoria calvin klein",
  "concentracion": "EDP",
  "anio": 2005,
  "notas": [
   {
    "nombre": "Granada",
    "normalizado": "granada",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Caqui",
    "normalizado": "caqui",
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
    "nombre": "Orquídea negra",
    "normalizado": "orquidea negra",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Loto",
    "normalizado": "loto",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Champaca",
    "normalizado": "champaca",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
   "afrutado",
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
  "resumen": "Oriental afrutado de salida exótica con granada y caqui. La orquídea negra aporta un corazón cremoso y el fondo de ámbar y maderas lo vuelve sensual y nocturno.",
  "fuentes": [
   "https://www.theperfumeshop.com/calvin-klein/euphoria-for-women/eau-de-parfum-spray/p/25400EDPJU",
   "https://www.macys.com/shop/product/calvin-klein-euphoria-eau-de-parfum-fragrance-collection-for-women?ID=172246"
  ]
 },
 {
  "nombre": "Obsession",
  "marca": "Calvin Klein",
  "clave": "obsession calvin klein",
  "concentracion": "EDP",
  "anio": 1985,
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "oriental",
   "calido-especiado",
   "ambar",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oriental especiado emblemático de los ochenta, cálido y denso. Las flores blancas y las especias se apoyan en un fondo de ámbar, musgo y almizcle con mucha presencia.",
  "fuentes": [
   "https://www.ulta.com/p/obsession-eau-de-parfum-2513",
   "https://www.macys.com/shop/product/calvin-klein-obsession-fragrance-collection-for-women?ID=16405",
   "https://www.parfumo.com/Perfumes/Calvin_Klein/Obsession_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "Eternity",
  "marca": "Calvin Klein",
  "clave": "eternity calvin klein",
  "concentracion": "EDP",
  "anio": 1988,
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
    "nombre": "Azucena",
    "normalizado": "azucena",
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
    "nombre": "Clavel",
    "normalizado": "clavel",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 11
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
  "resumen": "Floral limpio y clásico, con un ramo de flores blancas y rosa sobre una salida cítrica. El sándalo y el almizcle le dan un fondo suave que lo hace muy ponible a diario.",
  "fuentes": [
   "https://www.theperfumeshop.com/calvin-klein/eternity/eau-de-parfum-spray/p/25250EDPJU",
   "https://www.calvinklein.us/en/eternity-eau-de-parfum-for-women/LX000100.html",
   "https://www.parfumo.com/Perfumes/Calvin_Klein/Eternity_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "CK Be",
  "marca": "Calvin Klein",
  "clave": "ck be calvin klein",
  "concentracion": "EDT",
  "anio": 1996,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Hierba",
    "normalizado": "hierba",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
    "nivel": "FONDO",
    "orden": 17
   }
  ],
  "familias": [
   "aromatico",
   "almizclado",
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
  "resumen": "Unisex aromático y limpio de los noventa, con lavanda, menta y enebro en la salida. Se vuelve suave y almizclado con un fondo cremoso de sándalo y vainilla.",
  "fuentes": [
   "https://www.scento.com/perfumes/ck-be-calvin-klein",
   "https://www.mightyape.co.nz/product/calvin-klein-ck-be-fragrance-edt-100ml/22943227"
  ]
 },
 {
  "nombre": "Daisy Love",
  "marca": "Marc Jacobs",
  "clave": "daisy love marc jacobs",
  "concentracion": "EDT",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Mora de los pantanos",
    "normalizado": "mora de los pantanos",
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
    "nombre": "Margarita",
    "normalizado": "margarita",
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
    "nombre": "Madera flotante",
    "normalizado": "madera flotante",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Floral afrutado y tierno con bayas en la salida y pétalos de margarita en el corazón. El almizcle y la madera flotante lo dejan suave y ligeramente cremoso.",
  "fuentes": [
   "https://www.theperfumeshop.com/marc-jacobs/daisy-love/eau-de-toilette-spray/p/26640EDTJU",
   "https://www.ferwer.com/product/14302",
   "https://sephora.com/product/daisy-love-P431151"
  ]
 },
 {
  "nombre": "Perfect",
  "marca": "Marc Jacobs",
  "clave": "perfect marc jacobs",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Narciso",
    "normalizado": "narciso",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Leche de almendras",
    "normalizado": "leche de almendras",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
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
   "floral",
   "gourmand",
   "amaderado",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Combina el ruibarbo ácido y el narciso con una leche de almendras cremosa. El cashmeran y el cedro le dan un fondo amaderado suave y acogedor.",
  "fuentes": [
   "https://www.theperfumeshop.com/marc-jacobs/perfect/eau-de-parfum-spray/p/1249283",
   "https://johnlewis.com/marc-jacobs-perfect-marc-jacobs-eau-de-parfum/p5116036"
  ]
 },
 {
  "nombre": "Daisy Eau So Fresh",
  "marca": "Marc Jacobs",
  "clave": "daisy eau so fresh marc jacobs",
  "concentracion": "EDT",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "afrutado",
   "floral",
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
  "resumen": "Versión chispeante y afrutada de Daisy, con pomelo, pera y frambuesa al principio. Un corazón floral ligero y un fondo de almizcle la hacen alegre y desenfadada.",
  "fuentes": [
   "https://nstperfume.com/2010/11/25/marc-jacobs-daisy-eau-so-fresh-new-fragrance/",
   "https://perfumeshrine.blogspot.com/2011/02/marc-jacobs-daisy-eau-so-fresh.html",
   "https://sephora.com/product/daisy-eau-so-fresh-P281424"
  ]
 },
 {
  "nombre": "For Her",
  "marca": "Narciso Rodriguez",
  "clave": "for her narciso rodriguez",
  "concentracion": "EDP",
  "anio": 2005,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "almizclado",
   "floral",
   "amaderado",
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
  "resumen": "Gira en torno al almizcle característico de la marca, aquí envuelto en rosa y melocotón. Es más empolvado y amaderado que la versión en EDT, y gana calidez con el ámbar.",
  "fuentes": [
   "https://www.tendance-parfums.com/en/for-her-eau-de-parfum-narciso-rodriguez.html",
   "https://www.parfumo.com/Perfumes/Narciso_Rodriguez/For_Her_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "For Her",
  "marca": "Narciso Rodriguez",
  "clave": "for her narciso rodriguez",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "almizclado",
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
  "resumen": "El primer perfume de la marca, construido sobre un almizcle suave y sensual. El osmanthus y el azahar lo hacen más floral y luminoso que el EDP, con un fondo discreto de pachulí.",
  "fuentes": [
   "https://www.sephora.co.uk/p/narciso-rodriguez-for-her-eau-de-toilette",
   "https://lookfantastic.com/c/brands/narciso-rodriguez/",
   "https://www.parfumo.com/Perfumes/Narciso_Rodriguez/For_Her_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Narciso Poudrée",
  "marca": "Narciso Rodriguez",
  "clave": "narciso poudree narciso rodriguez",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "atalcado",
   "almizclado",
   "floral",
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
  "resumen": "Variación empolvada del almizcle de Narciso, con jazmín y rosa muy suaves. El cedro y el vetiver dejan un fondo limpio que recuerda a piel recién maquillada.",
  "fuentes": [
   "https://harveynichols.com/narciso-rodriguez/narciso-poudree-eau-de-parfum-50ml-585336-82451",
   "https://www.tendance-parfums.com/en/narciso-rodriguez-narciso-poudree.html",
   "https://www.lookfantastic.com/p/narciso-rodriguez-narciso-poudree-eau-de-parfum-90ml/12127911"
  ]
 },
 {
  "nombre": "For Her Musc Noir Rose",
  "marca": "Narciso Rodriguez",
  "clave": "for her musc noir rose narciso rodriguez",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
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
   "almizclado",
   "ambar",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Rosa y tuberosa sobre el almizcle de la línea For Her, con un toque afrutado de ciruela. La vainilla del fondo la hace más cálida y sensual que Musc Noir.",
  "fuentes": [
   "https://www.tendance-parfums.com/en/for-her-musc-noir-rose.html",
   "https://www.adorebeauty.com.au/p/narciso-rodriguez/narciso-rodriguez-for-her-musc-noir-rose-edp-50ml.html",
   "https://cew.org/award/musc-noir-rose-2023/"
  ]
 },
 {
  "nombre": "Womanity",
  "marca": "Mugler",
  "clave": "womanity mugler",
  "concentracion": "EDP",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Caviar",
    "normalizado": "caviar",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Hojas de higuera",
    "normalizado": "hojas de higuera",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Madera de higuera",
    "normalizado": "madera de higuera",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "afrutado",
   "mineral",
   "verde",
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
  "resumen": "Perfume poco convencional que enfrenta el dulzor del higo a un acorde salado de caviar. Las hojas y la madera de higuera le dan un fondo verde y lechoso muy original.",
  "fuentes": [
   "https://www.osmoz.com/perfumes/thierry-mugler/2182/womanity",
   "https://scentverdict.com/perfume/mugler-womanity-eau-de-parfum",
   "https://www.mugler.co.uk/fragrance/women/womanity/womanity-eau-de-parfum/M01090105.html?start=1"
  ]
 },
 {
  "nombre": "Flower by Kenzo",
  "marca": "Kenzo",
  "clave": "flower by kenzo kenzo",
  "concentracion": "EDP",
  "anio": 2000,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "atalcado",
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
   "DIA"
  ],
  "resumen": "Floral empolvado inspirado en una flor sin olor, la amapola. Rosa y violeta se apoyan en almizcle blanco y vainilla, creando una estela suave y cosmética.",
  "fuentes": [
   "https://theperfumeshop.com/kenzo/kenzo-flower/eau-de-parfum-spray/p/24600EDPJU",
   "https://www.escentual.com/kenzo/flower/kenzoflower011/"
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
