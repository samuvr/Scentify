-- Catalogo precargado: lote-039 (34 fichas).
-- Generado con `npm run catalogo -- lote-039` a partir de datos/catalogo/lote-039.json.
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
  "nombre": "Hawas London",
  "marca": "Rasasi",
  "clave": "hawas london rasasi",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "oriental",
   "especiado",
   "floral",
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
  "resumen": "El Hawas que se aleja del agua: rosa especiada con azafrán y pimienta rosa, y una pera que aligera la entrada. El incienso le da seriedad y el fondo es suave, de maderas claras y vainilla. Más de abrigo que de playa.",
  "fuentes": [
   "https://emiratesoud.co.uk/products/hawas-london-rasasi",
   "https://www.bjutip.com/rasasi-hawas-london-edp-m-100-ml",
   "https://klinq.com/en/rasasi-hawas-london-edp.html",
   "https://fraganty.ai/perfume/hawas-london"
  ]
 },
 {
  "nombre": "Hawas Verde",
  "marca": "Rasasi",
  "clave": "hawas verde rasasi",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Lima",
    "normalizado": "lima",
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
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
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
  "resumen": "La versión verde de Hawas, con lima ácida y manzana crujiente sobre romero. El pachulí y el ámbar le dan un fondo sencillo que evita que se quede en colonia. Fresco y directo, para calor y diario.",
  "fuentes": [
   "https://www.scento.com/perfumes/hawas-verde-rasasi",
   "https://scentverdict.com/perfume/rasasi-hawas-verde-eau-de-parfum",
   "https://emiratesoud.co.uk/products/hawas-verde-rasasi",
   "https://www.notino.co.uk/rasasi/hawas-verde-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "Hawas Pink",
  "marca": "Rasasi",
  "clave": "hawas pink rasasi",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Algodón de azúcar",
    "normalizado": "algodon de azucar",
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
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "floral",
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
  "resumen": "Un Hawas femenino y goloso: azahar con nube de azúcar y un pellizco de canela al principio. La vainilla y el algodón de azúcar mandan en el secado. Dulce sin disimulo, para quien disfruta dejando rastro.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/Rasasi/hawas-pink",
   "https://emiratesoud.co.uk/products/hawas-pink-rasasi",
   "https://www.intenseoud.com/en-gb/products/hawas-pink-eau-de-parfum-spray-100ml-3-4-oz-by-rasasi",
   "https://www.khaleejtimes.com/supplements/modern-arab-identity-unveiling-rasasis-hawas-fire-and-pink?amp=1"
  ]
 },
 {
  "nombre": "Hawas Sapphire",
  "marca": "Rasasi",
  "clave": "hawas sapphire rasasi",
  "concentracion": "EDP",
  "anio": 2026,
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
    "nombre": "Guayaba",
    "normalizado": "guayaba",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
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
  "resumen": "Guayaba y grosella negra dan un arranque tropical con el toque ácido justo. El azahar y el sándalo lo suavizan, y queda un fondo limpio de almizcle y ámbar gris con algo de dulzor. Alegre y muy fácil de llevar.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Rasasi/hawas-sapphire-sapphire",
   "https://www.justmylook.com/products/rasasi-hawas-sapphire-eau-de-parfum-100ml",
   "https://www.intenseoud.com/en-gb/products/hawas-sapphire-eau-de-parfum-100ml-3-4-oz-by-rasasi"
  ]
 },
 {
  "nombre": "Hawas Atlantis",
  "marca": "Rasasi",
  "clave": "hawas atlantis rasasi",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Madera flotante",
    "normalizado": "madera flotante",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
   "marino",
   "fresco",
   "afrutado",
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
  "resumen": "Conserva el esquema acuático y frutal de la casa, con manzana, ciruela y un punto de canela. El fondo de madera flotante y ámbar gris lo vuelve más seco y salino. Pensado para días de calor.",
  "fuentes": [
   "https://www.notino.co.uk/rasasi/hawas-atlantis-eau-de-parfum-for-men/",
   "https://www.intenseoud.com/en-au/products/hawas-atlantis-eau-de-parfum-spray-100ml-3-4-oz-by-rasasi"
  ]
 },
 {
  "nombre": "Hawas Reina",
  "marca": "Rasasi",
  "clave": "hawas reina rasasi",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Frangipani",
    "normalizado": "frangipani",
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
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
    "nombre": "Azúcar",
    "normalizado": "azucar",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 12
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
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Fruta madura y flores blancas con un fondo de postre. El coco y el café le dan cremosidad y un contraste tostado, y la vainilla azucarada lo remata. Femenino, cálido y con mucha presencia.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Rasasi/hawas-reina-reina",
   "https://www.scento.com/perfumes/hawas-reina-rasasi.md",
   "https://www.justmylook.com/products/rasasi-hawas-reina-eau-de-parfum-100ml"
  ]
 },
 {
  "nombre": "La Yuqawam Tobacco Blaze",
  "marca": "Rasasi",
  "clave": "la yuqawam tobacco blaze rasasi",
  "concentracion": "EDP",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "cuero",
   "tabaco",
   "oriental",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Azafrán y albaricoque seco sobre una base de cuero, oud y pachulí. La cumarina aporta ese aire de tabaco rubio que promete el nombre, dulce y algo polvoriento. Elegante y nocturno.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Rasasi/La_Yuqawam_Tobacco_Blaze",
   "https://perfumania.com/products/la-yuqawam-tobacco-blaze-eau-de-parfum",
   "https://rasasistore.com/products/la-yuqawam-tobacco-blaze"
  ]
 },
 {
  "nombre": "Al Wisam Day",
  "marca": "Rasasi",
  "clave": "al wisam day rasasi",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "aromatico",
   "amaderado",
   "fougere",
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
  "resumen": "Masculino de corte clásico, con lavanda, geranio y salvia bien afeitadas. Las maderas y el musgo le dan cuerpo y el oud apenas se insinúa. Un acierto para la oficina.",
  "fuentes": [
   "https://rasasistore.com/products/al-wisam-day",
   "https://www.intenseoud.com/en-gb/products/al-wisam-day-edp-100ml-by-rasasi",
   "https://www.oriental-style.de/en/rasasi-al-wisam-day-perfume-spray-eau-de-parfum.html",
   "https://www.parfumo.com/Perfumes/Rasasi/al-wisam-day/reviews/522877"
  ]
 },
 {
  "nombre": "Daarej pour Femme",
  "marca": "Rasasi",
  "clave": "daarej pour femme rasasi",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "gourmand",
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
  "resumen": "Melocotón jugoso y un gran ramo de flores blancas con el toque almendrado del heliotropo. El caramelo endulza el fondo mientras el vetiver y el pachulí lo sujetan. Femenino, redondo y algo nostálgico.",
  "fuentes": [
   "https://rasasistore.com/products/daarej",
   "https://www.perfume.com/rasasi/rasasi-daarej/women-perfume",
   "https://www.intenseoud.com/en-ca/products/daarej-for-women-edp-100-ml-3-4-oz-by-rasasi"
  ]
 },
 {
  "nombre": "Amber Oud Exclusif Classic",
  "marca": "Al Haramain",
  "clave": "amber oud exclusif classic al haramain",
  "concentracion": "EXTRAIT",
  "anio": null,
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
    "nombre": "Resinas",
    "normalizado": "resinas",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "especiado",
   "ambar",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Extracto de maderas especiadas con una frambuesa discreta que suaviza la entrada. La madera de gaiac deja un punto ahumado y las resinas cierran cálidas y densas. Formal y de buena duración.",
  "fuentes": [
   "https://www.perfume.com/al-haramain/amber-oud-exclusif-classic/men-cologne",
   "https://www.fragrancex.com/products/al-haramain/amber-oud-exclusif-classic-cologne"
  ]
 },
 {
  "nombre": "Amber Oud Gold Edition Extreme",
  "marca": "Al Haramain",
  "clave": "amber oud gold edition extreme al haramain",
  "concentracion": "EXTRAIT",
  "anio": 2022,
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
    "nombre": "Melón",
    "normalizado": "melon",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Notas dulces",
    "normalizado": "notas dulces",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Resinas",
    "normalizado": "resinas",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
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
  "resumen": "La fórmula frutal de Gold Edition en formato extracto, con el melón y la piña más densos. El cedro y las resinas le ponen un fondo algo más oscuro sin quitarle dulzor. Potente: conviene medir las pulverizaciones.",
  "fuentes": [
   "https://www.anabis.com/uk/Al-Haramain-Amber-Oud-Gold-Edition-Extreme-PAR-U-100-ml.html",
   "https://www.decantx.com/products/al-haramain-amber-oud-gold-edition-extreme-pure-perfume-unisex",
   "https://perfumania.com/products/amber-oud-gold-edition-extreme-eau-de-parfum"
  ]
 },
 {
  "nombre": "Amber Oud Private Edition",
  "marca": "Al Haramain",
  "clave": "amber oud private edition al haramain",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Melón",
    "normalizado": "melon",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Notas dulces",
    "normalizado": "notas dulces",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Resinas",
    "normalizado": "resinas",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "ambar",
   "resinoso"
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
  "resumen": "Pariente cercano de Gold Edition, con el mismo melón y la misma piña almibarados. Aquí la mirra y las resinas dan al fondo un tono más oriental. Dulce, vistoso y muy duradero.",
  "fuentes": [
   "https://www.ferwer.com/amber-oud-private-edition-eau-de-parfum-unisex",
   "https://www.notino.co.uk/al-haramain/amber-oud-private-edition-eau-de-parfum-unisex/",
   "https://arabicparfums.com/en/collections/top-ventas/products/amber-oud-private-edition-al-haramain-120ml"
  ]
 },
 {
  "nombre": "Amber Oud Black Edition",
  "marca": "Al Haramain",
  "clave": "amber oud black edition al haramain",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "calido-especiado",
   "cuero",
   "ambar",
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
  "resumen": "Cardamomo y lavanda abren un perfume oscuro pero pulido. El cuero se funde con haba tonka y benjuí en un centro cálido, y el vetiver lo mantiene seco. Muy ponible de noche y en meses fríos.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Al_Haramain/amber-oud-black-edition",
   "https://www.anabis.com/uk/Al-Haramain-Amber-Oud-Black-Edition-EdP-100ml.html",
   "https://www.notino.co.uk/al-haramain/amber-oud-black-edition-eau-de-parfum-unisex/"
  ]
 },
 {
  "nombre": "Amber Oud Smell Dubai",
  "marca": "Al Haramain",
  "clave": "amber oud smell dubai al haramain",
  "concentracion": "EXTRAIT",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Verbena",
    "normalizado": "verbena",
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
    "nombre": "Orquídea",
    "normalizado": "orquidea",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "citrico",
   "floral",
   "verde",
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
  "resumen": "Verbena, iris y hoja de violeta le dan una frescura verde poco habitual en esta línea. Las flores blancas ocupan el centro y el fondo combina vainilla y vetiver. Luminoso y arreglado, para primavera y verano.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Al_Haramain/haramain-amber-oud-smell-dubai",
   "https://www.notino.fr/al-haramain/amber-oud-smell-dubai-extrait-de-parfum-mixte/",
   "https://www.jashanmal.com/collections/beauty/products/haramain-amber-oud-smell-dubai-100ml-extrait-de-parfum"
  ]
 },
 {
  "nombre": "Amber Oud Imagine Dubai",
  "marca": "Al Haramain",
  "clave": "amber oud imagine dubai al haramain",
  "concentracion": "EXTRAIT",
  "anio": 2025,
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
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Caña de azúcar",
    "normalizado": "cana de azucar",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Civeta",
    "normalizado": "civeta",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "floral",
   "gourmand",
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
  "resumen": "Azahar y nube de azúcar en un extracto dulce y muy floral. El neroli lo refresca al principio, y un fondo levemente animal evita que resulte infantil. Coqueto, envolvente y de noche.",
  "fuentes": [
   "https://scentverdict.com/perfume/al-haramain-amber-oud-imagine-dubai-extrait-de-parfum",
   "https://emiratesoud.co.uk/products/amber-oud-imagine-dubai-al-haramain",
   "https://www.orientfragance.com/products/al-haramain-amber-oud-imagine-dubai-100ml-extrait-de-parfait-perfume-unisex"
  ]
 },
 {
  "nombre": "Amber Oud Future Dubai",
  "marca": "Al Haramain",
  "clave": "amber oud future dubai al haramain",
  "concentracion": "EXTRAIT",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Mango",
    "normalizado": "mango",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Loto",
    "normalizado": "loto",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Estoraque",
    "normalizado": "estoraque",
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
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "almizclado",
   "resinoso"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Mango maduro con mandarina y ciruela en una salida tropical muy vistosa. El loto y el azahar la aclaran, y el fondo de pachulí y musgo le pone un contrapunto terroso. Para lucirlo en verano.",
  "fuentes": [
   "https://scentverdict.com/perfume/al-haramain-amber-oud-future-dubai-extrait-de-parfum",
   "https://vivir.com/article/al-haramain-perfumes-amber-oud-future-dubai",
   "https://www.notino.co.uk/al-haramain/amber-oud-future-dubai-perfume-extract-unisex/"
  ]
 },
 {
  "nombre": "Amber Musk",
  "marca": "Al Haramain",
  "clave": "amber musk al haramain",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Abedul",
    "normalizado": "abedul",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
   "almizclado",
   "especiado",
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
  "resumen": "Ámbar y almizcle se presentan desde el primer minuto, con rosa y frambuesa teñidas de azafrán. El abedul añade un matiz ahumado y el benjuí redondea el final. Cálido y pegado a la piel.",
  "fuentes": [
   "https://scentverdict.com/perfume/al-haramain-perfumes-amber-musk-eau-de-parfum",
   "https://www.fragrancex.com/products/al-haramain/al-haramain-amber-musk-cologne",
   "https://theperfumespot.com/amber-musk-by-al-haramain-3-4-oz-edp-spray-for-unisex/"
  ]
 },
 {
  "nombre": "Portfolio Neroli Canvas",
  "marca": "Al Haramain",
  "clave": "portfolio neroli canvas al haramain",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Un neroli mediterráneo, limpio y soleado, con limón y petit grain a los lados. El cedro y el almizcle lo alargan sin restarle ligereza. De lo más fresco de la casa, ideal para el calor.",
  "fuentes": [
   "https://www.bjutip.com/haramain-portfolio-neroli-canvas-spray-75ml",
   "https://scentverdict.com/perfume/al-haramain-perfumes-portfolio-neroli-canvas-eau-de-parfum",
   "https://www.notino.co.uk/al-haramain/portfolio-neroli-canvas-eau-de-parfum-unisex/"
  ]
 },
 {
  "nombre": "Royal Amber",
  "marca": "Orientica",
  "clave": "royal amber orientica",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Melón",
    "normalizado": "melon",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Acorde gourmand",
    "normalizado": "acorde gourmand",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
   "afrutado",
   "dulce",
   "ambar",
   "gourmand"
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
  "resumen": "Melón y piña en almíbar sobre un ámbar avainillado, con un breve destello verde al empezar. Es dulce, expansivo y muy reconocible. De los que reciben preguntas cuando se entra en una sala.",
  "fuentes": [
   "https://www.scento.com/es/perfume-database/perfumes/orientica-royal-amber",
   "https://www.parfumo.com/Parfums/Orientica/royal-amber-eau-de-parfum",
   "https://www.notino.co.uk/orientica/luxury-collection-royal-amber-eau-de-parfum-unisex/"
  ]
 },
 {
  "nombre": "Velvet Gold",
  "marca": "Orientica",
  "clave": "velvet gold orientica",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Notas atalcadas",
    "normalizado": "notas atalcadas",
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
    "nombre": "Notas animales",
    "normalizado": "notas animales",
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
   "dulce",
   "atalcado",
   "floral",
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
  "resumen": "Violeta y caramelo en una entrada dulce y cosmética, con la chispa de la pimienta rosa. La rosa y el pachulí forman un centro aterciopelado y el almizcle deja un final cálido y sensual. Elegante para salir.",
  "fuentes": [
   "https://www.perfume.com/orientica/orientica-velvet-gold/women-perfume",
   "https://scentverdict.com/perfume/orientica-velvet-gold-eau-de-parfum",
   "https://perfumebox.com/collections/orientica/products/wp-oregld-1"
  ]
 },
 {
  "nombre": "Amber Rouge",
  "marca": "Orientica",
  "clave": "amber rouge orientica",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Abeto",
    "normalizado": "abeto",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "ambar",
   "amaderado",
   "dulce",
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
  "resumen": "Azafrán y jazmín sobre un ámbar luminoso que huele a azúcar tostado y madera. El cedro y la resina de abeto lo secan al final. Tiene una estela enorme, así que basta con poco.",
  "fuentes": [
   "https://scentverdict.com/perfume/orientica-premium-amber-rouge-eau-de-parfum",
   "https://www.scento.com/perfume-database/perfumes/orientica-amber-rouge",
   "https://www.justmylook.com/products/orientica-amber-rouge-eau-de-parfum-80ml"
  ]
 },
 {
  "nombre": "Azure Fantasy",
  "marca": "Orientica",
  "clave": "azure fantasy orientica",
  "concentracion": "EXTRAIT",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "fresco-especiado",
   "aromatico",
   "amaderado",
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
  "resumen": "Jengibre y menta dan una salida viva y casi helada. El geranio y las flores claras lo mantienen limpio, y el ámbar gris con madera de gaiac le presta fondo salino. Un azul arreglado para el buen tiempo.",
  "fuentes": [
   "https://www.ferwer.com/azure-fantasy-perfume-extract-unisex",
   "https://www.justmylook.com/products/orientica-azure-fantasy-extrait-de-parfum-80ml",
   "https://www.notino.co.uk/orientica/exclusive-azure-fantasy-perfume-extract-unisex/"
  ]
 },
 {
  "nombre": "Oud Saffron",
  "marca": "Orientica",
  "clave": "oud saffron orientica",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   }
  ],
  "familias": [
   "oriental",
   "especiado",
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
  "resumen": "Oud domesticado con vainilla y un azafrán que lleva la voz cantante. El pachulí lo oscurece y la madera de gaiac añade un hilo de humo. Una puerta de entrada amable al oud.",
  "fuentes": [
   "https://www.notino.co.uk/orientica/oud-saffron-eau-de-parfum-unisex/",
   "https://www.intenseoud.com/en-au/products/oud-saffron-eau-de-parfum-spray-80ml-2-7-oz-by-orientica",
   "https://www.decantx.com/products/orientica-luxury-collection-oud-saffron-eau-de-parfum-unisex"
  ]
 },
 {
  "nombre": "Royal Bleu",
  "marca": "Orientica",
  "clave": "royal bleu orientica",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "aromatico",
   "afrutado",
   "amaderado",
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
  "resumen": "Manzana y lavanda con un golpe de pimienta en un aromático moderno. La violeta y el cardamomo le dan cuerpo antes de un fondo de maderas avainilladas. Todoterreno: vale para trabajar y para salir.",
  "fuentes": [
   "https://www.decantx.com/products/orientica-royal-bleu-eau-de-parfum-unisex",
   "https://www.perfume.com/orientica/orientica-royal-bleu/women-perfume",
   "https://www.fragrancex.com/products/orientica/orientica-royal-bleu-perfume",
   "https://fraganty.ai/perfume/royal-bleu"
  ]
 },
 {
  "nombre": "Shaghaf Oud Azraq",
  "marca": "Swiss Arabian",
  "clave": "shaghaf oud azraq swiss arabian",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "oriental",
   "dulce",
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
  "resumen": "Miel espesa sobre oud, con canela y vainilla en un centro de repostería oriental. El cuero y el pachulí le dan sombra al final. El nombre dice azul, pero es de los más cálidos de la serie.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Swiss_Arabian/shaghaf-oud-azraq-eau-de-parfum",
   "https://www.notino.co.uk/swiss-arabian/shaghaf-oud-azraq-eau-de-parfum-unisex/p-16193500/",
   "https://www.dubai-aroma.co.za/products/shaghaf-oud-azraq-edp"
  ]
 },
 {
  "nombre": "Shaghaf Oud Tonka",
  "marca": "Swiss Arabian",
  "clave": "shaghaf oud tonka swiss arabian",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "calido-especiado",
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
  "resumen": "Almendra y haba tonka de principio a fin, con canela y una rosa apenas visible en medio. La vainilla lo hace cremoso, cercano al mazapán. Goloso y confortable, hecho para el frío.",
  "fuentes": [
   "https://en.parfumdreams.de/Swiss-Arabian/Collections/Shaghaf/Eau-de-Parfum-Spray/index_135621.aspx",
   "https://www.parfumo.com/Perfumes/Swiss_Arabian/shaghaf-oud-tonka-eau-de-parfum",
   "https://shop.app/products/8398728036607/shaghaf-oud-tonka"
  ]
 },
 {
  "nombre": "Rose 01",
  "marca": "Swiss Arabian",
  "clave": "rose 01 swiss arabian",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Una rosa actual, jugosa por el lichi y con el cosquilleo de la pimienta rosa. La peonía la mantiene fresca y el cashmeran deja un fondo suave como lana. Romántica sin sonar antigua.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Swiss_Arabian/rose-01-eau-de-parfum",
   "https://www.perfume.com/swiss-arabian/swiss-arabian-rose-01/men-cologne",
   "https://www.orientfragance.com/en/products/rose-01-50ml-eau-de-parfum-swiss-arabian"
  ]
 },
 {
  "nombre": "Amir One",
  "marca": "Ajmal",
  "clave": "amir one ajmal",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "oriental",
   "amaderado",
   "floral",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Lavanda y cítricos despejan el camino a un oud trabajado con rosa y sándalo. El ámbar y el almizcle lo dejan pulido, sin aristas. Tradición árabe con modales de traje.",
  "fuentes": [
   "https://in.ajmal.com/products/amir-one-edp-50ml-long-lasting-scent-spray-oudhy-perfume-gift-for-unisex",
   "https://corporate.ajmalperfume.com/single_product.php?id=173",
   "https://www.notino.co.uk/ajmal/amir-one-eau-de-parfum-unisex/p-16140156/"
  ]
 },
 {
  "nombre": "Mahab",
  "marca": "Nusuk",
  "clave": "mahab nusuk",
  "concentracion": "EXTRAIT",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Hinojo",
    "normalizado": "hinojo",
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
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
   "atalcado",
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
  "resumen": "Incienso y frutos rojos con un toque anisado de hinojo, una entrada que llama la atención. Después se vuelve suave, con melocotón, osmanthus y un sándalo cremoso. Refinado y distinto a los dulces habituales.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/nusuk/mahab",
   "https://www.scento.com/perfumes/mahab-nusuk",
   "https://arabicparfums.com/products/mahab-extrait-de-parfum-nusuk"
  ]
 },
 {
  "nombre": "Falak",
  "marca": "Nusuk",
  "clave": "falak nusuk",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Azúcar moreno",
    "normalizado": "azucar moreno",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Galleta",
    "normalizado": "galleta",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Toffee",
    "normalizado": "toffee",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "ambar",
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
  "resumen": "Un postre en frasco: galleta, azúcar moreno y toffee sin nada que los rebaje. El praliné y el almizcle blanco lo suavizan al secar. Solo para golosos, y mejor en pleno invierno.",
  "fuentes": [
   "https://www.bjutip.com/nusuk-falak-edp-u-100-ml",
   "https://www.anabis.com/uk/Nusuk-Falak-EdP-100ml.html",
   "https://www.orientfragance.com/en/products/nusuk-falak-eau-de-parfum-perfume-unisex"
  ]
 },
 {
  "nombre": "Fawah",
  "marca": "Nusuk",
  "clave": "fawah nusuk",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Notas terrosas",
    "normalizado": "notas terrosas",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Notas ahumadas",
    "normalizado": "notas ahumadas",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "citrico",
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
  "resumen": "Limón y lavanda dan paso enseguida a un pachulí terroso con manzana y algo de humo. La vainilla suaviza un fondo de vetiver bastante seco. Masculino, con carácter y más otoñal que fresco.",
  "fuentes": [
   "https://arabicparfums.com/products/fawah-nusuk",
   "https://www.perfume.com/nusuk/nusuk-fawah/men-cologne",
   "https://www.justmylook.com/products/nusuk-fawah-eau-de-parfum-80ml"
  ]
 },
 {
  "nombre": "Fawah Midnight Edition",
  "marca": "Nusuk",
  "clave": "fawah midnight edition nusuk",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "calido-especiado",
   "ambar",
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
  "resumen": "Miel y canela en una apertura densa, con el osmanthus dando un matiz de fruta seca. Benjuí, ládano y haba tonka construyen un fondo resinoso y dulce. Nada que ver con el Fawah original: este es de noche y de frío.",
  "fuentes": [
   "https://arabicparfums.com/products/fawah-midnight-edition-nusuk",
   "https://www.parfumo.com/Perfumes/nusuk/fawah-midnight/reviews/702657"
  ]
 },
 {
  "nombre": "Shams Al Emarat Khususi",
  "marca": "Ard Al Zaafaran",
  "clave": "shams al emarat khususi ard al zaafaran",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "dulce",
   "oriental",
   "afrutado",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Vainilla con manzana y mandarina desde el inicio, como una compota especiada. La rosa y el ylang-ylang lo hacen más oriental y el oud queda muy al fondo. Dulce, económico y resultón.",
  "fuentes": [
   "https://www.oriental-style.de/en/products/shams-al-emarat-khususi-eau-de-parfum-100ml-spray",
   "https://emiratesoud.co.uk/products/shams-al-emarat-eau-de-parfum-100ml-ard-al-zaafaran",
   "https://www.tjhughes.co.uk/collections/all/products/ard-al-zaafaran-shams-al-emarat-khususi-eau-de-parfum-100ml"
  ]
 },
 {
  "nombre": "Oud & Roses",
  "marca": "Ahmed Al Maghribi",
  "clave": "oud & roses ahmed al maghribi",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "oriental",
   "amaderado",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "El dúo clásico de rosa y oud, aquí con una rosa fresca aligerada por limón y lavanda. El incienso y el sándalo hacen de puente hasta un fondo leñoso y con musgo. Solemne pero fácil de llevar.",
  "fuentes": [
   "https://emiratesoud.co.uk/products/oud-and-roses-ahmed-al-maghribi",
   "https://www.bjutip.com/unisex-perfumes/unisex-eau-de-parfum/ahmed-al-maghribi-oud-roses-edp-u-60-ml",
   "https://almanaar.co.uk/products/oud-roses-60ml-eau-de-parfum-ahmed-al-maghribi"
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
