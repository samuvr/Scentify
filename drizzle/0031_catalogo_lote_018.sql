-- Catalogo precargado: lote-018 (38 fichas).
-- Generado con `npm run catalogo -- lote-018` a partir de datos/catalogo/lote-018.json.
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
  "nombre": "Spell on You",
  "marca": "Louis Vuitton",
  "clave": "spell on you louis vuitton",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Acacia",
    "normalizado": "acacia",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "atalcado",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un floral empolvado en el que el iris y la violeta dan una textura suave y ligeramente cosmética. La rosa y el jazmín aportan luminosidad y el fondo de melocotón y almizcle lo deja jugoso y limpio.",
  "fuentes": [
   "https://www.jomashop.com/louis-vuitton-ladies-spell-on-you-edp-3-4-oz-fragrances-3701002701465.html",
   "https://decantboutique.com/product/louis-vuitton-spell-on-you-edp-2/",
   "https://www.thescentsampler.com/products/louis-vuitton-spell-on-you-eau-de-parfum"
  ]
 },
 {
  "nombre": "Nouveau Monde",
  "marca": "Louis Vuitton",
  "clave": "nouveau monde louis vuitton",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "cuero",
   "oriental",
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
  "resumen": "Oud y cacao comparten protagonismo sobre una apertura de azafrán y grosella negra con un punto afrutado. El fondo de cuero, pachulí e incienso lo hace oscuro, denso y muy de noche.",
  "fuentes": [
   "https://dnaperfumo.com/blogs/fragrance-guides-1/nouveau-monde-lv-by-louis-vuitton-notes-longevity-and-review",
   "https://www.scento.com/perfumes/nouveau-monde-louis-vuitton",
   "https://www.muskfragrances.com/products/louis-vuitton-nouveau-monde"
  ]
 },
 {
  "nombre": "Symphony",
  "marca": "Louis Vuitton",
  "clave": "symphony louis vuitton",
  "concentracion": "EXTRAIT",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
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
  "resumen": "Un cítrico radiante centrado en el pomelo, con bergamota y naranja que le dan un brillo efervescente. El jengibre añade un picor fresco y un fondo almizclado alarga la estela sin restarle ligereza.",
  "fuentes": [
   "https://www.scento.com/blog/louis-vuitton-symphony-review",
   "https://www.scento.com/perfumes/symphony-louis-vuitton",
   "https://basenotes.com/fragrances/symphony-by-louis-vuitton.26180051"
  ]
 },
 {
  "nombre": "Gris Dior",
  "marca": "Dior",
  "clave": "gris dior dior",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   "chipre",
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
  "resumen": "Un chipre moderno en el que la rosa se apoya sobre musgo de roble y pachulí, con una salida cítrica de bergamota. Resulta elegante y algo sobrio, de tono grisáceo y muy unisex.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/gris-dior/composition",
   "https://decantboutique.com/product/christian-dior-gris-dior-edp/",
   "https://www.scento.com/perfumes/gris-dior-dior"
  ]
 },
 {
  "nombre": "Ambre Nuit",
  "marca": "Dior",
  "clave": "ambre nuit dior",
  "concentracion": "EDP",
  "anio": 2009,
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   "ambar",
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
  "resumen": "Una rosa damascena envuelta en ámbar, con un arranque chispeante de pimienta rosa y bergamota. El fondo de maderas de cedro y gaiac la vuelve cálida y aterciopelada.",
  "fuentes": [
   "https://www.dior.com/en_us/beauty/products/ambre-nuit-Y0958160.html",
   "https://www.olfastory.com/en/perfume/ambre-nuit/composition",
   "https://www.parfumo.com/Perfumes/Dior/ambre-nuit-eau-de-parfum"
  ]
 },
 {
  "nombre": "Oud Ispahan",
  "marca": "Dior",
  "clave": "oud ispahan dior",
  "concentracion": "EDP",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "oriental",
   "amaderado",
   "floral",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Rosa y oud forman un dúo opulento al estilo oriental, con labdanum resinoso desde la salida. El azafrán y el pachulí dan profundidad y el fondo de sándalo y cedro lo hace muy persistente.",
  "fuentes": [
   "https://www.fregranzo.com/fragrance/dior/oud-ispahan/",
   "https://harrodsperfume.com/en/dior-oud-ispahan-harrodsperfume/p2087713677",
   "https://www.osmoz.com/perfumes/dior/1419/oud-ispahan"
  ]
 },
 {
  "nombre": "Tobacolor",
  "marca": "Dior",
  "clave": "tobacolor dior",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Humo",
    "normalizado": "humo",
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
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "tabaco",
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
  "resumen": "Hoja de tabaco suavizada con miel y frutas maduras como la ciruela y el melocotón. Es un tabaco dulce y envolvente, con un fondo ambarado y ligeramente ahumado.",
  "fuentes": [
   "https://aromatica.one/products/tobacolor",
   "https://www.venbafragrance.com/products/sample-dior-tobacolor-edp",
   "https://perfuum.com/products/christian-dior-tobacolor"
  ]
 },
 {
  "nombre": "Bois d'Argent",
  "marca": "Dior",
  "clave": "bois d'argent dior",
  "concentracion": "EDP",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Miel",
    "normalizado": "miel",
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
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "resinoso",
   "atalcado",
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
  "resumen": "Un amaderado resinoso en el que el iris y la mirra crean una sensación empolvada y luminosa. La miel y el cuero del fondo le dan calidez suave y una piel muy cómoda.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/bois-d-argent-eau-de-parfum",
   "https://www.decantx.com/products/dior-bois-dargent-eau-de-parfum-unisex",
   "https://www.olfastory.com/en/perfume/bois-dargent"
  ]
 },
 {
  "nombre": "Vanilla Diorama",
  "marca": "Dior",
  "clave": "vanilla diorama dior",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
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
   "NOCHE"
  ],
  "resumen": "Una vainilla de repostería con ron y cacao, abierta por cítricos y pimienta rosa que la aligeran. El fondo de sándalo y pachulí le quita empalago y la hace cremosa.",
  "fuentes": [
   "https://perfumeatlas.com/perfumes/68198",
   "https://www.jomashop.com/christian-dior-3348901589727-4-2oz.html",
   "https://kafkaesqueblog.com/2022/02/02/dior-vanilla-diorama-la-collection-privee/"
  ]
 },
 {
  "nombre": "Rouge Trafalgar",
  "marca": "Dior",
  "clave": "rouge trafalgar dior",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Cereza",
    "normalizado": "cereza",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un afrutado alegre de frutos rojos, con frambuesa, fresa y cereza en primer plano. La grosella negra le da un punto verde y ácido y el fondo de almizcle y pachulí lo asienta.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/rouge-trafalgar-eau-de-parfum",
   "https://basenotes.com/fragrances/rouge-trafalgar-by-christian-dior.26160112",
   "https://www.scento.com/blog/dior-rouge-trafalgar-review"
  ]
 },
 {
  "nombre": "Lucky",
  "marca": "Dior",
  "clave": "lucky dior",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Notas ozónicas",
    "normalizado": "notas ozonicas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
   "fresco",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un homenaje al lirio de los valles, fresco y casi húmedo, con matices ozónicos. Las flores blancas lo redondean y un fondo verde y almizclado lo mantiene limpio y luminoso.",
  "fuentes": [
   "https://perfuum.com/products/christian-dior-lucky",
   "https://www.olfastory.com/en/perfume/lucky/composition",
   "https://www.parfumo.com/Perfumes/Dior/lucky-eau-de-parfum"
  ]
 },
 {
  "nombre": "Sycomore",
  "marca": "Chanel",
  "clave": "sycomore chanel",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Notas balsámicas",
    "normalizado": "notas balsamicas",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "amaderado",
   "verde",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un vetiver ahumado y seco, rodeado de ciprés y enebro que le dan un aire de bosque. La violeta suaviza la composición y el sándalo deja un fondo cremoso.",
  "fuentes": [
   "https://www.chanel.com/us/fragrance/p/122300/sycomore-les-exclusifs-de-chanel-eau-de-parfum/",
   "https://www.parfumo.com/Perfumes/Chanel/Les_Exclusifs_de_Chanel__Sycomore_Eau_de_Parfum",
   "https://www.olfastory.com/en/perfume/sycomore"
  ]
 },
 {
  "nombre": "Bois des Îles",
  "marca": "Chanel",
  "clave": "bois des iles chanel",
  "concentracion": "EDP",
  "anio": 2016,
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   "amaderado",
   "floral",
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
  "resumen": "Un sándalo cremoso y luminoso, abrazado por el ylang-ylang y abierto con cítricos suaves. El haba tonka y la vainilla lo vuelven cálido, sedoso y muy envolvente.",
  "fuentes": [
   "https://www.chanel.com/us/fragrance/p/122230/bois-des-iles-les-exclusifs-de-chanel-eau-de-parfum/",
   "https://www.parfumo.com/Perfumes/Chanel/Les_Exclusifs_de_Chanel__Bois_des_Iles_Eau_de_Parfum",
   "https://www.richandluxe.com/products/fragrance-chanel-bois-des-iles"
  ]
 },
 {
  "nombre": "Coromandel",
  "marca": "Chanel",
  "clave": "coromandel chanel",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
   "oriental",
   "resinoso",
   "atalcado",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un pachulí suavizado con iris empolvado y resinas como el benjuí y el incienso. Es cálido y aterciopelado, con un fondo de vainilla que recuerda al chocolate blanco.",
  "fuentes": [
   "https://www.chanel.com/us/fragrance/p/122290/coromandel-les-exclusifs-de-chanel-eau-de-parfum/",
   "https://www.parfumo.com/Perfumes/Chanel/Les_Exclusifs_de_Chanel__Coromandel_Eau_de_Parfum",
   "https://www.aromatrail.com/products/chanel-coromandel-les-exclusifs-de-chanel-eau-de-parfum",
   "https://thescentbase.com/perfumes/chanel/les-exclusifs-de-chanel-coromandel"
  ]
 },
 {
  "nombre": "Boy Chanel",
  "marca": "Chanel",
  "clave": "boy chanel chanel",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "fougere",
   "aromatico",
   "floral",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una fougère luminosa y refinada, con lavanda y cítricos en la salida. El geranio y el azahar aportan un corazón floral y el fondo de heliotropo y almizcle lo deja empolvado.",
  "fuentes": [
   "https://basenotes.com/fragrances/boy-chanel-by-chanel.26148727",
   "https://thescentbase.com/perfumes/chanel/boy-eau-de-parfum",
   "https://www.olfastory.com/en/perfume/boy"
  ]
 },
 {
  "nombre": "1957",
  "marca": "Chanel",
  "clave": "1957 chanel",
  "concentracion": "EDP",
  "anio": 2019,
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
    "nombre": "Miel",
    "normalizado": "miel",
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
   "almizclado",
   "atalcado",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un perfume de almizcles blancos, limpio y como de piel recién lavada. El iris y el azahar añaden suavidad empolvada y la miel y el cedro le dan una calidez discreta.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/1957/composition",
   "https://www.aromatrail.com/products/chanel-les-exclusifs-de-chanel-1957-eau-de-parfum",
   "https://jenniferdeanbeauty.com/2021/03/12/chanel-les-exclusifs-1957-eau-de-parfum-review/"
  ]
 },
 {
  "nombre": "Cuir de Russie",
  "marca": "Chanel",
  "clave": "cuir de russie chanel",
  "concentracion": "EDP",
  "anio": null,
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "cuero",
   "floral",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un cuero clásico de abedul y labdanum, ahumado y elegante. El jazmín y el ylang-ylang le dan un velo floral y la salida cítrica aporta un toque de luz.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/cuir-de-russie/composition",
   "https://thescentbase.com/perfumes/chanel/les-exclusifs-de-chanel-cuir-de-russie",
   "https://mengotticouture.com/product/chanel-cuir-de-russie-edp-35ml/"
  ]
 },
 {
  "nombre": "Privé Rouge Malachite",
  "marca": "Giorgio Armani",
  "clave": "prive rouge malachite giorgio armani",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Una tuberosa opulenta y cremosa, afilada por la salvia y la pimienta rosa. El jazmín y el ylang-ylang refuerzan las flores blancas y el ámbar con benjuí le da un fondo cálido.",
  "fuentes": [
   "https://www.fragrancenet.com/fragrances/giorgio-armani/armani-prive-rouge-malachite/eau-de-parfum",
   "https://www.spacenk.com/us/fragrance/personal-fragrance/fragrance/rouge-malachite-eau-de-parfum-MUK200063467.html",
   "https://www.decantx.com/products/giorgio-armani-prive-rouge-malachite-eau-de-parfum-unisex"
  ]
 },
 {
  "nombre": "Privé Bleu Lazuli",
  "marca": "Giorgio Armani",
  "clave": "prive bleu lazuli giorgio armani",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Mate",
    "normalizado": "mate",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "FONDO",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "oriental",
   "tabaco",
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
  "resumen": "Abre con mate y cardamomo, verdes y especiados, antes de un corazón de ciruela y osmanthus. El fondo de miel, tabaco y vainilla lo hace dulce, cálido y envolvente.",
  "fuentes": [
   "https://basenotes.com/fragrances/armani-prive-bleu-lazuli-giorgio-armani.26158593",
   "https://www.richandluxe.com/products/bleu-lazuli",
   "https://www.decantx.com/products/giorgio-armani-prive-bleu-lazuli-eau-de-parfum-unisex"
  ]
 },
 {
  "nombre": "Privé Vert Malachite",
  "marca": "Giorgio Armani",
  "clave": "prive vert malachite giorgio armani",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Lirio",
    "normalizado": "lirio",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un floral blanco de lirio, jazmín e ylang-ylang con una salida amarga de naranja y petit grain. La vainilla y el benjuí del fondo le dan una suavidad cremosa y resinosa.",
  "fuentes": [
   "https://www.selfridges.com/US/en/product/armani-prive-vert-malachite-eau-de-parfum-100ml_209-77011643-L9306900/",
   "https://www.fragrancenet.com/fragrances/giorgio-armani/armani-prive-vert-malachite/eau-de-parfum",
   "https://www.giorgioarmanibeauty-usa.com/fragrances/armani-prive/les-terres-precieuses/armani-prive-vert-malachite/A3451."
  ]
 },
 {
  "nombre": "L'Art & la Matière Spiritueuse Double Vanille",
  "marca": "Guerlain",
  "clave": "l'art & la matiere spiritueuse double vanille guerlain",
  "concentracion": "EDP",
  "anio": 2007,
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Ron",
    "normalizado": "ron",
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
   "gourmand",
   "oriental",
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
  "resumen": "Una vainilla con aire de licor, empapada en ron y envuelta en benjuí. La pimienta rosa y el incienso de la salida le dan un contraste especiado y ahumado.",
  "fuentes": [
   "https://www.guerlain.com/int/en-int/p/spiritueuse-double-vanille-eau-de-parfum-P017648.html",
   "https://basenotes.com/fragrances/spiritueuse-double-vanille-by-guerlain.26128654",
   "https://www.jomashop.com/guerlain-unisex-spiritueuse-double-vanille-edp-6-7-oz-fragrances-3346470179073.html"
  ]
 },
 {
  "nombre": "Santal Royal",
  "marca": "Guerlain",
  "clave": "santal royal guerlain",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
   "oriental",
   "cuero",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un sándalo suntuoso de corte oriental, con rosa, canela y un toque de melocotón. El cuero y el oud del fondo le dan profundidad y una estela cálida.",
  "fuentes": [
   "https://www.dillards.com/p/guerlain-absolus-allegoria-santal-royal-eau-de-parfum/519083328",
   "https://kafkaesqueblog.com/2015/02/25/guerlain-santal-royal/",
   "https://www.olfastory.com/en/perfume/santal-royal/composition"
  ]
 },
 {
  "nombre": "Tobacco Honey",
  "marca": "Guerlain",
  "clave": "tobacco honey guerlain",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Sésamo",
    "normalizado": "sesamo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "tabaco",
   "gourmand",
   "calido-especiado",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La miel es el eje de este tabaco dulce, con un arranque curioso de sésamo, anís y clavo. El fondo de haba tonka y sándalo lo vuelve meloso, cálido y de larga estela.",
  "fuentes": [
   "https://www.selfridges.com/US/en/product/guerlain-lart-la-matire-tobacco-honey-eau-de-parfum_R04242691/",
   "https://www.saksfifthavenue.com/product/guerlain-l-art--amp--la-matiere-tobacco-honey-eau-de-parfum-0400019714342.html",
   "https://basenotes.com/fragrances/tobacco-honey-by-guerlain.26257402"
  ]
 },
 {
  "nombre": "Tuxedo",
  "marca": "Yves Saint Laurent",
  "clave": "tuxedo yves saint laurent",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
   }
  ],
  "familias": [
   "oriental",
   "chipre",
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
  "resumen": "Un pachulí especiado con aire de esmoquin, entre la hoja de violeta y la pimienta negra. La vainilla y el ámbar gris lo redondean y le dan un fondo cálido y sofisticado.",
  "fuentes": [
   "https://www.yslbeautyus.com/fragrance/le-vestiaire-des-parfums/the-signature-collection/tuxedo---le-vestiaire-des-parfum",
   "https://basenotes.com/fragrances/le-vestiaire-des-parfums-tuxedo-yves-saint-laurent.26150760",
   "https://parfoom.com/perfumes/yves-saint-laurent/le-vestiaire-tuxedo"
  ]
 },
 {
  "nombre": "Babycat",
  "marca": "Yves Saint Laurent",
  "clave": "babycat yves saint laurent",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
   "cuero",
   "calido-especiado",
   "gourmand",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Una vainilla especiada y ahumada, abierta con dos pimientas y elemí. El olíbano y el azafrán aportan calidez y el fondo de gamuza y cedro le da un toque aterciopelado.",
  "fuentes": [
   "https://www.yslbeautyus.com/fragrance/le-vestiaire-des-parfums/the-signature-collection/babycat---le-vestiaire-des-parfu",
   "https://www.selfridges.com/US/en/product/yves-saint-laurent-le-vestiaire-des-parfums-babycat-eau-de-parfum-75ml_R0393280",
   "https://nstperfume.com/2022/04/07/yves-saint-laurent-babycat-new-fragrance/"
  ]
 },
 {
  "nombre": "Les Infusions Mandarine",
  "marca": "Prada",
  "clave": "les infusions mandarine prada",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Hoja de mandarina",
    "normalizado": "hoja de mandarina",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
    "nivel": "FONDO",
    "orden": 5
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
  "resumen": "Un cítrico jugoso de mandarina verde y piel de naranja, con un aire chispeante. El azahar y el neroli lo vuelven floral y el opopónaco deja una estela suave y algo resinosa.",
  "fuentes": [
   "https://www.cosmeticsnow.com/iteminfo/prada-les-infusions-de-mandarine-eau-de-parfum-spray-100ml",
   "https://www.decantx.com/products/prada-les-infusions-de-mandarine-eau-de-parfum-unisex",
   "https://www.selfridges.com/US/en/product/prada-infusion-mandarine-eau-de-parfum-100ml_248-73037435-65132833/"
  ]
 },
 {
  "nombre": "Hermessence Cuir d'Ange",
  "marca": "Hermès",
  "clave": "hermessence cuir d'ange hermes",
  "concentracion": "EDT",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Espino blanco",
    "normalizado": "espino blanco",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "cuero",
   "atalcado",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un cuero ligero y aéreo, más guante que chaqueta, suavizado por heliotropo y espino blanco. La violeta y el narciso le dan un tono floral delicado y un poco empolvado.",
  "fuentes": [
   "https://www.selfridges.com/US/en/product/hermes-hermessence-collection-cuir-dange-eau-de-toilette-100ml_171-78031989-H32",
   "https://basenotes.com/fragrances/hermessence-cuir-dange-by-hermes.26144318",
   "https://www.parfumo.net/Perfumes/Hermes/Hermessence_Cuir_d_Ange"
  ]
 },
 {
  "nombre": "Red Temptation",
  "marca": "Zara",
  "clave": "red temptation zara",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   "ambar",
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
  "resumen": "Un ámbar floral dulce, con azafrán y naranja amarga en la salida. El praliné y el jazmín forman un corazón goloso y el fondo ambarado lo hace cálido y persistente.",
  "fuentes": [
   "https://basenotes.com/fragrances/red-temptation-by-zara.26180694",
   "https://www.zara.com/es/es/red-zara-temptation-edp-80ml--2-71-fl--oz---p20110242.html"
  ]
 },
 {
  "nombre": "Gardenia",
  "marca": "Zara",
  "clave": "gardenia zara",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Un floral blanco de gardenia con un giro de café que le da un toque gourmand. La salida afrutada lo hace alegre y el fondo de vainilla y pachulí lo vuelve cálido.",
  "fuentes": [
   "https://thescentbase.com/perfumes/zara/gardenia-eau-de-parfum",
   "https://parfumistas.com/perfume/gardenia-eau-de-parfum-zara/"
  ]
 },
 {
  "nombre": "Vibrant Leather",
  "marca": "Zara",
  "clave": "vibrant leather zara",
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Bambú",
    "normalizado": "bambu",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Papiro",
    "normalizado": "papiro",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "cuero",
   "citrico",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un cuero luminoso y nada pesado, aligerado por bergamota y limón. El bambú le da frescor verde y el fondo de papiro y pachulí lo deja seco y amaderado.",
  "fuentes": [
   "https://www.scendira.com/products/zara-vibrant-leather-eau-de-parfum",
   "https://scentverdict.com/perfume/zara-vibrant-leather-eau-de-parfum",
   "https://scentgrail.com/perfume-reviews/vibrant-leather-review/"
  ]
 },
 {
  "nombre": "Tobacco Collection Intense Dark Exclusive",
  "marca": "Zara",
  "clave": "tobacco collection intense dark exclusive zara",
  "concentracion": "EDT",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "calido-especiado",
   "tabaco",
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
  "resumen": "Manzana y pimienta negra abren un perfume cálido y especiado con un tabaco discreto. La menta y la albahaca dan un matiz aromático y el haba tonka lo endulza en el fondo.",
  "fuentes": [
   "https://luxscents.nl/en-gb/products/zara-tobacco-collection-intense-dark-exclusive-eau-de-toilette",
   "https://www.zara.com/in/en/-tobacco-collection-intense-dark-exclusive-100-ml---3-38%C2%A0oz-p20210473.html",
   "https://scentbarca.com/products/zara-intense-dark-exclusive-edt"
  ]
 },
 {
  "nombre": "Wonder Rose",
  "marca": "Zara",
  "clave": "wonder rose zara",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
   "DIA"
  ],
  "resumen": "Una rosa afrutada y juvenil, con frutos rojos y pera jugosa en la salida. La vainilla del fondo la endulza y la vuelve suave y fácil de llevar.",
  "fuentes": [
   "https://perfumeatlas.com/perfumes/137227",
   "https://www.perfumesdutyfree.com/product/zara-wonder-rose-edt-100ml/",
   "https://www.olfastory.com/en/perfume/zara-wonder-rose"
  ]
 },
 {
  "nombre": "Golden Decade",
  "marca": "Zara",
  "clave": "golden decade zara",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un floral blanco de azahar y jazmín con una mandarina luminosa en la salida. La lavanda le da un contrapunto aromático y la vainilla lo deja suave y cálido.",
  "fuentes": [
   "https://basenotes.com/fragrances/golden-decade-by-zara.26267749",
   "https://parfumistas.co.uk/perfume/golden-decade-zara/",
   "https://www.olfastory.com/en/perfume/zara-golden-decade"
  ]
 },
 {
  "nombre": "Ebony Wood",
  "marca": "Zara",
  "clave": "ebony wood zara",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Café",
    "normalizado": "cafe",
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
   "amaderado",
   "fresco-especiado",
   "citrico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "El pomelo y la pimienta rosa dan una salida viva que se oscurece con un corazón de café. El pachulí y el vetiver del fondo lo vuelven seco, terroso y amaderado.",
  "fuentes": [
   "https://www.zara.com/us/en/ebony-wood-edp-100ml--3-4-fl--oz---p20110671.html",
   "https://www.amazon.com/Zara-Limited-Perfume-Fragrance-Grapefruit/dp/B0FC2S92SL",
   "https://scentverdict.com/perfume/zara-ebony-wood-eau-de-parfum"
  ]
 },
 {
  "nombre": "Man Gold",
  "marca": "Zara",
  "clave": "man gold zara",
  "concentracion": "EDT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
    "nombre": "Ébano",
    "normalizado": "ebano",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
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
  "resumen": "Un especiado dulce con canela y praliné tras una salida de limón. El fondo de ámbar y maderas oscuras lo hace cálido y apropiado para la noche.",
  "fuentes": [
   "https://thescentbase.com/perfumes/zara/zara-man-gold",
   "https://thescentbase.com/dk/perfumes/zara/man-gold",
   "https://www.perfumemaster.com/zara/zara-man-gold-mens-cologne"
  ]
 },
 {
  "nombre": "Femme",
  "marca": "Zara",
  "clave": "femme zara",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Maderas",
    "normalizado": "maderas",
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
   "DIA"
  ],
  "resumen": "Un floral suave de frangipani y peonía con un toque cítrico de bergamota. La orquídea y el heliotropo lo vuelven empolvado y el fondo de vainilla y almizcle lo endulza.",
  "fuentes": [
   "https://www.fragindex.com/fragrance/zara-femme",
   "https://www.amazon.com/Zara-Seductive-Frangipani-Bergamot-Toilette/dp/B0DVBJGTRR"
  ]
 },
 {
  "nombre": "Rose",
  "marca": "Zara",
  "clave": "rose zara",
  "concentracion": "EDT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 6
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
  "resumen": "Una rosa fresca y verde, con grosella negra que le da un punto ácido. La peonía y la fresia la aligeran y el fondo de almizcle y sándalo la deja limpia.",
  "fuentes": [
   "https://basenotes.com/fragrances/zara-rose-eau-de-toilette-by-zara.26154511",
   "https://perfumeatlas.com/perfumes/43684"
  ]
 },
 {
  "nombre": "Orchid",
  "marca": "Zara",
  "clave": "orchid zara",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Grosella roja",
    "normalizado": "grosella roja",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
   "floral",
   "afrutado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un floral afrutado de rosa y melocotón con la acidez de la grosella roja. La bergamota lo abre con frescura y el cedro deja un fondo seco y limpio.",
  "fuentes": [
   "https://basenotes.com/fragrances/orchid-by-zara.26150595"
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
