-- Catalogo precargado: lote-006 (33 fichas).
-- Generado con `npm run catalogo -- lote-006` a partir de datos/catalogo/lote-006.json.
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
  "nombre": "Luna Rossa Sport",
  "marca": "Prada",
  "clave": "luna rossa sport prada",
  "concentracion": "EDT",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "aromatico",
   "fresco-especiado",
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
  "resumen": "Arranca con un golpe chispeante de enebro y jengibre que enseguida se apoya en la lavanda. El fondo de vainilla y tonka lo vuelve suave y algo dulzón, más acogedor que deportivo. Funciona bien a diario y en noches informales de entretiempo.",
  "fuentes": [
   "https://perfumania.com/products/luna-rossa-sport-eau-de-toilette-spray-for-men-by-prada",
   "https://www.decantx.com/products/prada-luna-rossa-sport-eau-de-toilette-for-men",
   "https://basenotes.com/fragrances/luna-rossa-sport-by-prada.26145975"
  ]
 },
 {
  "nombre": "Legend",
  "marca": "Montblanc",
  "clave": "legend montblanc",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "aromatico",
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
  "resumen": "Versión más densa y redonda del Legend clásico: abre con bergamota y un matiz verde de hoja de violeta. El corazón floral con geranio y magnolia descansa sobre musgo y un cuero discreto. Es un masculino pulido y versátil, fácil de llevar a la oficina o a una cena.",
  "fuentes": [
   "https://www.montblanc.com/en-us/montblanc-legend-100-ml-MB127070.html",
   "https://escentual.com/products/montblanc-legend-eau-de-parfum-spray"
  ]
 },
 {
  "nombre": "Bentley for Men Intense",
  "marca": "Bentley",
  "clave": "bentley for men intense bentley",
  "concentracion": "EDP",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   }
  ],
  "familias": [
   "calido-especiado",
   "cuero",
   "amaderado",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un perfume oscuro y licoroso en el que el ron y la canela mandan durante las primeras horas. Después aparecen el cuero y el incienso, que le dan un secado ahumado y balsámico. Pide frío y noche; en calor resulta pesado.",
  "fuentes": [
   "https://www.fragrancex.com/products/bentley/bentley-intense-cologne",
   "https://theperfumeshopusa.com/products/bentley-intense-by-bentley-for-men",
   "https://www.silloria.com/en/perfumes/bentley/bentley-for-men-intense"
  ]
 },
 {
  "nombre": "Individuel",
  "marca": "Montblanc",
  "clave": "individuel montblanc",
  "concentracion": "EDT",
  "anio": 2003,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 7
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "SALIDA",
    "orden": 8
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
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
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 21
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Mezcla una salida aromática de lavanda y especias con un fondo dulce de vainilla, chocolate y frambuesa. El resultado es cálido y fácil de querer, con un punto afrutado bastante desenfadado. Rinde mejor con tiempo fresco.",
  "fuentes": [
   "https://perfumania.com/products/mont-blanc-individuel-mens-eau-de-toilette-spray",
   "https://beautyhouse.com/products/mont-blanc-individuel-eau-de-toilette-for-men",
   "https://www.notino.co.uk/mont-blanc/individuel-eau-de-toilette-for-men/"
  ]
 },
 {
  "nombre": "XS Excess",
  "marca": "Rabanne",
  "clave": "xs excess rabanne",
  "concentracion": "EDT",
  "anio": 1993,
  "notas": [
   {
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Estragón",
    "normalizado": "estragon",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "CORAZON",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "aromatico",
   "amaderado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un aromático de los noventa con mucha hierba al principio: romero, estragón y menta sobre cítricos. El corazón especiado de cilantro y enebro deja paso a un fondo amaderado y almizclado bastante limpio. Tiene un aire clásico de barbería, cómodo para el día.",
  "fuentes": [
   "https://www.amazon.com/Paco-Rabanne-Excess-Homme-Toilette/dp/B004HEGTSM",
   "https://www.sovranaparfums.com/en/eau-de-toilette/415-paco-rabanne-xs-excess-homme-eau-de-toilette-30ml.html"
  ]
 },
 {
  "nombre": "Rochas Man",
  "marca": "Rochas",
  "clave": "rochas man rochas",
  "concentracion": "EDT",
  "anio": 1999,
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "aromatico",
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
  "resumen": "Su sello es un acorde de café con leche y moca que la lavanda mantiene a raya. Por debajo, vainilla, ámbar y sándalo lo hacen cálido y envolvente sin llegar a empalagar. Es un gourmand masculino discreto, de proyección moderada.",
  "fuentes": [
   "https://www.fragranceoutlet.com/products/rochas-man-eau-de-toilette-spray-for-men-by-rochas",
   "https://www.notino.co.uk/rochas/rochas-man-eau-de-toilette-for-men/",
   "https://www.scentsangel.com/products/rochas-man"
  ]
 },
 {
  "nombre": "Defy",
  "marca": "Calvin Klein",
  "clave": "defy calvin klein",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Hoja de cedro",
    "normalizado": "hoja de cedro",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
   "aromatico",
   "amaderado",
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
  "resumen": "Un fougère moderno y luminoso, con cítricos y lavanda en primer plano. El vetiver le da una columna seca y terrosa, y el ámbar suaviza el final. Es limpio, sencillo de llevar y pensado para el día a día.",
  "fuentes": [
   "https://escentual.com/products/calvin-klein-defy-eau-de-toilette-spray",
   "https://www.ferwer.com/calvin-klein-defy-eau-de-toilette-for-men",
   "https://www.caretobeauty.com/us/calvin-klein-defy-eau-de-toilette/"
  ]
 },
 {
  "nombre": "Cool Water Intense",
  "marca": "Davidoff",
  "clave": "cool water intense davidoff",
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
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "dulce",
   "ambar",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Construido con solo tres notas: mandarina verde, agua de coco y ámbar. Poco tiene que ver con el Cool Water original; es cremoso, dulce y algo solar. Encaja en días templados y noches de verano.",
  "fuentes": [
   "https://www.zinodavidoff.com/fragrances/cool-water-intense-eau-de-parfum-125-ml",
   "https://basenotes.com/fragrances/cool-water-intense-by-davidoff.26162033",
   "https://makeupstore.com/product/471001/"
  ]
 },
 {
  "nombre": "Michael Kors for Men",
  "marca": "Michael Kors",
  "clave": "michael kors for men michael kors",
  "concentracion": "EDT",
  "anio": 2001,
  "notas": [
   {
    "nombre": "Anís",
    "normalizado": "anis",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Alcaravea",
    "normalizado": "alcaravea",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 7
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Frutos secos",
    "normalizado": "frutos secos",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "tabaco",
   "calido-especiado",
   "cuero",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Abre muy especiado, con anís, cardamomo y un toque resinoso de abeto. El corazón de tabaco de pipa, gamuza e incienso le da un aire de club antiguo, y la ciruela con frutos secos endulza el fondo. Es un perfume de abrigo, para el frío.",
  "fuentes": [
   "https://basenotes.com/fragrances/michael-for-men-by-michael-kors.26121094",
   "https://99perfume.com/products/michael-kors-michael-cologne-eau-de-toilette",
   "https://www.theperfumegirl.com/perfumes/fragrances/michael-kors/michael-kors-for-men/"
  ]
 },
 {
  "nombre": "Jimmy Choo Man",
  "marca": "Jimmy Choo",
  "clave": "jimmy choo man jimmy choo",
  "concentracion": "EDT",
  "anio": 2014,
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
    "nombre": "Melón",
    "normalizado": "melon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Hoja de piña",
    "normalizado": "hoja de pina",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "aromatico",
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
  "resumen": "Una apertura afrutada de melón y mandarina sobre lavanda, muy jugosa y desenfadada. La pimienta rosa y el geranio aportan algo de chispa, y el fondo de pachulí y gamuza lo asienta. Es un masculino ligero y amable, ideal para el buen tiempo.",
  "fuentes": [
   "https://www.fragazon.com/products/jimmy-choo-for-men-by-jimmy-choo-eau-de-toilette-spray-3-4-oz",
   "https://www.dillards.com/p/jimmy-choo-man-eau-de-toilette-spray/504839177",
   "https://www.theperfumeshop.com/jimmy-choo/man/eau-de-toilette-spray/p/71360EDTJU?varSel=1149053"
  ]
 },
 {
  "nombre": "Jimmy Choo Man Intense",
  "marca": "Jimmy Choo",
  "clave": "jimmy choo man intense jimmy choo",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Melón",
    "normalizado": "melon",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "aromatico",
   "ambar",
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
  "resumen": "Comparte la salida de melón y lavanda del original, pero gira hacia un fondo más oscuro y resinoso. La pimienta negra y la artemisa añaden aspereza, y la tonka con el labdanum lo hacen cálido. Va mejor en entretiempo y por la tarde-noche.",
  "fuentes": [
   "https://perfumania.com/products/jimmy-choo-man-intense-by-jimmy-choo-for-men-eau-de-toilette-edt-s",
   "https://www.dillards.com/p/jimmy-choo-man-intense-eau-de-toilette-spray/506399297",
   "https://www.nordstrom.com/s/jimmy-choo-man-intense-eau-de-toilette/4420452"
  ]
 },
 {
  "nombre": "Pour Homme",
  "marca": "Bottega Veneta",
  "clave": "pour homme bottega veneta",
  "concentracion": "EDT",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Pino",
    "normalizado": "pino",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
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
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "cuero",
   "aromatico",
   "verde"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un amaderado de bosque nórdico, con pino y enebro frescos y un toque cítrico al abrir. El abeto y la salvia lo mantienen aromático, y el fondo de cuero y labdanum lo vuelve elegante y algo animal. Muy sobrio, pensado para oficina y días fríos.",
  "fuentes": [
   "https://www.decantx.com/products/bottega-veneta-pour-homme-eau-de-toilette-for-men",
   "https://basenotes.com/fragrances/bottega-veneta-pour-homme-by-bottega-veneta.26139734",
   "https://avvenice.com/en/fragrances/26636-bottega-veneta-bottega-veneta-pour-homme-eau-de-toilette-italy-beauty-fragrance"
  ]
 },
 {
  "nombre": "Guilty pour Homme",
  "marca": "Gucci",
  "clave": "guilty pour homme gucci",
  "concentracion": "EDT",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "aromatico",
   "fougere",
   "citrico",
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
  "resumen": "Un fougère luminoso en el que el limón y la pimienta rosa dan paso a un corazón de azahar y lavanda. El pachulí y el cedro dejan un secado limpio y algo terroso. Polivalente y sin estridencias, sirve casi para cualquier ocasión.",
  "fuentes": [
   "https://www.gucci.com/us/en/pr/beauty/fragrances/fragrances-for-men/gucci-guilty-pour-homme-90ml-eau-de-toilette-p-56305",
   "https://www.ulta.com/p/guilty-pour-homme-eau-de-toilette-xlsImpprod3400101?sku=2229090"
  ]
 },
 {
  "nombre": "Guilty pour Homme",
  "marca": "Gucci",
  "clave": "guilty pour homme gucci",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Vinagre balsámico",
    "normalizado": "vinagre balsamico",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Chile",
    "normalizado": "chile",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
   "aromatico",
   "especiado",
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
  "resumen": "Parte del mismo corazón de azahar y lavanda que la versión EDT, pero abre con una rosa picante, chile y un curioso toque avinagrado y salino. El fondo de cedro y pachulí lo mantiene seco. Tiene más personalidad que el original sin dejar de ser fácil.",
  "fuentes": [
   "https://www.gucci.com/hu/en_gb/pr/beauty/fragrances/fragrances-for-men/gucci-guilty-pour-homme-90ml-eau-de-parfum-p-6137",
   "https://www.sephora.com/product/gucci-guilty-eau-de-parfum-pour-homme-P457489"
  ]
 },
 {
  "nombre": "Guilty Elixir de Parfum pour Homme",
  "marca": "Gucci",
  "clave": "guilty elixir de parfum pour homme gucci",
  "concentracion": "PARFUM",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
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
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
   "ambar",
   "atalcado",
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
  "resumen": "La versión más concentrada de la línea Guilty masculina, centrada en un iris empolvado con osmanthus. Las especias de la salida y el fondo de benjuí, vainilla y ámbar le dan un tono cálido y casi de cuero suave. Pide frío y ocasiones de noche.",
  "fuentes": [
   "https://www.sephora.com/product/gucci-gucci-guilty-pour-homme-elixir-de-parfum-P509255",
   "https://www.ulta.com/p/guilty-elixir-de-parfum-pour-homme-pimprod2041376?sku=2615703",
   "https://www.macys.com/shop/product/gucci-mens-guilty-elixir-de-parfum-spray-2-oz.?ID=16401586"
  ]
 },
 {
  "nombre": "Gucci pour Homme",
  "marca": "Gucci",
  "clave": "gucci pour homme gucci",
  "concentracion": "EDT",
  "anio": 2003,
  "notas": [
   {
    "nombre": "Pimienta blanca",
    "normalizado": "pimienta blanca",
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
    "nombre": "Laurel",
    "normalizado": "laurel",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Papiro",
    "normalizado": "papiro",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   }
  ],
  "familias": [
   "resinoso",
   "amaderado",
   "especiado",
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
  "resumen": "Un amaderado de incienso seco y austero, con una salida de jengibre y pimienta blanca. El papiro y el iris aportan un tono casi de humo de iglesia, y el fondo de labdanum y cuero lo hace profundo. Es sobrio y muy elegante en días fríos.",
  "fuentes": [
   "https://basenotes.com/fragrances/gucci-pour-homme-by-gucci.26121989",
   "https://fragplace.com/en/fragrances/36088/gucci/gucci-pour-homme-2003"
  ]
 },
 {
  "nombre": "Gucci Guilty Absolute pour Homme",
  "marca": "Gucci",
  "clave": "gucci guilty absolute pour homme gucci",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
   "cuero",
   "amaderado",
   "verde"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un perfume corto de notas y muy directo: cuero desde el primer momento sobre maderas de ciprés. El pachulí y el vetiver lo mantienen seco y terroso, sin dulzor. Para quien busque un masculino oscuro y poco convencional.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/gucci-guilty-absolute-homme-eau-de-parfum",
   "https://www.fragranceoutlet.com/products/guilty-absolute-eau-de-parfum-spray-for-men-by-gucci?variant=43890945420",
   "https://leparfumier.com/en/products/gucci-guilty-absolute-for-men-eau-de-parfum"
  ]
 },
 {
  "nombre": "Icon",
  "marca": "Dunhill",
  "clave": "icon dunhill",
  "concentracion": "EDP",
  "anio": 2015,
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
  "resumen": "Abre fresco y cítrico con neroli y bergamota, con un pellizco de pimienta. El corazón de lavanda y cardamomo lo hace clásico y aromático, y el fondo de iris, vetiver y cuero aporta elegancia. Es un perfume de traje, cómodo para trabajar.",
  "fuentes": [
   "https://www.jomashop.com/dunhill-mens-icon-edp-spray-3-4-oz-fragrances-085715806017.html",
   "https://www.fragranceoutlet.com/products/icon-eau-de-parfum-spray-for-men-by-alfred-dunhill",
   "https://basenotes.com/fragrances/dunhill-icon-by-dunhill.26145014"
  ]
 },
 {
  "nombre": "Club de Nuit Intense Man",
  "marca": "Armaf",
  "clave": "club de nuit intense man armaf",
  "concentracion": "EDT",
  "anio": 2015,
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Abedul",
    "normalizado": "abedul",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "afrutado",
   "amaderado",
   "citrico",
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
  "resumen": "Abre con un limón muy intenso y frutas como piña y grosella. Pronto aparece un abedul ahumado que le da carácter, y el fondo de almizcle y ámbar gris lo alarga mucho. Proyecta con fuerza, así que conviene dosificarlo.",
  "fuentes": [
   "https://armafperfume.com/products/armaf-club-de-nuit-intense-eau-de-toilette-for-man-105ml",
   "https://basenotes.com/fragrances/club-de-nuit-intense-for-men-by-armaf.26148985"
  ]
 },
 {
  "nombre": "Club de Nuit Intense Man Limited Edition",
  "marca": "Armaf",
  "clave": "club de nuit intense man limited edition armaf",
  "concentracion": "PARFUM",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "afrutado",
   "fresco-especiado",
   "amaderado",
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
  "resumen": "Más pulido y menos ahumado que el EDT: la piña y los cítricos se mezclan con pimientas desde el principio. Un corazón floral ligero lleva a un fondo de cuero, cedro y ambroxán muy persistente. Es versátil y aguanta todo el día.",
  "fuentes": [
   "https://armafperfume.com/products/armaf-club-de-nuit-intense-man-parfum-limited-edition-105ml",
   "https://sprayonyx.com/products/club-de-nuit-intense-man-limited-edition-parfum",
   "https://www.aarfragrances.com/product/armaf-club-de-nuit-intense-man-limited-edition?page=1"
  ]
 },
 {
  "nombre": "Club de Nuit Urban Man Elixir",
  "marca": "Armaf",
  "clave": "club de nuit urban man elixir armaf",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Tagetes",
    "normalizado": "tagetes",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "fresco-especiado",
   "aromatico",
   "ambar",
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
  "resumen": "Un fresco especiado de bergamota y pimienta rosa con un fondo ambarado muy marcado de ambroxán. La lavanda, el geranio y el azafrán le dan cuerpo aromático. Es enérgico y de buena proyección, útil en casi cualquier época salvo el frío intenso.",
  "fuentes": [
   "https://armaf.com/products/club-de-nuit-urban-elixir-100ml",
   "https://www.notino.co.uk/armaf/club-de-nuit-urban-man-elixir-eau-de-parfum-for-men/",
   "https://fragrantvilla.com/products/armaf-club-de-nuit-urban-man-elixir-for-men-eau-de-parfum-spray-3-6-oz"
  ]
 },
 {
  "nombre": "Club de Nuit Iconic",
  "marca": "Armaf",
  "clave": "club de nuit iconic armaf",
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Melón",
    "normalizado": "melon",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "fresco-especiado",
   "citrico",
   "amaderado",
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
  "resumen": "Abre con pomelo y menta muy frescos, con jengibre y nuez moscada en el corazón. El fondo de incienso, cedro y sándalo le da un secado amaderado limpio. Es un fresco especiado polivalente, muy cómodo para el día.",
  "fuentes": [
   "https://armaf.com/products/club-de-nuit-blue-iconic-200ml",
   "https://www.armaf.uk/portfolio/p/arf32107489",
   "https://www.fragrancenet.com/cologne/armaf/armaf-club-de-nuit-iconic/eau-de-parfum"
  ]
 },
 {
  "nombre": "La Vie Est Belle L'Extrait",
  "marca": "Lancôme",
  "clave": "la vie est belle l'extrait lancome",
  "concentracion": "EXTRAIT",
  "anio": 2023,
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "amaderado",
   "atalcado",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La lectura más oscura de La Vie Est Belle: deja atrás el dulzor de praliné y apuesta por iris y rosa. El incienso de salida y el acorde de oud del fondo le dan un tono amaderado y sobrio. Es un floral de noche para épocas frías.",
  "fuentes": [
   "https://www.lancome.co.uk/discover-lancome/a-guide-to-la-vie-est-belle-fragrance.html",
   "https://www.macys.com/shop/product/lancome-la-vie-est-belle-lextrait-de-parfum?ID=17109626",
   "https://thoushaltnotcovet.net/2023/10/09/lancome-la-vie-est-belle-lextrait-fragrance-review/"
  ]
 },
 {
  "nombre": "La Vie Est Belle L'Élixir",
  "marca": "Lancôme",
  "clave": "la vie est belle l'elixir lancome",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "gourmand",
   "afrutado",
   "floral",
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
  "resumen": "Abre con una frambuesa licorosa sobre bergamota y pasa a un corazón de violeta y rosa. El fondo de manteca de cacao con cuero y cedro lo hace goloso pero con cierta profundidad. Un gourmand afrutado para otoño e invierno.",
  "fuentes": [
   "https://www.nordstrom.com/s/lancome-la-vie-est-belle-lelixir-eau-de-parfum/7954279",
   "https://www.bloomingdales.com/shop/product/lancome-la-vie-est-belle-lelixir-eau-de-parfum?ID=5313437",
   "https://escentual.com/blogs/editorial/lancome-la-vie-est-belle-elixir-eau-de-parfum-review"
  ]
 },
 {
  "nombre": "La Vie Est Belle Iris Absolu",
  "marca": "Lancôme",
  "clave": "la vie est belle iris absolu lancome",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Higo",
    "normalizado": "higo",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "atalcado",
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
  "resumen": "Es la variante de la familia con más protagonismo del iris, que aparece empolvado en el fondo junto al pachulí. La salida de higo y grosella le da un punto verde y afrutado, y el jazmín suaviza el conjunto. Elegante y algo cremoso, para entretiempo.",
  "fuentes": [
   "https://www.ulta.com/p/la-vie-est-belle-iris-absolu-eau-de-parfum-pimprod2039716?sku=2613200",
   "https://www.macys.com/shop/product/lancome-la-vie-est-belle-iris-absolu-eau-de-parfum-1.7-oz.?ID=15801792",
   "https://www.scento.com/perfume-database/perfumes/lancome-la-vie-est-belle-iris-absolu"
  ]
 },
 {
  "nombre": "Idôle",
  "marca": "Lancôme",
  "clave": "idole lancome",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "almizclado",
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
  "resumen": "Una rosa limpia y luminosa acompañada de jazmín, con pera y pimienta rosa al abrir. El fondo de almizcle blanco y un pachulí ligero le da un aire de chipre moderno. Es fresco, sobrio y muy fácil para el día.",
  "fuentes": [
   "https://www.sephora.com/product/idole-P448111",
   "https://www.ulta.com/p/idole-eau-de-parfum-pimprod2008623?sku=2553350",
   "https://www.nordstrom.com/s/lancome-idle-eau-de-parfum/5374911"
  ]
 },
 {
  "nombre": "Trésor",
  "marca": "Lancôme",
  "clave": "tresor lancome",
  "concentracion": "EDP",
  "anio": 1990,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Flor de albaricoque",
    "normalizado": "flor de albaricoque",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Lila",
    "normalizado": "lila",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "floral",
   "atalcado",
   "afrutado",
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
  "resumen": "Un clásico de rosa y melocotón con un corazón empolvado de iris y heliotropo. El fondo de vainilla, sándalo y ámbar lo hace cálido y muy envolvente. Tiene un aire romántico y algo retro, de mucha presencia.",
  "fuentes": [
   "https://www.sabina.com/en/women-s-perfumes/486-tresor-lancome-eau-de-parfum.html",
   "https://fragrancevault.net/products/lancome-tresor-vintage-eau-de-parfum",
   "https://perfumefactory.ca/products/lancome-tresor-eau-de-parfum"
  ]
 },
 {
  "nombre": "La Nuit Trésor",
  "marca": "Lancôme",
  "clave": "la nuit tresor lancome",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
   }
  ],
  "familias": [
   "gourmand",
   "oriental",
   "floral",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Una rosa oscura rodeada de frutas rojas y lichi, con un velo de incienso. El fondo de praliné y vainilla la vuelve golosa, mientras el pachulí y el papiro le dan profundidad. Pensado para noches frías.",
  "fuentes": [
   "https://www.lancome-usa.com/fragrance/fragrance-by-collection/tresor/la-nuit-tresor-eau-de-parfum/102607.html",
   "https://www.lancome.co.uk/perfume/women-s-perfume/tresor/la-nuit-tresor/07210w-LAC.html"
  ]
 },
 {
  "nombre": "Miracle",
  "marca": "Lancôme",
  "clave": "miracle lancome",
  "concentracion": "EDP",
  "anio": 2000,
  "notas": [
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
   }
  ],
  "familias": [
   "floral",
   "especiado",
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
  "resumen": "Combina la frescura acuosa del lichi y la fresia con un corazón floral de magnolia picado por jengibre y pimienta. El fondo de ámbar y almizcle lo deja suave y limpio. Es alegre y luminoso, muy de primavera.",
  "fuentes": [
   "https://www.selfridges.com/US/en/product/lancome-miracle-eau-de-parfum_340-84010339-MIRACLEEDP/",
   "https://www.tendance-parfums.com/en/miracle-eau-de-parfum-vaporisateur-lancome.html",
   "https://basenotes.com/fragrances/miracle-by-lancome.10212067"
  ]
 },
 {
  "nombre": "Libre Intense",
  "marca": "Yves Saint Laurent",
  "clave": "libre intense yves saint laurent",
  "concentracion": "EDP",
  "anio": 2020,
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "oriental",
   "floral",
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
  "resumen": "Lleva el contraste de lavanda y azahar de Libre hacia un terreno más cálido y denso. La orquídea, la vainilla y la tonka le dan un fondo cremoso y envolvente. Es más nocturno y de abrigo que la versión original.",
  "fuentes": [
   "https://www.yslbeauty.co.uk/fragrances/fragrances-for-her/libre/libre-eau-de-parfum-intense/WW-50657YSL.html",
   "https://www.sephora.com/product/yves-saint-laurent-libre-eau-de-parfum-intense-P462417",
   "https://basenotes.com/fragrances/libre-intense-by-yves-saint-laurent.26161526"
  ]
 },
 {
  "nombre": "Libre Le Parfum",
  "marca": "Yves Saint Laurent",
  "clave": "libre le parfum yves saint laurent",
  "concentracion": "PARFUM",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "calido-especiado",
   "floral",
   "oriental",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Añade a la base de lavanda y azahar de Libre un giro especiado de jengibre y azafrán. El fondo de miel y vainilla lo hace dorado y meloso, con el vetiver como contrapunto seco. Ideal para noches de otoño e invierno.",
  "fuentes": [
   "https://www.superdrug.com/fragrance/perfume-for-women/womens-perfume/ysl-libre-le-parfum-90ml/p/824707",
   "https://www.lookfantastic.com/p/yves-saint-laurent-libre-le-parfum-50ml/13836882/",
   "https://www.decantx.com/products/yves-saint-laurent-libre-le-parfum-for-women"
  ]
 },
 {
  "nombre": "Libre",
  "marca": "Yves Saint Laurent",
  "clave": "libre yves saint laurent",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Té blanco",
    "normalizado": "te blanco",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "floral",
   "aromatico",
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
  "resumen": "Una versión más aireada de Libre, con manzana, pera y té blanco junto a la lavanda. El azahar sigue en el centro, pero el fondo de almizcle y vainilla es más ligero. Pensada para el día y el buen tiempo.",
  "fuentes": [
   "https://www.yslbeauty.com/int/fragrance/fragrance-for-her/libre/libre-eau-de-toilette/WW-50789YSL.html",
   "https://www.lookfantastic.com/p/yves-saint-laurent-libre-eau-de-toilette-50ml/12803829/"
  ]
 },
 {
  "nombre": "Black Opium",
  "marca": "Yves Saint Laurent",
  "clave": "black opium yves saint laurent",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Regaliz",
    "normalizado": "regaliz",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   "gourmand",
   "oriental",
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
  "resumen": "Un gourmand construido sobre café y vainilla, con flores blancas que lo aligeran. La pera y la pimienta rosa dan un arranque chispeante, y el pachulí con maderas cálidas sostiene el fondo. Muy reconocible, de noche y de temporada fría.",
  "fuentes": [
   "https://www.yslbeautyus.com/fragrance/womens-fragrances/black-opium/black-opium-eau-de-parfum/252YSL.html",
   "https://perfumania.com/products/yves-saint-laurent-black-opium-perfume-for-women",
   "https://www.fragrancenet.com/perfume/yves-saint-laurent/black-opium/eau-de-parfum"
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
