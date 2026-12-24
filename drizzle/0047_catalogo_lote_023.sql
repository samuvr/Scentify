-- Catalogo precargado: lote-023 (42 fichas).
-- Generado con `npm run catalogo -- lote-023` a partir de datos/catalogo/lote-023.json.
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
  "nombre": "Fougère Royale",
  "marca": "Houbigant",
  "clave": "fougere royale houbigant",
  "concentracion": "EDP",
  "anio": 2010,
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
    "nombre": "Manzanilla",
    "normalizado": "manzanilla",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Lila",
    "normalizado": "lila",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "fougere",
   "aromatico",
   "verde",
   "especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Recreación moderna del perfume que dio nombre a la familia fougère. Lavanda y hierbas con un punto amargo dan paso a geranio y clavel especiado, sobre musgo, tonka y pachulí. Clásico, elegante y de barbería cara.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Houbigant/Fougere-Royale-2010-10891.html",
   "https://www.parfumo.com/Perfumes/Houbigant/Fougere_Royale_2010"
  ]
 },
 {
  "nombre": "Green Water",
  "marca": "Jacques Fath",
  "clave": "green water jacques fath",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Estragón",
    "normalizado": "estragon",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Alcaravea",
    "normalizado": "alcaravea",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 13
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
  "resumen": "Reinterpretación de Cécile Zarokian de un clásico de la casa de los años cuarenta. El neroli y los cítricos chispean junto a menta, albahaca y estragón, con un fondo discreto de musgo y vetiver. Una colonia verde de mucho carácter para el calor.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Jacques-Fath/Green-Water-32569.html",
   "https://www.parfumo.com/Perfumes/Jacques_Fath/green-water-2016",
   "https://basenotes.com/fragrances/faths-essentials-green-water-by-jacques-fath.26148306",
   "https://nstperfume.com/2016/05/14/faths-essentials-by-jacques-fath-new-fragrances/"
  ]
 },
 {
  "nombre": "White Linen",
  "marca": "Estée Lauder",
  "clave": "white linen estee lauder",
  "concentracion": "EDP",
  "anio": 1978,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Jacinto",
    "normalizado": "jacinto",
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
    "nombre": "Clavel",
    "normalizado": "clavel",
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
    "nombre": "Lila",
    "normalizado": "lila",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "FONDO",
    "orden": 18
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 19
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 20
   }
  ],
  "familias": [
   "floral",
   "atalcado",
   "chipre",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Aldehídos luminosos y flores blancas que evocan la ropa recién planchada. La rosa y la violeta dan un tacto jabonoso y el musgo con vetiver lo mantiene seco. Limpio, pulcro y muy formal.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Estee-Lauder/White-Linen-542.html",
   "https://basenotes.com/fragrances/white-linen-by-estee-lauder.10211306",
   "https://www.parfumo.com/Perfumes/Estee_Lauder/White_Linen"
  ]
 },
 {
  "nombre": "Knowing",
  "marca": "Estée Lauder",
  "clave": "knowing estee lauder",
  "concentracion": "EDP",
  "anio": 1988,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Pitosporo",
    "normalizado": "pitosporo",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "chipre",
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
  "resumen": "Chipre floral de los ochenta, denso y seguro de sí mismo. Rosa, mimosa y ciruela se hunden en un fondo oscuro de musgo, pachulí y vetiver. Tiene mucha presencia y pide ropa de abrigo.",
  "fuentes": [
   "https://www.theperfumeshop.com/estee-lauder/knowing/eau-de-parfum-spray/p/26800EDPJU",
   "https://www.parfumo.com/Perfumes/Estee_Lauder/Knowing_Eau_de_Parfum",
   "https://www.fragrantica.com/perfume/Estee-Lauder/Knowing-548.html"
  ]
 },
 {
  "nombre": "Paloma Picasso",
  "marca": "Paloma Picasso",
  "clave": "paloma picasso paloma picasso",
  "concentracion": "EDP",
  "anio": 1984,
  "notas": [
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Angélica",
    "normalizado": "angelica",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Jacinto",
    "normalizado": "jacinto",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Civeta",
    "normalizado": "civeta",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Castóreo",
    "normalizado": "castoreo",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "chipre",
   "floral",
   "especiado",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Chipre rotundo, conocido también como Mon Parfum. Clavel, cilantro y rosa abren con fuerza y el fondo de musgo, castóreo y civeta le da un lado animal inconfundible. Teatral, de labios rojos y noche larga.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Paloma-Picasso/Paloma-Picasso-1009.html",
   "https://www.parfumo.com/Perfumes/Paloma_Picasso/Paloma_Picasso_Mon_Parfum_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "Escape",
  "marca": "Calvin Klein",
  "clave": "escape calvin klein",
  "concentracion": "EDP",
  "anio": 1991,
  "notas": [
   {
    "nombre": "Melón",
    "normalizado": "melon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Manzanilla",
    "normalizado": "manzanilla",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Tagete",
    "normalizado": "tagete",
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
    "nombre": "Jacinto",
    "normalizado": "jacinto",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 7
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 8
   },
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
    "nivel": "SALIDA",
    "orden": 9
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 14
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "CORAZON",
    "orden": 15
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 18
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 19
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 20
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 21
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 22
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "marino",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Frutal acuático muy de principios de los noventa. Melón, manzana y manzanilla flotan sobre un ramo de rosa y jazmín, con un final suave de sándalo y almizcle. Evoca aire libre y vacaciones.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Calvin-Klein/Escape-271.html",
   "https://basenotes.com/fragrances/escape-by-calvin-klein.10210512",
   "https://www.parfumo.com/Perfumes/Calvin_Klein/Escape_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "Contradiction",
  "marca": "Calvin Klein",
  "clave": "contradiction calvin klein",
  "concentracion": "EDP",
  "anio": 1997,
  "notas": [
   {
    "nombre": "Azucena",
    "normalizado": "azucena",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Seringa",
    "normalizado": "seringa",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Eucalipto",
    "normalizado": "eucalipto",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Lila",
    "normalizado": "lila",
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
    "nombre": "Mora",
    "normalizado": "mora",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 12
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
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Ramo de flores claras atravesado por una nota de eucalipto que sorprende. El contraste entre lo fresco y lo cremoso se resuelve en un fondo de sándalo, tonka y almizcle. Pulido y poco dulce.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Calvin-Klein/Contradiction-255.html",
   "https://basenotes.com/fragrances/contradiction-by-calvin-klein.10210515",
   "https://www.parfumo.com/Perfumes/Calvin_Klein/Contradiction_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "Truth",
  "marca": "Calvin Klein",
  "clave": "truth calvin klein",
  "concentracion": "EDP",
  "anio": 2000,
  "notas": [
   {
    "nombre": "Bambú",
    "normalizado": "bambu",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Trébol",
    "normalizado": "trebol",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Mora",
    "normalizado": "mora",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "verde",
   "floral",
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
  "resumen": "Floral verde de aire natural, con bambú y trébol recién cortados. La peonía y la mimosa lo suavizan antes de un fondo de almizcle y vainilla pegado a la piel. Sereno y discreto.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Calvin-Klein/Truth-267.html",
   "https://basenotes.com/fragrances/truth-calvin-klein-by-calvin-klein.10210516",
   "https://www.notino.co.uk/calvin-klein/truth-eau-de-parfum-for-women/"
  ]
 },
 {
  "nombre": "Giorgio",
  "marca": "Giorgio Beverly Hills",
  "clave": "giorgio giorgio beverly hills",
  "concentracion": "EDT",
  "anio": 1981,
  "notas": [
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Manzanilla",
    "normalizado": "manzanilla",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 17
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
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Floral blanco enorme, símbolo del exceso californiano de los ochenta. Tuberosa y gardenia se mezclan con melocotón y azahar sobre un fondo cálido de maderas y vainilla. Con una pulsación basta: se nota desde lejos.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Giorgio-Beverly-Hills/Giorgio-1889.html",
   "https://www.parfumo.com/Parfums/Giorgio_Beverly_Hills/Giorgio_Eau_de_Toilette",
   "https://basenotes.com/fragrances/giorgio-by-giorgio-beverly-hills.10211524"
  ]
 },
 {
  "nombre": "Charlie",
  "marca": "Revlon",
  "clave": "charlie revlon",
  "concentracion": "EDT",
  "anio": 1973,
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
    "nombre": "Gálbano",
    "normalizado": "galbano",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "floral",
   "verde",
   "chipre",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Floral aldehídico y verde que acercó el perfume a la vida diaria en los setenta. Jacinto y gálbano le dan un arranque vivo, y el musgo con sándalo deja una estela limpia y algo atalcada. Desenfadado y con encanto retro.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Revlon/Charlie-3141.html",
   "https://www.parfumo.com/Perfumes/Revlon/charlie-eau-de-toilette",
   "https://basenotes.com/fragrances/charlie-charlie-blue-by-revlon.10212797"
  ]
 },
 {
  "nombre": "Roma",
  "marca": "Laura Biagiotti",
  "clave": "roma laura biagiotti",
  "concentracion": "EDT",
  "anio": 1988,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Jacinto",
    "normalizado": "jacinto",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Civeta",
    "normalizado": "civeta",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "oriental",
   "ambar",
   "floral",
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
  "resumen": "Oriental italiano con una salida sorprendentemente fresca de menta y grosella. Las flores especiadas llevan a un fondo de mirra, ámbar y vainilla, cálido y algo polvoriento. Acogedor y con sabor clásico.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Laura-Biagiotti/Roma-628.html",
   "https://www.parfumo.com/Perfumes/Laura_Biagiotti/Roma",
   "https://basenotes.com/fragrances/roma-by-laura-biagiotti.10212092"
  ]
 },
 {
  "nombre": "Roma Uomo",
  "marca": "Laura Biagiotti",
  "clave": "roma uomo laura biagiotti",
  "concentracion": "EDT",
  "anio": 1992,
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Laurel",
    "normalizado": "laurel",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Abeto balsámico",
    "normalizado": "abeto balsamico",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Massoia",
    "normalizado": "massoia",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "ambar",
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
  "resumen": "Masculino de Annick Menardo que une hierbas mediterráneas y maderas cremosas. El laurel y la albahaca refrescan la salida, y el benjuí con la massoia deja un fondo suave, casi lechoso. Cálido sin resultar pesado.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Laura-Biagiotti/Roma-Uomo-629.html",
   "https://www.parfumo.com/Perfumes/Laura_Biagiotti/Roma_Uomo_Eau_de_Toilette",
   "https://basenotes.com/fragrances/roma-uomo-by-laura-biagiotti.26121377"
  ]
 },
 {
  "nombre": "Cheap & Chic",
  "marca": "Moschino",
  "clave": "cheap & chic moschino",
  "concentracion": "EDT",
  "anio": 1995,
  "notas": [
   {
    "nombre": "Yuzu",
    "normalizado": "yuzu",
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
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
    "nivel": "FONDO",
    "orden": 16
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
  "resumen": "Floral risueño con salida de yuzu y petit grain. La peonía, la violeta y la rosa forman un ramo ligero que se apoya en sándalo, vainilla y almizcle. Alegre y fácil de llevar, como su frasco de dibujos animados.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Moschino/Cheap-Chic-727.html",
   "https://www.parfumo.com/Perfumes/Moschino/Cheap_and_Chic",
   "https://basenotes.com/fragrances/cheap-and-chic-by-moschino.10212484"
  ]
 },
 {
  "nombre": "Pour Homme",
  "marca": "Dolce&Gabbana",
  "clave": "pour homme dolce&gabbana",
  "concentracion": "EDT",
  "anio": 1994,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Estragón",
    "normalizado": "estragon",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 18
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 19
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "FONDO",
    "orden": 20
   }
  ],
  "familias": [
   "aromatico",
   "fougere",
   "tabaco",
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
  "resumen": "Aromático italiano de lavanda, salvia y cítricos con un corazón especiado. El tabaco y la tonka del fondo lo vuelven seco y cálido a la vez. Un clásico de los noventa, elegante en cualquier contexto.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Dolce-Gabbana/Dolce-Gabbana-pour-Homme-1994-483.html",
   "https://basenotes.com/fragrances/dolce-gabbana-pour-homme-by-dolce-gabbana.26120463",
   "https://www.parfumo.com/Perfumes/Dolce_Gabbana/Dolce__Gabbana_pour_Homme_1994_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Velvet Desert Oud",
  "marca": "Dolce&Gabbana",
  "clave": "velvet desert oud dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "amaderado",
   "cuero",
   "tabaco",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oud ahumado y seco de la colección Velvet, inspirado en Oriente Medio. El incienso y el tabaco envuelven un corazón de azafrán y cuero, con el oud sostenido por almizcle. Intenso y ceremonial.",
  "fuentes": [
   "https://www.lookfantastic.com/p/dolce-gabbana-velvet-desert-oud-eau-de-parfum-100ml/15271494",
   "https://www.sephora.com/product/velvet-desert-oud-edp-P517238",
   "https://www.fragrantica.com/perfume/Dolce-Gabbana/Velvet-Desert-Oud-18165.html"
  ]
 },
 {
  "nombre": "1881 pour Homme",
  "marca": "Cerruti",
  "clave": "1881 pour homme cerruti",
  "concentracion": "EDT",
  "anio": 1990,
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
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Estragón",
    "normalizado": "estragon",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 7
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "SALIDA",
    "orden": 8
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Abeto balsámico",
    "normalizado": "abeto balsamico",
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
   "aromatico",
   "amaderado",
   "verde",
   "fougere"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Aromático de hierbas y coníferas que recuerda a un paseo entre cipreses. La lavanda y el enebro abren limpios, un toque floral los redondea y el fondo queda en sándalo y abeto. Correcto, sobrio y muy de camisa blanca.",
  "fuentes": [
   "https://basenotes.com/fragrances/1881-pour-homme-by-cerruti.26120019",
   "https://www.fragrantica.com/perfume/Cerruti/1881-Men-329.html",
   "https://www.parfumo.com/Perfumes/Cerruti/1881_pour_Homme_1990_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Pour Homme",
  "marca": "Lapidus",
  "clave": "pour homme lapidus",
  "concentracion": "EDT",
  "anio": 1987,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Artemisa",
    "normalizado": "artemisa",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Pino",
    "normalizado": "pino",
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
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Alcaravea",
    "normalizado": "alcaravea",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 14
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 15
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "CORAZON",
    "orden": 16
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 18
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 19
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 20
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 21
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 22
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 23
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 24
   }
  ],
  "familias": [
   "especiado",
   "amaderado",
   "tabaco",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Potencia ochentera de piña y miel sobre tabaco, incienso y musgo. Mezcla lo dulce y lo resinoso sin ninguna timidez y dura muchísimo. Para quien disfruta de los masculinos de la vieja escuela.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Ted-Lapidus/Lapidus-Pour-Homme-5943.html",
   "https://basenotes.com/fragrances/lapidus-pour-homme-by-ted-lapidus.26120959",
   "https://www.parfumo.com/Perfumes/Ted_Lapidus/Lapidus_pour_Homme_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Visit",
  "marca": "Azzaro",
  "clave": "visit azzaro",
  "concentracion": "EDT",
  "anio": 2003,
  "notas": [
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "amaderado",
   "especiado",
   "resinoso",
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
  "resumen": "Amaderado especiado de Annick Menardo, seco y moderno. Cardamomo y nuez moscada dan entrada a un corazón de cedro, gaiac e incienso, con un final de almizcle limpio. Sobrio y muy cómodo en otoño.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Azzaro/Visit-For-Men-598.html",
   "https://basenotes.com/fragrances/visit-by-azzaro.26121334",
   "https://www.parfumo.com/Perfumes/Azzaro/Visit_for_Men_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Zino",
  "marca": "Davidoff",
  "clave": "zino davidoff",
  "concentracion": "EDT",
  "anio": 1986,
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   }
  ],
  "familias": [
   "amaderado",
   "oriental",
   "aromatico",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Lavanda y palo de rosa sobre un pachulí oscuro y aterciopelado. Las rosas del corazón lo vuelven sensual y el sándalo con vainilla lo redondea. Un masculino de club de fumadores, reposado y nocturno.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Davidoff/Zino-Davidoff-590.html",
   "https://basenotes.com/fragrances/zino-davidoff-by-davidoff.26121734",
   "https://www.parfumo.com/Perfumes/Davidoff/Zino_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Wish",
  "marca": "Chopard",
  "clave": "wish chopard",
  "concentracion": "EDP",
  "anio": 1997,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Kiwi",
    "normalizado": "kiwi",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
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
  "resumen": "Goloso oriental en un frasco con forma de diamante. Las frutas de la salida se funden con flores suaves y acaban en caramelo, vainilla y tonka, con un hilo de incienso. Dulce, envolvente y con vocación de noche.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chopard/Wish_Eau_de_Parfum",
   "https://basenotes.com/fragrances/wish-by-chopard.10210697",
   "https://www.fragrantica.com/perfume/Chopard/Wish-353.html"
  ]
 },
 {
  "nombre": "Casmir",
  "marca": "Chopard",
  "clave": "casmir chopard",
  "concentracion": "EDP",
  "anio": 1991,
  "notas": [
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Mango",
    "normalizado": "mango",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Castóreo",
    "normalizado": "castoreo",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "oriental",
   "dulce",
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
  "resumen": "Oriental de fruta madura y vainilla, con mango, melocotón y coco en la salida. El jazmín pasa rápido y el protagonismo es de un fondo ambarado y cremoso. Muy cálido, ideal para el frío.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chopard/Camir_Eau_de_Parfum",
   "https://basenotes.com/fragrances/casmir-by-chopard.10210696",
   "https://www.fragrantica.com/perfume/Chopard/Casmir-348.html"
  ]
 },
 {
  "nombre": "Hypnôse",
  "marca": "Lancôme",
  "clave": "hypnose lancome",
  "concentracion": "EDP",
  "anio": 2005,
  "notas": [
   {
    "nombre": "Pasiflora",
    "normalizado": "pasiflora",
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
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Vainilla elegante contrastada con la sequedad del vetiver. La pasiflora y las flores blancas aportan luz a una composición corta y muy reconocible. Dulce sin empalagar, buena para el día y para salir.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Lancome/Hypnose-170.html",
   "https://www.parfumo.com/Perfumes/Lancome/Hypnse",
   "https://basenotes.com/fragrances/hypnose-by-lancome.26125293"
  ]
 },
 {
  "nombre": "Cologne",
  "marca": "Mugler",
  "clave": "cologne mugler",
  "concentracion": "EDT",
  "anio": 2001,
  "notas": [
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Petit grain",
    "normalizado": "petit grain",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "citrico",
   "fresco",
   "almizclado",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La colonia de toda la vida llevada a clave futurista. Neroli, petit grain y azahar huelen a jabón recién abierto, con un almizcle blanco que alarga la sensación de limpio. Sencilla y muy refrescante.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Mugler/Mugler-Cologne-708.html",
   "https://www.parfumo.com/Perfumes/mugler/Mugler_Cologne",
   "https://basenotes.com/fragrances/mugler-cologne-by-thierry-mugler.26120382",
   "https://inter.mugler.com/fr_BE/parfum/exclusivites/mugler-cologne/mugler-cologne-eau-de-toilette/M020604028.html"
  ]
 },
 {
  "nombre": "Fusion d'Issey",
  "marca": "Issey Miyake",
  "clave": "fusion d'issey issey miyake",
  "concentracion": "EDT",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Agua de coco",
    "normalizado": "agua de coco",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Higo",
    "normalizado": "higo",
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
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "fresco",
   "aromatico",
   "amaderado",
   "mineral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Fresco poco habitual de Nathalie Lorson, con coco e higo en lugar de los cítricos de siempre. Romero y cardamomo le dan nervio y el ambroxán deja una estela mineral. Veraniego y desenfadado.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Issey-Miyake/Fusion-d-Issey-61866.html",
   "https://www.fragrantica.com/news/Issey-Miyake-Fusion-d-Issey-13809.html",
   "https://www.parfumo.com/Perfumes/Issey_Miyake/fusion-d-issey"
  ]
 },
 {
  "nombre": "Jungle L'Éléphant",
  "marca": "Kenzo",
  "clave": "jungle l'elephant kenzo",
  "concentracion": "EDP",
  "anio": 1996,
  "notas": [
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Comino",
    "normalizado": "comino",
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
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Alcaravea",
    "normalizado": "alcaravea",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Regaliz",
    "normalizado": "regaliz",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Mango",
    "normalizado": "mango",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "calido-especiado",
   "oriental",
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
  "resumen": "Bazar de especias en toda regla: clavo, comino y cardamomo con regaliz y mango maduro. La vainilla y el pachulí le dan un fondo espeso y adictivo. Excesivo en el mejor sentido, para días de frío.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Kenzo/Kenzo-Jungle-L-Elephant-70.html",
   "https://basenotes.com/fragrances/jungle-lelephant-by-kenzo.10211953",
   "https://www.parfumo.com/Perfumes/Kenzo/Kenzo_Jungle_Jungle_L_Elephant"
  ]
 },
 {
  "nombre": "Boss Number One",
  "marca": "Hugo Boss",
  "clave": "boss number one hugo boss",
  "concentracion": "EDT",
  "anio": 1985,
  "notas": [
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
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
    "nombre": "Alcaravea",
    "normalizado": "alcaravea",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 7
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 14
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 15
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 18
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 19
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 20
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 21
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "FONDO",
    "orden": 22
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 23
   }
  ],
  "familias": [
   "aromatico",
   "tabaco",
   "fougere",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "El primer perfume de la casa, un aromático de traje y corbata. Hierbas y manzana abren sobre un corazón de miel y lavanda, con tabaco y musgo al fondo. Maduro, cálido y muy de los ochenta.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Hugo-Boss/Boss-Number-One-6278.html",
   "https://www.parfumo.com/Perfumes/Hugo_Boss/Boss_Number_One_Eau_de_Toilette",
   "https://basenotes.com/fragrances/boss-number-one-by-hugo-boss.26120241"
  ]
 },
 {
  "nombre": "Hugo Red",
  "marca": "Hugo Boss",
  "clave": "hugo red hugo boss",
  "concentracion": "EDT",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Notas metálicas",
    "normalizado": "notas metalicas",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
   }
  ],
  "familias": [
   "afrutado",
   "fresco-especiado",
   "ambar",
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
  "resumen": "Juego de frío y calor: pomelo metálico contra ámbar y tonka. El ruibarbo y la piña le dan un punto ácido y sintético muy llamativo. Juvenil y pensado para salir.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Hugo-Boss/Hugo-Red-17157.html",
   "https://basenotes.com/fragrances/hugo-red-by-hugo-boss.26137765",
   "https://www.parfumo.com/Perfumes/Hugo_Boss/Hugo_Red_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Boss Orange Man",
  "marca": "Hugo Boss",
  "clave": "boss orange man hugo boss",
  "concentracion": "EDT",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Pimienta de Sichuan",
    "normalizado": "pimienta de sichuan",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "amaderado",
   "calido-especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Manzana roja y vainilla en un registro informal y simpático. Un toque de incienso y pimienta evita que se quede en golosina, y la madera del fondo lo asienta. Cómodo para el día a día.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Hugo-Boss/Boss-Orange-for-Men-11070.html",
   "https://www.parfumo.com/Perfumes/Hugo_Boss/boss-man-boss-orange-man-eau-de-toilette",
   "https://basenotes.com/fragrances/boss-orange-man-by-hugo-boss.26132187"
  ]
 },
 {
  "nombre": "Touch for Men",
  "marca": "Burberry",
  "clave": "touch for men burberry",
  "concentracion": "EDT",
  "anio": 2000,
  "notas": [
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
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
    "nombre": "Pimienta blanca",
    "normalizado": "pimienta blanca",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "almizclado",
   "especiado",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Violeta y pimienta blanca sobre un almizcle suave como un jersey de lana fina. El cedro y la nuez moscada le dan estructura sin endurecerlo. Tranquilo, limpio y muy ponible en la oficina.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Burberry/Touch-for-Men-815.html",
   "https://www.parfumo.com/Perfumes/Burberry/Touch_for_Men_Eau_de_Toilette",
   "https://basenotes.com/fragrances/touch-for-men-by-burberry.26121597"
  ]
 },
 {
  "nombre": "Brit for Him",
  "marca": "Burberry",
  "clave": "brit for him burberry",
  "concentracion": "EDT",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Maderas",
    "normalizado": "maderas",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "especiado",
   "amaderado",
   "atalcado",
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
  "resumen": "Jengibre y cardamomo con una rosa silvestre poco común en un masculino. El secado es atalcado y dulce por la tonka y las maderas. Abrigado y clásico, funciona mejor con fresco.",
  "fuentes": [
   "https://basenotes.com/fragrances/burberry-brit-for-men-by-burberry.26121947",
   "https://www.parfumo.com/Perfumes/Burberry/brit-for-him-eau-de-toilette",
   "https://www.fragrantica.com/perfume/Burberry/Burberry-Brit-for-Men-1115.html"
  ]
 },
 {
  "nombre": "Wood for Him",
  "marca": "Dsquared2",
  "clave": "wood for him dsquared2",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Maderas blancas",
    "normalizado": "maderas blancas",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "citrico",
   "fresco-especiado",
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
  "resumen": "Madera clara y cítricos en una fórmula moderna y directa. La hoja de violeta y el jengibre refrescan el corazón, y el ambroxán le da duración. Versátil y sin complicaciones.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/DSQUARED2/Wood-for-Him-51413.html",
   "https://www.parfumo.com/Perfumes/Dsquared/Wood_for_Him",
   "https://basenotes.com/fragrances/wood-pour-homme-by-dsquared2.26157360"
  ]
 },
 {
  "nombre": "Red Wood",
  "marca": "Dsquared2",
  "clave": "red wood dsquared2",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Arándano rojo",
    "normalizado": "arandano rojo",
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
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
   "afrutado",
   "floral",
   "amaderado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Frutos rojos y pimienta rosa con una rosa jugosa de lichi. La madera aparece solo como un fondo ligero de cedro y almizcle. Femenino, alegre y fácil para el buen tiempo.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/DSQUARED2/Red-Wood-58067.html",
   "https://basenotes.com/fragrances/red-wood-by-dsquared2.26160001",
   "https://www.parfumo.com/Perfumes/Dsquared/red-wood"
  ]
 },
 {
  "nombre": "He Wood",
  "marca": "Dsquared2",
  "clave": "he wood dsquared2",
  "concentracion": "EDT",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Abeto",
    "normalizado": "abeto",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "amaderado",
   "verde",
   "aromatico",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Bosque húmedo visto a través de la violeta. El cedro y el vetiver quedan suaves y transparentes, con abeto y almizcle al final. Una madera delicada, distinta de los masculinos más secos.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/DSQUARED2/He-Wood-1936.html",
   "https://www.parfumo.com/Perfumes/Dsquared/He_Wood",
   "https://basenotes.com/fragrances/he-wood-by-dsquared2.26128553"
  ]
 },
 {
  "nombre": "Emporio Armani Diamonds for Men",
  "marca": "Giorgio Armani",
  "clave": "emporio armani diamonds for men giorgio armani",
  "concentracion": "EDT",
  "anio": 2008,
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
    "nombre": "Pimienta de Sichuan",
    "normalizado": "pimienta de sichuan",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "amaderado",
   "fresco-especiado",
   "gourmand",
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
  "resumen": "Bergamota y pimienta de Sichuan con un corazón de cacao seco. El gaiac y el vetiver evitan el exceso de dulce y le dan un cierre limpio. Urbano y equilibrado.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Giorgio_Armani/Diamonds_for_Men_Eau_de_Toilette",
   "https://basenotes.com/fragrances/emporio-armani-diamonds-for-men-by-giorgio-armani.26129210",
   "https://www.fragrantica.com/perfume/Giorgio-Armani/Emporio-Armani-Diamonds-for-Men-3793.html"
  ]
 },
 {
  "nombre": "Emporio Armani He",
  "marca": "Giorgio Armani",
  "clave": "emporio armani he giorgio armani",
  "concentracion": "EDT",
  "anio": 1998,
  "notas": [
   {
    "nombre": "Yuzu",
    "normalizado": "yuzu",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   "almizclado",
   "amaderado",
   "fresco-especiado",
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
  "resumen": "Minimalista de los noventa, también conocido como Lui o Il. El yuzu y la salvia abren frescos y enseguida queda un almizcle suave con maderas claras. Discreto, pegado a la piel y muy cómodo.",
  "fuentes": [
   "https://basenotes.com/fragrances/emporio-armani-he-by-giorgio-armani.26120560",
   "https://www.parfumo.com/Perfumes/Giorgio_Armani/Emporio_Armani__luiilheel__",
   "https://harrods.com/en-gb/p/armani-he-eau-de-toilette-100ml-000000000006745330"
  ]
 },
 {
  "nombre": "Red",
  "marca": "Lacoste",
  "clave": "red lacoste",
  "concentracion": "EDT",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Pino",
    "normalizado": "pino",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "afrutado",
   "amaderado",
   "aromatico",
   "fougere"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Manzana verde crujiente con un corazón de pino y madera. El pachulí y el vetiver dejan un fondo seco que le da más empaque del que parece. Deportivo e informal.",
  "fuentes": [
   "https://www.theperfumeshop.com/lacoste/red/eau-de-toilette-spray/p/75400EDTJU",
   "https://www.fragrantica.com/perfume/Lacoste-Fragrances/Red-3189.html",
   "https://www.parfumo.com/Parfums/Lacoste/Lacoste_Red_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Booster",
  "marca": "Lacoste",
  "clave": "booster lacoste",
  "concentracion": "EDT",
  "anio": 1996,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Eucalipto",
    "normalizado": "eucalipto",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Chile",
    "normalizado": "chile",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "aromatico",
   "fresco-especiado",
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
  "resumen": "Golpe de menta y eucalipto que recuerda a un linimento deportivo. La lavanda y las especias sostienen el frescor y el vetiver lo seca. Vigorizante, perfecto después de la ducha.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Lacoste-Fragrances/Booster-676.html",
   "https://www.parfumo.com/Perfumes/Lacoste/Booster_Eau_de_Toilette",
   "https://basenotes.com/fragrances/booster-by-lacoste.26120238"
  ]
 },
 {
  "nombre": "L.12.12 Rouge",
  "marca": "Lacoste",
  "clave": "l.12.12 rouge lacoste",
  "concentracion": "EDT",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Mango",
    "normalizado": "mango",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Rooibos",
    "normalizado": "rooibos",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Acacia",
    "normalizado": "acacia",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "calido-especiado",
   "afrutado",
   "amaderado",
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
  "resumen": "El polo rojo de la serie, con jengibre y cardamomo por delante. El té rooibos y el mango le dan un calor afrutado que termina en benjuí. Enérgico y algo más cálido que sus hermanos.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Lacoste/L_12_12_Rouge",
   "https://www.fragrantica.com/perfume/Lacoste-Fragrances/Eau-de-Lacoste-L-12-12-Rouge-14183.html",
   "https://www.fragrantica.com/news/Lacoste-L-12-12-Red-Rouge-2784.html",
   "https://basenotes.com/fragrances/l-12-12-rouge-red-by-lacoste.26133544"
  ]
 },
 {
  "nombre": "Touch of Pink",
  "marca": "Lacoste",
  "clave": "touch of pink lacoste",
  "concentracion": "EDT",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Naranja sanguina",
    "normalizado": "naranja sanguina",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Semilla de zanahoria",
    "normalizado": "semilla de zanahoria",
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
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Naranja sanguina chispeante con un corazón de jazmín y violeta. El fondo de vainilla y almizcle lo deja dulce y ligero, sin complicaciones. Juvenil, optimista y muy de los dos mil.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Lacoste/touch-of-pink-eau-de-toilette",
   "https://www.fragrantica.com/perfume/Lacoste-Fragrances/Touch-of-Pink-673.html",
   "https://basenotes.com/fragrances/touch-of-pink-by-lacoste.26123530"
  ]
 },
 {
  "nombre": "To Be",
  "marca": "Police",
  "clave": "to be police",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Ámbar blanco",
    "normalizado": "ambar blanco",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "fresco-especiado",
   "citrico",
   "amaderado",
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
  "resumen": "Pomelo y pimienta en el conocido frasco de calavera. La hoja de violeta le da un matiz verde y el fondo de cedro y ámbar lo calienta. Directo, juvenil y asequible.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Police/To-Be-12657.html",
   "https://www.fragrantica.com/news/Police-To-Be-2301.html",
   "https://www.parfumo.com/Perfumes/Police/To_Be_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Agua Brava",
  "marca": "Puig",
  "clave": "agua brava puig",
  "concentracion": "EDC",
  "anio": 1968,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Laurel",
    "normalizado": "laurel",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Pino",
    "normalizado": "pino",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "aromatico",
   "chipre",
   "verde",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Colonia masculina española de siempre, con pino y laurel mediterráneos. La lavanda y el limón refrescan la salida y el musgo con cuero le da un final seco. Huele a monte junto al mar y a barbería.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Antonio-Puig/Agua-Brava-12673.html",
   "https://www.parfumo.com/Perfumes/Puig/agua-brava-1968-eau-de-cologne",
   "https://basenotes.com/fragrances/agua-brava-by-antonio-puig.26120066"
  ]
 },
 {
  "nombre": "Quorum",
  "marca": "Puig",
  "clave": "quorum puig",
  "concentracion": "EDT",
  "anio": 1982,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Comino",
    "normalizado": "comino",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Pino",
    "normalizado": "pino",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "cuero",
   "aromatico",
   "tabaco",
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
  "resumen": "Cuero y tabaco con hierbas amargas, un icono de los ochenta españoles. El pino y el pachulí oscurecen el corazón y el musgo remata un fondo terroso. Recio, seco y con mucha personalidad.",
  "fuentes": [
   "https://basenotes.com/fragrances/quorum-by-antonio-puig.26121340",
   "https://www.parfumo.com/Perfumes/Puig/Quorum_Eau_de_Toilette",
   "https://www.fragrantica.com/perfume/Antonio-Puig/Quorum-3825.html"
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
