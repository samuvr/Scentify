-- Catalogo precargado: lote-014 (39 fichas).
-- Generado con `npm run catalogo -- lote-014` a partir de datos/catalogo/lote-014.json.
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
  "nombre": "Greenley",
  "marca": "Parfums de Marly",
  "clave": "greenley parfums de marly",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "verde",
   "afrutado",
   "amaderado",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una apertura de manzana verde y cítricos chispeantes que se asienta sobre cedro, violeta y un musgo limpio. Es un perfume luminoso y fácil de llevar, pensado para el día y para climas templados.",
  "fuentes": [
   "https://www.luckyscent.com/products/greenley-by-parfums-de-marly",
   "https://www.fragrancenet.com/cologne/parfums-de-marly/parfums-de-marly-greenley/eau-de-parfum",
   "https://www.venbafragrance.com/products/parfums-de-marly-greenley-edp"
  ]
 },
 {
  "nombre": "Haltane",
  "marca": "Parfums de Marly",
  "clave": "haltane parfums de marly",
  "concentracion": "EDP",
  "anio": 2021,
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
   "amaderado",
   "aromatico",
   "dulce",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Une lavanda y salvia aromáticas con un corazón de azafrán y praliné, antes de caer en un fondo de oud y cedro. Resulta elegante y algo dulce, con presencia suficiente para noches frías.",
  "fuentes": [
   "https://www.jomashop.com/parfums-de-marly-mens-haltane-edp-4-2-oz-fragrances-3700578502681.html",
   "https://fragrancetesters.co.uk/products/parfums-de-marly-haltane-eau-de-parfum",
   "https://thevelvetlife.com/fragrance/parfums-de-marly-haltane-review/"
  ]
 },
 {
  "nombre": "Althaïr",
  "marca": "Parfums de Marly",
  "clave": "althair parfums de marly",
  "concentracion": "EDP",
  "anio": 2023,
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
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "gourmand",
   "calido-especiado",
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
  "resumen": "Una vainilla especiada con canela y cardamomo, aligerada al principio por cítricos y azahar. El praliné y la madera de gaiac le dan un fondo cálido y envolvente, ideal para el frío.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/parfums-de-marly-althair/composition",
   "https://redolia.com/blogs/scent-knowledge/parfums-de-marly-althair-vs-althair-exclusif-which-should-you-buy",
   "https://www.johnlewis.com/parfums-de-marly-althair-eau-de-parfum/p111043859"
  ]
 },
 {
  "nombre": "Valaya",
  "marca": "Parfums de Marly",
  "clave": "valaya parfums de marly",
  "concentracion": "EDP",
  "anio": 2023,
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
   "almizclado",
   "floral",
   "afrutado",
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
  "resumen": "Un almizcle limpio y aldehídico con un toque de melocotón blanco y azahar. Transmite sensación de ropa recién lavada y piel cuidada, muy versátil para el día.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/parfums-de-marly-valaya",
   "https://www.parfumo.com/Perfumes/Parfums_de_Marly/valaya-eau-de-parfum",
   "https://scentsamples.uk.com/products/parfums-de-marly-valaya-eau-de-parfum"
  ]
 },
 {
  "nombre": "Oriana",
  "marca": "Parfums de Marly",
  "clave": "oriana parfums de marly",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Nata",
    "normalizado": "nata",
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
    "nombre": "Ambreta",
    "normalizado": "ambreta",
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
   "afrutado",
   "dulce",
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
  "resumen": "Frutos rojos y azahar sobre una base cremosa de malvavisco, nata y vainilla. Es dulce y juguetón, con un fondo almizclado suave que lo hace cómodo de llevar.",
  "fuentes": [
   "https://www.scentbox.com/shop/details.cfm?id=130260",
   "https://parfumerienasreen.com/products/oriana-sample",
   "https://perfumenez.com/blogs/perfume-guide/parfums-de-marly-oriana-review/"
  ]
 },
 {
  "nombre": "Carlisle",
  "marca": "Parfums de Marly",
  "clave": "carlisle parfums de marly",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "ambar",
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
  "resumen": "Manzana y nuez moscada abren paso a una rosa envuelta en haba tonka, con un fondo denso de pachulí y vainilla. Es un perfume opulento y abrigado, pensado para noches de invierno.",
  "fuentes": [
   "https://www.fragranceusa.com/products/carlisle-by-parfums-de-marly",
   "https://scentsamples.uk.com/products/parfums-de-marly-carlisle-eau-de-parfum-1",
   "https://www.aurafragrance.com/products/carlisle-parfums-de-marly-unisex-edp"
  ]
 },
 {
  "nombre": "Kalan",
  "marca": "Parfums de Marly",
  "clave": "kalan parfums de marly",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Especias",
    "normalizado": "especias",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "aromatico",
   "fresco-especiado",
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
  "resumen": "Naranja sanguina y pimienta negra dan un arranque vivo que se suaviza con lavanda y azahar. El fondo de maderas, musgo y haba tonka aporta calidez sin perder frescura.",
  "fuentes": [
   "https://www.scentsplit.com/products/parfums-de-marly-kalan-sample-decants",
   "https://www.jomashop.com/parfums-de-marly-mens-kalan-edp-spray-4-2-oz-fragrances-3700578525000.html",
   "https://scentsamples.uk.com/products/parfums-de-marly-eau-de-parfum-zzz"
  ]
 },
 {
  "nombre": "Layton Exclusif",
  "marca": "Parfums de Marly",
  "clave": "layton exclusif parfums de marly",
  "concentracion": "PARFUM",
  "anio": 2017,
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cipriol",
    "normalizado": "cipriol",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "amaderado",
   "calido-especiado",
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
  "resumen": "Versión más oscura y densa del Layton, donde la manzana y la lavanda conviven con canela y oud. El fondo de maderas, pachulí y vainilla lo vuelve rico y persistente, muy de noche.",
  "fuentes": [
   "https://parfums-de-marly.com/products/layton-exclusif",
   "https://parfumerienasreen.com/blogs/news/fragrance-spotlight-parfums-de-marly-layton"
  ]
 },
 {
  "nombre": "Side Effect",
  "marca": "Initio",
  "clave": "side effect initio",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ron",
    "normalizado": "ron",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Hedione",
    "normalizado": "hedione",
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
   "tabaco",
   "calido-especiado",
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
  "resumen": "Ron, tabaco y canela forman un conjunto embriagador y dulce, con azafrán y vainilla redondeando el fondo. Es intenso y seductor, claramente un perfume de noche y de frío.",
  "fuentes": [
   "https://us.initioparfums.com/products/side-effect",
   "https://fragranceinsider.com/products/side-effect",
   "https://www.fragranceusa.com/products/side-effect-by-initio"
  ]
 },
 {
  "nombre": "Oud for Greatness",
  "marca": "Initio",
  "clave": "oud for greatness initio",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "amaderado",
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
  "resumen": "Un oud protagonista, especiado con azafrán y nuez moscada y aligerado por un toque de lavanda. El pachulí y el almizcle le dan un fondo profundo y muy persistente.",
  "fuentes": [
   "https://us.initioparfums.com/products/oud-for-greatness",
   "https://www.parfumo.com/Perfumes/Initio/oud-for-greatness-eau-de-parfum",
   "https://www.fragrancenet.com/fragrances/initio-parfums-prives/oud-for-greatness/eau-de-parfum"
  ]
 },
 {
  "nombre": "Rehab",
  "marca": "Initio",
  "clave": "rehab initio",
  "concentracion": "EDP",
  "anio": 2018,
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "amaderado",
   "almizclado",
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
  "resumen": "Lavanda y bergamota abren un perfume amaderado y almizclado de aire limpio y sereno. Cedro, vetiver y sándalo le dan una estela suave y adictiva que funciona en cualquier época.",
  "fuentes": [
   "https://fragrancetesters.co.uk/products/initio-rehab-eau-de-parfum",
   "https://www.aurafragrance.com/products/rehab-initio-unisex-edp",
   "https://www.decantx.com/products/initio-parfums-rehab-eau-de-parfum-unisex"
  ]
 },
 {
  "nombre": "Musk Therapy",
  "marca": "Initio",
  "clave": "musk therapy initio",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
   "almizclado",
   "floral",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un perfume de almizcles que mezcla cítricos, magnolia y un punto de grosella negra. Se percibe limpio y cercano a la piel, con un fondo cremoso de sándalo.",
  "fuentes": [
   "https://us.initioparfums.com/products/musk-therapy",
   "https://www.olfactoryfactoryllc.com/products/initio-musk-therapy",
   "https://www.harrods.com/en-us/p/initio-parfums-prives-musk-therapy-eau-de-parfum-90ml-000000000006827627"
  ]
 },
 {
  "nombre": "Atomic Rose",
  "marca": "Initio",
  "clave": "atomic rose initio",
  "concentracion": "EDP",
  "anio": 2019,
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
    "nombre": "Hedione",
    "normalizado": "hedione",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Una rosa intensa y luminosa, avivada por pimienta rosa y bergamota y acompañada de jazmín. La vainilla y el ámbar la envuelven en un fondo cálido y sensual.",
  "fuentes": [
   "https://initioparfums.com/products/atomic-rose?variant=41317261836465",
   "https://theparfums.com/products/atomic-rose",
   "https://www.scentsplit.com/products/initio-parfums-atomic-rose-sample-decants"
  ]
 },
 {
  "nombre": "Absolute Aphrodisiac",
  "marca": "Initio",
  "clave": "absolute aphrodisiac initio",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Castóreo",
    "normalizado": "castoreo",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "ambar",
   "almizclado",
   "cuero",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Vainilla y ámbar con un matiz animálico de castóreo, cuero y almizcle. Es sensual, cálido y pegado a la piel, pensado para la noche.",
  "fuentes": [
   "https://www.fragranceusa.com/collections/initio/products/absolute-aphrodisiac-by-initio?variant=30300505047126",
   "https://scentverdict.com/perfume/initio-parfums-prives-absolute-aphrodisiac-eau-de-parfum",
   "https://theparfums.com/products/absolute-aphrodisiac"
  ]
 },
 {
  "nombre": "Naxos",
  "marca": "Xerjoff",
  "clave": "naxos xerjoff",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
   }
  ],
  "familias": [
   "tabaco",
   "dulce",
   "aromatico",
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
  "resumen": "Lavanda y cítricos sicilianos dan paso a miel, canela y una hoja de tabaco dulce. El resultado es cálido y refinado, con un fondo de vainilla y haba tonka muy confortable.",
  "fuentes": [
   "https://www.xerjoff.com/en-us/products/naxos-eau-de-parfum",
   "https://www.noteboxd.com/fragrance/xerjoff/naxos",
   "https://perfumedefrance.com/products/xerjoff-naxos-perfume"
  ]
 },
 {
  "nombre": "Erba Pura",
  "marca": "Xerjoff",
  "clave": "erba pura xerjoff",
  "concentracion": "EDP",
  "anio": 2019,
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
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
   "citrico",
   "dulce",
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
  "resumen": "Cítricos jugosos y un cesto de frutas mediterráneas sobre un fondo de ámbar, vainilla y almizcle blanco. Es radiante, dulce y con mucha estela.",
  "fuentes": [
   "https://www.xerjoff.com/en-us/products/erba-pura-eau-de-parfum",
   "https://beautinow.com/products/xerjoff-erba-pura-eau-de-parfum/",
   "https://scentsamples.uk.com/products/xerjoff-erba-pura-eau-de-parfum"
  ]
 },
 {
  "nombre": "Alexandria II",
  "marca": "Xerjoff",
  "clave": "alexandria ii xerjoff",
  "concentracion": "EDP",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "amaderado",
   "ambar",
   "calido-especiado",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Manzana, canela y lavanda abren una composición lujosa que evoluciona hacia rosa y cedro. El fondo de oud, sándalo, ámbar y vainilla es suntuoso y muy duradero.",
  "fuentes": [
   "https://www.xerjoff.com/en-us/products/alexandria-ll-parfum",
   "https://basenotes.com/fragrances/oud-stars-alexandria-ii-by-xerjoff.26154727",
   "https://theparfums.com/products/alexandria-ii"
  ]
 },
 {
  "nombre": "Renaissance",
  "marca": "Xerjoff",
  "clave": "renaissance xerjoff",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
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
  "resumen": "Un cóctel de cítricos con hoja de menta fresca y un toque floral de rosa y lirio de los valles. Es chispeante y limpio, con un fondo ligero de almizcle y cedro, perfecto para el calor.",
  "fuentes": [
   "https://www.xerjoff.com/en-us/products/renaissance-eau-de-parfum",
   "https://www.venbafragrance.com/products/xerjoff-renaissance-edp"
  ]
 },
 {
  "nombre": "Torino21",
  "marca": "Xerjoff",
  "clave": "torino21 xerjoff",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Tomillo",
    "normalizado": "tomillo",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Verbena",
    "normalizado": "verbena",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "aromatico",
   "fresco",
   "citrico",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Menta, limón y hierbas mediterráneas crean una sensación muy fresca y verde. La lavanda y la verbena mantienen ese aire limpio hasta un fondo almizclado ligero.",
  "fuentes": [
   "https://www.venbafragrance.com/products/xerjoff-torino21-edp-3-4-oz",
   "https://www.scentsamples.com/products/xerjoff-torino-21-eau-de-parfum",
   "https://perfumeinsight.com/torino21-by-xerjoff-complete-perfume/"
  ]
 },
 {
  "nombre": "Lira",
  "marca": "Xerjoff",
  "clave": "lira xerjoff",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
   "gourmand",
   "dulce",
   "calido-especiado",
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
  "resumen": "Naranja sanguina y lavanda sobre un corazón de canela y flores, que acaba en caramelo y vainilla. Es un gourmand alegre y goloso, muy agradable en los meses fríos.",
  "fuentes": [
   "https://www.xerjoff.com/en-us/products/lira-eau-de-parfum",
   "https://www.venbafragrance.com/products/xerjoff-lira",
   "https://www.fragranceusa.com/products/lira-by-xerjoff"
  ]
 },
 {
  "nombre": "Uden",
  "marca": "Xerjoff",
  "clave": "uden xerjoff",
  "concentracion": "EDP",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "dulce",
   "gourmand",
   "citrico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Cítricos brillantes que se oscurecen con ron, maderas y rosa. El fondo de café y vainilla le da un carácter cálido y algo goloso.",
  "fuentes": [
   "https://www.fragranceusa.com/products/uden-by-xerjoff",
   "https://www.jomashop.com/xerjoff-unisex-uden-edp-spray-1-7-oz-fragrances-8033488151522.html",
   "https://www.olfastory.com/en/perfume/xerjoff-uden"
  ]
 },
 {
  "nombre": "Interlude Man",
  "marca": "Amouage",
  "clave": "interlude man amouage",
  "concentracion": "EDP",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   "resinoso",
   "ambar",
   "amaderado",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Una explosión de incienso, resinas y ámbar con un arranque especiado de orégano y pimienta. El fondo de oud y cuero lo hace denso, ahumado y muy proyectado.",
  "fuentes": [
   "https://amouage.com/products/interlude-man-100ml",
   "https://www.olfactoryfactoryllc.com/products/amouage-interlude-man",
   "https://kafkaesqueblog.com/2013/08/04/perfume-review-amouage-interlude-man/"
  ]
 },
 {
  "nombre": "Reflection Man",
  "marca": "Amouage",
  "clave": "reflection man amouage",
  "concentracion": "EDP",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Petit grain",
    "normalizado": "petit grain",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
   }
  ],
  "familias": [
   "floral",
   "amaderado",
   "atalcado",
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
  "resumen": "Un floral blanco masculino de neroli, jazmín e iris, abierto con romero y pimienta. Las maderas del fondo le dan elegancia y lo hacen muy versátil.",
  "fuentes": [
   "https://amouage.com/products/reflection-man-100ml",
   "https://www.parfumo.com/Perfumes/Amouage/Reflection_Man",
   "https://www.nordstrom.com/s/reflection-eau-de-parfum/7262244"
  ]
 },
 {
  "nombre": "Jubilation XXV",
  "marca": "Amouage",
  "clave": "jubilation xxv amouage",
  "concentracion": "EDP",
  "anio": 2008,
  "notas": [
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Davana",
    "normalizado": "davana",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Mora",
    "normalizado": "mora",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Laurel",
    "normalizado": "laurel",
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
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Semillas de apio",
    "normalizado": "semillas de apio",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 18
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 19
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 20
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 21
   },
   {
    "nombre": "Siempreviva",
    "normalizado": "siempreviva",
    "nivel": "FONDO",
    "orden": 22
   }
  ],
  "familias": [
   "resinoso",
   "ambar",
   "afrutado",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Una composición barroca de incienso, frutos oscuros y miel especiada. Las resinas, el oud y el musgo del fondo le dan profundidad y una estela majestuosa.",
  "fuentes": [
   "https://www.harrods.com/en-us/p/amouage-jubilation-xxv-eau-de-parfum-100ml-000000000007258810",
   "https://www.cosmeticsnow.com/iteminfo/amouage-jubilation-xxv-eau-de-parfum-spray-100ml",
   "https://zgoperfumery.com/products/amouage-jubilation-xxv-man-eau-de-parfum"
  ]
 },
 {
  "nombre": "Guidance",
  "marca": "Amouage",
  "clave": "guidance amouage",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Avellana",
    "normalizado": "avellana",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "ambar",
   "floral",
   "dulce",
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
  "resumen": "Pera y avellana con un velo de incienso dan paso a un corazón floral de rosa, jazmín y osmanthus. El fondo de sándalo, labdanum y vainilla es cremoso y envolvente.",
  "fuentes": [
   "https://amouage.com/products/100ml-guidance",
   "https://www.decantx.com/products/amouage-guidance-eau-de-parfum-unisex",
   "https://www.venbafragrance.com/products/amouage-guidance-edp"
  ]
 },
 {
  "nombre": "Epic Man",
  "marca": "Amouage",
  "clave": "epic man amouage",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Macis",
    "normalizado": "macis",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Mirto",
    "normalizado": "mirto",
    "nivel": "SALIDA",
    "orden": 7
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Castóreo",
    "normalizado": "castoreo",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "especiado",
   "resinoso",
   "amaderado",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un perfume de especias e incienso que evoca rutas de caravanas, con comino, azafrán y cardamomo. Mirra, oud y cuero construyen un fondo oscuro y misterioso.",
  "fuentes": [
   "https://amouage.com/products/epic-man-100ml",
   "https://www.decantx.com/products/amouage-epic-man-eau-de-parfum-for-men",
   "https://xtraitperfumery.com/products/amouage-epic-man"
  ]
 },
 {
  "nombre": "Memoir Man",
  "marca": "Amouage",
  "clave": "memoir man amouage",
  "concentracion": "EDP",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Ajenjo",
    "normalizado": "ajenjo",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "aromatico",
   "cuero",
   "amaderado",
   "fougere"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Ajenjo y hierbas verdes abren un perfume amargo y aromático que se vuelve más oscuro con incienso y rosa. El fondo de cuero, musgo y maderas le da un carácter introspectivo y con mucha presencia.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Amouage/Memoir_Man",
   "https://basenotes.com/fragrances/memoir-man-amouage.26131757",
   "https://decantboutique.com/product/amouage-memoir-man-edp/"
  ]
 },
 {
  "nombre": "Search",
  "marca": "Amouage",
  "clave": "search amouage",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cade",
    "normalizado": "cade",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "citrico",
   "amaderado",
   "resinoso",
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
  "resumen": "Cítricos muy frescos se encuentran con incienso, pimienta y elemí. El fondo de cade y vetiver aporta un matiz ahumado y seco que le da personalidad.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/amouage-search",
   "https://www.decantx.com/products/amouage-search-eau-de-parfum-unisex",
   "https://www.zgoperfumery.com/amouage-search-eau-de-parfum/"
  ]
 },
 {
  "nombre": "Reflection Woman",
  "marca": "Amouage",
  "clave": "reflection woman amouage",
  "concentracion": "EDP",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "SALIDA",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Un floral luminoso de magnolia y jazmín con un arranque verde de hojas y fresia. Las maderas suaves del fondo lo mantienen elegante y sereno.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Amouage/Reflection_Woman",
   "https://www.decantx.com/products/amouage-reflection-woman-eau-de-parfum-for-women",
   "https://www.thescentsampler.com/products/amouage-reflection-woman-eau-de-parfum"
  ]
 },
 {
  "nombre": "Gypsy Water",
  "marca": "Byredo",
  "clave": "gypsy water byredo",
  "concentracion": "EDP",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Agujas de pino",
    "normalizado": "agujas de pino",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
   "amaderado",
   "aromatico",
   "fresco",
   "resinoso"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Cítricos, enebro y agujas de pino evocan un bosque al aire libre, con un hilo de incienso. La vainilla y el sándalo le dan un final suave y acogedor.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/byredo-gypsy-water",
   "https://www.parfumo.com/Perfumes/Byredo/Gypsy_Water_Eau_de_Parfum",
   "https://scentsamples.uk.com/products/byredo-gypsy-water-eau-de-parfum"
  ]
 },
 {
  "nombre": "Mojave Ghost",
  "marca": "Byredo",
  "clave": "mojave ghost byredo",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Zapote",
    "normalizado": "zapote",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 7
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
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Ambreta y una fruta exótica abren un floral seco y etéreo de magnolia y violeta. Las maderas y el almizcle le dan un aire limpio, sutil y fácil de llevar.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/mojave-ghost-byredo",
   "https://www.parfumo.com/Perfumes/Byredo/Mojave_Ghost_Eau_de_Parfum",
   "https://www.fragrancenet.com/fragrances/byredo/mojave-ghost-byredo/eau-de-parfum"
  ]
 },
 {
  "nombre": "Bal d'Afrique",
  "marca": "Byredo",
  "clave": "bal d'afrique byredo",
  "concentracion": "EDP",
  "anio": 2009,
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
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Tagete",
    "normalizado": "tagete",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Buchú",
    "normalizado": "buchu",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
   }
  ],
  "familias": [
   "citrico",
   "floral",
   "amaderado",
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
  "resumen": "Cítricos y tagete abren un perfume alegre y soleado con violeta y jazmín. El fondo de vetiver, cedro y almizcle lo mantiene cálido y suave.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Byredo/Bal_d_Afrique_Eau_de_Parfum",
   "https://www.olfastory.com/en/perfume/byredo-bal-d-afrique",
   "https://scentsamples.uk.com/collections/byredo/products/byredo-bal-d-afrique-eau-de-parfum"
  ]
 },
 {
  "nombre": "Blanche",
  "marca": "Byredo",
  "clave": "blanche byredo",
  "concentracion": "EDP",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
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
   "almizclado",
   "floral",
   "atalcado",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Aldehídos y flores blancas recrean la sensación de sábanas limpias y algodón. Es un almizcle pulcro y minimalista, discreto y muy versátil.",
  "fuentes": [
   "https://www.byredo.com/us_en/p/blanche-eau-de-parfum",
   "https://www.olfastory.com/en/perfume/byredo-blanche"
  ]
 },
 {
  "nombre": "Rose of No Man's Land",
  "marca": "Byredo",
  "clave": "rose of no man's land byredo",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Flor de frambuesa",
    "normalizado": "flor de frambuesa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Papiro",
    "normalizado": "papiro",
    "nivel": "FONDO",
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
   "floral",
   "especiado",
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
  "resumen": "Una rosa fresca y algo picante gracias a la pimienta rosa, con un matiz afrutado de frambuesa. El papiro y el ámbar le dan un fondo seco y cálido.",
  "fuentes": [
   "https://www.fragrancefragrance.com/fragrances/byredo-rose-of-no-man-s-land-eau-de-parfum",
   "https://scentsamples.uk.com/products/byredo-rose-of-no-man-s-land-eau-de-parfum",
   "https://www.cosmeticsnow.com/iteminfo/byredo-rose-of-nomans-land-eau-de-parfum-spray-50ml"
  ]
 },
 {
  "nombre": "Super Cedar",
  "marca": "Byredo",
  "clave": "super cedar byredo",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "amaderado",
   "almizclado",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un cedro limpio y lápiz suavizado por un toque de rosa y almizcle. Es minimalista, seco y muy fácil de llevar en el día a día.",
  "fuentes": [
   "https://www.scentsamples.com/products/byredo-super-cedar-eau-de-parfum",
   "https://www.scentdecant.com/products/super-cedar-byredo-perfume",
   "https://www.luckyscent.com/products/super-cedar-by-byredo"
  ]
 },
 {
  "nombre": "Bibliothèque",
  "marca": "Byredo",
  "clave": "bibliotheque byredo",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Abedul",
    "normalizado": "abedul",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "cuero",
   "afrutado",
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
  "resumen": "Ciruela madura y violeta sobre un cuero suave que recuerda a libros viejos. El abedul, el pachulí y la vainilla le dan un fondo cálido y acogedor.",
  "fuentes": [
   "https://www.byredo.com/us_en/p/bibliotheque-eau-de-parfum",
   "https://www.olfastory.com/en/perfume/byredo-bibliotheque",
   "https://fragplace.com/en/fragrances/10006/byredo/bibliotheque"
  ]
 },
 {
  "nombre": "Mixed Emotions",
  "marca": "Byredo",
  "clave": "mixed emotions byredo",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Mate",
    "normalizado": "mate",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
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
   "verde",
   "amaderado",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Grosella negra y mate abren paso a un té negro con hoja de violeta. El abedul y el papiro aportan un fondo seco y ligeramente ahumado.",
  "fuentes": [
   "https://www.luckyscent.com/products/mixed-emotions-by-byredo",
   "https://www.cosmeticsnow.com/iteminfo/byredo-mixed-emotions-eau-de-parfum-spray-100ml",
   "https://www.perfumerflavorist.com/fragrance/fine-fragrance/news/21867980/byredo-announces-mixed-emotions-unisex-fragranc"
  ]
 },
 {
  "nombre": "Santal 33",
  "marca": "Le Labo",
  "clave": "santal 33 le labo",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Papiro",
    "normalizado": "papiro",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "cuero",
   "especiado",
   "atalcado"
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
  "resumen": "Sándalo y cedro dominan un perfume seco y cremoso, especiado con cardamomo y matizado por iris y violeta. El cuero y el almizcle del fondo le dan un aire urbano muy reconocible.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/santal-33-le-labo",
   "https://www.osmoz.com/perfumes/le-labo/4568/santal-33",
   "https://scentverdict.com/perfume/le-labo-santal-33-eau-de-parfum"
  ]
 },
 {
  "nombre": "Another 13",
  "marca": "Le Labo",
  "clave": "another 13 le labo",
  "concentracion": "EDP",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Salicilato de amilo",
    "normalizado": "salicilato de amilo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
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
    "nombre": "Iso E Super",
    "normalizado": "iso e super",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "almizclado",
   "ambar",
   "amaderado",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un perfume de moléculas almizcladas y ambaradas con un leve toque afrutado de pera y manzana. Se funde con la piel y deja una estela limpia, abstracta y muy personal.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/another-13-le-labo",
   "https://www.fragrancesline.com/products/another-13-perfume-fragrance-sample-decant",
   "https://www.findafragrance.com/fragrance-reviews/another-13-eau-de-parfum"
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
