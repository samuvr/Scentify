-- Catalogo precargado: lote-034 (45 fichas).
-- Generado con `npm run catalogo -- lote-034` a partir de datos/catalogo/lote-034.json.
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
  "nombre": "Eros",
  "marca": "Versace",
  "clave": "eros versace",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Litsea cubeba",
    "normalizado": "litsea cubeba",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Pomarose",
    "normalizado": "pomarose",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "aromatico",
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
  "resumen": "El Eros más aromático y adulto: cítricos con pimienta y elemí en lugar del golpe de menta dulce. La salvia y la lavanda le dan aire de barbería, y el benjuí con vainilla lo calienta al final. Rinde bien cuando refresca.",
  "fuentes": [
   "https://johnlewis.com/versace-eros-parfum-100ml/p5992508",
   "https://en.parfumdreams.de/Versace/Mens-fragrances/Eros/Perfume/index_110760.aspx",
   "https://scentverdict.com/perfume/versace-eros-parfum"
  ]
 },
 {
  "nombre": "Bright Crystal Absolu",
  "marca": "Versace",
  "clave": "bright crystal absolu versace",
  "concentracion": "EDP",
  "anio": 2013,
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Caoba",
    "normalizado": "caoba",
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
   "floral",
   "afrutado",
   "almizclado",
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
  "resumen": "La versión reforzada de Bright Crystal, con frambuesa sumada a la peonía y el loto. Conserva la chispa de yuzu y granada, pero deja más rastro que el agua de tocador. Femenino, limpio y muy ponible.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Versace/Bright_Crystal_Absolu",
   "https://www.lookfantastic.com/p/versace-bright-crystal-absolu-eau-de-parfum-90ml/11034091/",
   "https://www.escentual.com/brightcrystal11"
  ]
 },
 {
  "nombre": "Dylan Turquoise",
  "marca": "Versace",
  "clave": "dylan turquoise versace",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Guayaba",
    "normalizado": "guayaba",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
   }
  ],
  "familias": [
   "afrutado",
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
  "resumen": "Aire de playa con cítricos, guayaba y grosella ligeramente ácida. Las flores apenas se notan y el fondo es de almizcle limpio con maderas claras. Desenfadado y veraniego.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Versace/versace-pour-femme-dylan-turquoise",
   "https://johnlewis.com/versace-dylan-turquoise-eau-de-toilette/p5485578",
   "https://en.parfumdreams.de/Versace/Womens-fragrances/Dylan-Turquoise/Eau-de-Toilette-Spray/index_95495.aspx?p=2"
  ]
 },
 {
  "nombre": "Man Eau Fraîche",
  "marca": "Versace",
  "clave": "man eau fraiche versace",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Carambola",
    "normalizado": "carambola",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Estragón",
    "normalizado": "estragon",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Madera de sicómoro",
    "normalizado": "madera de sicomoro",
    "nivel": "FONDO",
    "orden": 11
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
  "resumen": "Limón y carambola muy frescos sobre un cedro ligero con hierbas aromáticas. Es un comodín de verano: limpio, cómodo y difícil de no gustar. El almizcle lo mantiene pegado a la piel al final del día.",
  "fuentes": [
   "https://www.versace.com/lt/en/eau-fraiche-edt-100-ml/R500010-R100MLS.html",
   "https://scentverdict.com/perfume/versace-man-eau-fraiche-eau-de-toilette",
   "https://escentual.com/products/versace-man-eau-fraiche-eau-de-toilette-spray"
  ]
 },
 {
  "nombre": "Crystal Noir",
  "marca": "Versace",
  "clave": "crystal noir versace",
  "concentracion": "EDP",
  "anio": 2004,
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
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
   "ambar",
   "especiado",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Una gardenia cremosa con un toque de coco, envuelta en especias suaves. El ámbar y el sándalo la llevan a un terreno cálido y nocturno. Más densa y envolvente que el agua de tocador.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Versace/Crystal_Noir_Eau_de_Parfum",
   "https://harrods.com/en-gb/p/versace-crystal-noir-eau-de-parfum-50ml-000000000000672265",
   "https://www.lookfantastic.com/p/versace-crystal-noir-eau-de-parfum-spray-50ml/14578065"
  ]
 },
 {
  "nombre": "K by Dolce&Gabbana",
  "marca": "Dolce&Gabbana",
  "clave": "k by dolce&gabbana dolce&gabbana",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Naranja sanguina",
    "normalizado": "naranja sanguina",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Chile",
    "normalizado": "chile",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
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
  "resumen": "Naranja sanguina y limón con el frescor seco del enebro. Un punto de guindilla anima el corazón de lavanda y salvia antes de llegar a unas maderas limpias. Más ligero y diurno que el agua de perfume.",
  "fuentes": [
   "https://johnlewis.com/dolce-gabbana-k-by-dolce-gabbana-eau-de-toilette/p4269066",
   "https://dolcegabbana.com/en-in/fashion/gifts-1/k-by-dolceandgabbana-eau-de-toilette---VP0019VP0009V000.html",
   "https://www.parfumo.com/Perfumes/Dolce_Gabbana/k-eau-de-toilette"
  ]
 },
 {
  "nombre": "Devotion pour Homme",
  "marca": "Dolce&Gabbana",
  "clave": "devotion pour homme dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "gourmand",
   "amaderado",
   "citrico",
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
  "resumen": "La réplica masculina de Devotion cambia el limón confitado y la vainilla por café y pachulí. El limón italiano abre luminoso y el conjunto se vuelve oscuro y tostado enseguida. Goloso, pero poco azucarado.",
  "fuentes": [
   "https://world.dolcegabbana.com/news/dolce-gabbana-beauty-fragrance-devotion-for-men-2025",
   "https://www.sephora.fr/p/devotion-male---eau-de-parfum-760304.html",
   "https://www.parfumo.com/Perfumes/Dolce_Gabbana/devotion-pour-homme-eau-de-parfum"
  ]
 },
 {
  "nombre": "Q Intense",
  "marca": "Dolce&Gabbana",
  "clave": "q intense dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2024,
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "ambar",
   "atalcado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Cereza oscura en primer plano, con el heliotropo aportando un matiz de almendra empolvada. El ámbar lo hace más denso y nocturno que el Q original. Dulce y con presencia.",
  "fuentes": [
   "https://dolcegabbana.com/en-cy/beauty/women/q-by-dolceandgabbana-eau-de-parfum-intense---VT00KAVT0009V000.html",
   "https://www.scento.com/perfumes/q-by-dolce-gabbana-eau-de-parfum-intense-dolcegabbana.md",
   "https://escentual.com/products/dolce-gabbana-q-by-dolce-gabbana-eau-de-parfum-intense-spray"
  ]
 },
 {
  "nombre": "3 L'Imperatrice",
  "marca": "Dolce&Gabbana",
  "clave": "3 l'imperatrice dolce&gabbana",
  "concentracion": "EDT",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Kiwi",
    "normalizado": "kiwi",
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
    "nombre": "Grosella roja",
    "normalizado": "grosella roja",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Sandía",
    "normalizado": "sandia",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Madera de limonero",
    "normalizado": "madera de limonero",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "afrutado",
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
  "resumen": "Sandía y kiwi jugosos con la acidez del ruibarbo: pura fruta fresca y acuosa. El ciclamen lo aligera y el almizcle lo deja limpio. Alegre, juvenil y pensado para el calor.",
  "fuentes": [
   "https://harrods.com/en-hr/p/dolce-and-gabbana-3-limperatrice-eau-de-toilette-100ml-000000000001952280",
   "https://www.scentbird.com/perfume/dolcegabbana-3-limperatrice-eau-de-toilette-35?locale=en-gb",
   "https://nstperfume.com/2009/05/01/dolce-gabbana-the-dg-fragrance-anthology-new-fragrances"
  ]
 },
 {
  "nombre": "Boss Bottled",
  "marca": "Hugo Boss",
  "clave": "boss bottled hugo boss",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Madera de olivo",
    "normalizado": "madera de olivo",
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
   "especiado",
   "afrutado",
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
  "resumen": "La manzana de Bottled se vuelve menos dulce y se acompaña de cardamomo y salvia. El fondo de olivo y vetiver le da un acabado seco y elegante. Buena opción de oficina para el frío.",
  "fuentes": [
   "https://www.theperfumeshop.com/hugo-boss/boss-bottled/eau-de-parfum-spray/p/67770EDPJU",
   "https://www.ulta.com/p/boss-bottled-eau-de-parfum-pimprod2018569?pr_rd_page=2",
   "https://www.hugoboss.com/boss-bottled-eau-de-parfum-100ml/hbeu58089321_999.html",
   "https://www.vperfumes.com/ae-ar/product/hugo-boss-bottled-edp-for-men-50ml"
  ]
 },
 {
  "nombre": "The Scent Elixir",
  "marca": "Hugo Boss",
  "clave": "the scent elixir hugo boss",
  "concentracion": "PARFUM",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "ambar",
   "amaderado",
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
  "resumen": "La lectura más concentrada de The Scent: especia cálida, lavanda y un sándalo cremoso. Apenas tres notas bien marcadas, con un aire ambarado y de cuero suave. Íntimo y de noche.",
  "fuentes": [
   "https://www.lookfantastic.com/p/hugo-boss-boss-the-scent-elixir-parfum-intense-for-him-50ml/15742065/",
   "https://m.johnlewis.com/hugo-boss-boss-the-scent-elixir-for-him-parfum/p111357669",
   "https://www.hugoboss.com/tr/en/boss-the-scent-elixir-parfum-intense-50ml-/hbeu58228623_999.html"
  ]
 },
 {
  "nombre": "The Scent Le Parfum",
  "marca": "Hugo Boss",
  "clave": "the scent le parfum hugo boss",
  "concentracion": "PARFUM",
  "anio": 2022,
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "cuero",
   "atalcado",
   "especiado",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El jengibre y la fruta maninka de la línea dan paso a un iris suave y empolvado. El cuero del fondo es flexible, nada áspero. Seductor y arreglado, para salir en invierno.",
  "fuentes": [
   "https://www.escentual.com/bossthescent036/",
   "https://www.brownthomas.com/beauty/fragrance/men/the-scent-le-parfum-for-him/157767285.html",
   "https://theperfumeshop.com/hugo-boss/boss-the-scent-for-him/parfum-spray/p/75250PRFJU"
  ]
 },
 {
  "nombre": "Hugo Just Different",
  "marca": "Hugo Boss",
  "clave": "hugo just different hugo boss",
  "concentracion": "EDT",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "fresco",
   "aromatico",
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
  "resumen": "Menta helada con manzana verde, un arranque de los que despejan. La albahaca y la fresia lo mantienen fresco mientras el cashmeran pone una base suave y algo oscura. Joven e informal.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Hugo_Boss/Hugo_Just_Different_Eau_de_Toilette",
   "https://www.lookfantastic.com/p/hugo-boss-just-different-for-him-eau-de-toilette-125ml/11858222",
   "https://www.ozhairandbeauty.com/products/hugo-boss-hugo-just-different-edt-75ml",
   "https://www.fragrancex.com/products/hugo-boss/hugo-just-different-cologne"
  ]
 },
 {
  "nombre": "Boss Femme",
  "marca": "Hugo Boss",
  "clave": "boss femme hugo boss",
  "concentracion": "EDP",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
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
    "nombre": "Estefanotis",
    "normalizado": "estefanotis",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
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
    "nombre": "Madera de limonero",
    "normalizado": "madera de limonero",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Ramo claro de lirio, rosa y estefanotis con un arranque de mandarina y grosella. El albaricoque del fondo aporta una dulzura aterciopelada. Discreto, femenino y muy de diario.",
  "fuentes": [
   "https://nstperfume.com/2006/07/20/hugo-boss-femme-new-fragrance/",
   "https://www.notino.co.uk/hugo-boss/femme-eau-de-parfum-for-women/",
   "https://scentverdict.com/perfume/hugo-boss-boss-femme-eau-de-parfum"
  ]
 },
 {
  "nombre": "CK One Essence",
  "marca": "Calvin Klein",
  "clave": "ck one essence calvin klein",
  "concentracion": "PARFUM",
  "anio": 2024,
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
    "nombre": "Té verde",
    "normalizado": "te verde",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "citrico",
   "almizclado",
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
  "resumen": "El CK One de siempre con más concentración: bergamota, naranja sanguina y té verde. El sándalo le da un cuerpo que el original no tenía. Unisex, limpio y sin complicaciones.",
  "fuentes": [
   "https://www.calvinklein.us/en/ck-one-essence-parfum-intense/LX000729.html",
   "https://www.sephora.fr/p/ck-one-essence---parfum-intense-735084.html",
   "https://theperfumeshop.com/ie/calvin-klein/one-essence/eau-de-parfum-spray/p/15470EDPJU"
  ]
 },
 {
  "nombre": "CK Everyone",
  "marca": "Calvin Klein",
  "clave": "ck everyone calvin klein",
  "concentracion": "EDT",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Té azul",
    "normalizado": "te azul",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "citrico",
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
  "resumen": "Naranja y jengibre chispeantes sobre un té acuático y ligero. El cedro cierra con una base seca y sencilla. Unisex, cómodo y de los que no molestan a nadie.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Calvin_Klein/ck-everyone-eau-de-toilette",
   "https://www.lookfantastic.com/p/calvin-klein-ck-everyone-eau-de-toilette-100ml/12382985",
   "https://escentual.com/products/calvin-klein-ck-everyone-eau-de-toilette-spray-100ml"
  ]
 },
 {
  "nombre": "Goddess Intense",
  "marca": "Burberry",
  "clave": "goddess intense burberry",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "gourmand",
   "dulce",
   "aromatico",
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
  "resumen": "Goddess con el volumen subido: la lavanda sigue arriba, pero la vainilla se vuelve más oscura y ahumada. El pachulí añade un matiz de chocolate. Acogedor y persistente, para el frío.",
  "fuentes": [
   "https://www.sephora.co.uk/p/burberry-goddess-eau-de-parfum-intense",
   "https://escentual.com/products/burberry-goddess-eau-de-parfum-intense-spray",
   "https://uk.burberry.com/c/burberry-goddess"
  ]
 },
 {
  "nombre": "Her",
  "marca": "Burberry",
  "clave": "her burberry",
  "concentracion": "PARFUM",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Nata montada",
    "normalizado": "nata montada",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "gourmand",
   "afrutado",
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
  "resumen": "La Her más golosa cambia las bayas por cereza y pera con nata montada. El pachulí y el musgo evitan que se quede en postre. Dulce, vistosa y con mucha estela.",
  "fuentes": [
   "https://moodiedavittreport.com/coty-introduces-burberry-her-parfum-with-campaign-starring-singer-olivia-dean/",
   "https://www.sephora.co.uk/p/burberry-her-parfum",
   "https://www.lookfantastic.com/p/burberry-her-parfum-100ml/17623988/",
   "https://fraganty.ai/perfume/burberry-her-parfum"
  ]
 },
 {
  "nombre": "Weekend for Women",
  "marca": "Burberry",
  "clave": "weekend for women burberry",
  "concentracion": "EDP",
  "anio": 1997,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Reseda",
    "normalizado": "reseda",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Flor de melocotón",
    "normalizado": "flor de melocoton",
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
    "nombre": "Jacinto",
    "normalizado": "jacinto",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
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
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Floral noventero y luminoso, de mandarina, rosa silvestre y flor de melocotonero. El sándalo y el almizcle lo dejan suave y jabonoso. Sencillo, agradable y con muchos años de fieles.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/Burberry/Weekend_for_Women",
   "https://www.notino.co.uk/burberry/weekend-for-women-eau-de-parfum-for-women/",
   "https://www.theperfumeshop.com/burberry/burberry-weekend-for-women/eau-de-parfum-spray/p/18950EDPJU"
  ]
 },
 {
  "nombre": "Weekend for Men",
  "marca": "Burberry",
  "clave": "weekend for men burberry",
  "concentracion": "EDT",
  "anio": 1997,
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
    "nombre": "Hiedra",
    "normalizado": "hiedra",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   "citrico",
   "amaderado",
   "fresco",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Cítricos muy vivos con hojas de hiedra y un sándalo cremoso. La miel del fondo redondea sin endulzar demasiado. Clásico económico de fin de semana, relajado y fácil.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Burberry/Weekend_for_Men_Eau_de_Toilette",
   "https://scentverdict.com/perfume/burberry-weekend-for-men-eau-de-toilette",
   "https://theperfumeshop.com/burberry/burberry-weekend-for-men/eau-de-toilette-spray/p/67450EDTJU"
  ]
 },
 {
  "nombre": "My Burberry",
  "marca": "Burberry",
  "clave": "my burberry burberry",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Membrillo",
    "normalizado": "membrillo",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "amaderado",
   "chipre"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un jardín inglés después de la lluvia, con guisante de olor, geranio y fresia. El membrillo dorado le pone un punto afrutado y el pachulí, algo de tierra húmeda. Elegante sin rigidez.",
  "fuentes": [
   "https://int.burberry.com/prod-39289891",
   "https://scentverdict.com/perfume/burberry-my-burberry-eau-de-parfum",
   "https://www.dillards.com/p/burberry-my-burberry-eau-de-parfum-spray/504811980"
  ]
 },
 {
  "nombre": "Explorer Extreme",
  "marca": "Montblanc",
  "clave": "explorer extreme montblanc",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "amaderado",
   "ambar",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Explorer llevado a su versión más cálida y espesa. La bergamota dura poco y manda el pachulí con vetiver sobre un ámbar de cuero. Contundente, para el frío y la noche.",
  "fuentes": [
   "https://www.montblanc.com/en-fi/montblanc-explorer-extreme-parfum-60-ml-MB134815VG.html",
   "https://www.tendance-parfums.com/en/explorer-extreme-eau-de-parfum-montblanc.html",
   "https://www.scento.com/perfumes/explorer-extreme-montblanc.md"
  ]
 },
 {
  "nombre": "Legend Blue",
  "marca": "Montblanc",
  "clave": "legend blue montblanc",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "aromatico",
   "amaderado",
   "fresco",
   "fougere"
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
  "resumen": "Menta fresca y lavanda sobre un bloque de cedro y sándalo. El ambroxán lo proyecta con ese acabado limpio y moderno tan habitual hoy. Muy versátil y fácil de llevar.",
  "fuentes": [
   "https://www.montblanc.com/en-be/montblanc-legend-blue-eau-de-parfum-30-ml-MB133519.html",
   "https://www.theperfumeshop.com/montblanc/legend-blue/eau-de-parfum-spray/p/71070EDPJU",
   "https://escentual.com/collections/montblanc-legend-blue"
  ]
 },
 {
  "nombre": "The Most Wanted Intense",
  "marca": "Azzaro",
  "clave": "the most wanted intense azzaro",
  "concentracion": "EDT",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Licor",
    "normalizado": "licor",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "ambar",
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
  "resumen": "Un helecho de lavanda y bergamota más fresco que el agua de perfume de la línea. El fondo es un musgo con aire de licor, dulce y algo resinoso. Masculino, directo y versátil.",
  "fuentes": [
   "https://www.azzaro.com/en/fragrances/azzaro-the-most-wanted-eau-de-toilette-intense",
   "https://www.sephora.co.uk/p/azzaro-the-most-wanted-eau-de-toilette-intense",
   "https://www.fragrancenet.com/cologne/azzaro/azzaro-the-most-wanted/edt-intense"
  ]
 },
 {
  "nombre": "Forever Wanted Elixir",
  "marca": "Azzaro",
  "clave": "forever wanted elixir azzaro",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "amaderado",
   "afrutado",
   "cuero",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Frambuesa y mandarina verde en un masculino de cuero, una mezcla con contraste. La salvia y la lavanda lo ordenan y las maderas del fondo son potentes y secas. Moderno, de noche y con estela.",
  "fuentes": [
   "https://www.theperfumeshop.com/azzaro/forever-wanted-elixir/parfum-spray/p/16910EDPJU",
   "https://www.sephora.co.uk/p/azzaro-forever-wanted-elixir-parfum",
   "https://www.ulta.com/p/forever-wanted-elixir-pimprod2050973"
  ]
 },
 {
  "nombre": "Flowerbomb Ruby Orchid",
  "marca": "Viktor&Rolf",
  "clave": "flowerbomb ruby orchid viktor&rolf",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Flowerbomb se tiñe de rojo con melocotón maduro y orquídea. La vainilla ocupa todo el fondo y lo hace cálido y sedoso. Más frutal y menos empolvado que el original.",
  "fuentes": [
   "https://www.viktor-rolf.com/products/flowerbomb-ruby-orchid-eau-de-parfum-100ml",
   "https://www.parfumo.com/Perfumes/Viktor_Rolf/flowerbomb-ruby-orchid",
   "https://www.lookfantastic.com/p/viktor-rolf-flowerbomb-ruby-orchid-eau-de-parfum-50ml/13457737"
  ]
 },
 {
  "nombre": "Flowerbomb Nectar",
  "marca": "Viktor&Rolf",
  "clave": "flowerbomb nectar viktor&rolf",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Pólvora",
    "normalizado": "polvora",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "ambar",
   "dulce",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un Flowerbomb espeso y resinoso, con un acorde de pólvora que le da chispa. Azahar y osmanthus flotan sobre benjuí, vainilla y haba tonka. Intenso y claramente nocturno.",
  "fuentes": [
   "https://us.viktor-rolf.com/fragrance/flowerbomb-nectar-VKR_016.html",
   "https://escentual.com/products/viktor-rolf-flowerbomb-nectar-eau-de-parfum-intense-spray",
   "https://nstperfume.com/2018/01/25/viktor-rolf-flowerbomb-nectar-new-fragrance/"
  ]
 },
 {
  "nombre": "Spicebomb Dark Leather",
  "marca": "Viktor&Rolf",
  "clave": "spicebomb dark leather viktor&rolf",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "cuero",
   "calido-especiado",
   "tabaco",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La granada más oscura de la casa: pimienta y canela sobre un cuero negro ahumado. Incienso y tabaco refuerzan su lado seco y adulto. Potente, para noches de invierno.",
  "fuentes": [
   "https://us.viktor-rolf.com/spicebomb/spicebomb-dark-leather-eau-de-parfum-VKR_326.html",
   "https://escentual.com/blogs/editorial/viktor-rolf-spicebomb-dark-leather-eau-de-parfum-review",
   "https://www.dillards.com/p/viktor--rolf-spicebomb-dark-leather-eau-de-parfum/518948282"
  ]
 },
 {
  "nombre": "Le Sel d'Issey",
  "marca": "Issey Miyake",
  "clave": "le sel d'issey issey miyake",
  "concentracion": "EDT",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Sal",
    "normalizado": "sal",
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
    "nombre": "Algas",
    "normalizado": "algas",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "marino",
   "amaderado",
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
  "resumen": "Sal y jengibre efervescente en una interpretación mineral del mar. Las algas y el vetiver le dan una sequedad poco común en los acuáticos. Limpio, actual y con personalidad.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Issey_Miyake/le-sel-d-issey-eau-de-toilette",
   "https://www.theperfumeshop.com/issey-miyake/le-sel-dissey/eau-de-toilette-refillable-spray/p/31130EDTJU",
   "https://www.lookfantastic.com/p/issey-miyake-le-sel-d-issey-eau-de-toilette-100ml/15368029/"
  ]
 },
 {
  "nombre": "Nuit d'Issey",
  "marca": "Issey Miyake",
  "clave": "nuit d'issey issey miyake",
  "concentracion": "EDT",
  "anio": 2014,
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Ébano",
    "normalizado": "ebano",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "cuero",
   "especiado",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Pomelo y bergamota sobre un cuero pimentado de aire urbano. El pachulí y el incienso ponen sombra y el haba tonka, algo de calor. Sobrio y nocturno sin resultar pesado.",
  "fuentes": [
   "https://www.escentual.com/imnuitdissey001/",
   "https://en.parfumdreams.de/Issey-Miyake/Mens-fragrances/Nuit-dIssey/Eau-de-Toilette-Spray/index_47099.aspx",
   "https://www.theperfumeshop.com/ie/issey-miyake/nuit-dissey/eau-de-toilette-spray/p/1151893"
  ]
 },
 {
  "nombre": "A Drop d'Issey",
  "marca": "Issey Miyake",
  "clave": "a drop d'issey issey miyake",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Leche de almendras",
    "normalizado": "leche de almendras",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Lila",
    "normalizado": "lila",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "almizclado",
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
  "resumen": "La lila es la protagonista, suavizada con leche de almendras y azahar. El almizcle y una vainilla ligera le dan tacto de piel limpia. Delicado, moderno y de diario.",
  "fuentes": [
   "https://johnlewis.com/issey-miyake-a-drop-dissey-eau-de-parfum/p5614610",
   "https://www.parfumo.com/Perfumes/Issey_Miyake/a-drop-d-issey-eau-de-parfum",
   "https://isseymiyakeparfums.com/issey-miyake-a-drop-d-issey-eau-de-parfum-DROP_PARFUM.html"
  ]
 },
 {
  "nombre": "Cool Water Woman",
  "marca": "Davidoff",
  "clave": "cool water woman davidoff",
  "concentracion": "EDT",
  "anio": 1996,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Melón",
    "normalizado": "melon",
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
    "nombre": "Loto",
    "normalizado": "loto",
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
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "marino",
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
  "resumen": "Acuático femenino de los noventa, con melón, piña y flores de agua. El jazmín y el lirio de los valles lo mantienen floral y el sándalo suaviza el cierre. Fresco, ligero y muy económico.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Davidoff/Cool_Water_Women",
   "https://www.scento.com/perfume-database/perfumes/davidoff-cool-water-woman",
   "https://www.theperfumeshop.com/ie/davidoff/cool-water-woman/eau-de-toilette-spray/p/25800EDTJU"
  ]
 },
 {
  "nombre": "Original",
  "marca": "Lacoste",
  "clave": "original lacoste",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "amaderado",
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
  "resumen": "Helecho pulido, con lavanda y salvia entre bergamota y pimienta rosa. El sándalo y el haba tonka lo cierran con una dulzura contenida. Cómodo tanto en la oficina como al salir.",
  "fuentes": [
   "https://lacoste.com/gb/news/events/lacoste-original-the-new-fragrance.html",
   "https://www.tendance-parfums.com/en/lacoste-original-eau-de-parfum.html",
   "https://www.dillards.com/p/lacoste-original-eau-de-parfum/519211726"
  ]
 },
 {
  "nombre": "L.12.12 Noir",
  "marca": "Lacoste",
  "clave": "l.12.12 noir lacoste",
  "concentracion": "EDT",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Sandía",
    "normalizado": "sandia",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Verbena",
    "normalizado": "verbena",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Chocolate negro",
    "normalizado": "chocolate negro",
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
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "aromatico",
   "dulce",
   "afrutado",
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
  "resumen": "Sandía y chocolate negro en un polo masculino: raro sobre el papel, agradable en la piel. La albahaca y la lavanda lo refrescan antes de un fondo suave de cashmeran. Informal y de tarde.",
  "fuentes": [
   "https://www.tendance-parfums.com/en/eau-de-lacoste-l-12-12-noir-eau-de-toilette-lacoste.html",
   "https://www.lookfantastic.com/p/lacoste-l.12.12-noir-eau-de-toilette-spray-100ml/15016795",
   "https://www.arnotts.ie/beauty/fragrance/mens-fragrances/lacoste/l12.12-noir-eau-de-toilette/2000755958.html"
  ]
 },
 {
  "nombre": "Omnia Amethyste",
  "marca": "Bvlgari",
  "clave": "omnia amethyste bvlgari",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
   "atalcado",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Iris y rosa con rocío, abiertos por pomelo rosa y savia verde. El heliotropo deja un velo empolvado muy suave. Sereno, delicado y perfecto para el día.",
  "fuentes": [
   "https://www.bulgari.com/en-au/42548.html",
   "https://nstperfume.com/2007/06/05/bvlgari-omnia-amethyste-fragrance-review/",
   "https://escentual.com/products/bvlgari-omnia-amethyste-eau-de-toilette-spray"
  ]
 },
 {
  "nombre": "Omnia Coral",
  "marca": "Bvlgari",
  "clave": "omnia coral bvlgari",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Bayas de goji",
    "normalizado": "bayas de goji",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Hibisco",
    "normalizado": "hibisco",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Granada",
    "normalizado": "granada",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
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
  "resumen": "Bayas y granada con hibisco en un frutal tropical muy ligero. El nenúfar aporta humedad y el cedro apenas asoma. Alegre, sencillo y hecho para el sol.",
  "fuentes": [
   "https://www.bulgari.com/en-us/42067.html",
   "https://escentual.com/products/bvlgari-omnia-coral-eau-de-toilette-spray",
   "https://www.dillards.com/p/bvlgari-omnia-coral-eau-de-toilette/518087413"
  ]
 },
 {
  "nombre": "Bvlgari Man Rain Essence",
  "marca": "Bvlgari",
  "clave": "bvlgari man rain essence bvlgari",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Té verde",
    "normalizado": "te verde",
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
    "nombre": "Loto",
    "normalizado": "loto",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   "fresco",
   "almizclado",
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
  "resumen": "Té verde y loto blanco para evocar el aire después de la lluvia. El almizcle transparente y el gaiac lo sostienen con mucha discreción. Zen, limpio y de oficina.",
  "fuentes": [
   "https://www.bulgari.com/en-in/42389.html",
   "https://www.johnlewis.com/bvlgari-man-rain-essence-eau-de-parfum/p110093957",
   "https://www.woolworths.co.za/prod/_/A-510616136"
  ]
 },
 {
  "nombre": "Toy 2 Pearl",
  "marca": "Moschino",
  "clave": "toy 2 pearl moschino",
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
    "nombre": "Orégano",
    "normalizado": "oregano",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
   "citrico",
   "floral",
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
  "resumen": "Sorbete de limón con una pizca de orégano, una salida mediterránea y salada. El jazmín y la fresia lo hacen femenino, y el almizcle, muy limpio. El osito más veraniego de la serie.",
  "fuentes": [
   "https://www.moschino.com/be_en/toy-2-pearl-50-ml-eau-de-parfum-multicoloured-eur6y30500.html",
   "https://www.lookfantastic.com/p/moschino-toy-2-pearl-eau-de-parfum-100ml/15173668/",
   "https://www.perfume.com/moschino/moschino-toy-2-pearl/women-perfume"
  ]
 },
 {
  "nombre": "I Love Love",
  "marca": "Moschino",
  "clave": "i love love moschino",
  "concentracion": "EDT",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Grosella roja",
    "normalizado": "grosella roja",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Caña de azúcar",
    "normalizado": "cana de azucar",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Thanaka",
    "normalizado": "thanaka",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "citrico",
   "fresco",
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
  "resumen": "Pomelo, naranja y grosella en un zumo ácido y burbujeante. La canela y la rosa le dan un guiño travieso antes de un final de cedro limpio. Divertido, barato y veraniego.",
  "fuentes": [
   "https://scentverdict.com/perfume/moschino-cheap-chic-i-love-love-eau-de-toilette",
   "https://www.lookfantastic.com/p/moschino-i-love-love-edt-100ml/10427722/",
   "https://escentual.com/products/moschino-i-love-love-eau-de-toilette-spray"
  ]
 },
 {
  "nombre": "Fresh Couture",
  "marca": "Moschino",
  "clave": "fresh couture moschino",
  "concentracion": "EDT",
  "anio": 2015,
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "afrutado",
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
  "resumen": "El del frasco de limpiacristales huele a mandarina, peonía y frambuesa. El ylang-ylang le da algo de cuerpo y el ambroxán lo alarga con limpieza. Más serio de lo que parece por fuera.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Moschino/Fresh_Couture",
   "https://www.lookfantastic.com/p/moschino-fresh-couture-eau-de-toilette-50ml/11221839",
   "https://escentual.com/products/moschino-fresh-couture-eau-de-toilette-spray"
  ]
 },
 {
  "nombre": "D by Diesel",
  "marca": "Diesel",
  "clave": "d by diesel diesel",
  "concentracion": "EDT",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Flor de algodón",
    "normalizado": "flor de algodon",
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
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "ambar",
   "almizclado"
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
  "resumen": "Jengibre, lavanda y un acorde de algodón vaquero para un unisex con olor a ropa limpia. La vainilla del fondo es suave y ambarada. Cómodo, juvenil y para cualquier plan.",
  "fuentes": [
   "https://www.escentual.com/diesel/dbydiesel001/",
   "https://www.fragrancex.com/products/diesel/d-by-diesel-cologne",
   "https://www.dazeddigital.com/beauty/article/56528/1/diesels-first-ever-genderless-fragrance-celebrates-fluidity-and-free"
  ]
 },
 {
  "nombre": "Fuel for Life Femme",
  "marca": "Diesel",
  "clave": "fuel for life femme diesel",
  "concentracion": "EDP",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
   }
  ],
  "familias": [
   "chipre",
   "afrutado",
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
  "resumen": "Grosella oscura y pimienta rosa sobre un jazmín con especias. El pachulí manda en el fondo y le da un punto rebelde. Femenino con carácter, mejor en otoño.",
  "fuentes": [
   "https://lookfantastic.com/p/diesel-fuel-for-life-eau-de-parfum-50ml/10026198",
   "https://www.osmoz.com/perfumes/diesel/3113/fuel-for-life-women",
   "https://www.fragrancex.com/products/diesel/fuel-for-life-perfume"
  ]
 },
 {
  "nombre": "Green Wood",
  "marca": "Dsquared2",
  "clave": "green wood dsquared2",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Santolina",
    "normalizado": "santolina",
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
    "nombre": "Resinas",
    "normalizado": "resinas",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cipriol",
    "normalizado": "cipriol",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "aromatico",
   "citrico",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Limón y hierbas secas sobre cedro y vetiver, como un paseo por el bosque. El ambroxán y el cipriol le dan persistencia con un toque ahumado. Natural, masculino y llevadero.",
  "fuentes": [
   "https://escentual.com/products/dsquared2-green-wood-eau-de-toilette-spray",
   "https://www.scento.com/perfumes/green-wood-dsquared.md",
   "https://goldapple.qa/19000250720-green-wood"
  ]
 },
 {
  "nombre": "Polo Blue",
  "marca": "Ralph Lauren",
  "clave": "polo blue ralph lauren",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Roble",
    "normalizado": "roble",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "fougere",
   "fresco-especiado"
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
  "resumen": "Polo Blue más hondo, con mandarina y cardamomo en vez del melón acuático. La salvia y el vetiver llevan a un fondo de roble e incienso. Elegante y con más cuerpo que sus hermanos.",
  "fuentes": [
   "https://www.ralphlauren.com/men-accessories-fragrance/polo-blue-parfum/621379.html",
   "https://johnlewis.com/ralph-lauren-polo-blue-parfum-refillable/p109217066",
   "https://www.ulta.com/p/polo-blue-parfum-pimprod2032616"
  ]
 },
 {
  "nombre": "Ralph's Club Elixir",
  "marca": "Ralph Lauren",
  "clave": "ralph's club elixir ralph lauren",
  "concentracion": "EDP",
  "anio": 2023,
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "cuero",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La versión más densa de Ralph’s Club une manzana y cardamomo con lavanda e iris. El pachulí, el cuero y el bálsamo de abeto le dan un fondo oscuro y resinoso. De traje y noche.",
  "fuentes": [
   "https://www.ralphlauren.com/men-accessories-fragrance/ralph%E2%80%99s-club-elixir-spray/659487.html",
   "https://www.parfumo.com/Perfumes/Ralph_Lauren/ralph-s-club-elixir",
   "https://en.parfumdreams.de/Ralph-Lauren/Mens-fragrances/Ralphs-Club/Elixir/index_125915.aspx"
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
