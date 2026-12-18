-- Catalogo precargado: lote-005 (39 fichas).
-- Generado con `npm run catalogo -- lote-005` a partir de datos/catalogo/lote-005.json.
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
  "nombre": "Bitter Peach",
  "marca": "Tom Ford",
  "clave": "bitter peach tom ford",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Coñac",
    "normalizado": "conac",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Davana",
    "normalizado": "davana",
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
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Estoraque",
    "normalizado": "estoraque",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "afrutado",
   "gourmand",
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
  "resumen": "Un melocotón maduro y jugoso empapado en licores, con el ron y el coñac dándole un punto embriagador. Se asienta sobre una base cremosa de vainilla, maderas y bálsamos que lo vuelve envolvente. Pensado para noches frías y para quien quiere un dulzor adulto, nada infantil.",
  "fuentes": [
   "https://basenotes.com/fragrances/bitter-peach-by-tom-ford.26161752",
   "https://www.olfastory.com/en/perfume/bitter-peach/composition"
  ]
 },
 {
  "nombre": "Soleil Blanc",
  "marca": "Tom Ford",
  "clave": "soleil blanc tom ford",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Pistacho",
    "normalizado": "pistacho",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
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
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "floral",
   "ambar",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Evoca la piel caliente después de un día de playa: flores blancas solares, un toque de coco y un fondo ambarado. El pistacho y el cardamomo de la salida le dan un matiz cremoso y algo especiado. Luminoso y relajado, brilla sobre todo con calor.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/soleil-blanc/composition",
   "https://www.fragrancex.com/products/tom-ford/tom-ford-soleil-blanc-perfume"
  ]
 },
 {
  "nombre": "Black Orchid",
  "marca": "Tom Ford",
  "clave": "black orchid tom ford",
  "concentracion": "EDP",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Trufa",
    "normalizado": "trufa",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Madera de loto",
    "normalizado": "madera de loto",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "FONDO",
    "orden": 17
   }
  ],
  "familias": [
   "oriental",
   "floral",
   "gourmand",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oscuro y opulento, mezcla flores densas con un matiz terroso de trufa y un fondo de chocolate, pachulí e incienso. Tiene mucha presencia y una estela que no pasa desapercibida. Es un perfume de noche y de frío, para quien busca algo dramático.",
  "fuentes": [
   "https://basenotes.com/fragrances/black-orchid-eau-de-parfum-by-tom-ford.26125725",
   "https://www.olfastory.com/en/perfume/black-orchid",
   "https://www.osmoz.com/perfumes/tom-ford/2704/black-orchid"
  ]
 },
 {
  "nombre": "Noir de Noir",
  "marca": "Tom Ford",
  "clave": "noir de noir tom ford",
  "concentracion": "EDP",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Trufa",
    "normalizado": "trufa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Notas florales",
    "normalizado": "notas florales",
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
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "chipre",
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
  "resumen": "Una rosa negra y aterciopelada rodeada de azafrán, trufa y un fondo terroso de pachulí, oud y musgo. La vainilla suaviza el conjunto sin quitarle su aire sombrío. Es denso y muy nocturno, ideal para el invierno.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/noir-de-noir/composition",
   "https://www.fragrancefragrance.com/fragrances/tom-ford-noir-de-noir-eau-de-parfum"
  ]
 },
 {
  "nombre": "Rose Prick",
  "marca": "Tom Ford",
  "clave": "rose prick tom ford",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Pimienta de Sichuan",
    "normalizado": "pimienta de sichuan",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cúrcuma",
    "normalizado": "curcuma",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
  "resumen": "Un ramo de varias rosas con espinas: la pimienta de Sichuan y la cúrcuma le dan un arranque picante y vibrante. Después el pachulí y la tonka redondean la flor con un fondo cálido y terroso. Una rosa moderna, con carácter y fácil de llevar en entretiempo.",
  "fuentes": [
   "https://www.temptalia.com/tom-ford-rose-prick-perfume-review/",
   "https://reallyree.com/tom-ford-rose-prick-eau-de-parfum-review/",
   "https://www.fragrancenet.com/perfume/tom-ford/tom-ford-rose-prick/eau-de-parfum"
  ]
 },
 {
  "nombre": "Vanilla Sex",
  "marca": "Tom Ford",
  "clave": "vanilla sex tom ford",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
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
    "nombre": "Notas florales",
    "normalizado": "notas florales",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "gourmand",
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
  "resumen": "Una vainilla protagonista que abre con un toque de almendra amarga casi de mazapán. Con el tiempo se vuelve cremosa y cálida sobre sándalo y tonka. Es un perfume de piel, cómodo y sensual, muy apetecible en los meses fríos.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/vanilla-sex/composition",
   "https://www.scentedsamples.co.uk/products/tom-ford-vanilla-sex"
  ]
 },
 {
  "nombre": "Ombré Leather",
  "marca": "Tom Ford",
  "clave": "ombre leather tom ford",
  "concentracion": "PARFUM",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "cuero",
   "amaderado",
   "floral",
   "tabaco"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Versión más concentrada y redonda del cuero de la casa, con hoja de violeta y cedro en la entrada. El jazmín y el iris aportan suavidad antes de un fondo de cuero, maderas y tabaco verde. Profundo y elegante, rinde mejor con frío y por la noche.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/tom-ford-ombre-leather-parfum/composition",
   "https://leparfumier.com/en/products/tom-ford-ombre-leather-pour-homme-parfum",
   "https://www.jomashop.com/tom-ford-unisex-ombre-leather-edp-spray-3-4-oz-fragrances-888066117692.html"
  ]
 },
 {
  "nombre": "Loewe 7",
  "marca": "Loewe",
  "clave": "loewe 7 loewe",
  "concentracion": "EDT",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "especiado",
   "resinoso"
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
  "resumen": "Combina el chispazo de la pimienta y la manzana roja con un corazón de incienso suavizado por flores. El cedro y el vetiver le dan un fondo seco y elegante. Es un amaderado sobrio y versátil, válido tanto para la oficina como para salir.",
  "fuentes": [
   "https://www.primor.eu/es_es/loewe-loewe-7-112448.html",
   "https://www.perfumeriasana.com/loewe-7-eau-de-toilette/31333",
   "https://makeup.es/product/18558/"
  ]
 },
 {
  "nombre": "Solo Loewe",
  "marca": "Loewe",
  "clave": "solo loewe loewe",
  "concentracion": "EDT",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Guayaba",
    "normalizado": "guayaba",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Tomillo",
    "normalizado": "tomillo",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Alcaravea",
    "normalizado": "alcaravea",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Anís",
    "normalizado": "anis",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 18
   }
  ],
  "familias": [
   "aromatico",
   "calido-especiado",
   "amaderado",
   "citrico"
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
  "resumen": "Abre cítrico y aromático, con lavanda y hierbas, y enseguida se calienta con canela, anís y nuez moscada. El fondo de ámbar, vainilla y musgo lo deja suave y algo dulce. Un clásico masculino cómodo, con un toque especiado muy reconocible.",
  "fuentes": [
   "https://makeup.es/product/19589/",
   "https://www.perfumenvio.com/es/loewe-solo-loewe-men-edt-100-ml.html",
   "https://www.samparfums.es/es/fragancias-masculinas/loewe-solo-eau-de-toilette-13050.html"
  ]
 },
 {
  "nombre": "Esencia",
  "marca": "Loewe",
  "clave": "esencia loewe",
  "concentracion": "EDT",
  "anio": 1988,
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
    "nombre": "Estragón",
    "normalizado": "estragon",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "CORAZON",
    "orden": 14
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 18
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 19
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 20
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 21
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 22
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 23
   }
  ],
  "familias": [
   "aromatico",
   "cuero",
   "chipre",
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
  "resumen": "Un masculino de corte clásico que empieza herbal y verde, con estragón, lavanda y enebro. Pasa por un corazón especiado y floral hasta asentarse en un fondo de cuero, musgo y maderas. Serio y con mucha personalidad, encaja mejor en otoño e invierno.",
  "fuentes": [
   "https://makeup.es/product/19587/",
   "https://www.primor.eu/es_es/loewe-esencia-pour-homme-112450.html?fjs_rpid=4AM02162",
   "https://perfumesdemarca.com.mx/products/esencia-pour-homme-de-loewe-edt-100ml-para-hombre"
  ]
 },
 {
  "nombre": "Agua de Loewe Él",
  "marca": "Loewe",
  "clave": "agua de loewe el loewe",
  "concentracion": "EDT",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Yuzu",
    "normalizado": "yuzu",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   "citrico",
   "afrutado",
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
  "resumen": "Una explosión de cítricos con yuzu y pomelo que se apoya en frutas jugosas como la piña y la manzana. Un fondo limpio de almizcle y maderas claras lo mantiene ligero. Perfecto para el calor y para el día a día.",
  "fuentes": [
   "https://www.blueperfumeria.com/products/agua-de-loewe-el-eau-de-toilette-150ml-hombre",
   "https://www.outletparfum.es/producto/agua-de-loewe-el-eau-de-toilettte-50ml/",
   "https://perfumesdemarca.com.mx/products/agua-de-loewe-el-de-loewe-edt-150ml-para-hombre"
  ]
 },
 {
  "nombre": "Loewe pour Homme",
  "marca": "Loewe",
  "clave": "loewe pour homme loewe",
  "concentracion": "EDT",
  "anio": 1974,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
   "fougere",
   "aromatico",
   "citrico",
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
  "resumen": "Un fougère de la vieja escuela: cítricos, albahaca y lavanda sobre un fondo de musgo de roble y vetiver. Huele a limpio y a afeitado clásico, con elegancia discreta. Funciona sobre todo de día y en temperaturas templadas.",
  "fuentes": [
   "https://beautyhouse.com/products/loewe-pour-homme-eau-de-toilette-for-men",
   "https://www.elcorteingles.es/perfumeria/A20618246-8426017052993-pr-eau-de-toilette-loewe-pour-homme-150-ml-loewe-150-ml/",
   "https://www.parfumo.com/Perfumes/Loewe/Loewe_para_Hombre"
  ]
 },
 {
  "nombre": "Agua Fresca",
  "marca": "Adolfo Domínguez",
  "clave": "agua fresca adolfo dominguez",
  "concentracion": "EDT",
  "anio": 1993,
  "notas": [
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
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
    "nombre": "Mejorana",
    "normalizado": "mejorana",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Abrótano",
    "normalizado": "abrotano",
    "nivel": "SALIDA",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Pino",
    "normalizado": "pino",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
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
  "resumen": "Fresco y herbal, abre con cítricos y mejorana y continúa con lavanda, romero y enebro. El fondo de vetiver, pino y musgo le da un aire de bosque mediterráneo. Un clásico ligero y sin complicaciones para el día y el buen tiempo.",
  "fuentes": [
   "https://www.notino.es/adolfo-dominguez/agua-fresca-for-men-eau-de-toilette-para-hombre/",
   "https://elcorteingles.es/perfumeria/A42972948-eau-de-toilette-agua-fresca-120-ml-adolfo-dominguez",
   "https://www.druni.es/agua-fresca-adolfo-dominguez-eau-toilette-hombre"
  ]
 },
 {
  "nombre": "Blue Seduction",
  "marca": "Antonio Banderas",
  "clave": "blue seduction antonio banderas",
  "concentracion": "EDT",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Melón",
    "normalizado": "melon",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "marino",
   "fresco",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un acuático afrutado con melón, menta y manzana verde que transmite frescor inmediato. Un toque de especias y café le da algo de calidez antes de un fondo ambarado y amaderado. Sencillo y agradable para el verano y el uso diario.",
  "fuentes": [
   "https://perfumesdelolimpo.com/producto/blue-seduction-antonio-banderas-200ml-edt-hombre/",
   "https://www.bellaroma.mx/antonio-banderas-blue-seduction-perfume-hombre-2/",
   "https://www.parfumerie.com.ar/blue-seduction-for-men-edt-50ml-new-rv152070"
  ]
 },
 {
  "nombre": "The Icon",
  "marca": "Antonio Banderas",
  "clave": "the icon antonio banderas",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
   }
  ],
  "familias": [
   "cuero",
   "aromatico",
   "amaderado",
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
  "resumen": "Abre con pomelo y pimienta y pasa a un corazón de ante suave con lavanda y ciprés. El fondo resinoso de benjuí, ládano y pachulí le da calidez y duración. Un masculino moderno con toque de cuero, cómodo en los meses frescos.",
  "fuentes": [
   "https://www.tiendasekono.com/the-icon-edp-100-ml-antonio-b61999332-5002076.html",
   "https://aromasyrecuerdos.com/producto/the-icon-the-perfume-eau-de-parfum-antonio-banderas-hombres/",
   "https://www.donbosco.com.uy/catalogo/the-icon-eau-de-parfum-antonio-banderas-100-ml_00230079_0023079"
  ]
 },
 {
  "nombre": "Massimo Dutti",
  "marca": "Massimo Dutti",
  "clave": "massimo dutti massimo dutti",
  "concentracion": "EDT",
  "anio": 1988,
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un fougère clásico de lavanda y cítricos con un corazón de especias cálidas como el clavo y la canela. El fondo de musgo, ládano y pachulí le da un aire tradicional y pulcro. Discreto y fiable para el día.",
  "fuentes": [
   "https://cholloblog.com/chollo/eau-de-toilette-massimo-dutti-200-ml-por-solo-1195-euros-minimo-historico/",
   "https://www.biuky.es/hombre/massimo-dutti/massimo-dutti-eau-de-toilette-100ml",
   "https://www.carethy.es/salud-belleza/massimo-dutti/massimo-dutti-eau-de-toilette-200ml"
  ]
 },
 {
  "nombre": "For Him Bleu Noir",
  "marca": "Narciso Rodriguez",
  "clave": "for him bleu noir narciso rodriguez",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Ébano",
    "normalizado": "ebano",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "amaderado",
   "almizclado",
   "especiado"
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
  "resumen": "Un almizcle limpio rodeado de maderas oscuras como el ébano y el cedro, con la bergamota y la pimienta dándole brillo al inicio. Es sobrio, elegante y muy pegado a la piel. Funciona bien en oficina y en citas, sobre todo con fresco.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/for-him-bleu-noir-eau-de-parfum/composition",
   "https://www.lookfantastic.com/p/narciso-rodriguez-for-him-bleu-noir-eau-de-parfum-100ml/12127921/"
  ]
 },
 {
  "nombre": "For Him",
  "marca": "Narciso Rodriguez",
  "clave": "for him narciso rodriguez",
  "concentracion": "EDT",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "almizclado",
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
  "resumen": "Construido en torno a un almizcle denso y masculino, con un toque verde de hoja de violeta al principio. El pachulí y el ámbar le dan profundidad sin volverlo dulce. Minimalista y sensual, sirve para casi cualquier ocasión.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/him-eau-de-toilette",
   "https://www.osmoz.com/perfumes/narciso-rodriguez/2566/for-him",
   "https://fragrancelovers.com/products/narciso-rodriguez-for-him-edt"
  ]
 },
 {
  "nombre": "Only the Brave",
  "marca": "Diesel",
  "clave": "only the brave diesel",
  "concentracion": "EDT",
  "anio": 2009,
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
    "nombre": "Estoraque",
    "normalizado": "estoraque",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "cuero",
   "amaderado",
   "ambar",
   "citrico"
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
  "resumen": "Arranca con cítricos limpios y un toque de cilantro, y se va volviendo más cálido con violeta y cedro. Termina en un fondo de cuero y resinas ambaradas con buena duración. Un masculino juvenil y versátil.",
  "fuentes": [
   "https://perfumeriacomas.com/es/diesel-only-the-brave-eau-de-toilette",
   "https://www.perfumeriasana.com/diesel-only-the-brave-eau-de-toilette/37123",
   "https://www.elcorteingles.es/perfumeria/A16586370-eau-de-toilette-only-the-brave-125-ml-diesel/"
  ]
 },
 {
  "nombre": "Fuel for Life Homme",
  "marca": "Diesel",
  "clave": "fuel for life homme diesel",
  "concentracion": "EDT",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
   "aromatico",
   "afrutado",
   "fougere",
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
  "resumen": "Mezcla poco habitual de anís y pomelo que desemboca en lavanda con un toque de frambuesa. El heliotropo aporta un fondo suave y ligeramente almendrado. Desenfadado y dulce sin pasarse, cómodo en entretiempo.",
  "fuentes": [
   "https://makeup.es/product/9717/",
   "https://perfumesdemarca.com.mx/products/fuel-for-life-homme-de-diesel-edt-125ml-para-hombre",
   "https://perfumespararegalo.com/hombre/304-diesel-fuel-for-life-pour-homme-edt-sp.html"
  ]
 },
 {
  "nombre": "Fierce",
  "marca": "Abercrombie & Fitch",
  "clave": "fierce abercrombie & fitch",
  "concentracion": "EDC",
  "anio": 2002,
  "notas": [
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "aromatico",
   "fougere",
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
  "resumen": "Fresco y potente, con abeto y cítricos en la salida y un corazón aromático de romero y salvia. El fondo de almizcle, vetiver y musgo le da una estela limpia y persistente. Un masculino energético que funciona casi todo el año.",
  "fuentes": [
   "https://basenotes.com/fragrances/fierce-by-abercrombie-fitch.26122434",
   "https://www.decantx.com/products/abercrombie-fitch-fierce-eau-de-cologne-for-men",
   "https://www.mensfragrance.co.uk/product/fierce-by-abercrombie-and-fitch/"
  ]
 },
 {
  "nombre": "Authentic Moment Man",
  "marca": "Abercrombie & Fitch",
  "clave": "authentic moment man abercrombie & fitch",
  "concentracion": "EDT",
  "anio": 2022,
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
   "amaderado",
   "ambar",
   "fresco-especiado",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Abre con manzana y bergamota salpicadas de canela, con el ciprés aportando un matiz verde. El neroli da luz al corazón y el fondo de sándalo, ámbar y vainilla lo vuelve suave y cálido. Un perfume amable y fácil para el día.",
  "fuentes": [
   "https://lyko.com/en/abercrombie--fitch/abercrombie---fitch-authentic-moment-men-100-ml",
   "https://makeupstore.com/product/689725/",
   "https://www.decantx.com/products/abercrombie-fitch-authentic-moment-eau-de-toilette-for-men"
  ]
 },
 {
  "nombre": "Toy Boy",
  "marca": "Moschino",
  "clave": "toy boy moschino",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Lino",
    "normalizado": "lino",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "especiado",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un masculino con una rosa especiada en el centro, acompañada de pera, pimienta y clavo. El fondo de vetiver y cashmeran le da cuerpo amaderado y algo de suavidad. Original y con presencia, pensado para salir de noche.",
  "fuentes": [
   "https://www.aromas.es/moschino-toy-boy-perfume-hombre/113496M.html",
   "https://www.primor.eu/es_es/moschino-toy-boy-edp-112400.html",
   "https://perfumeriasgotta.com/es/9675-moschino/toy-boy-eau-de-parfum-hombre.html"
  ]
 },
 {
  "nombre": "This is Him!",
  "marca": "Zadig & Voltaire",
  "clave": "this is him! zadig & voltaire",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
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
   "amaderado",
   "resinoso",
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
  "resumen": "Pomelo y pimienta dan paso a un corazón de incienso ligeramente ahumado endulzado con vainilla. El sándalo cremoso cierra la composición con suavidad. Cálido y moderno, cómodo para el día a día en los meses frescos.",
  "fuentes": [
   "https://www.douglas.es/es/p/3001030845",
   "https://www.druni.es/this-is-him-zadig-voltaire-eau-toilette-hombre",
   "https://perfumeriasgotta.com/es/7581-zadig-voltaire/this-is-him-eau-de-toilette.html"
  ]
 },
 {
  "nombre": "Scuderia Ferrari Black",
  "marca": "Ferrari",
  "clave": "scuderia ferrari black ferrari",
  "concentracion": "EDT",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Lima",
    "normalizado": "lima",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "calido-especiado",
   "afrutado",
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
  "resumen": "Abre con manzana, ciruela y cítricos, y se calienta enseguida con canela y cardamomo. El fondo de vainilla, ámbar y cedro le da un dulzor acogedor. Asequible y agradable para el otoño y el invierno.",
  "fuentes": [
   "https://makeup.es/product/82057/",
   "https://www.fahorro.com/perfume-scuderia-ferrari-black-eau-de-toilette-hombre-125ml.html",
   "https://bixoto.com/es/p/ferrari-scuderia-black-eau-de-toilette-125-ml-s8302269"
  ]
 },
 {
  "nombre": "Voyage",
  "marca": "Nautica",
  "clave": "voyage nautica",
  "concentracion": "EDT",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Loto",
    "normalizado": "loto",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "marino",
   "verde",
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
  "resumen": "Un acuático verde con manzana y hojas frescas que sugiere brisa marina. El loto y la mimosa aportan un toque floral ligero sobre un fondo de cedro y almizcle. Limpio y económico, ideal para el calor y el uso diario.",
  "fuentes": [
   "https://www.nautica.com/nautica-voyage-3.4-oz.-eau-de-toilette/99350078119.html",
   "https://www.scento.com/perfume-database/perfumes/nautica-voyage",
   "https://perfumania.com/products/nautica-voyage-cologne-for-men-edt"
  ]
 },
 {
  "nombre": "Wave for Him",
  "marca": "Hollister",
  "clave": "wave for him hollister",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Bambú",
    "normalizado": "bambu",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Madera flotante",
    "normalizado": "madera flotante",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "aromatico",
   "marino",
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
  "resumen": "Cítricos y hoja de bambú en la salida, seguidos de una lavanda fresca con ciprés y neroli. El fondo de madera flotante, sal y almizcle evoca la costa. Ligero y casual, pensado para el verano.",
  "fuentes": [
   "https://www.theperfumeshop.com/hollister/wave/eau-de-toilette-spray/p/71410EDTJU?varSel=1176601",
   "https://www.beautytheshop.com/us/fragrance/man-fragrance/hollister-wave-for-him-eau-de-toilette-spray-30ml3",
   "https://basenotes.com/fragrances/wave-for-him-by-hollister.26149804"
  ]
 },
 {
  "nombre": "Homme",
  "marca": "Joop!",
  "clave": "homme joop!",
  "concentracion": "EDT",
  "anio": 1989,
  "notas": [
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
   "oriental",
   "dulce",
   "calido-especiado",
   "fougere"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un oriental masculino muy dulce y potente, con azahar y cítricos que dan paso a heliotropo, canela y jazmín. El fondo de vainilla, miel, tabaco y tonka es denso y de larga duración. Un clásico de noche que pide frío y poca cantidad.",
  "fuentes": [
   "https://irisfragancias.com/producto/joop-homme/",
   "https://www.perfumesideal.com/joop-homme-eau-de-toilette-125ml-vaporizador-detalle.html?tmpl=component2&quick=true",
   "https://www.druni.es/joop-homme-eau-toilette-hombre"
  ]
 },
 {
  "nombre": "Encre Noire",
  "marca": "Lalique",
  "clave": "encre noire lalique",
  "concentracion": "EDT",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
  "resumen": "Un retrato del vetiver en su versión más oscura, terrosa y algo ahumada, con el ciprés dándole un aire verde. El cashmeran y el almizcle suavizan el fondo. Austero y muy elegante, para quien aprecia los amaderados secos.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/encre-noire",
   "https://parfumado.com/en-NL/products/lalique-encre-noir-pour-homme-edt",
   "https://www.black-elixir.com/en/products/lalique-encre-noire-pour-homme-eau-de-toilette-100ml"
  ]
 },
 {
  "nombre": "Replica Jazz Club",
  "marca": "Maison Margiela",
  "clave": "replica jazz club maison margiela",
  "concentracion": "EDT",
  "anio": 2013,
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Estoraque",
    "normalizado": "estoraque",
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
   }
  ],
  "familias": [
   "tabaco",
   "ambar",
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
  "resumen": "Recrea un club de jazz con ron, hoja de tabaco y vainilla sobre un fondo resinoso. La salida de pimienta rosa y cítricos le da un arranque luminoso antes de volverse cálido y licoroso. Acogedor y nocturno, ideal con frío.",
  "fuentes": [
   "https://www.maisonmargiela.com/en-us/replica-jazz-club-eau-de-toilette-|-maison-margiela-S33YX0016S10930001.html",
   "https://basenotes.com/fragrances/replica-jazz-club-by-martin-margiela.26140242",
   "https://chicagofragrance.com/products/maison-margiela-jazz-club-replica"
  ]
 },
 {
  "nombre": "Replica By the Fireplace",
  "marca": "Maison Margiela",
  "clave": "replica by the fireplace maison margiela",
  "concentracion": "EDT",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Castaña",
    "normalizado": "castana",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Cade",
    "normalizado": "cade",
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
    "nombre": "Bálsamo de Perú",
    "normalizado": "balsamo de peru",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "gourmand",
   "calido-especiado",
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
  "resumen": "Huele a chimenea encendida: madera ahumada, castañas asadas y un fondo de vainilla balsámica. El clavo y la pimienta rosa avivan la salida. Reconfortante y muy invernal.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/maison-margiela-replica-by-the-fireplace",
   "https://www.fragrancenet.com/fragrances/maison-margiela/replica-by-the-fireplace/edt",
   "https://www.temptalia.com/maison-margiela-replica-by-the-fireplace-perfume-review/"
  ]
 },
 {
  "nombre": "Replica Lazy Sunday Morning",
  "marca": "Maison Margiela",
  "clave": "replica lazy sunday morning maison margiela",
  "concentracion": "EDT",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "almizclado",
   "floral",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Evoca sábanas limpias y una mañana sin prisas, con almizcles blancos y flores suaves. Los aldehídos y la pera dan frescura al inicio y el iris aporta un matiz atalcado. Delicado y cercano a la piel, perfecto para el día.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/maison-margiela-replica-lazy-sunday-morning",
   "https://chicagofragrance.com/products/maison-margiela-replica-lazy-sunday-morning",
   "https://www.jomashop.com/maison-margiela-ladies-replica-lazy-sunday-morning-edt-spray-3-4-oz-fragrances-3605521932464.ht"
  ]
 },
 {
  "nombre": "Replica Coffee Break",
  "marca": "Maison Margiela",
  "clave": "replica coffee break maison margiela",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Leche",
    "normalizado": "leche",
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
   "gourmand",
   "aromatico",
   "fougere",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un café con leche aromático en el que la lavanda y la menta aligeran el conjunto. El fondo cremoso de espuma de leche y maderas lo hace cómodo y nada empalagoso. Un gourmand tranquilo para las mañanas frías.",
  "fuentes": [
   "https://www.maisonmargiela.com/en-us/replica-coffee-break-eau-de-toilette-S33YX0075S11917961.html",
   "https://www.scento.com/perfume-database/perfumes/maison-margiela-replica-coffee-break",
   "https://www.lookfantastic.com/p/maison-margiela-replica-coffee-break-eau-de-toilette-30ml/13183537/"
  ]
 },
 {
  "nombre": "Replica Under the Lemon Trees",
  "marca": "Maison Margiela",
  "clave": "replica under the lemon trees maison margiela",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Lima",
    "normalizado": "lima",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Mate",
    "normalizado": "mate",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Té verde",
    "normalizado": "te verde",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
   "verde",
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
  "resumen": "Una sombra fresca bajo los limoneros: lima, petit grain y cardamomo dan una salida chispeante. El té verde y el mate aportan un matiz herbal y sereno antes de un fondo ligero de cedro y almizcle. Ideal para el calor.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/maison-margiela-replica-under-the-lemon-trees",
   "https://basenotes.com/fragrances/replica-under-the-lemon-trees-by-martin-margiela.26158449",
   "https://www.jomashop.com/maison-margiela-ladies-replica-under-the-lemon-trees-edt-spray-3-4-oz-tester-fragrances-3614272"
  ]
 },
 {
  "nombre": "Replica When the Rain Stops",
  "marca": "Maison Margiela",
  "clave": "replica when the rain stops maison margiela",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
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
    "nombre": "Pino",
    "normalizado": "pino",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "marino",
   "verde",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Capta el olor del jardín justo después de la lluvia, con notas acuáticas, verdes y una rosa húmeda. El fondo de pino, pachulí y musgo añade un toque terroso. Fresco y sereno para primavera y verano.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/maison-margiela-replica-when-the-rain-stops",
   "https://www.jomashop.com/maison-margiela-when-the-rain-stops-edt-3-4-oz-fragrances-3614273612678.html",
   "https://www.justmylook.com/products/maison-margiela-replica-when-the-rain-stops-eau-de-toilette-100ml"
  ]
 },
 {
  "nombre": "Replica Bubble Bath",
  "marca": "Maison Margiela",
  "clave": "replica bubble bath maison margiela",
  "concentracion": "EDT",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Jabón",
    "normalizado": "jabon",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "almizclado",
   "floral",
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
  "resumen": "Huele a baño de espuma: jabón, lavanda y flores suaves sobre almizcles blancos. El coco le da un fondo cremoso y reconfortante. Muy limpio y agradable para el día, especialmente con buen tiempo.",
  "fuentes": [
   "https://www.jomashop.com/maison-margiela-unisex-replica-bubble-bath-edt-spray-1-0-oz-fragrances-3614273185936.html",
   "https://www.decantx.com/products/maison-margiela-replica-bubble-bath-eau-de-toilette-unisex",
   "https://www.perfume.com/maison-margiela/replica-bubble-bath/women-perfume"
  ]
 },
 {
  "nombre": "Replica Sailing Day",
  "marca": "Maison Margiela",
  "clave": "replica sailing day maison margiela",
  "concentracion": "EDT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Algas",
    "normalizado": "algas",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "marino",
   "mineral",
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
  "resumen": "Una jornada de navegación en frasco: aire marino, aldehídos y enebro en la salida. El iris y la rosa aportan suavidad y el fondo de algas y ámbar gris deja un rastro salino. Muy fresco, pensado para el verano.",
  "fuentes": [
   "https://www.maisonmargiela.com/en-us/replica-sailing-day-eau-de-toilette-S33YX0056S11604961.html",
   "https://www.sephora.com/product/replica-sailing-day-P427008",
   "https://www.nordstrom.com/s/maison-margiela-replica-sailing-day-eau-de-toilette-fragrance/4958851"
  ]
 },
 {
  "nombre": "Replica Whispers in the Library",
  "marca": "Maison Margiela",
  "clave": "replica whispers in the library maison margiela",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cipriol",
    "normalizado": "cipriol",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "dulce",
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
  "resumen": "Evoca una vieja biblioteca con maderas pulidas, vainilla y un toque de pimienta. El benjuí y la tonka le dan un fondo cálido y balsámico. Tranquilo e íntimo, ideal para días frescos.",
  "fuentes": [
   "https://preview.maisonmargiela.com/en-ca/replica-whispers-in-the-library-eau-de-toilette-S33YX0059S11721961.html",
   "https://www.jomashop.com/maison-margiela-unisex-replica-whispers-in-the-library-edt-spray-3-4-oz-tester-fragrances-36142",
   "https://scentsamples.uk.com/products/maison-margiela-replica-whispers-in-the-library-eau-de-toilette"
  ]
 },
 {
  "nombre": "Replica Matcha Meditation",
  "marca": "Maison Margiela",
  "clave": "replica matcha meditation maison margiela",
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
    "nombre": "Té verde",
    "normalizado": "te verde",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Matcha",
    "normalizado": "matcha",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Chocolate blanco",
    "normalizado": "chocolate blanco",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "verde",
   "citrico",
   "floral",
   "gourmand"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un té matcha sereno con cítricos luminosos y flores blancas. El chocolate blanco y el benjuí le dan un fondo suave y ligeramente cremoso. Relajante y luminoso, para el día en primavera y verano.",
  "fuentes": [
   "https://www.maisonmargiela.com/en-us/replica-matcha-meditation-eau-de-toilette-S33YX0125SV0046961.html",
   "https://basenotes.com/fragrances/replica-matcha-meditation-by-martin-margiela.26163071",
   "https://www.selfridges.com/US/en/product/maison-margiela-replica-matcha-meditation-eau-de-toilette_R03726241/"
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
