-- Catalogo precargado: lote-033 (45 fichas).
-- Generado con `npm run catalogo -- lote-033` a partir de datos/catalogo/lote-033.json.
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
  "nombre": "Poison",
  "marca": "Dior",
  "clave": "poison dior",
  "concentracion": "EDT",
  "anio": 1985,
  "notas": [
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Frutos del bosque",
    "normalizado": "frutos del bosque",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
   }
  ],
  "familias": [
   "floral",
   "oriental",
   "especiado",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Ciruela oscura y especias sobre una tuberosa sin timidez. La miel y el incienso lo espesan, y el opopónaco deja un rastro resinoso que llena la habitación. Un icono de los ochenta que pide mano ligera al pulverizar.",
  "fuentes": [
   "https://www.perfumesclub.co.uk/en/dior/poison/l/",
   "https://www.wikipedia.org/wiki/Hypnotic_Poison",
   "https://www.scento.com/perfume-database/perfumes/dior-poison"
  ]
 },
 {
  "nombre": "Pure Poison",
  "marca": "Dior",
  "clave": "pure poison dior",
  "concentracion": "EDP",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Ámbar blanco",
    "normalizado": "ambar blanco",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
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
  "resumen": "La cara luminosa de la familia Poison, hecha de flores blancas muy pulidas. El azahar y la gardenia brillan tras una salida cítrica y se posan en almizcle y maderas claras. Elegante, limpio y con más presencia de la que aparenta.",
  "fuentes": [
   "https://www.scento.com/es/perfumes/pure-poison-dior.md",
   "https://www.sephora.es/p/pure-poison---eau-de-parfum-P3106.html",
   "https://dior.com/en_gb/beauty/products/pure-poison-Y0083201.html"
  ]
 },
 {
  "nombre": "Hypnotic Poison",
  "marca": "Dior",
  "clave": "hypnotic poison dior",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "oriental",
   "gourmand",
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
  "resumen": "Almendra amarga con regaliz sobre una vainilla densa. Las flores blancas aparecen lo justo para que no sea solo un postre, y la tonka alarga el fondo cremoso. Más oscuro y goloso que el EDT, ideal para noches de frío.",
  "fuentes": [
   "https://scentverdict.com/perfume/dior-hypnotic-poison-eau-de-parfum",
   "https://www.perfumesclub.co.uk/en/dior/hypnotic-poison-edp-spray/p_92231/",
   "https://dior.com/en_hr/beauty/products/hypnotic-poison-eau-de-parfum-Y0083424.html"
  ]
 },
 {
  "nombre": "Miss Dior Absolutely Blooming",
  "marca": "Dior",
  "clave": "miss dior absolutely blooming dior",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Granada",
    "normalizado": "granada",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 6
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
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un ramo de rosa y peonía empapado en frutos rojos. La pimienta rosa le da burbuja al principio y el almizcle blanco lo deja suave y limpio. Alegre, coqueto y muy fácil de llevar a diario.",
  "fuentes": [
   "https://www.scento.com/perfumes/miss-dior-absolutely-blooming-dior.md",
   "https://www.parfumo.com/Perfumes/Dior/Miss_Dior_Absolutely_Blooming",
   "https://dior.com/en_th/beauty/products/miss-dior-absolutely-blooming-Y0782210.html"
  ]
 },
 {
  "nombre": "Miss Dior Rose N'Roses",
  "marca": "Dior",
  "clave": "miss dior rose n'roses dior",
  "concentracion": "EDT",
  "anio": 2020,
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
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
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
  "resumen": "Rosas frescas, con el aire de un campo recién abierto por la mañana. La mandarina y la bergamota las hacen chispear, el geranio añade verde y el almizcle blanco cierra con suavidad. Ligera y primaveral.",
  "fuentes": [
   "https://www.theperfumeshop.com/dior/miss-dior-rose-nroses/eau-de-toilette-spray/p/17203EDTJU",
   "https://johnlewis.com/dior-miss-dior-rose-nroses-eau-de-toilette/p4845530",
   "https://dior.com/en_gb/beauty/products/Y0996086-"
  ]
 },
 {
  "nombre": "Dior Homme Sport",
  "marca": "Dior",
  "clave": "dior homme sport dior",
  "concentracion": "EDT",
  "anio": 2021,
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
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
   "fresco-especiado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Limón y bergamota muy vivos, con un golpe de pimienta rosa. El elemí prolonga el frescor hacia un fondo seco de olíbano y maderas. Deportivo pero pulido, de los que funcionan igual con camisa que con zapatillas.",
  "fuentes": [
   "https://www.johnlewis.com/dior-homme-sport-eau-de-toilette/p5980428",
   "https://dior.com/en_au/beauty/products/new-dior-homme-eau-de-toilette",
   "https://thescentbase.com/perfumes/dior/dior-homme-sport-2021",
   "https://bosshunting.com.au/style/grooming/dior-homme-sport"
  ]
 },
 {
  "nombre": "Sauvage Eau Forte",
  "marca": "Dior",
  "clave": "sauvage eau forte dior",
  "concentracion": "PARFUM",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Especias",
    "normalizado": "especias",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
   "fresco-especiado",
   "aromatico",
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
  "resumen": "Un Sauvage de base acuosa y sin alcohol, de aspecto lechoso. Las especias frías y el elemí abren con nitidez, la lavanda suena limpia y el almizcle con maderas lo deja pegado a la piel. Más suave y menos estridente que sus hermanos.",
  "fuentes": [
   "https://www.dior.com/en_int/beauty/products/sauvage-eau-forte-C099800170.html",
   "https://www.scento.com/perfumes/sauvage-eau-forte-by-dior.md",
   "https://www.ferwer.com/product/18334"
  ]
 },
 {
  "nombre": "J'adore Infinissime",
  "marca": "Dior",
  "clave": "j'adore infinissime dior",
  "concentracion": "EDP",
  "anio": 2020,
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "El ramo de J’adore con la tuberosa puesta en primera fila. La naranja sanguina y la pimienta rosa aligeran la entrada, y el sándalo lechoso redondea el final. Carnoso y femenino, con más cuerpo que el original.",
  "fuentes": [
   "https://dior.com/en_hk/beauty/products/jadore-eau-de-parfum-infinissime-Y0996116.html",
   "https://www.theperfumeshop.com/dior/jadore/eau-de-parfum-infinissime-spray/p/17160EDPJU",
   "https://www.parfumo.com/Perfumes/Dior/j-adore-eau-de-parfum-infinissime"
  ]
 },
 {
  "nombre": "Idôle Nectar",
  "marca": "Lancôme",
  "clave": "idole nectar lancome",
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
    "nombre": "Palomitas",
    "normalizado": "palomitas",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
   "gourmand",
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
  "resumen": "Rosa con palomitas acarameladas, un cruce tan raro como eficaz. El caramelo tiene un punto tostado que evita el empalago y la vainilla lo arropa todo. La versión más golosa de Idôle.",
  "fuentes": [
   "https://www.scento.com/perfumes/idole-nectar-lancome.md",
   "https://www.tendance-parfums.com/en/idole-nectar-lancome.html",
   "https://www.parfumo.com/Perfumes/Lancome/idole-l-eau-de-parfum-nectar"
  ]
 },
 {
  "nombre": "Trésor Midnight Rose",
  "marca": "Lancôme",
  "clave": "tresor midnight rose lancome",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Rosa traviesa manchada de frambuesa y grosella negra. El cedro le da un poco de estructura y la vainilla con almizcle la deja mullida. Juvenil y romántica, de las que gustan a la primera.",
  "fuentes": [
   "https://www.lancome.com.au/perfume/tresor-midnight-rose-eau-de-parfum/00034-LAC.html",
   "https://www.fragrancex.com/products/lancome/tresor-midnight-rose-perfume",
   "https://www.perfumesclub.co.uk/en/lancome/tresor-midnight-rose-eau-de-perfume-spray/p_35600/"
  ]
 },
 {
  "nombre": "La Vie Est Belle Intensément",
  "marca": "Lancôme",
  "clave": "la vie est belle intensement lancome",
  "concentracion": "EDP",
  "anio": 2020,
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "gourmand",
   "floral",
   "atalcado",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La Vie Est Belle con más densidad y un acento de frambuesa. El heliotropo le da textura de polvo dulce, y el iris con pachulí sostiene una vainilla balsámica. Para quien quería la original pero con más fondo nocturno.",
  "fuentes": [
   "https://JohnLewis.com/lancome-la-vie-est-belle-intensement-eau-de-parfum/p4899629",
   "https://www.perfume.com/lancome/la-vie-est-belle-intensement/women-perfume",
   "https://www.parfumo.com/Perfumes/Lancome/la-vie-est-belle-intensement"
  ]
 },
 {
  "nombre": "La Vie Est Belle Vanille Nude",
  "marca": "Lancôme",
  "clave": "la vie est belle vanille nude lancome",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "gourmand",
   "almizclado",
   "floral",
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
  "resumen": "Vainilla de efecto segunda piel, más limpia que golosa. El jazmín solar y un coco muy aireado la iluminan, y el almizcle blanco con sándalo la deja suave durante horas. Es la versión más íntima de la línea.",
  "fuentes": [
   "https://www.sephora.co.uk/p/lancome-la-vie-est-belle-vanille-nude-eau-de-parfum",
   "https://www.parfumo.com/Parfums/Lancome/la-vie-est-belle-vanille-nude",
   "https://www.lancome.ca/en/fragrance/la-vie-est-belle-vanille-nude/01120-LAC.html"
  ]
 },
 {
  "nombre": "La Vie Est Belle Soleil Cristal",
  "marca": "Lancôme",
  "clave": "la vie est belle soleil cristal lancome",
  "concentracion": "EDP",
  "anio": 2021,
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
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
  "resumen": "La Vie Est Belle de vacaciones, con coco y flores al sol. La mandarina la abre fresca y el ylang-ylang le da un aire playero, sin perder el iris con vainilla de la casa. Dulce, pero llevadera con calor.",
  "fuentes": [
   "https://www.lancome.co.uk/discover-lancome/a-guide-to-la-vie-est-belle-fragrance.html",
   "https://scentverdict.com/perfume/lancome-la-vie-est-belle-soleil-cristal-eau-de-parfum",
   "https://nstperfume.com/2021/02/01/lancome-la-vie-est-belle-soleil-cristal-new-fragrance/"
  ]
 },
 {
  "nombre": "Irresistible Nectar",
  "marca": "Givenchy",
  "clave": "irresistible nectar givenchy",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Pistacho",
    "normalizado": "pistacho",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "gourmand",
   "floral",
   "dulce",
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
  "resumen": "Rosa glaseada con crema de pistacho, creada junto a un pastelero. El neroli la mantiene fresca al principio y la vainilla amaderada evita que se quede en simple dulce. Golosa y actual, sin perder el aire floral de Irresistible.",
  "fuentes": [
   "https://www.givenchybeauty.com/gb/irresistiblenectar.html",
   "https://nstperfume.com/2025/12/13/givenchy-irresistible-nectar-new-perfume/",
   "https://www.theperfumeshop.com/givenchy/irresistible-nectar/eau-de-parfum-spray/p/14320EDPJU"
  ]
 },
 {
  "nombre": "L'Interdit Rouge Ultime",
  "marca": "Givenchy",
  "clave": "l'interdit rouge ultime givenchy",
  "concentracion": "EDP",
  "anio": 2023,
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "amaderado",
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
  "resumen": "Tuberosa y azahar oscurecidos con cáscara de cacao. No es un chocolate dulce sino seco, casi amargo, y el pachulí con vetiver refuerza ese lado terroso. Intenso y nocturno, el más carnal de la línea.",
  "fuentes": [
   "https://www.givenchybeauty.com/ca/en/p/linterdit-F10100207.html",
   "https://www.boots.com/givenchy-l-interdit-eau-de-parfum-rouge-ultime-35ml-10330199",
   "https://www.parfumo.com/Perfumes/Givenchy/l-interdit-eau-de-parfum-rouge-ultime"
  ]
 },
 {
  "nombre": "L'Interdit Absolu",
  "marca": "Givenchy",
  "clave": "l'interdit absolu givenchy",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
   }
  ],
  "familias": [
   "floral",
   "tabaco",
   "amaderado",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Las flores blancas de L’Interdit se encuentran con un tabaco seco. La lavanda y el cardamomo le dan un arranque casi masculino, y el pachulí con vetiver lo mantiene oscuro. Tiene carácter y lo puede llevar cualquiera.",
  "fuentes": [
   "https://www.givenchybeauty.com/ca/en/p/linterdit-absolu-F10100216.html",
   "https://www.givenchybeauty.com/us/p/l-interdit-absolu-P000220.html",
   "https://nstperfume.com/2024/08/06/givenchy-linterdit-absolu-new-fragrance"
  ]
 },
 {
  "nombre": "Gentleman Society Extrême",
  "marca": "Givenchy",
  "clave": "gentleman society extreme givenchy",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Narciso",
    "normalizado": "narciso",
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
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   }
  ],
  "familias": [
   "amaderado",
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
  "resumen": "Menta helada contra nuez moscada, con café en el centro. El narciso y el iris conservan la firma floral de la línea, y las maderas con vainilla la vuelven cálida al secar. Más intenso y vestido que el Society normal.",
  "fuentes": [
   "https://www.givenchybeauty.com/us/p/gentleman-society-P000168.html",
   "https://www.scento.com/perfumes/gentleman-society-extreme-givenchy.md",
   "https://nstperfume.com/2024/02/02/givenchy-gentleman-society-extreme-new-fragrance/"
  ]
 },
 {
  "nombre": "Ange ou Démon Le Secret",
  "marca": "Givenchy",
  "clave": "ange ou demon le secret givenchy",
  "concentracion": "EDP",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Arándano rojo",
    "normalizado": "arandano rojo",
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
    "nombre": "Té verde",
    "normalizado": "te verde",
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
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Maderas claras",
    "normalizado": "maderas claras",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Jazmín luminoso con un sorbo de té verde y arándano rojo. La peonía y el nenúfar lo mantienen transparente, y el fondo de maderas claras y almizcle apenas pesa. La cara angelical de la saga, perfecta para el día.",
  "fuentes": [
   "https://escentual.com/products/givenchy-ange-ou-demon-le-secret-eau-de-parfum-spray",
   "https://www.tendance-parfums.com/en/ange-ou-demon-le-secret-eau-de-parfum-givenchy.html",
   "https://www.parfumo.com/Perfumes/Givenchy/Ange_ou_Demon_Le_Secret_Ange_ou_Etrange_Le_Secret"
  ]
 },
 {
  "nombre": "Givenchy pour Homme Blue Label",
  "marca": "Givenchy",
  "clave": "givenchy pour homme blue label givenchy",
  "concentracion": "EDT",
  "anio": 2004,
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
    "nombre": "Davana",
    "normalizado": "davana",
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
    "nombre": "Artemisa",
    "normalizado": "artemisa",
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
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Pomelo amargo y especias frescas para el día a día. La davana le da un matiz frutal poco habitual y el olíbano con cedro lo seca sin endulzarlo. Un azul de los de antes, discreto y muy ponible en la oficina.",
  "fuentes": [
   "https://www.givenchybeauty.com/gb/p/givenchy-pour-homme-blue-label-F10100033.html",
   "https://www.notino.co.uk/givenchy/pour-homme-blue-label-eau-de-toilette-for-men/",
   "https://www.fashionbeans.com/article/best-givenchy-colognes/"
  ]
 },
 {
  "nombre": "Shalimar L'Essence",
  "marca": "Guerlain",
  "clave": "shalimar l'essence guerlain",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
   "gourmand",
   "resinoso",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Shalimar mirado desde la vainilla, para celebrar sus cien años. La almendra y el benjuí la hacen más cremosa y dulce que el clásico, con el opopónaco y el incienso guardando su fondo oriental. Opulenta y más fácil para quien empieza.",
  "fuentes": [
   "https://www.guerlain.com/int/en-int/p/shalimar-lessence---eau-de-parfum-intense-P014923.html",
   "https://www.dillards.com/p/guerlain-shalimar-lessence-eau-de-parfum-intense/520741229",
   "https://nstperfume.com/2025/08/19/guerlain-shalimar-lessence-new-fragrance/"
  ]
 },
 {
  "nombre": "L'Instant de Guerlain pour Homme",
  "marca": "Guerlain",
  "clave": "l'instant de guerlain pour homme guerlain",
  "concentracion": "EDT",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Anís estrellado",
    "normalizado": "anis estrellado",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Té",
    "normalizado": "te",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Hibisco",
    "normalizado": "hibisco",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "gourmand",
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
  "resumen": "Anís y limón fríos que se derriten en cacao y pachulí. Ese contraste entre lo helado y lo cálido es su gracia, con un corazón de té que hace de puente. Refinado, distinto y muy de otoño.",
  "fuentes": [
   "https://escentual.com/products/guerlain-linstant-de-guerlain-pour-homme-eau-de-toilette-spray-100ml",
   "https://www.guerlain.com/us/en-us/p/linstant-de-guerlain-pour-homme-eau-de-toilette-G030488.html",
   "https://www.parfumo.com/Perfumes/Guerlain/L_Instant_de_Guerlain_pour_Homme_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Mon Guerlain Intense",
  "marca": "Guerlain",
  "clave": "mon guerlain intense guerlain",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
   }
  ],
  "familias": [
   "oriental",
   "dulce",
   "aromatico",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Lavanda y vainilla, la pareja de Mon Guerlain, con el volumen subido. El sándalo y el pachulí le dan un cuerpo más amaderado y el jazmín la mantiene femenina. Envolvente, para noches frescas.",
  "fuentes": [
   "https://theperfumeshop.com/guerlain/mon-guerlain-intense/eau-de-parfum-spray/p/22100EDPJU",
   "https://escentual.com/products/guerlain-mon-guerlain-eau-de-parfum-intense-spray",
   "https://escentual.com/blog/2019/09/25/guerlain-mon-guerlain-eau-de-parfum-intense-review/",
   "https://www.tendance-parfums.com/en/mon-guerlain-eau-de-parfum-intense-guerlain.html"
  ]
 },
 {
  "nombre": "Terre d'Hermès Intense",
  "marca": "Hermès",
  "clave": "terre d'hermes intense hermes",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Regaliz",
    "normalizado": "regaliz",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Notas minerales",
    "normalizado": "notas minerales",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "amaderado",
   "calido-especiado",
   "mineral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Terre d’Hermès pasado por el fuego, con café tostado y regaliz. La bergamota y la pimienta recuerdan al original antes de que entren la madera quemada y la piedra volcánica. Oscuro y seco, sin dulzor de postre.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Hermes/terre-d-hermes-eau-de-parfum-intense",
   "https://nstperfume.com/2025/02/06/hermes-terre-dhermes-intense-new-fragrance/",
   "https://www.hermes.com/au/en/product/terre-d-hermes-eau-de-parfum-intense-V111231V0/"
  ]
 },
 {
  "nombre": "Voyage d'Hermès",
  "marca": "Hermès",
  "clave": "voyage d'hermes hermes",
  "concentracion": "EDT",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Té",
    "normalizado": "te",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Notas florales",
    "normalizado": "notas florales",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "fresco-especiado",
   "amaderado",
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
  "resumen": "Cardamomo y limón con el frescor seco del enebro. Un té ligero ocupa el centro y el cedro con almizcle deja una estela limpia y aireada. Unisex, sobrio y muy cómodo para llevar todo el año.",
  "fuentes": [
   "https://www.tendance-parfums.com/en/voyage-d-hermes-eau-de-toilette-hermes.html",
   "https://www.scento.com/perfumes/voyage-dhermes-hermes",
   "https://scentverdict.com/perfume/hermes-voyage-dhermes-eau-de-toilette"
  ]
 },
 {
  "nombre": "Un Jardin à Cythère",
  "marca": "Hermès",
  "clave": "un jardin a cythere hermes",
  "concentracion": "EDT",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pistacho",
    "normalizado": "pistacho",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Hierba",
    "normalizado": "hierba",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Madera de olivo",
    "normalizado": "madera de olivo",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "verde",
   "amaderado",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Hierba seca, olivo y pistacho fresco bajo el sol griego. Es un jardín sin flores, dorado y algo salvaje, con un toque cítrico que lo aligera. Natural, tranquilo y de los más originales de la serie.",
  "fuentes": [
   "https://www.hermes.com/be/en/product/un-jardin-a-cythere-eau-de-toilette-V109288V0/",
   "https://sephora.com/product/un-jardin-a-cythere-eau-de-toilette-P505673",
   "https://nstperfume.com/2023/02/15/hermes-un-jardin-a-cythere-new-fragrance",
   "https://www.sephora.co.uk/p/hermes-un-jardin-a-cythere-eau-de-toilette"
  ]
 },
 {
  "nombre": "Un Jardin en Méditerranée",
  "marca": "Hermès",
  "clave": "un jardin en mediterranee hermes",
  "concentracion": "EDT",
  "anio": 2003,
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Adelfa",
    "normalizado": "adelfa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Hoja de higuera",
    "normalizado": "hoja de higuera",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Pistacho",
    "normalizado": "pistacho",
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
   "verde",
   "citrico",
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
  "resumen": "La sombra de una higuera junto al mar. Cítricos y azahar abren luminosos, y luego manda la hoja de higuera, verde y lechosa, entre ciprés y cedro. Un clásico del verano mediterráneo.",
  "fuentes": [
   "https://www.tendance-parfums.com/en/hermes-un-jardin-en-mediterranee.html",
   "https://scentverdict.com/perfume/hermes-un-jardin-en-mediterranee-eau-de-toilette",
   "https://www.parfumo.com/Perfumes/Hermes/Un_Jardin_en_Mediterranee"
  ]
 },
 {
  "nombre": "Tutti Twilly d'Hermès",
  "marca": "Hermès",
  "clave": "tutti twilly d'hermes hermes",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Flor de jengibre",
    "normalizado": "flor de jengibre",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 2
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
  "resumen": "Lichi jugoso y flor de jengibre, con una frescura casi crujiente. El almizcle lo sostiene de forma suave y limpia. Es la Twilly más frutal y desenfadada, buena para el calor.",
  "fuentes": [
   "https://www.hermes.com/us/en/product/tutti-twilly-d-hermes-eau-de-parfum-V110826V0/",
   "https://johnlewis.com/hermes-tutti-twilly-dhermes-eau-de-parfum/p110577174",
   "https://www.scheels.com/p/hermes-tutti-twilly-eau-de-parfum/19705-14556/"
  ]
 },
 {
  "nombre": "Kenzo Homme Intense",
  "marca": "Kenzo",
  "clave": "kenzo homme intense kenzo",
  "concentracion": "EDT",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Madera de higuera",
    "normalizado": "madera de higuera",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "marino",
   "amaderado",
   "fresco-especiado"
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
  "resumen": "El mar de Kenzo Homme con madera de higuera. La salida es salina y picante, y el sándalo con vetiver le da una textura cálida, como de playa al atardecer. Fresco con fondo, más moderno que el original.",
  "fuentes": [
   "https://theperfumeshop.com/kenzo/homme-intense/eau-de-toilette-spray/p/71000EDTJU",
   "https://escentual.com/products/kenzo-homme-eau-de-toilette-intense-spray",
   "https://www.parfumo.com/Perfumes/Kenzo/kenzo-homme-eau-de-toilette-intense"
  ]
 },
 {
  "nombre": "Kenzo Amour",
  "marca": "Kenzo",
  "clave": "kenzo amour kenzo",
  "concentracion": "EDP",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Té blanco",
    "normalizado": "te blanco",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Arroz",
    "normalizado": "arroz",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Flor de cerezo",
    "normalizado": "flor de cerezo",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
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
    "nombre": "Thanaka",
    "normalizado": "thanaka",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
   "floral",
   "atalcado",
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
  "resumen": "Vapor de arroz y vainilla, suave como una manta. El cerezo y el frangipani asoman con delicadeza, y el almizcle con incienso le da un final tibio y algo empolvado. Reconfortante y muy personal.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Kenzo/Kenzo_Amour",
   "https://www.notino.co.uk/kenzo/amour-eau-de-parfum-for-women/",
   "https://nstperfume.com/2006/08/22/kenzo-amour-fragrance-review/"
  ]
 },
 {
  "nombre": "Angel Fantasm",
  "marca": "Mugler",
  "clave": "angel fantasm mugler",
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
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Tiaré",
    "normalizado": "tiare",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "gourmand",
   "afrutado",
   "dulce",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Angel en clave tropical, con piña, coco y crema de tiaré. El pachulí de siempre le pone el contrapunto oscuro y la vainilla lo remata goloso. Exuberante y con mucha estela, pensada para noches cálidas.",
  "fuentes": [
   "https://www.theperfumeshop.com/mugler/angel-fantasm/eau-de-parfum-refillable-spray/p/13190EDPAJU",
   "https://www.mugler.co.uk/fragrance/women/angel/angel-fantasm-eau-de-parfum-sensuelle/M020604343.html",
   "https://scentverdict.com/perfume/mugler-angel-fantasm-eau-de-parfum"
  ]
 },
 {
  "nombre": "Alien Goddess Intense",
  "marca": "Mugler",
  "clave": "alien goddess intense mugler",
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
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Té",
    "normalizado": "te",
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
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Jazmín y vainilla con una calidez casi dorada. El coco apenas se insinúa en la salida, y el benjuí con cashmeran le da un fondo balsámico y mullido. Más densa que Alien Goddess, mejor para el frío.",
  "fuentes": [
   "https://www.escentual.com/thierry-mugler/alien/alien-goddess/alien-goddess-intense/aliengoddess010/",
   "https://www.selfridges.com/AU/en/cat/mugler-alien-goddess-intense-eau-de-parfum_R03997617/",
   "https://theperfumeshop.com/p/1276478"
  ]
 },
 {
  "nombre": "Alien Pulp",
  "marca": "Mugler",
  "clave": "alien pulp mugler",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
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
  "resumen": "El jazmín de Alien bañado en frambuesa. Los cítricos la hacen burbujear y el almizcle con cashmeran deja un fondo de nube. La Alien más juguetona, dulce sin llegar a pesada.",
  "fuentes": [
   "https://escentual.com/products/mugler-alien-pulp-eau-de-parfum",
   "https://www.mugler.com/fragrance/womens-fragrances/alien/alien-pulp-eau-de-parfum/M020604393.html",
   "https://www.adorebeauty.com.au/p/mugler/mugler-alien-pulp-edp-90ml.html",
   "https://nstperfume.com/2025/12/30/mugler-alien-pulp-new-perfume/"
  ]
 },
 {
  "nombre": "Guilty Elixir de Parfum pour Femme",
  "marca": "Gucci",
  "clave": "guilty elixir de parfum pour femme gucci",
  "concentracion": "PARFUM",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Mandora",
    "normalizado": "mandora",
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
    "nombre": "Glicinia",
    "normalizado": "glicinia",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
  "resumen": "Flores malvas sobre una vainilla concentrada. La glicinia y la violeta le dan un color propio, el osmanthus un matiz de fruta, y la tonka con pachulí la hace profunda. Sensual y duradera, de las de poner poca.",
  "fuentes": [
   "https://LibertyLondon.com/uk/gucci-guilty-pour-femme-elixir-de-parfum-60ml-000808354.html",
   "https://www.sephora.co.uk/p/gucci-guilty-elixir-de-parfum-for-her",
   "https://scentverdict.com/perfume/gucci-guilty-elixir-de-parfum-pour-femme-eau-de-parfum"
  ]
 },
 {
  "nombre": "Guilty Absolu de Parfum pour Homme",
  "marca": "Gucci",
  "clave": "guilty absolu de parfum pour homme gucci",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Chile",
    "normalizado": "chile",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "oriental",
   "cuero",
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
  "resumen": "Ron y almendra amarga con un calambre de guindilla. El azahar mantiene el parentesco con Guilty, mientras el cuero, la vainilla y el benjuí lo llevan a un terreno oscuro y dulce. Hecho para salir en invierno.",
  "fuentes": [
   "https://www.nahdionline.com/en-sa/gucci-guilty-absolu-de-parfum-pour-homme-parfum-60-ml/pdp/103838113",
   "https://www.parfumo.com/Perfumes/Gucci/guilty-absolu-de-parfum-pour-homme",
   "https://www.lookfantastic.com/p/gucci-guilty-absolu-de-parfum-pour-homme-60ml/16858090"
  ]
 },
 {
  "nombre": "Flora Gorgeous Gardenia Intense",
  "marca": "Gucci",
  "clave": "flora gorgeous gardenia intense gucci",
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
    "nombre": "Gardenia",
    "normalizado": "gardenia",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Hedione",
    "normalizado": "hedione",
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
  "resumen": "Gardenia en primer plano, con menos azúcar y más cuerpo que la original. La mandarina la enciende al principio y el sándalo le pone una base cremosa. Femenina, radiante y con mejor aguante.",
  "fuentes": [
   "https://www.sephora.co.uk/p/gucci-flora-gorgeous-gardenia-eau-de-parfum-intense",
   "https://www.lookfantastic.com/p/gucci-flora-gorgeous-gardenia-intense-eau-de-parfum-100ml/16712538/",
   "https://nstperfume.com/2025/06/14/gucci-flora-gorgeous-gardenia-intense-new-fragrance/"
  ]
 },
 {
  "nombre": "Flora by Gucci",
  "marca": "Gucci",
  "clave": "flora by gucci gucci",
  "concentracion": "EDT",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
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
  "resumen": "Rosa y osmanthus frescos, con un punto de fruta madura. La peonía y los cítricos la abren ligera, y el sándalo con pachulí le da un final discreto. Un floral sencillo y bonito, anterior a las Gorgeous actuales.",
  "fuentes": [
   "https://osmoz.com/perfumes/gucci/1286/flora",
   "https://www.notino.co.uk/gucci/flora-by-gucci-ii-eau-de-toilette-for-women",
   "https://theperfumegirl.com/perfumes/fragrances/gucci/flora-by-gucci/"
  ]
 },
 {
  "nombre": "Nomade Absolu",
  "marca": "Chloé",
  "clave": "nomade absolu chloe",
  "concentracion": "PARFUM",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Ciruela mirabel",
    "normalizado": "ciruela mirabel",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Davana",
    "normalizado": "davana",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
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
   "chipre",
   "afrutado",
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
  "resumen": "Chipre afrutado con la mirabel casi licorosa. La davana acentúa ese lado de fruta madura y el musgo con sándalo lo asienta con elegancia. Más cálido y profundo que Nomade, muy de otoño.",
  "fuentes": [
   "https://www.escentual.com/chloenomade011/",
   "https://www.parfumo.com/Perfumes/Chloe/nomade-absolu-de-parfum",
   "https://scentverdict.com/perfume/chloe-nomade-absolu-de-parfum"
  ]
 },
 {
  "nombre": "Nomade Nuit d'Égypte",
  "marca": "Chloé",
  "clave": "nomade nuit d'egypte chloe",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Retama",
    "normalizado": "retama",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Cipriol",
    "normalizado": "cipriol",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
    "nivel": "SALIDA",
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
   }
  ],
  "familias": [
   "oriental",
   "calido-especiado",
   "resinoso",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Inspirado en el kyphi, el incienso del antiguo Egipto. La mirra, la canela y el jengibre envuelven un azahar cálido, y la vainilla suaviza las resinas. Místico y especiado, lejos del Chloé más primaveral.",
  "fuentes": [
   "https://www.chloe.com/en-bg/p/fragrances/eau-de-parfum/CHCA50186025.html",
   "https://www.sephora.co.uk/p/chloe-nomade-nuit-d-egypte-for-her-eau-de-parfum",
   "https://nstperfume.com/2024/01/04/chloe-nomade-nuit-degypte-new-perfume/"
  ]
 },
 {
  "nombre": "All of Me",
  "marca": "Narciso Rodriguez",
  "clave": "all of me narciso rodriguez",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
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
  "resumen": "Rosa y geranio sobre el almizcle de la casa. La magnolia le da un inicio cremoso y claro, y el sándalo lo deja sedoso. Limpio, moderno y sin estridencias, apto para cualquier día.",
  "fuentes": [
   "https://www.nordstrom.com/s/narciso-rodriguez-all-of-me-eau-de-parfum/7536123",
   "https://www.lookfantastic.com/p/narciso-rodriguez-all-of-me-eau-de-parfum-90ml/14869502/",
   "https://nstperfume.com/2023/07/31/narciso-rodriguez-all-of-me-new-fragrance/"
  ]
 },
 {
  "nombre": "For Her Pure Musc",
  "marca": "Narciso Rodriguez",
  "clave": "for her pure musc narciso rodriguez",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "almizclado",
   "floral",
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
  "resumen": "El almizcle de For Her a solas, envuelto en flores blancas. El jazmín y el azahar lo iluminan y el cashmeran le da un tacto de jersey suave. Huele a piel limpia y se combina con todo.",
  "fuentes": [
   "https://www.theperfumeshop.com/ie/narciso-rodriguez/for-her-pure-musc/eau-de-parfum-for-her/p/12750EDPJU",
   "https://www.macys.com/shop/product/narciso-rodriguez-for-her-pure-musc-eau-de-parfum-3.3-oz.?ID=7771658",
   "https://johnlewis.com/narciso-rodriguez-for-her-pure-musc-eau-de-parfum/p3910329"
  ]
 },
 {
  "nombre": "Narciso Rouge",
  "marca": "Narciso Rodriguez",
  "clave": "narciso rouge narciso rodriguez",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "almizclado",
   "amaderado",
   "atalcado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Rosa roja e iris apretados contra un almizcle cálido. La tonka añade dulzor justo y el cedro con vetiver lo seca. El Narciso más seductor, compacto y muy de noche.",
  "fuentes": [
   "https://www.johnlewis.com/narciso-rodriguez-narciso-eau-de-parfum-rouge/p3487291?size=30ml",
   "https://lookfantastic.com/p/narciso-rodriguez-narciso-rouge-eau-de-parfum-50ml/12127914",
   "https://wantedonline.co.za/fashion-and-grooming/2018-09-12-the-new-floral-and-woody-narciso-rodriguez-fragrance-is-subli"
  ]
 },
 {
  "nombre": "Loulou",
  "marca": "Cacharel",
  "clave": "loulou cacharel",
  "concentracion": "EDP",
  "anio": 1987,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Casia",
    "normalizado": "casia",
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
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Anís",
    "normalizado": "anis",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
    "nivel": "SALIDA",
    "orden": 7
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Caléndula",
    "normalizado": "calendula",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 18
   }
  ],
  "familias": [
   "oriental",
   "floral",
   "atalcado",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oriental floral de los ochenta, dulce, empolvado y sin complejos. Ciruela, anís y canela abren paso a un heliotropo cremoso, y el incienso con vainilla deja una estela larguísima. Pura nostalgia para muchas.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Cacharel/Loulou_Eau_de_Parfum",
   "https://en.parfumdreams.de/Cacharel/Womens-fragrances/Lou-Lou/Eau-de-Parfum-Spray/index_18471.aspx",
   "https://cleopatrasboudoir.blogspot.com/2013/12/lou-lou-by-cacharel-c1987.html"
  ]
 },
 {
  "nombre": "Nina Rouge",
  "marca": "Nina Ricci",
  "clave": "nina rouge nina ricci",
  "concentracion": "EDT",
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
    "nombre": "Flor de jengibre",
    "normalizado": "flor de jengibre",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "gourmand",
   "afrutado",
   "floral",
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
  "resumen": "Frambuesa ácida y caramelo dentro de la manzana roja. La gardenia y la flor de jengibre le dan un corazón luminoso, y la vainilla la termina golosa. Alegre, juvenil y sin complicaciones.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Nina_Ricci/nina-rouge",
   "https://www.tendance-parfums.com/en/nina-rouge-eau-de-toilette-nina-ricci.html",
   "https://www.perfumesclub.co.uk/en/nina-ricci/nina-rouge-eau-de-toilette-spray/p_49426/"
  ]
 },
 {
  "nombre": "Nina Le Parfum",
  "marca": "Nina Ricci",
  "clave": "nina le parfum nina ricci",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "ambar",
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
  "resumen": "La manzana de Nina, crecida y vestida de flores blancas. La tuberosa y la gardenia ganan peso, y la madera ambarada con vainilla sustituye al azúcar de siempre. Más adulta y duradera que el EDT.",
  "fuentes": [
   "https://www.fragrancenet.com/perfume/nina-ricci/nina-le-parfum/eau-de-parfum",
   "https://en.parfumdreams.de/Nina-Ricci/Womens-fragrances/Nina/Eau-de-Parfum-Spray/index_145211.aspx",
   "https://www.ninaricci.com/fragrance/product/nina-le-parfum"
  ]
 },
 {
  "nombre": "Eau de Rochas Homme",
  "marca": "Rochas",
  "clave": "eau de rochas homme rochas",
  "concentracion": "EDT",
  "anio": 1993,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 13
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
   "DIA"
  ],
  "resumen": "Limón, mandarina y albahaca, frescos como agua de manantial. El corazón floral apenas se nota y el vetiver con cedro lo deja limpio y seco. Un clásico del verano español para después de la ducha.",
  "fuentes": [
   "https://www.notino.co.uk/rochas/eau-de-rochas-homme-eau-de-toilette-for-men/",
   "https://scentverdict.com/perfume/rochas-eau-de-rochas-homme-eau-de-toilette"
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
