-- Catalogo precargado: lote-001 (20 fichas).
-- Generado con `npm run catalogo -- lote-001` a partir de datos/catalogo/lote-001.json.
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
  "nombre": "Sauvage",
  "marca": "Dior",
  "clave": "sauvage dior",
  "concentracion": "EDT",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pimienta de Sichuan",
    "normalizado": "pimienta de sichuan",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "fresco-especiado",
   "citrico",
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
  "resumen": "Arranca con una bergamota jugosa y una pimienta chispeante que le dan un aire limpio y directo. Por debajo, el ambroxán aporta una estela mineral, ambarada y muy persistente. Es un perfume versátil y fácil de llevar, pensado para destacar sin complicaciones.",
  "fuentes": [
   "https://www.dior.com/en_us/beauty/products/sauvage-eau-de-toilette-Y0685240.html",
   "https://www.dior.com/es_us/beauty/products/sauvage-eau-de-toilette-C099600545.html",
   "https://www.douglas.es/es/p/3001016002",
   "https://www.sephora.com/product/sauvage-P400057"
  ]
 },
 {
  "nombre": "Bleu de Chanel",
  "marca": "Chanel",
  "clave": "bleu de chanel chanel",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "citrico",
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
  "resumen": "Una apertura cítrica y fresca da paso rápidamente a un corazón de cedro ambarado. El sándalo, el haba tonka y la vainilla redondean el fondo con una calidez cremosa que lo hace más profundo que la versión en eau de toilette. Elegante y polivalente, funciona igual en la oficina que en una cena.",
  "fuentes": [
   "https://www.chanel.com/us/fragrance/p/107360/bleu-de-chanel-eau-de-parfum-spray/",
   "https://www.sephora.com/product/bleu-de-chanel-eau-de-parfum-P394949",
   "https://www.nordstrom.com/s/bleu-de-chanel-eau-de-parfum-spray/3948795",
   "https://www.sephora.es/p/bleu-de-chanel---eau-de-parfum-304708.html",
   "https://www.douglas.es/es/p/3001004983"
  ]
 },
 {
  "nombre": "Y",
  "marca": "Yves Saint Laurent",
  "clave": "y yves saint laurent",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "afrutado",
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
  "resumen": "Combina el frescor afrutado de la manzana con el picor del jengibre y una salvia muy presente que le da carácter aromático. El fondo de haba tonka, maderas e incienso lo vuelve envolvente y algo dulce. Es un fougère moderno, pulido y fácil de gustar.",
  "fuentes": [
   "https://www.sephora.es/p/eau-de-parfum-y-P3456037.html",
   "https://www.douglas.es/es/p/3001047078",
   "https://www.notino.es/yves-saint-laurent/y-eau-de-parfum-para-hombre/p-15775664/",
   "https://elcorteingles.es/perfumeria/A27618181-eau-de-parfum-y-men-100-ml-yves-saint-laurent"
  ]
 },
 {
  "nombre": "Acqua di Giò",
  "marca": "Giorgio Armani",
  "clave": "acqua di gio giorgio armani",
  "concentracion": "EDT",
  "anio": 1996,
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Caqui",
    "normalizado": "caqui",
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
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 9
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
  "resumen": "Evoca el mar mediterráneo con una mezcla de cítricos luminosos y notas acuáticas. El romero aporta un matiz herbal y el pachulí con almizcle deja un fondo limpio y discreto. Es un clásico de los frescos marinos, ideal para el calor y el día a día.",
  "fuentes": [
   "https://www.armanibeauty.co.uk/perfume/mens-perfumes/acqua-di-gio/acqua-di-gio-eau-de-toilette/ww-00843-arm.html",
   "https://www.armanibeauty.es/perfumes/perfumes-masculinos/acqua-di-gio/acqua-di-gio-eau-de-toilette/ww-00843-arm.html",
   "https://www.sephora.com/product/acqua-di-gio-pour-homme-P12430",
   "https://www.nordstrom.com/s/armani-beauty-acqua-di-gio-eau-de-toilette-mens-fragrance/2833888"
  ]
 },
 {
  "nombre": "Aventus",
  "marca": "Creed",
  "clave": "aventus creed",
  "concentracion": "EDP",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   }
  ],
  "familias": [
   "afrutado",
   "chipre",
   "amaderado",
   "cuero"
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
  "resumen": "Su seña de identidad es el contraste entre una piña jugosa y un abedul ahumado con aire de cuero. Los cítricos y la grosella dan brillo a la salida, mientras el musgo de roble y el ámbar gris le dan una base chipriada y elegante. Transmite seguridad y funciona en casi cualquier ocasión.",
  "fuentes": [
   "https://www.creedfragrance.com/c/fragrances/aventus-collection/",
   "https://www.creedfragrance.com/c/journal/aventus-your-questions-answered/",
   "https://www.nordstrom.com/s/creed-aventus-fragrance/3658281",
   "https://www.harrods.com/en-us/p/creed-aventus-eau-de-parfum-240ml-000000000007697658"
  ]
 },
 {
  "nombre": "1 Million",
  "marca": "Rabanne",
  "clave": "1 million rabanne",
  "concentracion": "EDT",
  "anio": 2008,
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
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "calido-especiado",
   "dulce",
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
  "resumen": "Abre con una mandarina sanguina y un toque helado de menta que enseguida se calientan con canela. El fondo de ámbar y cuero es dulce, especiado y muy llamativo. Es un perfume extrovertido, pensado para la noche y el frío.",
  "fuentes": [
   "https://www.rabanne.com/us/en_US/fragrance/p/1-million--000000000065249551",
   "https://www.rabanne.com/ww/en/fragrance/p/1-million--000000000065135969",
   "https://www.sephora.com/product/1-million-P269120",
   "https://www.nordstrom.com/s/rabanne-1-million-eau-de-toilette-spray/3661097"
  ]
 },
 {
  "nombre": "Le Male",
  "marca": "Jean Paul Gaultier",
  "clave": "le male jean paul gaultier",
  "concentracion": "EDT",
  "anio": 1995,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Comino",
    "normalizado": "comino",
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
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "dulce",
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
  "resumen": "Juega con el contraste entre el frescor de la menta y la lavanda y un fondo muy cálido de vainilla. Las especias y el azahar le dan un aire limpio, casi de barbería, que se vuelve cremoso con las horas. Un fougère dulce y reconocible que luce más en los meses fríos.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/us/en_US/p/range-le-male/le-male-eau-de-toilette-000000000065120122",
   "https://www.sephora.es/p/%22le-male%22---eau-de-toilette-P54121.html",
   "https://www.notino.es/jean-p-gaultier/le-male-eau-de-toilette-para-hombre/p-60686/",
   "https://www.nordstrom.com/s/le-male-eau-de-toilette/2815207"
  ]
 },
 {
  "nombre": "Tobacco Vanille",
  "marca": "Tom Ford",
  "clave": "tobacco vanille tom ford",
  "concentracion": "EDP",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Notas especiadas",
    "normalizado": "notas especiadas",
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
    "nombre": "Frutas desecadas",
    "normalizado": "frutas desecadas",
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
    "nombre": "Savia de madera dulce",
    "normalizado": "savia de madera dulce",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "tabaco",
   "gourmand",
   "calido-especiado",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Gira en torno a una hoja de tabaco melosa envuelta en vainilla y especias. El cacao, el haba tonka y las frutas secas le dan una dulzura densa, casi de postre. Es opulento y de gran estela, ideal para noches frías.",
  "fuentes": [
   "https://www.tomfordbeauty.com/products/tobacco-vanille-eau-de-parfum",
   "https://www.sephora.com/product/tobacco-vanille-P393151",
   "https://www.nordstrom.com/s/tom-ford-private-blend-tobacco-vanille-eau-de-parfum/3145651"
  ]
 },
 {
  "nombre": "Eros",
  "marca": "Versace",
  "clave": "eros versace",
  "concentracion": "EDT",
  "anio": 2012,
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "AmberMax",
    "normalizado": "ambermax",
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
   }
  ],
  "familias": [
   "dulce",
   "aromatico",
   "fresco",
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
  "resumen": "La menta y la manzana confitada crean una salida fresca y golosa a la vez. Debajo, la vainilla y las maderas aportan un fondo dulce y sensual de bastante proyección. Es un perfume juvenil y llamativo, pensado sobre todo para salir de noche.",
  "fuentes": [
   "https://www.versace.com/us/en/men/accessories/fragrances-body-care/eros/eros-edt-100-ml-blue/R740010-R100MLS_RNUL.html",
   "https://www.versace.com/row/en/men/accessories/fragrances-body-care/eros/eros-edt-100-ml/R740010-R100MLS_RNUL.html",
   "https://www.sephora.com/product/eros-P382751",
   "https://www.nordstrom.com/s/versace-eros-eau-de-toilette/3587664"
  ]
 },
 {
  "nombre": "Spicebomb Extreme",
  "marca": "Viktor&Rolf",
  "clave": "spicebomb extreme viktor&rolf",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Comino",
    "normalizado": "comino",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
   "calido-especiado",
   "tabaco",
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
  "resumen": "Es una explosión de especias cálidas, con pimienta, canela y comino muy marcados desde el principio. El tabaco y la vainilla negra lo endulzan y le dan un fondo denso y ambarado. Intenso y envolvente, rinde mejor en invierno y por la noche.",
  "fuentes": [
   "https://us.viktor-rolf.com/fragrance/spicebomb-extreme-eau-de-parfum-VKR_034.html",
   "https://www.nordstrom.com/s/viktorrolf-spicebomb-extreme-eau-de-parfum-fragrance/4232660",
   "https://www.sephora.com/product/spicebomb-extreme-P405501"
  ]
 },
 {
  "nombre": "La Vie Est Belle",
  "marca": "Lancôme",
  "clave": "la vie est belle lancome",
  "concentracion": "EDP",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un floral gourmand donde el iris queda envuelto en praliné y vainilla, con un toque frutal de pera al principio. Es dulce y muy envolvente, con una estela amplia que se nota a distancia. Funciona mejor con fresco y en ocasiones en las que se busca una fragancia reconfortante.",
  "fuentes": [
   "https://www.lookfantastic.com/p/lancome-la-vie-est-belle-eau-de-parfum-50ml/11077830/?variation=11077830",
   "https://JohnLewis.com/lancome-la-vie-est-belle-eau-de-parfum/p6377797",
   "https://www.lancome.co.uk/discover-lancome/a-guide-to-la-vie-est-belle-fragrance.html"
  ]
 },
 {
  "nombre": "Libre",
  "marca": "Yves Saint Laurent",
  "clave": "libre yves saint laurent",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
   "aromatico",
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
  "resumen": "Contrapone la lavanda, más habitual en perfumería masculina, con un azahar luminoso y un fondo de vainilla. Resulta limpio y a la vez cálido, con un punto aromático que le quita dulzor. Es versátil y sirve tanto para la oficina como para la noche.",
  "fuentes": [
   "https://www.escentual.com/blog/2019/09/04/yves-saint-laurent-libre-eau-de-parfum-review/",
   "https://www.harrods.com/en-za/p/ysl-libre-eau-de-parfum-50ml-000000000006477902",
   "https://www.sephora.com/product/libre-eau-de-parfum-P448102"
  ]
 },
 {
  "nombre": "Coco Mademoiselle",
  "marca": "Chanel",
  "clave": "coco mademoiselle chanel",
  "concentracion": "EDP",
  "anio": 2001,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "chipre",
   "floral",
   "citrico",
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
  "resumen": "Una versión moderna del chipre, con la naranja dando chispa al arranque y un pachulí limpio sosteniendo la rosa y el jazmín. Es elegante y segura, con más frescura que los chipres clásicos. Encaja casi en cualquier ocasión, del trabajo a una cena.",
  "fuentes": [
   "https://www.chanel.com/us/fragrance/p/116570/coco-mademoiselle-eau-de-parfum-spray/",
   "https://www.sephora.com/product/coco-mademoiselle-P12495",
   "https://www.chanel.com/ca-fr/about-chanel/la-maison-chanel/2000/"
  ]
 },
 {
  "nombre": "Baccarat Rouge 540",
  "marca": "Maison Francis Kurkdjian",
  "clave": "baccarat rouge 540 maison francis kurkdjian",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "ambar",
   "amaderado",
   "dulce",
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
  "resumen": "Un ámbar aireado y casi azucarado, con el azafrán y el jazmín sobre una base mineral de ámbar gris y cedro. Su sello es una estela muy difusa y persistente que se reconoce enseguida. Pide un uso medido, porque con pocas pulverizaciones llena el espacio.",
  "fuentes": [
   "https://www.galerieslafayette.com/p/baccarat+rouge+540+-+eau+de+parfum-maison+francis+kurkdjian/54045012/378",
   "https://www.dillards.com/p/maison-francis-kurkdjian-baccarat-rouge-540-eau-de-parfum/519043424",
   "https://www.bloomingdales.com/shop/product/?ID=3010121"
  ]
 },
 {
  "nombre": "Khamrah",
  "marca": "Lattafa",
  "clave": "khamrah lattafa",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Dátil",
    "normalizado": "datil",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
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
    "nombre": "Mahonia",
    "normalizado": "mahonia",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "calido-especiado",
   "gourmand",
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
  "resumen": "Abre con canela y nuez moscada y se vuelve un postre oscuro de dátil, praliné y vainilla. Las resinas del fondo le dan profundidad y una duración notable. Es denso y abrigado, más pensado para el frío y la noche que para el día a día en verano.",
  "fuentes": [
   "https://www.notino.co.uk/lattafa/khamrah-eau-de-parfum-unisex/",
   "https://zaoud.it/products/khamrah-eau-de-parfum",
   "https://beautinow.com/products/lattafa-khamrah-eau-de-parfum/"
  ]
 },
 {
  "nombre": "J'adore",
  "marca": "Dior",
  "clave": "j'adore dior",
  "concentracion": "EDP",
  "anio": 1999,
  "notas": [
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "FONDO",
    "orden": 3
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un ramo floral grande y soleado donde el ylang-ylang aporta un matiz casi afrutado a la rosa y los dos jazmines. Es pulido, femenino y fácil de llevar, sin aristas. Brilla de día en primavera y verano, aunque tiene presencia suficiente para la noche.",
  "fuentes": [
   "https://www.dior.com/en_int/beauty/products/j%E2%80%99adore-eau-de-parfum-Y0998031.html",
   "https://en.wikipedia.org/wiki/J%27adore_(fragrance)"
  ]
 },
 {
  "nombre": "N°5",
  "marca": "Chanel",
  "clave": "n°5 chanel",
  "concentracion": "EDP",
  "anio": 1986,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
   }
  ],
  "familias": [
   "floral",
   "atalcado",
   "amaderado",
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
  "resumen": "El floral aldehídico por excelencia: los aldehídos dan una sensación jabonosa y chispeante sobre la rosa y el jazmín. La versión eau de parfum es más redonda que el original, con un fondo de vainilla y sándalo más cálido. Tiene un aire clásico y formal que luce sobre todo en ocasiones especiales.",
  "fuentes": [
   "https://www.chanel.com/us/fragrance/p/125530/n5-eau-de-parfum-spray/",
   "https://www.chanel.com/fr/parfums/p/125230/n5-eau-de-parfum-vaporisateur/",
   "https://www.sephora.com/product/chanel-n5-P65510"
  ]
 },
 {
  "nombre": "Good Girl",
  "marca": "Carolina Herrera",
  "clave": "good girl carolina herrera",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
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
   "gourmand",
   "floral",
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
  "resumen": "Combina flores blancas opulentas con un fondo tostado de haba tonka, cacao y café. La almendra del arranque le da un punto goloso que se mantiene durante todo el día. Es sensual y con bastante proyección, ideal para salir de noche.",
  "fuentes": [
   "https://www.harrods.com/en-gb/p/good-girl-eau-de-parfum-80ml-000000000005956717",
   "https://www.boots.com/carolina-herrera/carolina-herrera-get-to-know-good-girl",
   "https://www.ulta.com/p/good-girl-eau-de-parfum-xlsImpprod16461053"
  ]
 },
 {
  "nombre": "Paradoxe",
  "marca": "Prada",
  "clave": "paradoxe prada",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "ambar",
   "almizclado",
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
  "resumen": "Un floral blanco centrado en el neroli y el azahar, apoyado en un ámbar suave y un almizcle muy difusivo. Es luminoso y moderno, con una dulzura contenida que no llega a ser gourmand. Resulta cómodo para el día y tiene suficiente calidez para la noche.",
  "fuentes": [
   "https://www.dillards.com/p/prada-paradoxe-womens-eau-de-parfum-spray/515374753?googleShop=Y",
   "https://www.sephora.co.uk/p/Paradoxe-Eau-de-Parfum-50ml",
   "https://www.pradagroup.com/pradagroupjournal/e4f74ca298b9eeaeb23436599fa34f63/?p=59136"
  ]
 },
 {
  "nombre": "Born in Roma Uomo",
  "marca": "Valentino",
  "clave": "born in roma uomo valentino",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Hojas de violeta",
    "normalizado": "hojas de violeta",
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
    "nombre": "Cidra",
    "normalizado": "cidra",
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
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   "aromatico",
   "amaderado",
   "mineral",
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
  "resumen": "Un aromático amaderado donde la salvia y el vetiver ahumado se cruzan con un acorde salino y el picante del jengibre. Es fresco pero con fondo, gracias al gaiac y a un toque de cuero. Resulta muy versátil para el día y aguanta bien una salida informal de noche.",
  "fuentes": [
   "https://www.theperfumeshop.com/valentino/born-in-roma-uomo-for-him/eau-de-toilette-spray/p/76500EDTJU",
   "https://www.notino.co.uk/valentino/born-in-roma-uomo-eau-de-toilette-for-men/",
   "https://www.dillards.com/p/valentino-uomo-born-in-roma-eau-de-toilette-spray/510751373"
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
