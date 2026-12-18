-- Catalogo precargado: lote-015 (38 fichas).
-- Generado con `npm run catalogo -- lote-015` a partir de datos/catalogo/lote-015.json.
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
  "nombre": "Rose 31",
  "marca": "Le Labo",
  "clave": "rose 31 le labo",
  "concentracion": "EDP",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "floral",
   "especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Una rosa poco convencional, apartada del registro romántico por el comino y un fondo seco de maderas. Resulta especiada y algo terrosa, con incienso y oud que le dan cuerpo. Funciona igual en piel masculina que femenina.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/le-labo-rose-31",
   "https://decantboutique.com/product/le-labo-rose-31-edp/"
  ]
 },
 {
  "nombre": "Thé Noir 29",
  "marca": "Le Labo",
  "clave": "the noir 29 le labo",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Laurel",
    "normalizado": "laurel",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Heno",
    "normalizado": "heno",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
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
  "resumen": "Gira en torno a un té negro ahumado acompañado de higo y hojas de laurel. El fondo de tabaco y heno le da un aire seco y otoñal, con maderas que lo sostienen. Es sobrio y envolvente sin resultar dulce.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Le_Labo/The_Noir_29_Eau_de_Parfum",
   "https://www.nordstrom.com/s/le-labo-the-noir-29-eau-de-parfum/4335704/lite",
   "https://www.luckyscent.com/products/the-noir-29-by-le-labo"
  ]
 },
 {
  "nombre": "Bergamote 22",
  "marca": "Le Labo",
  "clave": "bergamote 22 le labo",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Un cítrico luminoso con bergamota y pomelo al frente, más persistente de lo que suele ser la familia. Bajo la frescura asoman azahar y un fondo cálido de ámbar, almizcle y un toque de vainilla. Muy cómodo para el día a día.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Le_Labo/Bergamote_22_Eau_de_Parfum",
   "https://www.luckyscent.com/products/bergamote-22-by-le-labo",
   "https://www.fragranceusa.com/products/bergamote-22-by-le-labo"
  ]
 },
 {
  "nombre": "Baie 19",
  "marca": "Le Labo",
  "clave": "baie 19 le labo",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Madera de cade",
    "normalizado": "madera de cade",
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
   "verde",
   "mineral",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Busca recrear el olor de la tierra mojada tras la lluvia, con enebro y hojas verdes. Tiene un carácter mineral y algo ozónico, con un fondo ligeramente ahumado. Es fresco, limpio y poco convencional.",
  "fuentes": [
   "https://www.strawberrynet.com/en-US/le-labo-baie-19-eau-de-parfum-spray-15ml-0-5oz/362302",
   "https://hypebeast.com/2019/9/le-labo-baie-19-release",
   "https://www.parfumo.com/Perfumes/Le_Labo/baie-19"
  ]
 },
 {
  "nombre": "Lys 41",
  "marca": "Le Labo",
  "clave": "lys 41 le labo",
  "concentracion": "EDP",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Flor de tiaré",
    "normalizado": "flor de tiare",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "dulce",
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
  "resumen": "Un ramo de flores blancas opulento en el que lirio, jazmín y tuberosa se reparten el protagonismo. La vainilla y las maderas suavizan el conjunto y le dan una estela cremosa. Solar y generoso, pensado para quien disfruta de los florales intensos.",
  "fuentes": [
   "https://luxscents.nl/en/products/le-labo-lys-41-eau-de-parfum",
   "https://www.ozcosmetics.de/ladies-fragrance/le-labo/-/lys-41-eau-de-parfum-spray-100ml-3-4oz/345602",
   "https://www.jomashop.com/le-labo-unisex-lys-41-edp-3-4-oz-fragrances-811901022967-117995.html"
  ]
 },
 {
  "nombre": "Tabac 28",
  "marca": "Le Labo",
  "clave": "tabac 28 le labo",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Ron",
    "normalizado": "ron",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   "tabaco",
   "amaderado",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Una exclusiva urbana centrada en la hoja de tabaco, abierta con ron y cardamomo verde. El fondo de oud y maderas le da profundidad y un punto ahumado. Cálido y denso, ideal para noches frías.",
  "fuentes": [
   "https://basenotes.com/fragrances/tabac-28-by-le-labo.26159428",
   "https://www.fragindex.com/fragrance/le-labo-tabac-28"
  ]
 },
 {
  "nombre": "Philosykos",
  "marca": "Diptyque",
  "clave": "philosykos diptyque",
  "concentracion": "EDT",
  "anio": 1996,
  "notas": [
   {
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Hoja de higuera",
    "normalizado": "hoja de higuera",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Higuera",
    "normalizado": "higuera",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "verde",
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
  "resumen": "Retrata la higuera entera: el fruto, las hojas verdes y la madera. Un matiz lechoso de coco redondea el verdor y le da suavidad. Es un clásico fresco y natural, muy agradable con calor.",
  "fuentes": [
   "https://basenotes.com/threads/philosykos-eau-de-toilette-by-diptyque-1996.504537/",
   "https://www.parfumo.com/Perfumes/Diptyque/Philosykos",
   "https://www.decantx.com/products/diptyque-philosykos-eau-de-toilette-unisex"
  ]
 },
 {
  "nombre": "Do Son",
  "marca": "Diptyque",
  "clave": "do son diptyque",
  "concentracion": "EDT",
  "anio": 2005,
  "notas": [
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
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
  "resumen": "Una tuberosa ligera y aireada, más brisa marina que flor carnal. El azahar y un toque de pimienta rosa la aligeran, y el almizcle deja una estela limpia. Un floral blanco fácil de llevar de día.",
  "fuentes": [
   "https://scentverdict.com/perfume/diptyque-do-son-eau-de-toilette",
   "https://www.decantx.com/products/diptyque-do-son-eau-de-toilette-unisex"
  ]
 },
 {
  "nombre": "Tam Dao",
  "marca": "Diptyque",
  "clave": "tam dao diptyque",
  "concentracion": "EDT",
  "anio": 2003,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Mirto",
    "normalizado": "mirto",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Especias",
    "normalizado": "especias",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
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
  "resumen": "Un perfume dedicado a la madera de sándalo, cremosa y serena. El ciprés y el mirto le dan un matiz resinoso y aromático al inicio. Tranquilo y meditativo, se lleva en cualquier momento.",
  "fuentes": [
   "https://www.decantx.com/products/diptyque-tam-dao-eau-de-toilette-unisex",
   "https://www.notino.co.uk/diptyque/tam-dao-eau-de-toilette-unisex/p-492359/",
   "https://www.olfastory.com/en/perfume/diptyque-tam-dao/composition"
  ]
 },
 {
  "nombre": "Eau Rose",
  "marca": "Diptyque",
  "clave": "eau rose diptyque",
  "concentracion": "EDT",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una rosa fresca y jugosa, acompañada de lichi y grosella que la vuelven chispeante. El geranio aporta verdor y la miel suaviza el fondo. Alegre y ligera, perfecta para primavera.",
  "fuentes": [
   "https://basenotes.com/fragrances/eau-rose-by-diptyque.26133691",
   "https://www.decantx.com/products/diptyque-eau-rose-eau-de-toilette-for-women"
  ]
 },
 {
  "nombre": "Orphéon",
  "marca": "Diptyque",
  "clave": "orpheon diptyque",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Notas atalcadas",
    "normalizado": "notas atalcadas",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "amaderado",
   "atalcado",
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
  "resumen": "Evoca un bar parisino de los años sesenta: enebro que recuerda a la ginebra, jazmín y un fondo empolvado. El cedro y la tonka le dan un carácter cálido y elegante. Discreto pero con mucha personalidad.",
  "fuentes": [
   "https://www.decantx.com/products/diptyque-orpheon-eau-de-parfum-unisex",
   "https://www.olfastory.com/en/perfume/diptyque-orpheon/composition",
   "https://www.jomashop.com/diptyque-unisex-orpheon-edp-spray-2-5-oz-fragrances-3700431426321.html"
  ]
 },
 {
  "nombre": "Fleur de Peau",
  "marca": "Diptyque",
  "clave": "fleur de peau diptyque",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Angélica",
    "normalizado": "angelica",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Zanahoria",
    "normalizado": "zanahoria",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "almizclado",
   "atalcado",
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
  "resumen": "Un almizcle de piel, suave y sensual, envuelto en iris empolvado. Los aldehídos y la pimienta rosa le dan luz al comienzo. Íntimo y muy elegante, se funde con quien lo lleva.",
  "fuentes": [
   "https://scentverdict.com/perfume/diptyque-fleur-de-peau-eau-de-parfum",
   "https://www.luckyscent.com/products/fleur-de-peau-by-diptyque-1",
   "https://www.parfumo.com/Perfumes/Diptyque/fleur-de-peau-eau-de-parfum"
  ]
 },
 {
  "nombre": "Eau des Sens",
  "marca": "Diptyque",
  "clave": "eau des sens diptyque",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Angélica",
    "normalizado": "angelica",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Construido alrededor del naranjo amargo, juega con la flor y la cáscara. El enebro aporta un matiz balsámico y el pachulí un fondo terroso. Fresco y luminoso, con algo más de profundidad que un cítrico típico.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/eau-des-sens",
   "https://www.jomashop.com/diptyque-unisex-eau-des-sens-edt-spray-1-7-oz-fragrances-3700431425645.html",
   "https://www.decantx.com/products/diptyque-eau-des-sens-eau-de-toilette-unisex"
  ]
 },
 {
  "nombre": "L'Ombre dans l'Eau",
  "marca": "Diptyque",
  "clave": "l'ombre dans l'eau diptyque",
  "concentracion": "EDT",
  "anio": 1983,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "verde",
   "floral",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Combina la hoja de grosella, muy verde y algo ácida, con una rosa de jardín. El resultado recuerda a un paseo junto al agua en un jardín frondoso. Un clásico de la casa, fresco y vegetal.",
  "fuentes": [
   "https://perfumeshops.co.uk/products/diptyque-lombre-dans-leau-eau-de-toilette-50ml-spray",
   "https://nstperfume.com/2006/03/15/fragrance-review-diptyque-lombre-dans-leau/",
   "https://www.parfumo.com/Perfumes/Diptyque/L_Ombre_dans_L_Eau"
  ]
 },
 {
  "nombre": "Oyédo",
  "marca": "Diptyque",
  "clave": "oyedo diptyque",
  "concentracion": "EDT",
  "anio": 2000,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Lima",
    "normalizado": "lima",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Tomillo",
    "normalizado": "tomillo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Una explosión de cítricos con el yuzu como protagonista, chispeante y algo amarga. El tomillo le da un giro aromático y el fondo de maderas lo asienta. Muy refrescante para días de calor.",
  "fuentes": [
   "https://www.decantx.com/products/diptyque-oyedo-eau-de-toilette-unisex",
   "https://au.fragrancenet.com/fragrances/diptyque/diptyque-oyedo/edt"
  ]
 },
 {
  "nombre": "Wood Sage & Sea Salt",
  "marca": "Jo Malone",
  "clave": "wood sage & sea salt jo malone",
  "concentracion": "EDC",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "mineral",
   "aromatico",
   "marino"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Evoca una costa ventosa, con sal marina y salvia sobre un fondo mineral. La semilla de ambreta añade un matiz almizclado y suave. Es fresco, sencillo y muy fácil de llevar a diario.",
  "fuentes": [
   "https://www.jomalone.com/scents/woody/wood-sage-sea-salt",
   "https://basenotes.com/fragrances/wood-sage-sea-salt-by-jo-malone-london.26142856"
  ]
 },
 {
  "nombre": "English Pear & Freesia",
  "marca": "Jo Malone",
  "clave": "english pear & freesia jo malone",
  "concentracion": "EDC",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Melón",
    "normalizado": "melon",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "afrutado",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una pera jugosa y madura envuelta en fresia blanca. El pachulí y el ámbar le dan un fondo suave que evita que sea solo afrutado. Dulce sin empalagar, muy popular para el día.",
  "fuentes": [
   "https://www.decantx.com/products/jo-malone-english-pear-freesia-cologne-for-women",
   "https://www.fragrancex.com/products/jo-malone/jo-malone-english-pear-and-freesia-perfume"
  ]
 },
 {
  "nombre": "Peony & Blush Suede",
  "marca": "Jo Malone",
  "clave": "peony & blush suede jo malone",
  "concentracion": "EDC",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Clavel",
    "normalizado": "clavel",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "cuero"
  ],
  "estaciones": [
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una peonía abundante y femenina acompañada de manzana roja. El fondo de ante le da un tacto aterciopelado y algo cálido. Romántico y luminoso, pensado para primavera.",
  "fuentes": [
   "https://www.theperfumegirl.com/perfumes/fragrances/jo-malone/peony-and-blush-suede/",
   "https://www.jomashop.com/peony-and-blush-suede-by-jo-malone-for-women-1-7-oz-cologne-spray-690251084913.html"
  ]
 },
 {
  "nombre": "Lime Basil & Mandarin",
  "marca": "Jo Malone",
  "clave": "lime basil & mandarin jo malone",
  "concentracion": "EDC",
  "anio": 1999,
  "notas": [
   {
    "nombre": "Lima",
    "normalizado": "lima",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Lila",
    "normalizado": "lila",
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
    "nombre": "Tomillo",
    "normalizado": "tomillo",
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
  "resumen": "El perfume emblema de la casa: lima chispeante y albahaca picante sobre un fondo de vetiver. Es aromático y verde, más sofisticado que una simple colonia cítrica. Ideal para el calor y el uso diario.",
  "fuentes": [
   "https://theperfumespot.com/jo-malone-lime-basil-mandarin-by-jo-malone-3-4oz-cologne-spray-unisex/",
   "https://www.fragranzo.com/blog/what-does-jo-malone-lime-basil-mandarin-smell-like/"
  ]
 },
 {
  "nombre": "Myrrh & Tonka",
  "marca": "Jo Malone",
  "clave": "myrrh & tonka jo malone",
  "concentracion": "EDC",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "oriental",
   "resinoso",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Pertenece a la línea Cologne Intense de la marca: mirra resinosa sobre un fondo dulce de tonka, vainilla y almendra. La lavanda abre con un toque aromático. Cálido y envolvente, pensado para el frío.",
  "fuentes": [
   "https://www.myperfumeshop.com/products/jo-malone-myrrh-tonka",
   "https://decantboutique.com/product/jo-malone-myrrh-tonka-cologne-intense/"
  ]
 },
 {
  "nombre": "Velvet Rose & Oud",
  "marca": "Jo Malone",
  "clave": "velvet rose & oud jo malone",
  "concentracion": "EDC",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "oriental",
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
  "resumen": "De la línea Cologne Intense: una rosa de Damasco profunda sobre oud ahumado. El clavo especia la apertura y un praliné endulza el fondo. Opulento y nocturno.",
  "fuentes": [
   "https://www.argos.co.uk/product/7878510",
   "https://www.perfumenz.co.nz/products/velvet-rose-oud-by-jo-malone-100ml-cologne-intense"
  ]
 },
 {
  "nombre": "Blackberry & Bay",
  "marca": "Jo Malone",
  "clave": "blackberry & bay jo malone",
  "concentracion": "EDC",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Mora",
    "normalizado": "mora",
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
    "nombre": "Laurel",
    "normalizado": "laurel",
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
   "afrutado",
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
  "resumen": "Recuerda a coger moras en el campo: fruta jugosa con hojas de laurel. El pomelo aviva la apertura y el cedro asienta el fondo. Afrutado, verde y desenfadado.",
  "fuentes": [
   "https://basenotes.com/fragrances/blackberry-bay-jo-malone-london.26135917",
   "https://www.perfumenz.co.nz/products/blackberry-bay-by-jo-malone-100ml-cologne",
   "https://www.fragrancex.com/products/jo-malone/jo-malone-blackberry-and-bay-cologne"
  ]
 },
 {
  "nombre": "Oud & Bergamot",
  "marca": "Jo Malone",
  "clave": "oud & bergamot jo malone",
  "concentracion": "EDC",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "amaderado",
   "citrico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Pertenece a la línea Cologne Intense: une la luz de la bergamota con un oud seco y ahumado. El cedro hace de puente entre ambos. Contrastado y elegante, más amaderado que cítrico.",
  "fuentes": [
   "https://www.jomashop.com/jo-malone-london-oud-bergamot-edc-spray-1-7-oz-690251122332.html",
   "https://nottier.com/perfumes/jo-malone-london/oud-bergamot",
   "https://www.fragindex.com/fragrance/jo-malone-oud-bergamot"
  ]
 },
 {
  "nombre": "Wild Bluebell",
  "marca": "Jo Malone",
  "clave": "wild bluebell jo malone",
  "concentracion": "EDC",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Jacinto silvestre",
    "normalizado": "jacinto silvestre",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Escaramujo",
    "normalizado": "escaramujo",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "verde",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Retrata un bosque alfombrado de jacintos silvestres, con un frescor húmedo y verde. El lirio de los valles y el jazmín suavizan el conjunto. Delicado y primaveral.",
  "fuentes": [
   "https://www.decantx.com/products/jo-malone-wild-bluebell-cologne-for-women",
   "https://www.jomashop.com/wild-bluebell-by-jo-malone-for-women-1-oz-cologne-spray-w-9337.html",
   "https://www.strawberrynet.com/en-US/detail/139534"
  ]
 },
 {
  "nombre": "Nectarine Blossom & Honey",
  "marca": "Jo Malone",
  "clave": "nectarine blossom & honey jo malone",
  "concentracion": "EDC",
  "anio": 2005,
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
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Nectarina",
    "normalizado": "nectarina",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Acacia",
    "normalizado": "acacia",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "FONDO",
    "orden": 7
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
  "resumen": "Un afrutado alegre de nectarina y melocotón con un toque de miel de acacia. La grosella y las notas verdes lo mantienen fresco. Ligero y soleado, para el día.",
  "fuentes": [
   "https://www.fragrancex.com/products/jo-malone/jo-malone-nectarine-blossom-and-honey-cologne",
   "https://cottoncandyfro.blogspot.com/2025/11/jo-malone-nectarine-blossom-honey.html"
  ]
 },
 {
  "nombre": "Love, Don't Be Shy",
  "marca": "Kilian",
  "clave": "love, don't be shy kilian",
  "concentracion": "EDP",
  "anio": 2007,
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "SALIDA",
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
    "nombre": "Madreselva",
    "normalizado": "madreselva",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Civeta",
    "normalizado": "civeta",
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
   "gourmand",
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
  "resumen": "Un azahar envuelto en malvavisco y caramelo, muy dulce y goloso. El neroli y la pimienta rosa dan luz a la salida. Sensual y llamativo, con una estela notable.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/love-dont-be-shy",
   "https://www.jomashop.com/kilian-ladies-love-dont-be-shy-edp-3-4-oz-fragrances-3700550235774.html"
  ]
 },
 {
  "nombre": "Angels' Share",
  "marca": "Kilian",
  "clave": "angels' share kilian",
  "concentracion": "EDP",
  "anio": 2020,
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
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Inspirado en el coñac que se evapora en las barricas, combina licor, canela y roble. La vainilla y el praliné le dan un carácter de postre especiado. Cálido y muy adictivo para el invierno.",
  "fuentes": [
   "https://www.bykilian.com/product/19797/82905/perfume/angels-share/the-liquors",
   "https://www.olfastory.com/en/perfume/angels-share/composition"
  ]
 },
 {
  "nombre": "Black Phantom",
  "marca": "Kilian",
  "clave": "black phantom kilian",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Chocolate negro",
    "normalizado": "chocolate negro",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Caña de azúcar",
    "normalizado": "cana de azucar",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "gourmand",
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
  "resumen": "Un gourmand oscuro de ron, café y chocolate negro. La caña de azúcar y el caramelo endulzan, mientras el sándalo y el vetiver dan fondo. Intenso, nocturno y con un punto misterioso.",
  "fuentes": [
   "https://www.venbafragrance.com/products/killian-black-phantom-edp-1-7-oz",
   "https://www.fragrancesline.com/products/black-phantom-perfume-samples-decants",
   "https://www.olfastory.com/en/perfume/kilian-black-phantom/composition"
  ]
 },
 {
  "nombre": "Good Girl Gone Bad",
  "marca": "Kilian",
  "clave": "good girl gone bad kilian",
  "concentracion": "EDP",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Un bouquet de flores blancas con el osmanthus aportando un matiz afrutado de albaricoque. La tuberosa y el narciso le dan intensidad. Femenino, luminoso y algo travieso.",
  "fuentes": [
   "https://www.jomashop.com/kilian-ladies-good-girl-gone-bad-edp-spray-1-7-oz-fragrances-3760184351523.html",
   "https://harrodsperfume.com/en/kilian-good-girl-gone-bad-for-women-eau-de-parfum-250-ml/p395226816",
   "https://www.olfastory.com/en/perfume/good-girl-gone-bad"
  ]
 },
 {
  "nombre": "Straight to Heaven",
  "marca": "Kilian",
  "clave": "straight to heaven kilian",
  "concentracion": "EDP",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Frutos secos",
    "normalizado": "frutos secos",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
   "amaderado",
   "calido-especiado",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un amaderado especiado con ron y frutas secas en la salida. El pachulí y la nuez moscada dan profundidad y el cedro seca el fondo. Masculino y elegante para la noche.",
  "fuentes": [
   "https://www.decantx.com/products/by-kilian-straight-to-heaven-for-men-eau-de-parfum-for-men",
   "https://www.bykilian.com/product/19797/50772/perfume/straight-to-heaven-white-cristal/the-cellars"
  ]
 },
 {
  "nombre": "Roses on Ice",
  "marca": "Kilian",
  "clave": "roses on ice kilian",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Pepino",
    "normalizado": "pepino",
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
    "nombre": "Lima",
    "normalizado": "lima",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Una rosa helada inspirada en un cóctel de ginebra, con pepino y enebro. La lima le aporta chispa y el almizcle deja un fondo limpio. Fresco y refinado para el calor.",
  "fuentes": [
   "https://galaxystarperfumes.com/product/kilian-roses-on-ice-eau-de-parfum-50ml/",
   "https://dnaperfumo.com/blogs/fragrance-guides-1/roses-on-ice-by-kilian-notes-longevity-review"
  ]
 },
 {
  "nombre": "Intoxicated",
  "marca": "Kilian",
  "clave": "intoxicated kilian",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
   }
  ],
  "familias": [
   "calido-especiado",
   "gourmand",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Recuerda a un café turco con cardamomo y especias. La canela y la nuez moscada calientan el corazón, y el fondo es dulce y cremoso. Muy acogedor para las noches de invierno.",
  "fuentes": [
   "https://heyscent.com/intoxicated-by-kilian-review/",
   "https://harrodsperfume.com/en/intoxicated-edp-kilian-hp/p1835812879"
  ]
 },
 {
  "nombre": "Rolling in Love",
  "marca": "Kilian",
  "clave": "rolling in love kilian",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Leche de almendras",
    "normalizado": "leche de almendras",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "atalcado",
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
  "resumen": "Un almizcle cremoso con leche de almendras e iris empolvado. La tuberosa y la vainilla dan calidez al fondo. Suave, envolvente y muy tierno.",
  "fuentes": [
   "https://basenotes.com/fragrances/rolling-in-love-by-by-kilian.26159510",
   "https://www.decantx.com/products/by-kilian-rolling-in-love-eau-de-parfum-unisex"
  ]
 },
 {
  "nombre": "Moonlight in Heaven",
  "marca": "Kilian",
  "clave": "moonlight in heaven kilian",
  "concentracion": "EDP",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Arroz",
    "normalizado": "arroz",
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
   "afrutado",
   "citrico",
   "gourmand"
  ],
  "estaciones": [
   "VERANO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Evoca una noche tropical: mango y coco sobre arroz glutinoso. Los cítricos lo mantienen chispeante y el vetiver equilibra la dulzura. Exótico y veraniego.",
  "fuentes": [
   "https://dnaperfumo.com/blogs/fragrance-guides-1/moonlight-in-heaven-by-kilian-notes-longevity-review",
   "https://www.decantx.com/products/by-kilian-moonlight-in-heaven-eau-de-parfum-unisex"
  ]
 },
 {
  "nombre": "Portrait of a Lady",
  "marca": "Frédéric Malle",
  "clave": "portrait of a lady frederic malle",
  "concentracion": "EDP",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "oriental",
   "floral",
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
  "resumen": "Una rosa turca enorme y oscura, sostenida por pachulí e incienso. Las frutas rojas y las especias le dan riqueza en la salida. Majestuoso y potente, pensado para la noche.",
  "fuentes": [
   "https://www.fragology.co.uk/products/frederic-malle-portrait-of-a-lady-eau-de-parfum",
   "https://mintsperfume.com/products/frederic-malle-portrait-of-a-lady",
   "https://www.wikiscents.com/perfume/frederic-malle/portrait-of-a-lady/13404"
  ]
 },
 {
  "nombre": "Carnal Flower",
  "marca": "Frédéric Malle",
  "clave": "carnal flower frederic malle",
  "concentracion": "EDP",
  "anio": 2005,
  "notas": [
   {
    "nombre": "Eucalipto",
    "normalizado": "eucalipto",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Melón",
    "normalizado": "melon",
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
    "nombre": "Gálbano",
    "normalizado": "galbano",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Notas animales",
    "normalizado": "notas animales",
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
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Una tuberosa monumental, realista y carnosa. El eucalipto y el melón le dan un frescor verde que la hace respirable. Una referencia absoluta entre los florales blancos.",
  "fuentes": [
   "https://www.scentsangel.com/products/frederic-malle-carnal-flower-eau-de-parfum",
   "https://scentverdict.com/perfume/frederic-malle-carnal-flower-eau-de-parfum",
   "https://chicagofragrance.com/products/frederic-malle-carnal-flower"
  ]
 },
 {
  "nombre": "Musc Ravageur",
  "marca": "Frédéric Malle",
  "clave": "musc ravageur frederic malle",
  "concentracion": "EDP",
  "anio": 2000,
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
  "resumen": "Un almizcle animal y sensual envuelto en ámbar y vainilla. La lavanda y los cítricos aligeran la salida. Cálido, seductor y de larga duración.",
  "fuentes": [
   "https://scentgrail.com/holy-grail-scents/musc-ravageur-review/",
   "https://cremedelacreme.shop/en/catalog/musc-ravageur/"
  ]
 },
 {
  "nombre": "Geranium pour Monsieur",
  "marca": "Frédéric Malle",
  "clave": "geranium pour monsieur frederic malle",
  "concentracion": "EDP",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Anís estrellado",
    "normalizado": "anis estrellado",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Estoraque",
    "normalizado": "estoraque",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "aromatico",
   "fresco-especiado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un geranio limpio y mentolado, con un toque anisado. Las especias aportan calidez y el almizcle deja un fondo muy pulcro. Moderno y elegante para el día.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Editions_de_Parfum_Frederic_Malle/Geranium_pour_Monsieur",
   "https://www.decantx.com/products/frederic-malle-geranium-pour-monsieur-eau-de-parfum-for-men"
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
