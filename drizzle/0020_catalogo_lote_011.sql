-- Catalogo precargado: lote-011 (39 fichas).
-- Generado con `npm run catalogo -- lote-011` a partir de datos/catalogo/lote-011.json.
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
  "nombre": "L'Eau Kenzo pour Femme",
  "marca": "Kenzo",
  "clave": "l'eau kenzo pour femme kenzo",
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
    "nombre": "Flor de loto",
    "normalizado": "flor de loto",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
  "resumen": "Un floral acuático muy luminoso, con una apertura de menta helada y mandarina que da paso a un loto húmedo con un toque de melocotón. El fondo de cedro y almizcle blanco lo deja limpio y ligero, ideal para el calor.",
  "fuentes": [
   "https://www.tendance-parfums.com/en/l-eau-par-kenzo-pour-femme.html",
   "https://www.cosma-parfumeries.com/uk_en/catalog/product/view/id/12398/s/l-eauparkenzo-pour-femme/"
  ]
 },
 {
  "nombre": "L'Eau d'Issey",
  "marca": "Issey Miyake",
  "clave": "l'eau d'issey issey miyake",
  "concentracion": "EDT",
  "anio": 1992,
  "notas": [
   {
    "nombre": "Flor de loto",
    "normalizado": "flor de loto",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Melón",
    "normalizado": "melon",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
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
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
  "resumen": "El gran floral acuático de los noventa: loto y rosa acuosos sobre un ramo transparente de lirios. Se asienta en maderas suaves y almizcle, con un efecto limpio y sereno que funciona en cualquier situación diurna.",
  "fuentes": [
   "https://www.isseymiyakeparfums.com/womens-fragrances/l-eau-d-issey/eau-de-toilette/",
   "https://www.parfumo.com/Perfumes/Issey_Miyake/L_Eau_d_Issey_Eau_de_Toilette",
   "https://johnlewis.com/issey-miyake-leau-dissey-eau-de-toilette-natural-spray/p323592"
  ]
 },
 {
  "nombre": "Omnia Crystalline",
  "marca": "Bvlgari",
  "clave": "omnia crystalline bvlgari",
  "concentracion": "EDT",
  "anio": 2005,
  "notas": [
   {
    "nombre": "Pera nashi",
    "normalizado": "pera nashi",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Bambú",
    "normalizado": "bambu",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Flor de loto",
    "normalizado": "flor de loto",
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
    "nombre": "Madera de balsa",
    "normalizado": "madera de balsa",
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
  "resumen": "Un floral transparente y acuoso, con la jugosidad de la pera nashi y el verdor del bambú en la salida. El loto y la peonía mantienen un aire cristalino que termina en maderas ligeras y almizcle.",
  "fuentes": [
   "https://www.bulgari.com/en-bh/collection/omnia-fragrance.html",
   "https://www.parfumo.com/Perfumes/Bvlgari/Omnia_Crystalline",
   "https://www.lookfantastic.com/p/bvlgari-omnia-crystalline-eau-de-toilette-50ml/14853479"
  ]
 },
 {
  "nombre": "Goldea",
  "marca": "Bvlgari",
  "clave": "goldea bvlgari",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Papiro",
    "normalizado": "papiro",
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
   "almizclado",
   "floral",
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
  "resumen": "Un floral almizclado y luminoso, con un brillo afrutado de frambuesa y azahar al inicio. El corazón de jazmín e ylang-ylang descansa sobre almizcles, pachulí y papiro que le dan un acabado cálido y envolvente.",
  "fuentes": [
   "https://www.selfridges.com/NL/en/cat/bvlgari-goldea-eau-de-parfum_205-73060631-50200/",
   "https://www.bloomingdales.com/shop/product/bvlgari-goldea-eau-de-parfum?ID=1616918",
   "https://www.mightyape.co.nz/product/bvlgari-goldea-perfume-50ml-edp/26859186"
  ]
 },
 {
  "nombre": "Rose Goldea",
  "marca": "Bvlgari",
  "clave": "rose goldea bvlgari",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Granada",
    "normalizado": "granada",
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
   }
  ],
  "familias": [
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
  "resumen": "Una rosa damascena opulenta realzada por el toque ácido de la granada y un velo de almizcle. El fondo de sándalo e incienso blanco la vuelve sedosa y elegante, más de tarde y noche que de día a pleno sol.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Bvlgari/Rose_Goldea",
   "https://www.dillards.com/p/bvlgari-rose-goldea-eau-de-parfum-spray/507084106",
   "https://macys.com/shop/product/bvlgari-rose-goldea-eau-de-parfum-fragrance-collection?ID=4597200"
  ]
 },
 {
  "nombre": "La Panthère",
  "marca": "Cartier",
  "clave": "la panthere cartier",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "chipre",
   "floral",
   "almizclado"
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
  "resumen": "Un chipre floral moderno centrado en una gardenia cremosa con un matiz casi animal. El ruibarbo y la bergamota aportan chispa al principio y el musgo con pachulí y almizcle le dan un fondo con carácter.",
  "fuentes": [
   "https://www.cartier.com/en-cz/product/CRFS100017",
   "https://bloomingdales.ae/la-panthere-eau-de-parfum-BEA216719609.html",
   "https://www.parfumdreams.ie/Cartier/Womens-fragrances/La-Panthere/Eau-de-Parfum-Spray/index_94265.aspx"
  ]
 },
 {
  "nombre": "Baiser Volé",
  "marca": "Cartier",
  "clave": "baiser vole cartier",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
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
    "nombre": "Lirio",
    "normalizado": "lirio",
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
   }
  ],
  "familias": [
   "floral",
   "verde",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un retrato del lirio blanco, verde y casi translúcido gracias al gálbano. Con el tiempo se suaviza hacia un fondo atalcado y ligeramente avainillado, sereno y muy pulido.",
  "fuentes": [
   "https://www.osmoz.com/perfumes/cartier/508/baiser-vole",
   "https://nstperfume.com/2011/06/28/cartier-baiser-vole-new-perfume",
   "https://www.fragrancenet.com/perfume/cartier/cartier-baiser-vole/eau-de-parfum?mv_pc=LS"
  ]
 },
 {
  "nombre": "Chloé",
  "marca": "Chloé",
  "clave": "chloe chloe",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "FONDO",
    "orden": 8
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
  "resumen": "Una rosa fresca y empolvada, rodeada de peonía y magnolia, que transmite limpieza y feminidad clásica. El fondo de cedro y ámbar le da un final suave y ligeramente cálido.",
  "fuentes": [
   "https://www.chloe.com/en-pt/p/fragrances/eau-de-parfum/CHCA50133819.html",
   "https://www.sephora.com/product/chloe-eau-de-parfum-P256308?skuId=1239789",
   "https://Dillards.com/p/chloe-eau-de-parfum-spray/505503300"
  ]
 },
 {
  "nombre": "Nomade",
  "marca": "Chloé",
  "clave": "nomade chloe",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Ciruela mirabel",
    "normalizado": "ciruela mirabel",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "chipre",
   "afrutado",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un chipre luminoso donde la dulzura de la ciruela mirabel choca con un musgo de roble terroso y algo mineral. La fresia aporta un frescor floral que equilibra el conjunto.",
  "fuentes": [
   "https://www.chloe.com/us/fragrance_cod46568417bo.html",
   "https://www.dillards.com/p/chloe-nomade-eau-de-parfum-spray/507915959",
   "https://basenotes.com/fragrances/nomade-by-chloe.26154757",
   "https://www.sephora.com/product/P428451"
  ]
 },
 {
  "nombre": "Love Story",
  "marca": "Chloé",
  "clave": "love story chloe",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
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
  "resumen": "Un floral blanco muy limpio construido en torno al azahar y al jazmín stephanotis. El cedro y el almizcle del fondo lo dejan ligero, luminoso y fácil de llevar a diario.",
  "fuentes": [
   "https://www.chloe.com/en-gb/p/fragrances/eau-de-parfum/CHCA64788116.html",
   "https://www.johnlewis.com/chloe-love-story-eau-de-parfum/p1811323",
   "https://www.escentual.com/chloe/love-story/chloelovestory001/"
  ]
 },
 {
  "nombre": "Rose Naturelle Intense",
  "marca": "Chloé",
  "clave": "rose naturelle intense chloe",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Madera de roble",
    "normalizado": "madera de roble",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Una rosa natural con más cuerpo que la versión original, apoyada en maderas de roble, cedro y sándalo. La bergamota y el neroli de la salida le dan frescura antes de un secado amaderado y sobrio.",
  "fuentes": [
   "https://www.chloe.com/en-lu/p/fragrances/eau-de-parfum/CHCA50133815.html",
   "https://www.sephora.co.uk/p/CHLOE-Rose-Naturelle-Intense-Eau-de-Parfum-50ml",
   "https://www.parfumo.com/Parfums/Chloe/chloe-rose-naturelle-intense"
  ]
 },
 {
  "nombre": "Beautiful",
  "marca": "Estée Lauder",
  "clave": "beautiful estee lauder",
  "concentracion": "EDP",
  "anio": 1985,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Lirio",
    "normalizado": "lirio",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Caléndula",
    "normalizado": "calendula",
    "nivel": "SALIDA",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
  "resumen": "Un gran ramo floral de los ochenta, exuberante y generoso, que mezcla rosa, tuberosa, lirio y azahar. Se asienta sobre sándalo, vetiver y ámbar, con un aire clásico y festivo.",
  "fuentes": [
   "https://www.esteelauder.co.uk/product/8261/2116/product-catalog/fragrance/collections/beautiful/eau-de-parfum-spray",
   "https://www.parfumo.com/Perfumes/Estee_Lauder/Beautiful_Eau_de_Parfum",
   "https://www.marksandspencer.com:443/beautiful-eau-de-parfum-30ml/p/hbp60645874"
  ]
 },
 {
  "nombre": "Pleasures",
  "marca": "Estée Lauder",
  "clave": "pleasures estee lauder",
  "concentracion": "EDP",
  "anio": 1995,
  "notas": [
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Lila",
    "normalizado": "lila",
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
    "nombre": "Karo karounde",
    "normalizado": "karo karounde",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
   "floral",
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
  "resumen": "Un floral fresco y verde que evoca un jardín tras la lluvia, con lirio blanco y hojas de violeta. La lila y la peonía forman un corazón delicado que termina sobre un fondo suave de sándalo y pachulí.",
  "fuentes": [
   "https://www.esteelauder.co.uk/product/8261/2094/product-catalog/fragrance/collections/este-lauder-pleasures/eau-de-parfu",
   "https://www.theperfumeshop.com/estee-lauder/pleasures/eau-de-parfum-spray/p/26850EDPJU",
   "https://eu.lookfantastic.com/p/estee-lauder-pleasures-eau-de-parfum-spray-50ml/11141287/"
  ]
 },
 {
  "nombre": "Youth Dew",
  "marca": "Estée Lauder",
  "clave": "youth dew estee lauder",
  "concentracion": "EDP",
  "anio": 1953,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "oriental",
   "calido-especiado",
   "chipre"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un oriental especiado legendario, denso y balsámico, con flores y especias que se funden en una estela muy persistente. El fondo de musgo, vetiver y pachulí lo hace intenso y de otra época, pensado para el frío.",
  "fuentes": [
   "https://www.esteelauder.ca/product/571/2063/product-catalog/fragrance/youth-dew/eau-de-parfum-spray",
   "https://JohnLewis.com/estee-lauder-youth-dew-eau-de-parfum/p90471",
   "https://www.mightyape.co.nz/product/estee-lauder-youth-dew-perfume-edp-65ml/31765883"
  ]
 },
 {
  "nombre": "Happy",
  "marca": "Clinique",
  "clave": "happy clinique",
  "concentracion": "EDP",
  "anio": 1997,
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Flor de zarzamora",
    "normalizado": "flor de zarzamora",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Flor de cera",
    "normalizado": "flor de cera",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Una explosión cítrica y alegre, con pomelo y mandarina muy chispeantes. Debajo aparece un ramo floral ligero y soleado que mantiene el tono optimista hasta el final.",
  "fuentes": [
   "https://theperfumeshop.com/clinique/happy/eau-de-parfum-spray/p/15950EDPJU",
   "https://www.worldofwatches.com/happy-by-clinique-perfume-spray-1-0-oz-cos-happs1",
   "https://cafleurebon.com/cafleurebon-saturday-night-classics-clinique-happy-rodrigo-flores-roux-jean-claude-delville-1997"
  ]
 },
 {
  "nombre": "Aromatics Elixir",
  "marca": "Clinique",
  "clave": "aromatics elixir clinique",
  "concentracion": "EDP",
  "anio": 1971,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "chipre",
   "aromatico",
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
  "resumen": "Un chipre herbal rotundo, con manzanilla, rosa y musgo que le dan un carácter seco y casi medicinal. El pachulí y el ámbar del fondo lo hacen profundo, duradero y muy reconocible.",
  "fuentes": [
   "https://www.theperfumeshop.com/clinique/aromatics-elixir/eau-de-parfum-spray/p/15900EDPJU",
   "https://www.parfumo.com/Perfumes/Clinique/Aromatics_Elixir_Perfume",
   "https://m.johnlewis.com/clinique-aromatics-elixir-perfume-spray/p38897"
  ]
 },
 {
  "nombre": "Le Parfum",
  "marca": "Elie Saab",
  "clave": "le parfum elie saab",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Un floral blanco radiante dominado por el azahar, con jazmín y una rosa de matiz meloso. El pachulí y el cedro del fondo aportan estructura y un acabado sofisticado.",
  "fuentes": [
   "https://johnlewis.com/elie-saab-le-parfum-eau-de-parfum/p6409889",
   "https://escentual.com/products/elie-saab-le-parfum-eau-de-parfum-spray",
   "https://www.lookfantastic.com/p/elie-saab-le-parfum-eau-de-parfum-30ml/11079418/?rctxt=default"
  ]
 },
 {
  "nombre": "Girl of Now",
  "marca": "Elie Saab",
  "clave": "girl of now elie saab",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Pistacho",
    "normalizado": "pistacho",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Leche de almendra",
    "normalizado": "leche de almendra",
    "nivel": "FONDO",
    "orden": 8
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
  "resumen": "Un floral gourmand donde el pistacho tostado y la pera abren paso a la almendra amarga y el azahar. El haba tonka y el pachulí lo vuelven cremoso y adictivo.",
  "fuentes": [
   "https://www.fragrancenet.com/perfume/elie-saab/elie-saab-girl-of-now/eau-de-parfum?mv_pc=LS",
   "https://www.lookfantastic.com/p/elie-saab-girl-of-now-eau-de-parfum-50ml/12262855/",
   "https://www.sephora.co.uk/p/elie-saab-girl-of-now-eau-de-parfum"
  ]
 },
 {
  "nombre": "Jimmy Choo",
  "marca": "Jimmy Choo",
  "clave": "jimmy choo jimmy choo",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Maderas secas",
    "normalizado": "maderas secas",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "chipre",
   "afrutado",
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
  "resumen": "Un chipre afrutado moderno que arranca con pera jugosa y mandarina. La orquídea y el toffee aportan dulzor mientras el pachulí le da un fondo amaderado y con cuerpo.",
  "fuentes": [
   "https://www.johnlewis.com/jimmy-choo-eau-de-parfum/p200402",
   "https://eu.lookfantastic.com/p/jimmy-choo-eau-de-parfum-spray-100ml/10557470/",
   "https://www.interparfumsinc.com/products/jimmy-choo-eau-de-parfum"
  ]
 },
 {
  "nombre": "I Want Choo",
  "marca": "Jimmy Choo",
  "clave": "i want choo jimmy choo",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Lirio araña rojo",
    "normalizado": "lirio arana rojo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "gourmand",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un floral cálido y glamuroso, con mandarina y melocotón aterciopelado en la salida. El jazmín y el lirio araña dan paso a un fondo avainillado y resinoso, muy de noche.",
  "fuentes": [
   "https://www.lookfantastic.com/p/jimmy-choo-i-want-choo-eau-de-parfum-100ml/12764796",
   "https://www.sephora.com/product/i-want-choo-eau-de-parfum-P505124"
  ]
 },
 {
  "nombre": "Wonderlust",
  "marca": "Michael Kors",
  "clave": "wonderlust michael kors",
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
    "nombre": "Leche de almendra",
    "normalizado": "leche de almendra",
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
    "nombre": "Clavel",
    "normalizado": "clavel",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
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
  "resumen": "Un oriental suave y cremoso en el que la leche de almendra y la pimienta rosa preceden a un corazón de jazmín y heliotropo. El cashmeran, el benjuí y el sándalo lo dejan cálido y envolvente.",
  "fuentes": [
   "https://www.lookfantastic.com/p/michael-michael-kors-wonderlust-eau-de-parfum-30ml/11374089",
   "https://scentverdict.com/perfume/michael-kors-wonderlust-eau-de-parfum"
  ]
 },
 {
  "nombre": "Romance",
  "marca": "Ralph Lauren",
  "clave": "romance ralph lauren",
  "concentracion": "EDP",
  "anio": 1998,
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Caléndula",
    "normalizado": "calendula",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
  "resumen": "Una rosa fresca y romántica, acompañada de jazmín y un toque verde de violeta. El almizcle y el pachulí del fondo la mantienen suave y limpia, muy cómoda para el día.",
  "fuentes": [
   "https://www.ralphlauren.com/women-accessories-fragrance/romance-eau-de-parfum/0027074830.html",
   "https://www.tendance-parfums.com/en/romance-eau-de-parfum-ralph-lauren.html",
   "https://www.ulta.com/p/romance-eau-de-parfum-fs300428?sku=2588306"
  ]
 },
 {
  "nombre": "Pour Femme",
  "marca": "Lacoste",
  "clave": "pour femme lacoste",
  "concentracion": "EDP",
  "anio": 2003,
  "notas": [
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "atalcado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un floral suave y discreto, con una pizca de pimienta y un corazón de jazmín y heliotropo algo atalcado. El fondo de cedro y ante le da un tacto aterciopelado y elegante.",
  "fuentes": [
   "https://www.lacoste.com/dk/lacoste/women/accessories/fragrance/LC014A01.html",
   "https://www.theperfumeshop.com/lacoste/pour-femme/eau-de-parfum-spray/p/30850EDPJU",
   "https://www.parfumo.com/Perfumes/Lacoste/Lacoste_pour_Femme"
  ]
 },
 {
  "nombre": "Toy 2",
  "marca": "Moschino",
  "clave": "toy 2 moschino",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Grosella blanca",
    "normalizado": "grosella blanca",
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
  "resumen": "Un floral afrutado fresco y desenfadado, con manzana verde y mandarina muy chispeantes. Peonía y jazmín forman un corazón ligero que termina en maderas suaves y almizcle.",
  "fuentes": [
   "https://www.lookfantastic.com/p/moschino-toy-2-eau-de-parfum-vapo-100ml/12038639/",
   "https://www.theperfumeshop.com/ie/moschino/toy-2/eau-de-parfum-spray/p/12520EDPJU",
   "https://escentual.com/products/moschino-toy-2-eau-de-parfum-spray"
  ]
 },
 {
  "nombre": "Toy 2 Bubble Gum",
  "marca": "Moschino",
  "clave": "toy 2 bubble gum moschino",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Chicle",
    "normalizado": "chicle",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Arándano",
    "normalizado": "arandano",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "dulce",
   "afrutado",
   "gourmand"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un perfume juguetón que recrea el chicle de fresa con cítricos confitados y un corazón de melocotón, canela y rosa. El cedro y el almizcle del fondo lo mantienen ligero pese a su dulzor.",
  "fuentes": [
   "https://www.moschino.com/gb_en/toy-2-bubble-gum-50-ml-eau-de-toilette-fuchsia-eur6x306xtoy2bubblegum500.html",
   "https://www.lookfantastic.com/p/moschino-toy2-bubblegum-eau-de-toilette-50ml/12915351",
   "https://www.theperfumeshop.com/moschino/toy-2-bubblegum/eau-de-toilette-spray/p/12570EDTJU"
  ]
 },
 {
  "nombre": "Funny!",
  "marca": "Moschino",
  "clave": "funny! moschino",
  "concentracion": "EDT",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Grosella roja",
    "normalizado": "grosella roja",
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
    "nombre": "Té verde",
    "normalizado": "te verde",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un floral afrutado alegre con naranja amarga, grosella y un pellizco de pimienta rosa. El té verde aporta frescura al corazón floral y el fondo de ámbar y cedro lo redondea sin pesar.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/Moschino/Moschino_Funny",
   "https://www.mightyape.co.nz/product/moschino-funny-perfume-edt-100ml/26876148",
   "https://www.perfumesclub.co.uk/en/moschino/funny-eau-de-toilette-spray/p_37830/"
  ]
 },
 {
  "nombre": "Nina",
  "marca": "Nina Ricci",
  "clave": "nina nina ricci",
  "concentracion": "EDT",
  "anio": 2006,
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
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
    "nombre": "Datura",
    "normalizado": "datura",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Madera de manzano",
    "normalizado": "madera de manzano",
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
   "afrutado",
   "dulce",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La famosa manzana de Nina Ricci: una manzana roja acaramelada con un toque de praliné, abierta por cítricos chispeantes. La peonía suaviza el conjunto y el fondo de cedro y almizcle lo deja limpio.",
  "fuentes": [
   "https://www.scentstore.com/nina-eau-de-toilette-spray/",
   "https://www.perfume.com/nina-ricci/nina/women-perfume",
   "https://www.vperfumes.com/ae-en/product/nina-ricci-nina-edt-for-women-4ml-mini"
  ]
 },
 {
  "nombre": "L'Air du Temps",
  "marca": "Nina Ricci",
  "clave": "l'air du temps nina ricci",
  "concentracion": "EDT",
  "anio": 1948,
  "notas": [
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
   "floral",
   "especiado",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un clásico floral especiado donde el clavel picante se une a la gardenia y al jazmín. Con el tiempo se vuelve atalcado gracias al iris y el sándalo, con un aire nostálgico y delicado.",
  "fuentes": [
   "https://www.theperfumeshop.com/ie/nina-ricci/lair-du-temps/eau-de-toilette-spray/p/32600EDTJU",
   "https://www.ninaricci.com/fragrance/product/lair-du-temps-eau-de-toilette",
   "https://www.tendance-parfums.com/en/air-du-temps-edt.html"
  ]
 },
 {
  "nombre": "Luna",
  "marca": "Nina Ricci",
  "clave": "luna nina ricci",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Siempreviva",
    "normalizado": "siempreviva",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Regaliz",
    "normalizado": "regaliz",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "afrutado"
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
  "resumen": "Un gourmand afrutado y juvenil que combina frutos rojos y cítricos con un corazón de caramelo y siempreviva. La vainilla y el regaliz del fondo le dan un dulzor envolvente.",
  "fuentes": [
   "https://www.perfume.com/nina-ricci/luna-nina-ricci/women-perfume",
   "https://www.notino.co.uk/nina-ricci/luna-eau-de-toilette-for-women/",
   "https://www.lookfantastic.com/nina-ricci-luna-eau-de-toilette-50ml/11817772.html"
  ]
 },
 {
  "nombre": "Tous",
  "marca": "Tous",
  "clave": "tous tous",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
    "nivel": "CORAZON",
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
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "FONDO",
    "orden": 10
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
  "resumen": "Un floral verde y fresco con hojas de grosella y violeta en la salida. El corazón de jazmín, peonía y rosa es amable y luminoso, y el almizcle blanco con iris le da un final suave.",
  "fuentes": [
   "https://www.druni.es/tous-eau-toilette-mujer",
   "https://belezanaweb.com.br/loucas-por-beleza/a-arte-da-joalharia-em-cheiros-uma-jornada-pelos-perfumes-tous"
  ]
 },
 {
  "nombre": "LoveMe",
  "marca": "Tous",
  "clave": "loveme tous",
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
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 8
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
  "resumen": "Un floral afrutado brillante con pomelo rosa, lichi y pimienta rosa. La peonía y la rosa dominan el corazón y el cedro con notas cashmere le dan un fondo suave.",
  "fuentes": [
   "https://www.notino.co.uk/tous/loveme-eau-de-parfum-for-women/",
   "https://www.scento.com/es/perfumes/loveme-tous",
   "https://www.primor.eu/es_es/tous-loveme-eau-de-parfum-111888.html"
  ]
 },
 {
  "nombre": "Your Moments",
  "marca": "Tous",
  "clave": "your moments tous",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Mora",
    "normalizado": "mora",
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
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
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
  "resumen": "Un cóctel floral afrutado y enérgico, con mandarina, mora y albaricoque animados por el cardamomo. El jazmín y el muguet aportan luz y el almizcle con pachulí lo cierra con suavidad.",
  "fuentes": [
   "https://www.primor.eu/es_es/tous-your-moments-edt-54224.html",
   "https://www.fragrancenet.com/fn/perfume/tous/tous-your-moments/edt",
   "https://www.perfumesclub.co.uk/en/tous/your-moments/l/"
  ]
 },
 {
  "nombre": "Aire",
  "marca": "Loewe",
  "clave": "aire loewe",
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
    "nombre": "Gálbano",
    "normalizado": "galbano",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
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
   "verde",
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
  "resumen": "Un floral verde de aire limpio, con limón y gálbano que dan una sensación de frescor vegetal. El jazmín y el iris aportan delicadeza y el ámbar lo cierra de forma ligera.",
  "fuentes": [
   "https://perfumesloewe.com/int/en_US/classic-bottles/women-classics/loewe-aire-edt-classic-LW3.html",
   "https://www.druni.es/loewe-aire-eau-toilette-mujer",
   "https://www.primor.eu/es_es/loewe-aire-de-loewe-edt-111917.html"
  ]
 },
 {
  "nombre": "001 Woman",
  "marca": "Loewe",
  "clave": "001 woman loewe",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Notas de lino",
    "normalizado": "notas de lino",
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
   }
  ],
  "familias": [
   "almizclado",
   "amaderado",
   "floral"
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
  "resumen": "Un almizclado íntimo que evoca la piel limpia, con un toque de bergamota y pimienta rosa al inicio. El sándalo y el jazmín se funden en un fondo de almizcle, vainilla y ámbar muy cercano.",
  "fuentes": [
   "https://www.lvmh.com/news-documents/news/001-the-new-scent-signed-loewe/",
   "https://www.harrods.com/en-gb/p/loewe-perfumes-001-woman-eau-de-parfum-for-her-000000000005400488",
   "https://nstperfume.com/2016/08/29/loewe-001-woman-001-man-new-fragrances/"
  ]
 },
 {
  "nombre": "001 Man",
  "marca": "Loewe",
  "clave": "001 man loewe",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "almizclado",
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
  "resumen": "Un amaderado almizclado y sereno, con cardamomo y cítricos al principio. El sándalo y el ciprés forman el núcleo, y la violeta con almizcle blanco le da un final suave de piel limpia.",
  "fuentes": [
   "https://www.notino.co.uk/loewe/001-man-eau-de-parfum-for-men/",
   "https://www.lvmh.com/news-documents/news/001-the-new-scent-signed-loewe/",
   "https://nstperfume.com/2016/08/29/loewe-001-woman-001-man-new-fragrances/"
  ]
 },
 {
  "nombre": "Agua de Loewe Ella",
  "marca": "Loewe",
  "clave": "agua de loewe ella loewe",
  "concentracion": "EDT",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Kumquat",
    "normalizado": "kumquat",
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
    "nombre": "Maracuyá",
    "normalizado": "maracuya",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "afrutado",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un cítrico afrutado y luminoso, con kumquat y maracuyá que le dan un aire exótico. La pimienta y la rosa aportan matiz y el fondo de sándalo y almizcle lo deja limpio.",
  "fuentes": [
   "https://WWW.LIBERTYLONDON.COM/uk/agua-ella-eau-de-toilette-50ml-000712228.html",
   "https://vivir.com/article/loewe-agua-de-loewe-ella",
   "https://www.parfumo.com/Perfumes/Loewe/Agua_de_Loewe_Ella"
  ]
 },
 {
  "nombre": "Quizás Quizás Quizás",
  "marca": "Loewe",
  "clave": "quizas quizas quizas loewe",
  "concentracion": "EDP",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "FONDO",
    "orden": 6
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
  "resumen": "Un floral afrutado vivaz, con limón y grosella negra que abren paso a un ramo de jazmín, rosa y tuberosa. Un toque de miel de lavanda le da calidez y un aire mediterráneo.",
  "fuentes": [
   "https://www.osmoz.com/perfumes/loewe/2003/quizas-quizas-quizas",
   "https://www.elcorteingles.es/perfumeria/A28893864-eau-de-parfum-loewe-quizas-100-ml-loewe/",
   "https://en.parfumdreams.de/LOEWE/Womens-fragrances/Quizas-Quizas-Quizas/Eau-de-Parfum-Spray/index_37987.aspx"
  ]
 },
 {
  "nombre": "Agua Fresca de Rosas",
  "marca": "Adolfo Domínguez",
  "clave": "agua fresca de rosas adolfo dominguez",
  "concentracion": "EDT",
  "anio": 1995,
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Lila",
    "normalizado": "lila",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "floral",
   "fresco",
   "chipre"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un agua fresca de rosa, ligera y limpia, abierta por cítricos y con un ramo de rosa, jazmín y muguet. El musgo y el sándalo le dan un fondo de chipre suave muy cómodo para el día.",
  "fuentes": [
   "https://www.primor.eu/es_es/adolfo-dominguez-agua-fresca-de-rosas-edt-53681.html",
   "https://www.elpalaciodehierro.com/adolfo-dominguez-set-aguafresca-rosas-mujer-45318281.html",
   "https://www.diezminutos.es/moda-belleza/belleza/a70777673/colonia-agua-de-rosas-adolfo-dominguez-olor-limpio/"
  ]
 },
 {
  "nombre": "Halloween",
  "marca": "Jesús del Pozo",
  "clave": "halloween jesus del pozo",
  "concentracion": "EDT",
  "anio": 1997,
  "notas": [
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Hoja de plátano",
    "normalizado": "hoja de platano",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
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
   "floral",
   "verde",
   "resinoso"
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
  "resumen": "Un floral verde y algo misterioso, con violeta y hoja de plátano en la salida. El nardo, la magnolia y un toque de pimienta dan paso a un fondo de incienso, mirra y vainilla.",
  "fuentes": [
   "https://www.marie-claire.es/?p=659237",
   "https://simple.ripley.cl/perfume-jesus-del-pozo-halloween-mujer-edt-100-ml-mpm10000431476",
   "https://www.fragrancenet.com/es/perfume/jesus-del-pozo/halloween/edt"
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
