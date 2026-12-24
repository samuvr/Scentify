-- Catalogo precargado: lote-021 (41 fichas).
-- Generado con `npm run catalogo -- lote-021` a partir de datos/catalogo/lote-021.json.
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
  "nombre": "Velvet Splendour",
  "marca": "Goldfield & Banks",
  "clave": "velvet splendour goldfield & banks",
  "concentracion": "PARFUM",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   "floral",
   "atalcado",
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
  "resumen": "La mimosa australiana es la protagonista, luminosa al principio gracias a la mandarina y los aldehídos. El azahar y el jazmín le dan cuerpo, y el fondo de sándalo, tonka y cuero la vuelve aterciopelada. Un floral elegante con más calidez que frescor.",
  "fuentes": [
   "https://us.goldfieldandbanks.com/products/velvet-splendour",
   "https://www.olfactoryfactoryllc.com/products/goldfield-and-banks-velvet-splendour",
   "https://www.parfumo.com/Parfums/Goldfield__Banks/Velvet_Splendour"
  ]
 },
 {
  "nombre": "Mango Skin",
  "marca": "Vilhelm Parfumerie",
  "clave": "mango skin vilhelm parfumerie",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Mora",
    "normalizado": "mora",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Mango",
    "normalizado": "mango",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Algodón de azúcar",
    "normalizado": "algodon de azucar",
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
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Mango maduro con mora y un pellizco de pimienta que evita que resulte infantil. El corazón de iris y loto lo suaviza, y la vainilla azucarada con pachulí deja una estela golosa. Tropical, alegre y con buena presencia.",
  "fuentes": [
   "https://www.scento.com/perfumes/mango-skin-vilhelm-parfumerie.md",
   "https://www.dillards.com/p/vilhelm-parfumerie-mango-skin-eau-de-parfum/519036345",
   "https://nstperfume.com/2018/05/03/vilhelm-parfumerie-mango-skin-new-fragrance/"
  ]
 },
 {
  "nombre": "Dear Polly",
  "marca": "Vilhelm Parfumerie",
  "clave": "dear polly vilhelm parfumerie",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Té negro",
    "normalizado": "te negro",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "fresco",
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
  "resumen": "Una taza de té negro con manzana crujiente y bergamota. El almizcle y el musgo aportan un fondo limpio con un leve toque oscuro de ámbar. Discreto, pulido y muy fácil de llevar a diario.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Vilhelm_Parfumerie/dear-polly-eau-de-parfum",
   "https://www.dillards.com/p/vilhelm-parfumerie-dear-polly-eau-de-parfum/519036310"
  ]
 },
 {
  "nombre": "French Flower",
  "marca": "Matière Première",
  "clave": "french flower matiere premiere",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Té verde",
    "normalizado": "te verde",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "floral",
   "verde",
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
  "resumen": "Tuberosa en primer plano, tratada con frescura en lugar de cremosidad pesada. El jengibre y la pera le dan chispa al arranque, y el té verde aligera el final. Floral blanco intenso pero con aire.",
  "fuentes": [
   "https://www.ssense.com/en-us/everything-else/product/matiere-premiere/french-flower-eau-de-parfum-100-ml/12747751",
   "https://www.aedes.com/products/french-flower-eau-de-parfum",
   "https://www.parfumo.com/Parfums/matiere-premiere/french-flower"
  ]
 },
 {
  "nombre": "Radical Rose",
  "marca": "Matière Première",
  "clave": "radical rose matiere premiere",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "floral",
   "calido-especiado",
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
  "resumen": "Una rosa densa y directa, encendida por el azafrán y la pimienta. El pachulí y el labdanum oscurecen el fondo sin taparla. Pocas notas y mucho carácter para quien busca una rosa nada tímida.",
  "fuentes": [
   "https://www.scento.com/perfumes/radical-rose-matiere-premiere.md",
   "https://makeup.uk/product/802475",
   "https://selfridges.com/GB/en/cat/matiere-premiere-radical-rose-eau-de-parfum-50ml_R04062035/"
  ]
 },
 {
  "nombre": "Crystal Saffron",
  "marca": "Matière Première",
  "clave": "crystal saffron matiere premiere",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "especiado",
   "ambar",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "El azafrán griego aparece aquí transparente, rodeado de almizcle y ambroxán. El incienso añade un hilo mineral y seco. Minimalista y persistente, con una estela limpia y radiante.",
  "fuentes": [
   "https://www.scento.com/perfumes/crystal-saffron-matiere-premiere.md",
   "https://scentverdict.com/perfume/matiere-premiere-crystal-saffron-eau-de-parfum",
   "https://matiere-premiere.com/en/produit/crystal-saffron-3/"
  ]
 },
 {
  "nombre": "Oud Maracujá",
  "marca": "Maison Crivelli",
  "clave": "oud maracuja maison crivelli",
  "concentracion": "EXTRAIT",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Fruta de la pasión",
    "normalizado": "fruta de la pasion",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "amaderado",
   "afrutado",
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
  "resumen": "Choque entre la acidez jugosa del maracuyá y un oud ahumado con cuero. El azafrán y la rosa hacen de puente hasta un fondo de vainilla, benjuí y labdanum. Potente, original y con mucha proyección.",
  "fuentes": [
   "https://www.harrods.com/en-no/p/maison-crivelli-oud-maracuja-extrait-de-parfum-50ml-000000000007397306",
   "https://www.parfumo.com/Perfumes/Maison_Crivelli/oud-maracuja",
   "https://scentverdict.com/perfume/maison-crivelli-oud-maracuja-extrait-de-parfum"
  ]
 },
 {
  "nombre": "Hibiscus Mahajád",
  "marca": "Maison Crivelli",
  "clave": "hibiscus mahajad maison crivelli",
  "concentracion": "EXTRAIT",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Hibisco",
    "normalizado": "hibisco",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "calido-especiado",
   "cuero"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Rosa e hibisco con un golpe inicial de menta y canela que recuerda a una infusión especiada. La grosella le da acidez y el cuero con vainilla, profundidad. Vibrante, frutal y de gran duración.",
  "fuentes": [
   "https://www.harrods.com/en-bm/p/maison-crivelli-hibiscus-mahajad-perfume-extract-50ml-000000000007266634",
   "https://bloomingdales.ae/hibiscus-mahajad-extrait-de-parfum-BEA217025546.html",
   "https://johnlewis.com/maison-crivelli-hibiscus-mahajad-extrait-de-parfum-50ml/p109468033"
  ]
 },
 {
  "nombre": "Megamare",
  "marca": "Orto Parisi",
  "clave": "megamare orto parisi",
  "concentracion": "PARFUM",
  "anio": 2019,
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
    "nombre": "Algas",
    "normalizado": "algas",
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
    "nombre": "Hedione",
    "normalizado": "hedione",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "marino",
   "almizclado",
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
  "resumen": "Un mar enorme y salvaje, más de algas y oleaje que de brisa de playa. Los cítricos duran poco y enseguida manda el acorde marino sobre almizcle y ambroxán. De potencia descomunal: conviene dosificarlo.",
  "fuentes": [
   "https://www.scento.com/perfumes/megamare-orto-parisi.md",
   "https://scentverdict.com/perfume/orto-parisi-megamare-parfum",
   "https://nstperfume.com/2019/04/23/orto-parisi-megamare-new-fragrance"
  ]
 },
 {
  "nombre": "Seminalis",
  "marca": "Orto Parisi",
  "clave": "seminalis orto parisi",
  "concentracion": "PARFUM",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Notas lácteas",
    "normalizado": "notas lacteas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "dulce",
   "amaderado",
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
  "resumen": "Aroma de piel cálida con una faceta láctea muy marcada. Las flores y la frambuesa apenas asoman antes de un fondo de sándalo, vainilla y maderas azucaradas. Íntimo en su idea, pero de larga duración.",
  "fuentes": [
   "https://theconservatorynyc.com/products/orto-parisi-seminalis-parfum-50ml",
   "https://www.scento.com/fr/perfume-database/perfumes/orto-parisi-seminalis",
   "https://nstperfume.com/2016/04/29/orto-parisi-seminalis-new-fragrance/"
  ]
 },
 {
  "nombre": "1740 Marquis de Sade",
  "marca": "Histoires de Parfums",
  "clave": "1740 marquis de sade histoires de parfums",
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
    "nombre": "Davana",
    "normalizado": "davana",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Siempreviva",
    "normalizado": "siempreviva",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "cuero",
   "amaderado",
   "calido-especiado",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Cuero oscuro y licoroso dedicado al marqués de Sade. La davana da un matiz afrutado y embriagador, y la siempreviva con abedul y labdanum compone un fondo ahumado y resinoso. Intenso, literario y nocturno.",
  "fuentes": [
   "https://www.histoiresdeparfums.com/products/perfume-1740",
   "https://scentverdict.com/perfume/histoires-de-parfums-marquis-de-sade-eau-de-parfum",
   "https://www.luckyscent.com/products/1740-marquis-de-sade-by-histoires-de-parfums"
  ]
 },
 {
  "nombre": "Ambrarem",
  "marca": "Histoires de Parfums",
  "clave": "ambrarem histoires de parfums",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Castóreo",
    "normalizado": "castoreo",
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
   }
  ],
  "familias": [
   "ambar",
   "amaderado",
   "oriental",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un ámbar con lado salvaje, donde el oud y el castóreo aportan un tono animal y de cuero. El iris y el azafrán lo refinan, y la vainilla con sándalo redondea la base. Denso y para noches de frío.",
  "fuentes": [
   "https://www.histoiresdeparfums.com/products/perfume-ambrarem",
   "https://nstperfume.com/2011/09/09/histoires-de-parfums-petroleum-ambrarem-rosam-new-fragrances/",
   "https://scentadvice.com/edition-rare-ambrarem-2011-histoire-de-parfums/"
  ]
 },
 {
  "nombre": "You or Someone Like You",
  "marca": "Etat Libre d'Orange",
  "clave": "you or someone like you etat libre d'orange",
  "concentracion": "EDP",
  "anio": 2017,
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
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Hedione",
    "normalizado": "hedione",
    "nivel": "CORAZON",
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
   "verde",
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
  "resumen": "Verde y mentolado, como un jardín recién regado. La rosa se percibe fresca, con hojas y grosella, sobre un almizcle limpio. Poco dulce y muy refrescante.",
  "fuentes": [
   "https://whatscent.app/perfume/you-or-someone-like-you",
   "https://www.scentbird.com/blog/?p=12423",
   "https://nstperfume.com/2017/03/01/etat-libre-dorange-you-or-someone-like-you-new-fragrance/"
  ]
 },
 {
  "nombre": "Fat Electrician",
  "marca": "Etat Libre d'Orange",
  "clave": "fat electrician etat libre d'orange",
  "concentracion": "EDP",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Olivo",
    "normalizado": "olivo",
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
    "nombre": "Castaña",
    "normalizado": "castana",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "FONDO",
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
   "amaderado",
   "resinoso",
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
  "resumen": "Vetiver terroso suavizado con una inesperada crema de castaña. La hoja de olivo le da un punto verde y la mirra con opopónaco y vainilla lo vuelve cálido y resinoso. Rugoso y cremoso a la vez.",
  "fuentes": [
   "https://etatlibredorange.com/products/fat-electrician",
   "https://www.parfumo.com/Parfums/Etat_Libre_d_Orange/Fat_Electrician",
   "https://nstperfume.com/2009/06/22/etat-libre-dorange-fat-electrician-new-fragrance/"
  ]
 },
 {
  "nombre": "Mûre et Musc",
  "marca": "L'Artisan Parfumeur",
  "clave": "mure et musc l'artisan parfumeur",
  "concentracion": "EDT",
  "anio": 1978,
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
    "nombre": "Mora",
    "normalizado": "mora",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Hedione",
    "normalizado": "hedione",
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
   "afrutado",
   "almizclado",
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
  "resumen": "Pionero de los almizcles afrutados: mora silvestre sobre piel limpia. Los cítricos lo abren con ligereza y la vainilla apenas endulza el final. Sencillo, amable y de aire atemporal.",
  "fuentes": [
   "https://noseparis.com/en/mure-et-musc-edt",
   "https://www.artisanparfumeur.com/fragrance/collections/mure-et-musc.html"
  ]
 },
 {
  "nombre": "Passage d'Enfer",
  "marca": "L'Artisan Parfumeur",
  "clave": "passage d'enfer l'artisan parfumeur",
  "concentracion": "EDT",
  "anio": 1999,
  "notas": [
   {
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "resinoso",
   "floral",
   "amaderado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Incienso sereno y aéreo, enlazado con una azucena blanca y fría. El cedro y el almizcle mantienen todo limpio, con un fondo suave de benjuí. Contemplativo y nada pesado, pese a su nombre.",
  "fuentes": [
   "https://www.artisanparfumeur.com/us/en_US/p/passage-d-enfer-eau-de-toilette--000000000065168680",
   "https://nstperfume.com/2007/03/30/lartisan-passage-denfer-perfume-review/",
   "https://scentverdict.com/perfume/lartisan-parfumeur-passage-denfer-eau-de-toilette"
  ]
 },
 {
  "nombre": "Eau d'Hadrien",
  "marca": "Goutal",
  "clave": "eau d'hadrien goutal",
  "concentracion": "EDT",
  "anio": 1981,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cidra",
    "normalizado": "cidra",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Limón siciliano, cidra y pomelo con toda su piel y su amargor. El ciprés y el enebro le dan un trasfondo de paisaje mediterráneo. Un cítrico clásico, natural y muy refrescante, aunque de duración contenida.",
  "fuentes": [
   "https://www.lookfantastic.com/p/goutal-eau-d-hadrien-eau-de-toilette-100ml/13975384",
   "https://escentual.com/products/goutal-eau-dhadrien-for-men-eau-de-toilette-spray",
   "https://www.parfumo.com/Perfumes/goutal/Eau_d_Hadrien"
  ]
 },
 {
  "nombre": "Petite Chérie",
  "marca": "Goutal",
  "clave": "petite cherie goutal",
  "concentracion": "EDP",
  "anio": 1998,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Hierba",
    "normalizado": "hierba",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Pera y melocotón jugosos con olor a hierba recién cortada. Una rosa suave conduce a un fondo tierno de vainilla y almizcle blanco. Delicado, juvenil y luminoso, ideal para el día.",
  "fuentes": [
   "https://www.harveynichols.com/goutal/petite-cherie-eau-de-parfum-100ml-932331-155238",
   "https://escentual.com/products/goutal-petite-cherie-eau-de-parfum-spray",
   "https://www.johnlewis.com/goutal-petite-cherie-eau-de-parfum-100ml/p3711373"
  ]
 },
 {
  "nombre": "Santal Blond",
  "marca": "Atelier Materi",
  "clave": "santal blond atelier materi",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Hinoki",
    "normalizado": "hinoki",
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
   "amaderado",
   "especiado",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Sándalo claro y cremoso, con un inicio de cardamomo y bergamota. El hinoki aporta una madera seca y limpia que equilibra la dulzura de la tonka. Suave, moderno y muy ponible.",
  "fuentes": [
   "https://zgoperfumery.com/products/atelier-materi-santal-blond-eau-de-parfum",
   "https://www.parfumo.com/PerfumeBrand/atelier-materi"
  ]
 },
 {
  "nombre": "No. 4 Après l'Amour",
  "marca": "Thomas Kosmala",
  "clave": "no. 4 apres l'amour thomas kosmala",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Especias",
    "normalizado": "especias",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "citrico",
   "ambar",
   "almizclado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Ralladura de limón y flor de naranjo amargo sobre un ámbar luminoso. Las especias quedan en segundo plano y el almizcle con maderas construye una estela limpia y expansiva. Versátil y de larga duración.",
  "fuentes": [
   "https://www.harrods.com/en-it/p/thomas-kosmala-apres-lamour-no4-eau-de-parfum-100ml-000000000005988277",
   "https://www.parfumo.com/Perfumes/Thomas_Kosmala/N_4__Apres_l_Amour"
  ]
 },
 {
  "nombre": "Bat",
  "marca": "Zoologist",
  "clave": "bat zoologist",
  "concentracion": "EXTRAIT",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Fruta de la pasión",
    "normalizado": "fruta de la pasion",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Guayaba",
    "normalizado": "guayaba",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Tierra",
    "normalizado": "tierra",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Heno",
    "normalizado": "heno",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Notas minerales",
    "normalizado": "notas minerales",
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
    "nombre": "Notas animales",
    "normalizado": "notas animales",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Madera de teca",
    "normalizado": "madera de teca",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "afrutado",
   "amaderado",
   "cuero",
   "mineral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Una cueva húmeda con fruta tropical muy madura. La tierra y los minerales se mezclan con higo y maracuyá antes de un fondo de cuero, musgo y notas animales. Experimental y evocador, para quien busca rarezas. Corresponde a la fórmula de 2020.",
  "fuentes": [
   "https://fragrancevault.net/products/zoologist-bat-2020-extrait-de-parfum",
   "https://www.luckyscent.com/product/76001/bat-by-zoologist",
   "https://nstperfume.com/2020/04/18/zoologist-sloth-bat-new-fragrances"
  ]
 },
 {
  "nombre": "Squid",
  "marca": "Zoologist",
  "clave": "squid zoologist",
  "concentracion": "EXTRAIT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas solares",
    "normalizado": "notas solares",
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
    "nombre": "Tinta",
    "normalizado": "tinta",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "marino",
   "ambar",
   "resinoso",
   "mineral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Las profundidades del océano vistas a través de la tinta y la sal. La pimienta rosa y el incienso abren con brillo, y el ámbar gris con benjuí deja un fondo cálido sobre la piel. Marino poco convencional, más oscuro que fresco.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Zoologist/squid",
   "https://nstperfume.com/2019/08/31/zoologist-squid-new-fragrance",
   "https://fragrancevault.net/products/zoologist-squid-extrait-de-parfum-60ml"
  ]
 },
 {
  "nombre": "Ambra Aurea",
  "marca": "Profumum Roma",
  "clave": "ambra aurea profumum roma",
  "concentracion": "EDP",
  "anio": 1998,
  "notas": [
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "ambar",
   "resinoso",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Ámbar dorado y denso, reducido a lo esencial. El incienso y la mirra le dan un tono resinoso, casi de miel oscura, sin recurrir a adornos. Muy concentrado y pensado para el frío.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Profumum_Roma/Ambra_Aurea",
   "https://beautinow.com/products/profumum-roma-ambra-aurea-eau-de-parfum/",
   "https://www.temptalia.com/profumum-ambra-aurea-perfume-review/"
  ]
 },
 {
  "nombre": "Acqua di Sale",
  "marca": "Profumum Roma",
  "clave": "acqua di sale profumum roma",
  "concentracion": "EDP",
  "anio": 1996,
  "notas": [
   {
    "nombre": "Sal",
    "normalizado": "sal",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Algas",
    "normalizado": "algas",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Mirto",
    "normalizado": "mirto",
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
   "marino",
   "aromatico",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La piel al salir del mar: sal, algas y sol. El mirto añade el verdor de la costa mediterránea y el cedro seca el conjunto. Realista y persistente, lejos de los acuáticos dulces.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Profumum_Roma/Acqua_di_Sale",
   "https://www.fragrancesamplesuk.com/profumum-roma-acqua-di-sale",
   "https://www.allyours.com/en/products/acqua-di-sale"
  ]
 },
 {
  "nombre": "Ormonde Man",
  "marca": "Ormonde Jayne",
  "clave": "ormonde man ormonde jayne",
  "concentracion": "EDP",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Tsuga",
    "normalizado": "tsuga",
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
   }
  ],
  "familias": [
   "amaderado",
   "fresco-especiado",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Bosque oscuro y elegante, construido sobre la tsuga negra. El enebro y las especias le dan un comienzo fresco, y el oud aparece pulido entre vetiver, cedro y sándalo. Sobrio, distinguido y nada estridente.",
  "fuentes": [
   "https://www.selfridges.com/cat/ormonde-jayne-ormonde-man-eau-de-parfum_496-3004064-LEDP10/",
   "https://zgoperfumery.com/products/ormonde-jayne-ormonde-man-eau-de-parfum",
   "https://surrendertochance.com/ormonde-jayne-ormonde-man"
  ]
 },
 {
  "nombre": "Tolu",
  "marca": "Ormonde Jayne",
  "clave": "tolu ormonde jayne",
  "concentracion": "EDP",
  "anio": 2002,
  "notas": [
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Bálsamo de Tolú",
    "normalizado": "balsamo de tolu",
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
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
   "ambar",
   "resinoso",
   "floral",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oriental balsámico que gira en torno al bálsamo de Tolú. El enebro y el azahar aligeran la entrada, y el fondo de tonka, olíbano y ámbar se vuelve meloso y envolvente. Cálido con mucha elegancia.",
  "fuentes": [
   "https://www.harrods.com/en-gb/p/ormonde-jayne-tolu-eau-de-parfum-88ml-000000000007557290",
   "https://www.zgoperfumery.com/ormonde-jayne-tolu-eau-de-parfum/"
  ]
 },
 {
  "nombre": "Elite",
  "marca": "Floris",
  "clave": "elite floris",
  "concentracion": "EDT",
  "anio": 1979,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Hoja de cedro",
    "normalizado": "hoja de cedro",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Laurel",
    "normalizado": "laurel",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "aromatico",
   "amaderado",
   "citrico",
   "cuero"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Masculino clásico de corte inglés, con cítricos secos y enebro. El laurel, el abeto y la lavanda marcan un corazón de bosque, apoyado en cuero, musgo y vetiver. Formal y muy adecuado para la oficina.",
  "fuentes": [
   "https://eu.florislondon.com/collections/gift-guide/products/elite-eau-de-toilette",
   "https://www.florislondon.com/en_gbp/elite-eau-de-toilette",
   "https://www.parfumo.com/Parfums/Floris/Elite_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "No. 89",
  "marca": "Floris",
  "clave": "no. 89 floris",
  "concentracion": "EDT",
  "anio": 1951,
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "amaderado",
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
  "resumen": "Colonia de caballero a la antigua, bautizada con el número de la tienda de Jermyn Street. Naranja, lavanda y nuez moscada dan paso a un corazón de rosa y geranio sobre maderas secas. Pulcra, discreta y atemporal.",
  "fuentes": [
   "https://us.florislondon.com/collections/fragrance/products/no-89-eau-de-toilette",
   "https://eu.florislondon.com/products/no-89-eau-de-toilette-100ml",
   "https://www.parfumo.com/Perfumes/Floris/No_89_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Erolfa",
  "marca": "Creed",
  "clave": "erolfa creed",
  "concentracion": "EDP",
  "anio": 1992,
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Sandía",
    "normalizado": "sandia",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Pepino",
    "normalizado": "pepino",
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
    "nombre": "Maderas secas",
    "normalizado": "maderas secas",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "fresco",
   "citrico",
   "marino",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Frescor de travesía en velero, con cítricos, albahaca y jengibre. La sandía y el pepino crean la sensación acuática, y el sándalo con almizcle deja un final limpio. Deportivo y refinado para el calor.",
  "fuentes": [
   "https://www.creedfragrances.co.uk/products/erolfa",
   "https://scentverdict.com/perfume/creed-erolfa-eau-de-parfum",
   "https://www.scento.com/perfumes/erolfa-creed.md"
  ]
 },
 {
  "nombre": "Neroli Sauvage",
  "marca": "Creed",
  "clave": "neroli sauvage creed",
  "concentracion": "EDP",
  "anio": 1994,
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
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
    "nombre": "Verbena",
    "normalizado": "verbena",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "citrico",
   "floral",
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
  "resumen": "El naranjo entero: fruta, hoja y flor. El pomelo y la bergamota arrancan con fuerza, el neroli y la verbena lo mantienen verde, y un fondo discreto de vetiver y musgo lo sujeta. Fresco y muy elegante.",
  "fuentes": [
   "https://creedfragrances.co.uk/products/neroli-sauvage",
   "https://www.scento.com/perfumes/neroli-sauvage-creed.md",
   "https://www.airpointsstore.co.nz/Product/P1024/Neroli-Sauvage-by-Creed-Eau-De-Parfum"
  ]
 },
 {
  "nombre": "Spice and Wood",
  "marca": "Creed",
  "clave": "spice and wood creed",
  "concentracion": "EDP",
  "anio": 2010,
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Angélica",
    "normalizado": "angelica",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Abedul",
    "normalizado": "abedul",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "amaderado",
   "especiado",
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
  "resumen": "Manzana y cítricos limpios sobre maderas especiadas. El clavo y la pimienta de Jamaica calientan el corazón sin endulzarlo, y el cedro con abedul da un final seco. Refinado y contenido, buen aliado del otoño.",
  "fuentes": [
   "https://www.creedfragrances.co.uk/products/spice-wood",
   "https://nstperfume.com/2010/08/27/creed-spice-wood-new-fragrance/",
   "https://scentverdict.com/perfume/creed-spice-and-wood-eau-de-parfum"
  ]
 },
 {
  "nombre": "Fleur d'Oranger 27",
  "marca": "Le Labo",
  "clave": "fleur d'oranger 27 le labo",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Notas florales",
    "normalizado": "notas florales",
    "nivel": "CORAZON",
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
   "citrico",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Azahar luminoso y natural, enmarcado por bergamota, limón y petit grain. El almizcle lo deja limpio, como ropa tendida al sol. Un floral blanco fresco, sin pesadez ni exceso de dulzor.",
  "fuentes": [
   "https://www.24s.com/en-be/fleur-d-oranger-27-eau-de-parfum-50-ml-le-labo_LAB3Z3K8",
   "https://www.parfumo.com/Perfumes/Le_Labo/Fleur_d_Oranger_27_Eau_de_Parfum",
   "https://lelabofragrances.com/fleur-doranger-27-226.html"
  ]
 },
 {
  "nombre": "Patchouli 24",
  "marca": "Le Labo",
  "clave": "patchouli 24 le labo",
  "concentracion": "EDP",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Estoraque",
    "normalizado": "estoraque",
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
   "amaderado",
   "cuero",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Más hoguera y cuero que pachulí, pese al nombre. El abedul ahumado domina con el estoraque, y la vainilla va suavizando el conjunto con las horas. Atrevido, seco y adictivo en clima frío.",
  "fuentes": [
   "https://www.mecca.com/en-au/le-labo/patchouli-24-50ml-I-007166",
   "https://www.johnlewis.com/le-labo-patchouli-24-eau-de-parfum/p3763386",
   "https://nstperfume.com/2006/04/03/perfume-review-le-labo-patchouli-24/"
  ]
 },
 {
  "nombre": "Sundazed",
  "marca": "Byredo",
  "clave": "sundazed byredo",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Algodón de azúcar",
    "normalizado": "algodon de azucar",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "citrico",
   "dulce",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un verano sin fin, con mandarina y limón a pleno sol. El neroli y el jazmín suavizan la salida, y el algodón de azúcar le da un final goloso pero ligero. Alegre y despreocupado.",
  "fuentes": [
   "https://zgoperfumery.com/products/byredo-sundazed-eau-de-parfum",
   "https://www.dazeddigital.com/beauty/article/44020/1/byredo-announces-new-sundazed-perfume",
   "https://nstperfume.com/2019/04/17/byredo-sundazed-new-fragrance/"
  ]
 },
 {
  "nombre": "Eleventh Hour",
  "marca": "Byredo",
  "clave": "eleventh hour byredo",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Pimienta de Sichuan",
    "normalizado": "pimienta de sichuan",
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
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Semilla de zanahoria",
    "normalizado": "semilla de zanahoria",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "especiado",
   "amaderado",
   "afrutado",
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
  "resumen": "La pimienta nepalí chisporrotea al inicio, el higo y el ron dan un corazón oscuro, y la tonka con cashmeran lo envuelve todo. Cálido y con un punto melancólico.",
  "fuentes": [
   "https://zgoperfumery.com/products/byredo-eleventh-hour-eau-de-parfum",
   "https://www.spacenk.com/uk/en_GB/fragrance/personal-fragrance/fragrance/eleventh-hour-MUK300052659.html",
   "https://www.parfumo.com/Perfumes/Byredo/Eleventh_Hour_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "Eau Duelle",
  "marca": "Diptyque",
  "clave": "eau duelle diptyque",
  "concentracion": "EDT",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cálamo",
    "normalizado": "calamo",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Cipriol",
    "normalizado": "cipriol",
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
   "especiado",
   "oriental",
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
  "resumen": "Vainilla seca y viajera, muy lejos del postre. La pimienta rosa la anima y el cipriol con el cálamo le dan un aire ahumado y leñoso. Ligera de peso, con contraste entre frío y calor.",
  "fuentes": [
   "https://emea.diptyqueparis.com/en-be/products/eau-de-toilette-eau-duelle-100ml",
   "https://uk.diptyqueparis.com/products/eau-toilette-eau-duelle-50ml-1",
   "https://www.scento.com/perfumes/eau-duelle-diptyque.md"
  ]
 },
 {
  "nombre": "Philosykos",
  "marca": "Diptyque",
  "clave": "philosykos diptyque",
  "concentracion": "EDP",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Hoja de higuera",
    "normalizado": "hoja de higuera",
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
    "nombre": "Higuera",
    "normalizado": "higuera",
    "nivel": "CORAZON",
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
   "verde",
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
  "resumen": "La higuera completa: hoja verde, savia lechosa y madera tibia. La pimienta negra le da un ligero relieve. Respecto al agua de toilette, resulta más leñosa y densa, sin perder su aire mediterráneo.",
  "fuentes": [
   "https://emea.diptyqueparis.com/products/eau-de-parfum-philosykos-philop75cv1",
   "https://www.dillards.com/p/diptyque-philosykos-eau-de-parfum/518755719",
   "https://www.parfumo.com/Perfumes/Diptyque/Philosykos_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "Tempo",
  "marca": "Diptyque",
  "clave": "tempo diptyque",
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
    "nombre": "Mate",
    "normalizado": "mate",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "amaderado",
   "verde",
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
  "resumen": "Homenaje al pachulí de los años sesenta, pero limpio y contemporáneo. La hoja de violeta y el mate le dan un verdor seco, y la salvia lo redondea. Terroso, sobrio y con mucha personalidad.",
  "fuentes": [
   "https://emea.diptyqueparis.com/en-is/products/tempo-eau-de-parfum-tempop75c",
   "https://www.notino.co.uk/diptyque/diptyque-tempo-eau-de-parfum-unisex-75-ml/",
   "https://nstperfume.com/2018/07/18/diptyque-tempo-fragrance-review/"
  ]
 },
 {
  "nombre": "Smoking Hot",
  "marca": "Kilian",
  "clave": "smoking hot kilian",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Humo",
    "normalizado": "humo",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Siempreviva",
    "normalizado": "siempreviva",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "tabaco",
   "calido-especiado",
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
  "resumen": "El humo aromático de una cachimba convertido en perfume. La canela prende la salida, y el tabaco con siempreviva se funde en vainilla y pachulí. Denso, dulce y claramente nocturno.",
  "fuentes": [
   "https://www.macys.com/shop/product/kilian-paris-smoking-hot-eau-de-parfum-fragrance-collection?ID=24445792",
   "https://www.scento.com/perfumes/smoking-hot-by-kilian.md"
  ]
 },
 {
  "nombre": "Old Fashioned",
  "marca": "Kilian",
  "clave": "old fashioned kilian",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Trigo",
    "normalizado": "trigo",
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
    "nombre": "Whisky",
    "normalizado": "whisky",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Siempreviva",
    "normalizado": "siempreviva",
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
    "nombre": "Estoraque",
    "normalizado": "estoraque",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Bálsamo de Tolú",
    "normalizado": "balsamo de tolu",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "amaderado",
   "calido-especiado",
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
  "resumen": "Un whisky de malta servido en vaso bajo. El trigo y la davana sugieren cereal y fruta madura, la siempreviva y el cedro evocan la barrica, y los bálsamos del fondo lo hacen más meloso. Elegante para la noche.",
  "fuentes": [
   "https://scentverdict.com/perfume/kilian-old-fashioned-eau-de-parfum",
   "https://beautinow.com/products/kilian-paris-old-fashioned-eau-de-parfum/",
   "https://scentsplit.com/products/by-kilian-old-fashioned-sample-decants"
  ]
 },
 {
  "nombre": "Apple Brandy on the Rocks",
  "marca": "Kilian",
  "clave": "apple brandy on the rocks kilian",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Brandy",
    "normalizado": "brandy",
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
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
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
   }
  ],
  "familias": [
   "afrutado",
   "amaderado",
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
  "resumen": "Licor de manzana con hielo, fresco al principio y cálido después. La piña y el cardamomo le dan chispa, y el fondo de cedro, vainilla y ambroxán lo mantiene seco y moderno. Menos goloso que otros licores de la casa.",
  "fuentes": [
   "https://www.dillards.com/p/kilian-paris-apple-brandy-on-the-rocks-eau-de-parfum/520939502",
   "https://www.libertineparfumerie.com.au/collections/all/products/kilian-apple-brandy-on-the-rock",
   "https://www.parfumo.com/Perfumes/Kilian/apple-brandy-on-the-rocks"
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
