-- Catalogo precargado: lote-043 (45 fichas).
-- Generado con `npm run catalogo -- lote-043` a partir de datos/catalogo/lote-043.json.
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
  "nombre": "Her",
  "marca": "Burberry",
  "clave": "her burberry",
  "concentracion": "EDT",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Madreselva",
    "normalizado": "madreselva",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
  "resumen": "Her en clave ligera: pera verde y fresa con un ramo de peonía y madreselva. Pierde el lado de mermelada del agua de perfume y gana frescura. Ideal para el día y el buen tiempo.",
  "fuentes": [
   "https://www.ulta.com/p/her-eau-de-toilette-pimprod2030315?sku=2591343",
   "https://www.dillards.com/p/burberry-her-eau-de-toilette/514181747",
   "https://www.escentual.com/burberry/her/burberryher010/"
  ]
 },
 {
  "nombre": "Legend Night",
  "marca": "Montblanc",
  "clave": "legend night montblanc",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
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
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "aromatico",
   "amaderado",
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
  "resumen": "La cara nocturna de Legend combina cardamomo y menta con manzana y lavanda. La vainilla y el pachulí lo oscurecen con suavidad. Dulzor medido y carácter clásico.",
  "fuentes": [
   "https://www.montblanc.com/en-us/legend.html",
   "https://www.tendance-parfums.com/en/legend-night-eau-de-parfum-montblanc.html",
   "https://eu.lookfantastic.com/p/montblanc-legend-night-eau-de-parfum-spray-50ml/11986322/"
  ]
 },
 {
  "nombre": "Wanted by Night",
  "marca": "Azzaro",
  "clave": "wanted by night azzaro",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Comino",
    "normalizado": "comino",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "calido-especiado",
   "amaderado",
   "tabaco",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Canela y mandarina calientes que enseguida se envuelven en incienso y tabaco. El cedro domina el centro y la vainilla suaviza el final. Seductor, denso y de noche invernal.",
  "fuentes": [
   "https://www.notino.co.uk/azzaro/wanted-by-night-eau-de-parfum-for-men/",
   "https://www.ozhairandbeauty.com/products/azzaro-wanted-by-night-edp-100ml-1",
   "https://www.venbafragrance.com/collections/men/products/azzaro-wanted-by-night-edp"
  ]
 },
 {
  "nombre": "Her Intense",
  "marca": "Burberry",
  "clave": "her intense burberry",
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
    "nombre": "Cereza",
    "normalizado": "cereza",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "afrutado",
   "dulce",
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
  "resumen": "La mermelada de Her se oscurece con mora y cereza. El jazmín y la violeta dan paso a un benjuí resinoso y a un cedro que le resta azúcar. Más hondo que el original y mejor con frío.",
  "fuentes": [
   "https://www.lookfantastic.com/p/burberry-her-intense-eau-de-parfum-50ml/12586214/",
   "https://www.notino.co.uk/burberry/her-intense-eau-de-parfum-for-women"
  ]
 },
 {
  "nombre": "Her Blossom",
  "marca": "Burberry",
  "clave": "her blossom burberry",
  "concentracion": "EDT",
  "anio": 2019,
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
    "nombre": "Flor de ciruelo",
    "normalizado": "flor de ciruelo",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "almizclado",
   "citrico",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Her cambia las bayas por flor de ciruelo y peonía. La mandarina la abre con alegría y el sándalo con almizcle la deja suave sobre la piel. Primaveral y discreta.",
  "fuentes": [
   "https://johnlewis.com/burberry-her-blossom-eau-de-toilette/p4125739",
   "https://www.lookfantastic.com/p/burberry-her-blossom-eau-de-toilette-50ml/12586211",
   "https://www.tendance-parfums.com/en/burberry-her-blossom.html"
  ]
 },
 {
  "nombre": "Her London Dream",
  "marca": "Burberry",
  "clave": "her london dream burberry",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "floral",
   "citrico",
   "almizclado",
   "fresco-especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Limón maduro y jengibre animan un ramo limpio de rosa y peonía. El almizcle domina el final, con un ámbar apenas tibio. La Her menos golosa, buena para la oficina.",
  "fuentes": [
   "https://www.lookfantastic.com/p/burberry-her-london-dream-eau-de-parfum-50ml/12586217",
   "https://www.johnlewis.com/burberry-her-london-dream-eau-de-parfum/p5091995?size=30ml",
   "https://www.parfumo.com/Perfumes/Burberry/her-london-dream-eau-de-parfum"
  ]
 },
 {
  "nombre": "Goddess",
  "marca": "Burberry",
  "clave": "goddess burberry",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "ambar",
   "dulce",
   "cuero",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La Goddess más densa suma frambuesa a la lavanda y mantiene la vainilla en el centro. Un acorde de ante le pone textura al fondo y la aleja del postre. Para noches de frío.",
  "fuentes": [
   "https://www.nasdaq.com/press-release/introducing-burberry-goddess-parfum-new-chapter-fragrance-intensity-2025-07-28",
   "https://www.gtrmag.com/blog/a-new-chapter-of-fragrance-intensity-coty-travel-retail-introduces-burberry-goddess-parfum"
  ]
 },
 {
  "nombre": "My Burberry Blush",
  "marca": "Burberry",
  "clave": "my burberry blush burberry",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Granada",
    "normalizado": "granada",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Glicinia",
    "normalizado": "glicinia",
    "nivel": "FONDO",
    "orden": 6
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
  "resumen": "Granada escarchada y limón sobre rosa y manzana crujiente. El jazmín y la glicinia cierran sin apenas peso. Es la My Burberry más risueña, de media tarde soleada.",
  "fuentes": [
   "https://www.dillards.com/p/burberry-my-burberry-blush-eau-de-parfum-spray/507346818",
   "https://www.sephora.co.uk/p/BURBERRY-My-Burberry-Blush-Eau-De-Parfum-50ml?curr=GBP",
   "https://johnlewis.com/burberry-my-burberry-blush-eau-de-parfum/p3272949"
  ]
 },
 {
  "nombre": "My Burberry Black",
  "marca": "Burberry",
  "clave": "my burberry black burberry",
  "concentracion": "PARFUM",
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
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "ambar",
   "floral",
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
  "resumen": "Jazmín solar, rosa confitada y néctar de melocotón sobre un ámbar espeso. El pachulí le da sombra y permanencia. La versión nocturna y rotunda de My Burberry.",
  "fuentes": [
   "https://johnlewis.com/burberry-my-burberry-black-parfum/p2941261",
   "https://int.burberry.com/my-burberry-black-parfum-50ml-p40115501",
   "https://www.parfumo.com/Perfumes/Burberry/My_Burberry_Black"
  ]
 },
 {
  "nombre": "London for Women",
  "marca": "Burberry",
  "clave": "london for women burberry",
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
    "nombre": "Madreselva",
    "normalizado": "madreselva",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Tiaré",
    "normalizado": "tiare",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Clementina",
    "normalizado": "clementina",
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
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 9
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
  "resumen": "Un ramo clásico de madreselva, rosa y jazmín con el brillo de la mandarina. El tiaré lo vuelve más cremoso y el pachulí queda de fondo, muy contenido. Pulcro y femenino.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Burberry/Burberry_London_Women",
   "https://nstperfume.com/2006/01/18/burberry-london-for-women-new-fragrance/",
   "https://www.fragrancenet.com/perfume/burberry/burberry-london/eau-de-parfum"
  ]
 },
 {
  "nombre": "Touch for Women",
  "marca": "Burberry",
  "clave": "touch for women burberry",
  "concentracion": "EDP",
  "anio": 2000,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Mora",
    "normalizado": "mora",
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
    "nombre": "Azucena",
    "normalizado": "azucena",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   "afrutado",
   "atalcado",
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
  "resumen": "Frutas rojas y melocotón mezclados con flores blancas de tacto suave. El cedro y la vainilla lo vuelven cálido, casi de jersey de lana. Un básico cómodo que sigue a la venta desde 2000.",
  "fuentes": [
   "https://theperfumeshop.com/burberry/burberry-touch-for-women/eau-de-parfum-spray/p/18850EDPJU",
   "https://www.parfumo.com/Parfums/Burberry/Touch_for_Women"
  ]
 },
 {
  "nombre": "Body",
  "marca": "Burberry",
  "clave": "body burberry",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Absenta",
    "normalizado": "absenta",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   "atalcado",
   "ambar",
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
  "resumen": "Melocotón y fresia con un trazo verde de absenta. Después llega una rosa empolvada con iris, apoyada en sándalo y cachemira. Suave, envolvente y fácil de llevar todo el día.",
  "fuentes": [
   "https://osmoz.com/perfumes/burberry/1478/burberry-body",
   "https://perfumania.com/products/burberry-body-women-eau-de-parfum-spray",
   "https://nstperfume.com/2011/08/12/burberry-body-new-fragrance"
  ]
 },
 {
  "nombre": "Legend Elixir",
  "marca": "Montblanc",
  "clave": "legend elixir montblanc",
  "concentracion": "PARFUM",
  "anio": 2026,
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Pomarose",
    "normalizado": "pomarose",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "ambar",
   "atalcado",
   "aromatico",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El primer Legend en concentración de parfum gira en torno al iris y la vainilla. La lavanda conserva el parentesco y las resinas de jara y benjuí le dan espesor. Elegante y nocturno.",
  "fuentes": [
   "https://escentual.com/blogs/editorial/which-montblanc-legend-is-for-you",
   "https://www.sephora.fr/p/legend-elixir---parfum-P1000213040.html",
   "https://nstperfume.com/2026/03/14/montblanc-legend-elixir-new-fragrance/"
  ]
 },
 {
  "nombre": "Signature Absolue",
  "marca": "Montblanc",
  "clave": "signature absolue montblanc",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Frangipani",
    "normalizado": "frangipani",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
  "resumen": "Signature se vuelve más solar y opulenta con ylang-ylang, tuberosa y frangipani. La pera y la mandarina la aligeran al salir y el haba tonka la redondea. Flores blancas para lucir.",
  "fuentes": [
   "https://www.lookfantastic.com/p/montblanc-signature-absolue-eau-de-parfum-90ml/14609051",
   "https://www.montblanc.com/en-gb/montblanc-signature-absolue-eau-de-parfum-90-ml-MB129775.html",
   "https://www.theperfumeshop.com/montblanc/signature-absolue/eau-de-parfum-spray/p/35120EDPJU"
  ]
 },
 {
  "nombre": "Wanted",
  "marca": "Azzaro",
  "clave": "wanted azzaro",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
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
  "resumen": "Tres trazos bastan: enebro con aire de ginebra, salvia y un vetiver seco. Deja a un lado el limón y el jengibre del agua de tocador para ir directo a la madera. Sobrio y versátil.",
  "fuentes": [
   "https://en.parfumdreams.de/Azzaro/Mens-fragrances/Wanted/Eau-de-Parfum-Spray/index_120968.aspx",
   "https://www.sephora.com/product/azzaro-wanted-eau-de-parfum-P510387",
   "https://perfumeforever.com/products/wanted-eau-de-parfum-21443"
  ]
 },
 {
  "nombre": "Chrome",
  "marca": "Azzaro",
  "clave": "chrome azzaro",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Pino",
    "normalizado": "pino",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "aromatico",
   "fresco",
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
  "resumen": "Chrome con otro esqueleto: mandarina verde, lavanda y un acorde de pino. Mantiene la limpieza metálica de la casa, pero con más cuerpo y un punto de bosque. De diario.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Azzaro/chrome-eau-de-parfum",
   "https://en.parfumdreams.de/Azzaro/Mens-fragrances/Chrome/Eau-de-Parfum-Spray/index_109697.aspx",
   "https://www.notino.co.uk/azzaro/chrome-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "Spicebomb Metallic Musk",
  "marca": "Viktor&Rolf",
  "clave": "spicebomb metallic musk viktor&rolf",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "almizclado",
   "especiado",
   "cuero",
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
  "resumen": "La granada se enfría: aldehídos y pimienta negra dan un arranque casi de metal. La canela recuerda al original, pero el almizcle y el cuero claro mandan. Limpio con filo.",
  "fuentes": [
   "https://www.viktor-rolf.com/products/spicebomb-metallic-musk-eau-de-parfum-90ml",
   "https://www.sephora.co.uk/p/viktor-rolf-spicebomb-metallic-musk-eau-de-parfum",
   "https://nstperfume.com/2025/05/10/viktor-rolf-spicebomb-metallic-musk-new-fragrance/"
  ]
 },
 {
  "nombre": "Flowerbomb Tiger Lily",
  "marca": "Viktor&Rolf",
  "clave": "flowerbomb tiger lily viktor&rolf",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Lirio",
    "normalizado": "lirio",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Mango",
    "normalizado": "mango",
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
   "afrutado",
   "dulce",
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
  "resumen": "Flowerbomb se va de vacaciones con leche de coco, mango y lirio tigre. El jazmín mantiene el ramo de la casa y el benjuí lo deja cremoso. Tropical y dulce, sin llegar a empalagar.",
  "fuentes": [
   "https://dillards.com/p/viktor--rolf-flowerbomb-tiger-lily-eau-de-parfum/518117216",
   "https://us.viktor-rolf.com/flowerbomb/flowerbomb-tiger-lily-eau-de-parfum-VKR_321.html",
   "https://Johnlewis.com/viktor-rolf-flowerbomb-tiger-lily-eau-de-parfum/p111430715"
  ]
 },
 {
  "nombre": "Good Fortune Elixir Intense",
  "marca": "Viktor&Rolf",
  "clave": "good fortune elixir intense viktor&rolf",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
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
   "oriental",
   "floral",
   "ambar",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Good Fortune en clave mística: abre con incienso en vez de hinojo. El jazmín queda envuelto en humo y la vainilla con sándalo lo endulza al final. Intenso, para la noche.",
  "fuentes": [
   "https://us.viktor-rolf.com/fragrance/good-fortune-elixir-intense-eau-de-parfum-VKR_269.html",
   "https://en.parfumdreams.de/Viktor-Rolf/Womens-fragrances/Good-Fortune/Eau-de-Parfum-Spray-Intense/index_123277.aspx",
   "https://www.tendance-parfums.com/en/good-fortune-elixir-intense-vikotr-rolf.html"
  ]
 },
 {
  "nombre": "L'Eau d'Issey Pivoine",
  "marca": "Issey Miyake",
  "clave": "l'eau d'issey pivoine issey miyake",
  "concentracion": "EDT",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
  "resumen": "La peonía sustituye al loto en esta lectura afrutada de L’Eau d’Issey. Pera jugosa y frambuesa blanca le dan color, y el cedro la mantiene limpia. Ligera y luminosa.",
  "fuentes": [
   "https://theperfumeshop.com/issey-miyake/leau-dissey-pivoine/eau-de-toilette-spray/p/240015EDTJU",
   "https://nstperfume.com/2023/02/01/issey-miyake-leau-dissey-pivoine-leau-dissey-pour-homme-vetiver-new-fragrances/",
   "https://en.parfumdreams.de/Issey-Miyake/Womens-fragrances/LEau-dIssey/Eau-de-Toilette-Spray-Intense/index_121289.aspx"
  ]
 },
 {
  "nombre": "L'Eau d'Issey pour Homme Eau & Cèdre",
  "marca": "Issey Miyake",
  "clave": "l'eau d'issey pour homme eau & cedre issey miyake",
  "concentracion": "EDT",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
    "nivel": "CORAZON",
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
   "amaderado",
   "marino",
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
  "resumen": "Agua y madera en equilibrio: cardamomo frío, un corazón acuático y cedro de corte seco. El vetiver y el pachulí lo alargan sin oscurecerlo. Prescinde del yuzu del clásico y resulta más boscoso.",
  "fuentes": [
   "https://www.scento.com/perfumes/leau-dissey-pour-homme-eau-cedre-issey-miyake.md",
   "https://www.edgars.co.za/l-eau-d-issey-pour-homme-eau-cedre-c2885870"
  ]
 },
 {
  "nombre": "Le Sel d'Issey",
  "marca": "Issey Miyake",
  "clave": "le sel d'issey issey miyake",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Algas",
    "normalizado": "algas",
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
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "marino",
   "amaderado",
   "ambar",
   "mineral"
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
  "resumen": "La sal del agua de tocador se junta aquí con incienso y ámbar. Las algas y el vetiver siguen oliendo a costa, pero el fondo es más cálido y persistente. Un marino para cuando cae el sol.",
  "fuentes": [
   "https://www.dillards.com/p/issey-miyake-le-sel-dissey-eau-de-parfum/521616263",
   "https://www.isseymiyakeparfums.com/en/issey-miyake-le-sel-d-issey-eau-de-parfum-LE_SEL_EAU_DE_PARFUM.html",
   "https://eu.isseymiyake.com/blogs/news/18078"
  ]
 },
 {
  "nombre": "Aqva pour Homme Marine",
  "marca": "Bvlgari",
  "clave": "aqva pour homme marine bvlgari",
  "concentracion": "EDT",
  "anio": 2008,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Posidonia",
    "normalizado": "posidonia",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "marino",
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
  "resumen": "Más chispeante que Aqva, con pomelo y neroli delante de la posidonia. El romero le da aire de costa mediterránea y el cedro blanco lo seca. De playa y de camisa de lino.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/Bvlgari/Aqva_pour_Homme_Marine_Eau_de_Toilette",
   "https://perfumania.com/products/bvlgari-aqva-marine-mens-eau-de-toilette-spray"
  ]
 },
 {
  "nombre": "Goldea The Roman Night",
  "marca": "Bvlgari",
  "clave": "goldea the roman night bvlgari",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Mora",
    "normalizado": "mora",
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
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "chipre",
   "floral",
   "almizclado",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Mora y pimienta negra abren una noche romana de jazmín y tuberosa. El almizcle oscuro, el pachulí y el musgo le dan un fondo de chipre moderno. Sensual y con empaque.",
  "fuentes": [
   "https://www.fragrancex.com/products/bvlgari/bvlgari-goldea-the-roman-night-perfume",
   "https://www.parfumo.com/Perfumes/Bvlgari/Goldea_The_Roman_Night",
   "https://scentverdict.com/perfume/bvlgari-goldea-the-roman-night-eau-de-parfum"
  ]
 },
 {
  "nombre": "Eau Parfumée au Thé Vert",
  "marca": "Bvlgari",
  "clave": "eau parfumee au the vert bvlgari",
  "concentracion": "EDC",
  "anio": 1992,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pimienta verde",
    "normalizado": "pimienta verde",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Cera de abeja",
    "normalizado": "cera de abeja",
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
   "fresco",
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
  "resumen": "El perfume que puso de moda el té verde. Bergamota nítida, té con una pizca de cardamomo y un final casi imperceptible de cera y haba tonka. Sereno, unisex y perfecto con calor.",
  "fuentes": [
   "https://theperfumegirl.com/perfumes/fragrances/bulgari/bvlgari-eau-parfumee-au-the-vert/",
   "https://www.parfumo.com/Perfumes/Bvlgari/eau-parfumee-au-the-vert-eau-de-cologne",
   "https://www.bulgari.com/en-us/fragrances/eau-parfumee"
  ]
 },
 {
  "nombre": "Gold Fresh Couture",
  "marca": "Moschino",
  "clave": "gold fresh couture moschino",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "afrutado",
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
  "resumen": "El limpiacristales dorado es el más dulce de la serie: pera, melocotón y ruibarbo bien maduros. Las flores blancas dan paso a pachulí, sándalo y vainilla. Alegre, con más fondo que el azul.",
  "fuentes": [
   "https://escentual.com/products/moschino-gold-fresh-couture-eau-de-parfum-spray",
   "https://www.theperfumeshop.com/moschino/gold-fresh-couture/eau-de-parfum-spray/p/12540EDPJU",
   "https://www.perfume.com/moschino/moschino-fresh-gold-couture/women-perfume"
  ]
 },
 {
  "nombre": "Pink Fresh Couture",
  "marca": "Moschino",
  "clave": "pink fresh couture moschino",
  "concentracion": "EDT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Granada",
    "normalizado": "granada",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Jacinto",
    "normalizado": "jacinto",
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
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 8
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
  "resumen": "Pomelo rosa y grosella ácida con flores igual de rosas: jacinto y rosa silvestre. La granada le da jugo y el ambroxán lo deja con olor a limpio. Juguetón y veraniego.",
  "fuentes": [
   "https://escentual.com/products/moschino-pink-fresh-couture-eau-de-toilette-spray",
   "https://www.theperfumegirl.com/perfumes/fragrances/moschino/pink-fresh-couture",
   "https://www.theperfumeshop.com/moschino/pink-fresh-couture/eau-de-toilette-spray/p/12820EDTJU"
  ]
 },
 {
  "nombre": "Toy Boy 2",
  "marca": "Moschino",
  "clave": "toy boy 2 moschino",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "especiado",
   "amaderado",
   "oriental",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El osito cambia la rosa especiada por azafrán, jengibre y café. El cedro lo sostiene y la mirra con jara lo deja resinoso y algo ahumado. Más oscuro que el primero.",
  "fuentes": [
   "https://www.theperfumeshop.com/moschino/toy-boy-2/eau-de-parfum-spray/p/64970EDPJU"
  ]
 },
 {
  "nombre": "Bad",
  "marca": "Diesel",
  "clave": "bad diesel",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Caviar",
    "normalizado": "caviar",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "tabaco",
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
  "resumen": "Lavanda y cardamomo contra un acorde salado de caviar que es su seña de identidad. El iris lo suaviza y el tabaco con haba tonka lo vuelve cálido. Canalla, pero muy ponible.",
  "fuentes": [
   "https://shop.diesel.com/en/bad/bad-75ml-black/PL040400PRO01.html",
   "https://www.johnlewis.com/diesel-bad-eau-de-toilette/p5398027",
   "https://www.escentual.com/blog/2016/08/31/diesel-bad/"
  ]
 },
 {
  "nombre": "Only the Brave Tattoo",
  "marca": "Diesel",
  "clave": "only the brave tattoo diesel",
  "concentracion": "EDT",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "especiado",
   "ambar",
   "tabaco",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Manzana crujiente con salvia y pimienta, y debajo tabaco y benjuí. Es más dulce y especiado que Only the Brave, con un ámbar amaderado que dura. Juvenil, para salir en otoño.",
  "fuentes": [
   "https://johnlewis.com/diesel-only-the-brave-tattoo-eau-de-toilette/p334816",
   "https://www.theperfumeshop.com/diesel/only-the-brave-tattoo/eau-de-toilette-spray/p/67560EDTJU",
   "https://escentual.com/products/diesel-only-the-brave-tattoo-eau-de-toilette-spray"
  ]
 },
 {
  "nombre": "Icon pour Homme",
  "marca": "Dsquared2",
  "clave": "icon pour homme dsquared2",
  "concentracion": "EDP",
  "anio": 2024,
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Tulipán",
    "normalizado": "tulipan",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "aromatico",
   "amaderado",
   "citrico",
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
  "resumen": "Naranja sanguina y jengibre sobre un corazón de lavanda, salvia y geranio. El pachulí y el cedro le dan un final amaderado y firme. Un aromático moderno que sirve para casi todo.",
  "fuentes": [
   "https://lyko.com/en/dsquared2/dsquared2-icon-pour-homme-eau-de-parfum-50-ml",
   "https://www.ferwer.com/product/16226",
   "https://www.parfumo.com/Perfumes/Dsquared/icon-pour-homme"
  ]
 },
 {
  "nombre": "Original Wood",
  "marca": "Dsquared2",
  "clave": "original wood dsquared2",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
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
    "nombre": "Abeto",
    "normalizado": "abeto",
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
   "amaderado",
   "verde",
   "aromatico",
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
  "resumen": "Un bosque húmedo de violeta verde, cedro, vetiver y abeto. El cardamomo le da chispa y el ámbar con pachulí, algo de calor. Retoma la idea de He Wood con mayor densidad.",
  "fuentes": [
   "https://escentual.com/products/dsquared2-original-wood-eau-de-parfum",
   "https://www.parfumo.com/Perfumes/Dsquared/original-wood",
   "https://goldapple.qa/19000250718-original-wood"
  ]
 },
 {
  "nombre": "Kenzo Homme",
  "marca": "Kenzo",
  "clave": "kenzo homme kenzo",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "marino",
   "cuero",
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
  "resumen": "El mar de Kenzo Homme, esta vez con tormenta: acorde marino, cuero y pachulí. Tiene un lado ahumado y especiado que lo aleja del típico azul de verano. Con personalidad.",
  "fuentes": [
   "https://theperfumeshop.com/kenzo/homme/eau-de-parfum-spray/p/71001EDPJU",
   "https://escentual.com/products/kenzo-homme-eau-de-parfum-spray",
   "https://www.parfumo.com/Parfums/Kenzo/kenzo-homme-2022-eau-de-parfum"
  ]
 },
 {
  "nombre": "Flower Ikebana Mimosa",
  "marca": "Kenzo",
  "clave": "flower ikebana mimosa kenzo",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Kumquat",
    "normalizado": "kumquat",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Sésamo",
    "normalizado": "sesamo",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Hinoki",
    "normalizado": "hinoki",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "floral",
   "atalcado",
   "amaderado",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Mimosa empolvada con una ralladura de kumquat y un curioso toque tostado de sésamo. La madera de hinoki la cierra seca y limpia. Una Flower distinta, de sol de invierno.",
  "fuentes": [
   "https://escentual.com/products/kenzo-flower-by-kenzo-ikebana-mimosa-eau-de-parfum-spray",
   "https://nstperfume.com/2024/02/29/kenzo-flower-ikebana-mimosa-new-perfume",
   "https://www.parfumo.com/Perfumes/Kenzo/flower-ikebana-mimosa-by-kenzo"
  ]
 },
 {
  "nombre": "Alien Extraintense",
  "marca": "Mugler",
  "clave": "alien extraintense mugler",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "floral",
   "ambar",
   "amaderado",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El jazmín de Alien crece con tuberosa y una vainilla abundante. El petit grain pone un amargor verde al principio y el cashmeran mantiene la estela de la casa. Para quien quería aún más.",
  "fuentes": [
   "https://www.ulta.com/p/alien-extraintense-eau-de-parfum-intense-pimprod2050271?sku=2634555",
   "https://www.mugler.com/fragrance/womens-fragrances/alien/alien-extraintense-eau-de-parfum/M020604363.html",
   "https://nstperfume.com/2025/01/17/mugler-alien-extraintense-new-perfume/"
  ]
 },
 {
  "nombre": "A*Men Fantasm",
  "marca": "Mugler",
  "clave": "a*men fantasm mugler",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Chocolate negro",
    "normalizado": "chocolate negro",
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
   "gourmand",
   "amaderado",
   "especiado",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Relee A*Men a través del chocolate negro, menos dulce que el caramelo original. La salvia lo airea y el pachulí lo deja terroso. Goloso y masculino, de noche y con frío.",
  "fuentes": [
   "https://mugler.com/fragrance/mens-fragrances/a-men/a-men-fantasm/M020604345.html",
   "https://www.nordstrom.com/s/a-men-fantasm-eau-de-parfum/7998255",
   "https://nstperfume.com/2024/05/22/mugler-amen-fantasm-new-fragrance/"
  ]
 },
 {
  "nombre": "All of Me Intense",
  "marca": "Narciso Rodriguez",
  "clave": "all of me intense narciso rodriguez",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
   }
  ],
  "familias": [
   "floral",
   "almizclado",
   "atalcado",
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
  "resumen": "Cambia la magnolia de All of Me por iris negro y jazmín. La rosa sigue en el centro, ahora con tuberosa, y la vainilla da calor al almizcle. Más envolvente y de tarde.",
  "fuentes": [
   "https://www.lookfantastic.com/p/narciso-rodriguez-all-of-me-eau-de-parfum-intense-90ml/15368023",
   "https://escentual.com/blogs/editorial/narciso-rodriguez-all-of-me-eau-de-parfum-intense-review",
   "https://www.tendance-parfums.com/en/all-of-me-intense-eau-de-parfum-narciso-rodriguez.html"
  ]
 },
 {
  "nombre": "For Her Musc Nude",
  "marca": "Narciso Rodriguez",
  "clave": "for her musc nude narciso rodriguez",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Notas florales",
    "normalizado": "notas florales",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "almizclado",
   "floral",
   "amaderado",
   "atalcado"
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
  "resumen": "El almizcle de la casa con efecto piel, junto a rosa y azahar. La pimienta rosa apenas asoma y el haba tonka con cashmeran lo vuelve mullido. Íntimo y muy fácil de llevar.",
  "fuentes": [
   "https://dillards.com/p/narciso-rodriguez-for-her-musc-nude-eau-de-parfum/518192756",
   "https://www.woolworths.co.za/prod/_/A-508127154",
   "https://www.tendance-parfums.com/en/for-her-musc-nude-narciso-rodriguez.html"
  ]
 },
 {
  "nombre": "For Her Intense",
  "marca": "Narciso Rodriguez",
  "clave": "for her intense narciso rodriguez",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "almizclado",
   "floral",
   "afrutado",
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
  "resumen": "El melocotón y el almizcle de For Her, con flores blancas solares y más vainilla. El vetiver evita que se ponga demasiado dulce. Una vuelta cálida a un clásico moderno.",
  "fuentes": [
   "https://www.lookfantastic.com/p/narciso-rodriguez-for-her-eau-de-parfum-intense-50ml/15979886/",
   "https://en.parfumdreams.de/Narciso-Rodriguez/Womens-fragrances/for-her/Eau-de-Parfum-Spray-Intense/index_135726.aspx",
   "https://www.theperfumeshop.com/narciso-rodriguez/for-her-intense/eau-de-parfum-spray/p/12860EDPJU"
  ]
 },
 {
  "nombre": "For Him Vetiver Musc",
  "marca": "Narciso Rodriguez",
  "clave": "for him vetiver musc narciso rodriguez",
  "concentracion": "EDT",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Algas",
    "normalizado": "algas",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "amaderado",
   "almizclado",
   "aromatico",
   "especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Vetiver limpio con almizcle, cardamomo y ciprés. Un matiz de alga roja le da un punto salino poco habitual y el cedro lo ordena. Discreto, elegante y de oficina.",
  "fuentes": [
   "https://theperfumeshop.com/narciso-rodriguez/for-him-vetiver-musc/eau-de-toilette-spray/p/72930EDTJU",
   "https://www.tendance-parfums.com/en/for-him-vetiver-musc.html",
   "https://thebay.com/product/narciso-rodriguez-for-him-vetiver-musc-eau-de-toilette-0600093642522.html"
  ]
 },
 {
  "nombre": "Yes I Am Glorious",
  "marca": "Cacharel",
  "clave": "yes i am glorious cacharel",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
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
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Melocotón, magnolia y un acorde de batido: la Yes I Am más clara. La mandarina lo aligera y la leche con vainilla deja un final cremoso. Dulce, juvenil y luminoso.",
  "fuentes": [
   "https://www.galaxus.ch/en/s6/product/cacharel-fragrance-yes-i-am-glorious-eau-de-parfum-50-ml-fragrances-19821531",
   "https://nstperfume.com/2021/01/26/cacharel-yes-i-am-glorious-new-fragrance/",
   "https://makeupshop.nl/en/product/523806"
  ]
 },
 {
  "nombre": "Ricci Ricci",
  "marca": "Nina Ricci",
  "clave": "ricci ricci nina ricci",
  "concentracion": "EDP",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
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
    "nombre": "Reina de la noche",
    "normalizado": "reina de la noche",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "chipre",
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
  "resumen": "El ruibarbo le da un arranque ácido y con descaro a un corazón de rosa y tuberosa. El pachulí del fondo es limpio y el sándalo lo suaviza. Urbana, con más carácter que Nina.",
  "fuentes": [
   "https://www.tendance-parfums.com/ricci-ricci-edp.html",
   "https://www.maxaroma.com/fragrance/women/nina-ricci-ricci-ricci-for-women-edp-spray/pid/21226/5",
   "https://nstperfume.com/2009/06/11/ricci-ricci-by-nina-ricci-new-perfume/"
  ]
 },
 {
  "nombre": "Vénus",
  "marca": "Nina Ricci",
  "clave": "venus nina ricci",
  "concentracion": "EDP",
  "anio": 2024,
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "chipre",
   "floral",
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
  "resumen": "Magnolia de principio a fin, primero verde y luego cremosa con jazmín y leche de higo. El pachulí avainillado la convierte en un chipre floral suave. Femenina y pulida.",
  "fuentes": [
   "https://www.cosma-parfumeries.com/ir_en/nina-ricci-venus-de-nina-ricci-eau-de-parfum.html",
   "https://www.ninaricci.com/en-ww/fragrance/product/venus-de-nina-ricci-eau-de-parfum",
   "https://www.parfumo.com/Perfumes/Nina_Ricci/venus-eau-de-parfum"
  ]
 },
 {
  "nombre": "Byzance",
  "marca": "Rochas",
  "clave": "byzance rochas",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Maderas blancas",
    "normalizado": "maderas blancas",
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
   "atalcado",
   "ambar",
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
  "resumen": "La Byzance actual, relanzada en 2019, es más ligera que la de 1987. Pera y neroli llevan a una rosa con heliotropo empolvado, y la vainilla con almizcle la deja tersa. Amable y actual.",
  "fuentes": [
   "https://www.interparfumsinc.com/products/rochas-byzance",
   "https://www.sephora.es/p/byzance-rochas---eau-de-parfum-533361.html",
   "https://www.notino.co.uk/rochas/byzance2019-eau-de-parfum-for-women/"
  ]
 },
 {
  "nombre": "L'Homme Rochas",
  "marca": "Rochas",
  "clave": "l'homme rochas rochas",
  "concentracion": "EDT",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Naranja sanguina",
    "normalizado": "naranja sanguina",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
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
  "resumen": "Un fougère con piña y naranja sanguina que lo hacen más desenfadado. La albahaca y el enebro refrescan el centro, y el haba tonka con pachulí lo asienta. Buen comodín de diario.",
  "fuentes": [
   "https://www.notino.ie/-/pd/ROS01025",
   "https://www.promofarma.com/en/rochas-l-homme-eau-de-toilette-60ml/p-374473",
   "https://www.tendance-parfums.com/en/l-homme-eau-de-toilette-rochas.html"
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
