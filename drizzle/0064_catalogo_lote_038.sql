-- Catalogo precargado: lote-038 (44 fichas).
-- Generado con `npm run catalogo -- lote-038` a partir de datos/catalogo/lote-038.json.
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
  "nombre": "Odyssey Spectra",
  "marca": "Armaf",
  "clave": "odyssey spectra armaf",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
   "calido-especiado",
   "dulce",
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
  "resumen": "Manzana con canela en la salida, cálida y golosa desde el primer momento. La lavanda y el azahar la limpian un poco antes de que lleguen el tabaco y la vainilla. Masculino dulce para noches frías.",
  "fuentes": [
   "https://www.druni.es/odyssey-spectra-rainbow-armaf-eau-parfum",
   "https://www.scento.com/es/perfume-database/perfumes/armaf-odyssey-spectra",
   "https://www.notino.co.uk/armaf/odyssey-spectra-eau-de-parfum-unisex/"
  ]
 },
 {
  "nombre": "Odyssey Mandarin Sky Elixir",
  "marca": "Armaf",
  "clave": "odyssey mandarin sky elixir armaf",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "dulce",
   "citrico",
   "calido-especiado",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Versión más espesa y nocturna de Mandarin Sky. La mandarina se carga de especias y cae sobre caramelo con un hilo de incienso. El vetiver pone algo de sequedad a un final de vainilla muy dulce.",
  "fuentes": [
   "https://www.scento.com/perfumes/odyssey-mandarin-sky-elixir-armaf",
   "https://www.notino.co.uk/armaf/odyssey-mandarin-sky-elixir-eau-de-parfum-unisex/",
   "https://perfumes.la/en-us/products/odyssey-mandarin-sky-elixir-by-armaf-for-men-3-4-oz-edp-spray",
   "https://scentverdict.com/perfume/armaf-odyssey-mandarin-sky-elixir-eau-de-parfum"
  ]
 },
 {
  "nombre": "Odyssey Tyrant",
  "marca": "Armaf",
  "clave": "odyssey tyrant armaf",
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
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Pomelo amargo y pimienta con mucha chispa. La lavanda y el geranio le dan un aire de afeitado limpio y el ambroxán sostiene un fondo seco de cedro. Masculino directo que encaja en casi cualquier plan.",
  "fuentes": [
   "https://scentverdict.com/perfume/armaf-odyssey-tyrant-eau-de-parfum",
   "https://www.notino.co.uk/armaf/odyssey-tyrant-eau-de-parfum-for-men/",
   "https://arvellafragrance.com/products/odyssey-tyrant-special-edition-edp",
   "https://perfumes.la/products/odyssey-tyrant-by-armaf-for-men-3-4-oz-edp-spray"
  ]
 },
 {
  "nombre": "Odyssey Go Mango",
  "marca": "Armaf",
  "clave": "odyssey go mango armaf",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Mango",
    "normalizado": "mango",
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
    "nombre": "Maderas secas",
    "normalizado": "maderas secas",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Frutos secos",
    "normalizado": "frutos secos",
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
   "dulce",
   "amaderado",
   "fresco-especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Mango maduro avivado por limón y jengibre. Las maderas secas y un toque de frutos secos evitan que se quede en zumo. Alegre y veraniego, con más fondo del que sugiere su nombre.",
  "fuentes": [
   "https://www.notino.co.uk/armaf/odyssey-go-mango-eau-de-parfum-unisex/",
   "https://scentverdict.com/perfume/armaf-odyssey-go-mango-eau-de-parfum",
   "https://www.fragrancenet.com/cologne/armaf/armaf-odyssey-go-mango/eau-de-parfum"
  ]
 },
 {
  "nombre": "Odyssey Toffee Coffee",
  "marca": "Armaf",
  "clave": "odyssey toffee coffee armaf",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Dulce de leche",
    "normalizado": "dulce de leche",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Notas lácteas",
    "normalizado": "notas lacteas",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Caña de azúcar",
    "normalizado": "cana de azucar",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 14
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
  "resumen": "Un café con leche y toffee convertido en perfume. La miel y el azafrán le dan espesor, y la rosa pasa casi inadvertida entre tanto caramelo. Goloso sin disimulo, para el frío.",
  "fuentes": [
   "https://www.ferwer.com/armaf_odyssey-toffee-coffee-eau-de-parfum-unisex",
   "https://www.debenhams.ie/product/armaf-odyssey-toffee-coffee-eau-de-parfum-100ml_ydd23042",
   "https://www.parfumo.com/Perfumes/Armaf/odyssey-toffee-coffee"
  ]
 },
 {
  "nombre": "Odyssey Aoud",
  "marca": "Armaf",
  "clave": "odyssey aoud armaf",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "amaderado",
   "oriental",
   "calido-especiado",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oud moderno, más limpio que animal, con lavanda y azafrán por delante. La nuez moscada lo calienta y el pachulí con ambroxán alarga la madera. Serio y con presencia.",
  "fuentes": [
   "https://perfumes.la/en-us/products/odyssey-aoud-by-armaf-for-men-3-4-oz-edp-spray",
   "https://makeup.ie/product/763255/",
   "https://arabicparfums.com/en/products/odyssey-aoud-armaf",
   "https://www.notino.co.uk/armaf/odyssey-aoud-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "Island Breeze",
  "marca": "Armaf",
  "clave": "island breeze armaf",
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
    "nombre": "Frutos del bosque",
    "normalizado": "frutos del bosque",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 3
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
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Melocotón y bayas sobre una rosa ligera. La fórmula es corta y se nota: fruta jugosa al principio y almizcle limpio al final. Fácil, femenina y de diario con buen tiempo.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/armaf-island-breeze",
   "https://www.fragrancenet.com/perfume/armaf/armaf-island-breeze/eau-de-parfum",
   "https://scentverdict.com/perfume/armaf-island-breeze-eau-de-parfum"
  ]
 },
 {
  "nombre": "Club de Nuit Lionheart Woman",
  "marca": "Armaf",
  "clave": "club de nuit lionheart woman armaf",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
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
   "oriental",
   "dulce",
   "gourmand",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Vainilla de principio a fin, contrastada con lavanda en la salida. El jengibre pica un poco y el cacao aporta un amargor que la aleja del postre fácil. Envolvente y para noches frías.",
  "fuentes": [
   "https://www.tjhughes.co.uk/products/armaf-club-de-nuit-lionheart-woman-eau-de-parfum-100ml",
   "https://www.ferwer.com/armaf-club-de-nuit-lionheart-woman-eau-de-parfum-for-women",
   "https://www.parfumo.com/Perfumes/Armaf/lionheart-woman"
  ]
 },
 {
  "nombre": "Club de Nuit Precieux IV",
  "marca": "Armaf",
  "clave": "club de nuit precieux iv armaf",
  "concentracion": "EXTRAIT",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Sal",
    "normalizado": "sal",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Nata montada",
    "normalizado": "nata montada",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "floral",
   "afrutado",
   "dulce",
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
  "resumen": "Manzana y bergamota con una pizca salada que abre el apetito. Las flores blancas ocupan el centro y la nata con vainilla deja un final esponjoso. Dulce, pulida y con mucha intensidad.",
  "fuentes": [
   "https://www.scento.com/fr/perfume-database/perfumes/armaf-club-de-nuit-precieux-iv",
   "https://www.notino.co.uk/armaf/club-de-nuit-precieux-iv-perfume-extract-unisex/",
   "https://scentverdict.com/perfume/armaf-club-de-nuit-precieux-iv-extrait-de-parfum"
  ]
 },
 {
  "nombre": "Club de Nuit Urban Man",
  "marca": "Armaf",
  "clave": "club de nuit urban man armaf",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "aromatico",
   "amaderado",
   "fresco-especiado",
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
  "resumen": "Menta y pomelo con cardamomo, frescos pero nada deportivos. El jengibre y la nuez moscada animan el cedro, y el musgo con pachulí le da un cierre clásico. Urbano y versátil.",
  "fuentes": [
   "https://www.ozhairandbeauty.com/products/armaf-club-de-nuit-urban-man-edp-105ml",
   "https://www.fragrancex.com/products/armaf/club-de-nuit-urban-man-cologne",
   "https://arvellafragrance.com/collections/armaf/products/urban-man-edp",
   "https://www.notino.co.uk/armaf/club-de-nuit-urban-man-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "Glacier Le Noir",
  "marca": "Maison Alhambra",
  "clave": "glacier le noir maison alhambra",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "oriental",
   "dulce",
   "calido-especiado",
   "atalcado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Cardamomo frío y especiado que se funde enseguida con lavanda e iris. La vainilla manda en el final, cremosa y sostenida por maderas. Seductor y sencillo de llevar en las noches de invierno.",
  "fuentes": [
   "https://arabicparfums.com/products/glacier-le-noir-maison-alhambra-100ml",
   "https://www.fragrancenet.com/fragrances/maison-alhambra/maison-alhambra-glacier-le-noir",
   "https://scentverdict.com/perfume/maison-alhambra-glacier-le-noir-eau-de-parfum"
  ]
 },
 {
  "nombre": "Glacier Ultra",
  "marca": "Maison Alhambra",
  "clave": "glacier ultra maison alhambra",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "calido-especiado",
   "aromatico",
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
  "resumen": "Limón y canela en una apertura chispeante. La lavanda y la salvia le dan nervio aromático, y el ámbar con vainilla lo lleva a un terreno dulce y nocturno. Pensado para salir.",
  "fuentes": [
   "https://scentverdict.com/perfume/maison-alhambra-glacier-ultra-eau-de-parfum",
   "https://fragplace.com/fragrances/73776/maison-alhambra/glacier-ultra",
   "https://fragrancemarket.com/products/glacier-ultra-eau-de-parfum"
  ]
 },
 {
  "nombre": "Jean Lowe Vibe",
  "marca": "Maison Alhambra",
  "clave": "jean lowe vibe maison alhambra",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Cidra",
    "normalizado": "cidra",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Semilla de zanahoria",
    "normalizado": "semilla de zanahoria",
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
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Dátil",
    "normalizado": "datil",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "citrico",
   "afrutado",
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
  "resumen": "Cítricos con menta y grosella negra, muy refrescantes. La albahaca y el albaricoque forman un corazón entre huerto y frutería, y el higo cierra con suavidad. Luminoso y hecho para el calor.",
  "fuentes": [
   "https://www.superdrug.com/fragrance/fragrance-for-him/mens-aftershave/maison-alhambra-jean-lowe-vibe-100ml-unisex-edp/p/",
   "https://www.flannels.com/maison-alhambra-maison-alhambra-jean-lowe-vibe-eau-de-parfum-100ml-397505",
   "https://www.perfumenz.co.nz/products/jean-lowe-vibe-by-alhambra-100ml-edp"
  ]
 },
 {
  "nombre": "Jean Lowe Matiere",
  "marca": "Maison Alhambra",
  "clave": "jean lowe matiere maison alhambra",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "amaderado",
   "floral",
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
  "resumen": "Flores oscuras sobre madera de oud. El narciso y el jazmín le dan un punto verdoso y denso, y el incienso con pachulí termina de apagar la luz. Elegante, sobrio y de noche.",
  "fuentes": [
   "https://scentverdict.com/perfume/maison-alhambra-jean-lowe-matiere-eau-de-parfum",
   "https://arvellafragrance.com/collections/clearance/products/jean-lowe-matiere-edp",
   "https://www.anabis.com/uk/Maison-Alhambra-Jean-Lowe-Matiere.html"
  ]
 },
 {
  "nombre": "Porto Neroli",
  "marca": "Maison Alhambra",
  "clave": "porto neroli maison alhambra",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Ajenjo",
    "normalizado": "ajenjo",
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
  "resumen": "Neroli y cítricos con aire de colonia mediterránea. El azahar salado del corazón recuerda a un paseo junto al mar, y el ajenjo deja un final algo amargo. Limpio, alegre y de verano.",
  "fuentes": [
   "https://www.intenseoud.com/en-gb/products/porto-neroli-edp-80ml-2-7oz-by-maison-alhambra",
   "https://sportskeeda.com/lifestyle/what-maison-alhambra-smell-like-price-popular-dupes-details-explored"
  ]
 },
 {
  "nombre": "Philos Opus Noir",
  "marca": "Maison Alhambra",
  "clave": "philos opus noir maison alhambra",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "floral",
   "cuero",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Rosa con fruta madura que pronto se vuelve de cuero y especias. El ylang-ylang la mantiene carnosa mientras cedro y pachulí oscurecen el fondo. Con carácter, mejor en frío.",
  "fuentes": [
   "https://scentverdict.com/perfume/maison-alhambra-philos-opus-noir-eau-de-parfum",
   "https://fragplace.com/fragrances/73802/maison-alhambra/philos-opus-noir",
   "https://www.shop-apotheke.com/beauty/upmA2KKRD/philos-opus-noir-eau-de-parfum.htm"
  ]
 },
 {
  "nombre": "Infini Rose",
  "marca": "Maison Alhambra",
  "clave": "infini rose maison alhambra",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "ambar",
   "fresco-especiado",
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
  "resumen": "Rosa radiante aireada por bergamota y pimienta rosa. El jazmín le da volumen y el ámbar con vainilla deja un rastro cálido y suave. Femenina en su planteamiento, aunque se lleva sin etiquetas.",
  "fuentes": [
   "https://www.perfume.com/maison-alhambra/maison-alhambra-infini-rose/women-perfume",
   "https://www.bjutip.com/alhambra-infini-rose-edp-u-100-ml",
   "https://scentverdict.com/perfume/maison-alhambra-infini-rose-eau-de-parfum",
   "https://www.fragrancenet.com/fragrances/maison-alhambra/maison-alhambra-infini-rose"
  ]
 },
 {
  "nombre": "Perseus",
  "marca": "Maison Alhambra",
  "clave": "perseus maison alhambra",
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
    "nombre": "Comino",
    "normalizado": "comino",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "oriental",
   "dulce",
   "calido-especiado",
   "atalcado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Almendra y heliotropo empolvados con un toque de comino que les da picardía. La lavanda sujeta el dulzor y la vainilla con sándalo lo vuelve cremoso. Cálido, vistoso y de noche.",
  "fuentes": [
   "https://scentverdict.com/perfume/maison-alhambra-perseus-eau-de-parfum",
   "https://fragplace.com/en/fragrances/4039/maison-alhambra/perseus",
   "https://arabicparfums.com/en/collections/inspirados-en-pdm-perseus/products/perseus-by-maison-alhambra"
  ]
 },
 {
  "nombre": "Baroque Rouge 540",
  "marca": "Maison Alhambra",
  "clave": "baroque rouge 540 maison alhambra",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   "ambar",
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
  "resumen": "Azafrán con pera y mandarina, dulce y casi crujiente. Las flores quedan en segundo plano frente a un fondo aireado de ámbar y cashmeran. Se reconoce a distancia y funciona en cualquier género.",
  "fuentes": [
   "https://www.fragrancex.com/products/maison-alhambra/maison-alhambra-baroque-rouge-540-perfume",
   "https://fragplace.com/en/fragrances/30591/maison-alhambra/baroque-rouge-540",
   "https://arabicparfums.com/en/products/la-rouge-baroque-maison-alhambra",
   "https://scentverdict.com/perfume/maison-alhambra-baroque-rouge-540-eau-de-parfum"
  ]
 },
 {
  "nombre": "Delilah Blanc",
  "marca": "Maison Alhambra",
  "clave": "delilah blanc maison alhambra",
  "concentracion": "EDP",
  "anio": 2024,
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "almizclado",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Melocotón claro y cítricos que se abren a un azahar limpio. El vetiver le da un poco de aire y el almizcle avainillado la deja muy suave sobre la piel. Delicada y fácil para el día.",
  "fuentes": [
   "https://scentverdict.com/perfume/maison-alhambra-delilah-blanc-eau-de-parfum",
   "https://fragplace.com/fragrances/95305/maison-alhambra/delilah-blanc",
   "https://fragrancelovers.com/products/maison-alhambra-delilah-blanc-eau-de-parfum"
  ]
 },
 {
  "nombre": "Salvo Elixir",
  "marca": "Maison Alhambra",
  "clave": "salvo elixir maison alhambra",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Maderas",
    "normalizado": "maderas",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "ambar",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Pimienta y tabaco con un inesperado golpe de piña. El café y el pachulí forman un centro oscuro, y las resinas con vainilla lo hacen denso y duradero. Masculino intenso para el frío.",
  "fuentes": [
   "https://www.intenseoud.com/en-gb/products/salvo-elixir-eau-de-parfum-spray-60ml-2-02-oz-by-maison-alhambra",
   "https://aromatica.one/product/maison-alhambra/salvo-elixir",
   "https://scentverdict.com/perfume/maison-alhambra-salvo-elixir-eau-de-parfum",
   "https://arabicparfums.com/en/collections/frascos-premium/products/salvo-elixir-maison-alhambra"
  ]
 },
 {
  "nombre": "La Voie",
  "marca": "Maison Alhambra",
  "clave": "la voie maison alhambra",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
   "floral",
   "almizclado",
   "dulce",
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
  "resumen": "Ramo de flores blancas con la tuberosa al frente y un azahar luminoso en la salida. La vainilla y el almizcle la suavizan sin hacerla pesada. Femenina, pulcra y apta para casi todo.",
  "fuentes": [
   "https://simple.ripley.cl/maison-alhambra-la-voie-edp-100ml-mpm10003468202",
   "https://www.belezanaweb.com.br/la-voie-maison-alhambra-eau-de-parfum-perfume-feminino-100ml/",
   "https://www.myperfumeshop.com/products/maison-alhambra-la-voie-edp"
  ]
 },
 {
  "nombre": "Qissa Delicious",
  "marca": "Paris Corner",
  "clave": "qissa delicious paris corner",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Chocolate negro",
    "normalizado": "chocolate negro",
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
    "nombre": "Nata montada",
    "normalizado": "nata montada",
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
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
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
    "nombre": "Maderas preciosas",
    "normalizado": "maderas preciosas",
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
   "gourmand",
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
  "resumen": "Bombón de chocolate y naranja cubierto de nata. El coco y el malvavisco lo vuelven más mullido que amargo, y el almizcle limpia el final. Para quien quiera oler a postre en invierno.",
  "fuentes": [
   "https://arabicparfums.com/products/qissa-delicious-paris-corner",
   "https://www.anabis.com/uk/Paris-Corner-Qissa-Delicious.html",
   "https://scentverdict.com/perfume/paris-corner-qissa-delicious-eau-de-parfum",
   "https://www.parfumo.com/Perfumes/paris-corner/qissa-delicious"
  ]
 },
 {
  "nombre": "Qissa Pink",
  "marca": "Paris Corner",
  "clave": "qissa pink paris corner",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
   },
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "dulce",
   "floral",
   "afrutado",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Manzana y coco azucarados sobre un ramo empolvado de violeta y heliotropo. El sándalo con vainilla la hace cremosa y muy golosa. Coqueta y juvenil, con dulzor generoso.",
  "fuentes": [
   "https://www.notino.fr/paris-corner/oriental-collection-qissa-pink-eau-de-parfum-pour-femme/",
   "https://www.anabis.com/uk/Paris-Corner-Qissa-Pink.html",
   "https://scentverdict.com/perfume/paris-corner-qissa-pink-eau-de-parfum"
  ]
 },
 {
  "nombre": "Molten Caramel",
  "marca": "Paris Corner",
  "clave": "molten caramel paris corner",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Chocolate blanco",
    "normalizado": "chocolate blanco",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Azúcar moreno",
    "normalizado": "azucar moreno",
    "nivel": "FONDO",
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
   }
  ],
  "familias": [
   "gourmand",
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
  "resumen": "Caramelo fundido con leche y chocolate blanco, tal cual anuncia el nombre. El azúcar moreno y el praliné lo tuestan un poco al final. Lineal, denso y solo para amantes de lo muy dulce.",
  "fuentes": [
   "https://www.scento.com/perfumes/molten-caramel-paris-corner",
   "https://www.notino.co.uk/paris-corner/molten-caramel-eau-de-parfum-unisex/",
   "https://scentverdict.com/perfume/paris-corner-molten-caramel-eau-de-parfum"
  ]
 },
 {
  "nombre": "Ophidian Mango Bliss",
  "marca": "Paris Corner",
  "clave": "ophidian mango bliss paris corner",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Mango",
    "normalizado": "mango",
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
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Cipriol",
    "normalizado": "cipriol",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "afrutado",
   "amaderado",
   "dulce",
   "oriental"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Mango brillante con limón y jengibre que esconde un fondo inesperado de oud suave. El cipriol le da un matiz ahumado que lo separa de otros frutales. Tropical con cuerpo, de día o de noche.",
  "fuentes": [
   "https://zaoud.it/products/paris-corner-mango-bliss",
   "https://www.notino.co.uk/paris-corner/ophidian-mango-bliss-eau-de-parfum-unisex/",
   "https://scentverdict.com/perfume/paris-corner-ophidian-mango-bliss-eau-de-parfum",
   "https://www.anabis.com/uk/Paris-Corner-Ophidian-Mango-Bliss.html"
  ]
 },
 {
  "nombre": "Khair Confection",
  "marca": "Paris Corner",
  "clave": "khair confection paris corner",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Nata montada",
    "normalizado": "nata montada",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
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
   "gourmand",
   "dulce",
   "afrutado",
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
  "resumen": "Pera con nata, como un dulce de pastelería recién servido. El ylang-ylang aporta un toque floral cremoso y el malvavisco con sándalo lo redondea. Tierno, muy dulce y fácil de querer.",
  "fuentes": [
   "https://www.notino.co.uk/paris-corner/oriental-collection-khair-confection-eau-de-parfum-unisex/",
   "https://scentverdict.com/perfume/paris-corner-khair-confection-eau-de-parfum",
   "https://www.parfumo.com/Perfumes/paris-corner/khair-confection"
  ]
 },
 {
  "nombre": "Khair",
  "marca": "Paris Corner",
  "clave": "khair paris corner",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Davana",
    "normalizado": "davana",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "cuero",
   "oriental",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El Khair original va por la madera y el cuero, lejos de sus hermanos golosos. La davana pone un matiz licoroso al oud y el romero lo refresca. Seco, adulto y de temporada fría.",
  "fuentes": [
   "https://scentverdict.com/perfume/paris-corner-khair-eau-de-parfum",
   "https://fragplace.com/en/fragrances/73567/paris-corner/khair",
   "https://www.bjutip.com/paris-corner-khair-edp-u-100-ml"
  ]
 },
 {
  "nombre": "Taskeen Marina",
  "marca": "Paris Corner",
  "clave": "taskeen marina paris corner",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Frutas tropicales",
    "normalizado": "frutas tropicales",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "afrutado",
   "citrico",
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
  "resumen": "Pomelo y naranja con fruta tropical, directo y vacacional. El melocotón se mezcla con flores blancas ligeras y la grosella negra deja un fondo ácido. Ideal para playa y terrazas.",
  "fuentes": [
   "https://www.bjutip.com/paris-corner-taskeen-marina-edp-u-100-ml",
   "https://www.anabis.com/uk/Paris-Corner-Taskeen-Marina.html",
   "https://www.parfumo.com/Perfumes/paris-corner/taskeen-marina"
  ]
 },
 {
  "nombre": "Island Dreams",
  "marca": "Khadlaj",
  "clave": "island dreams khadlaj",
  "concentracion": "EXTRAIT",
  "anio": 2025,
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "fresco-especiado",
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
  "resumen": "Jengibre y bergamota con un pomelo muy nítido en el centro. El ambroxán y el almizcle prolongan esa frescura sin endulzarla. Más cítrico y limpio que el Island original, perfecto para el calor.",
  "fuentes": [
   "https://www.notino.co.uk/khadlaj/island-dreams-perfume-extract-unisex/",
   "https://zaoud.it/products/khadlaj-island-dreams-exdp",
   "https://www.ferwer.com/product/16032",
   "https://arvellafragrance.com/products/khadlaj-island-dreams-extrait-de-parfum-3-4oz-100ml"
  ]
 },
 {
  "nombre": "Shiyaaka Snow",
  "marca": "Khadlaj",
  "clave": "shiyaaka snow khadlaj",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "citrico",
   "fresco-especiado",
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
  "resumen": "Mandarina y neroli fríos, con especias que pican lo justo. El vetiver y el cardamomo dejan un fondo seco y elegante. Fresco masculino muy pulido, bueno para oficina y verano.",
  "fuentes": [
   "https://scentverdict.com/perfume/khadlaj-perfumes-shiyaaka-snow-eau-de-parfum",
   "https://www.ferwer.com/khadlaj_shiyaaka-snow-m-parfemovana-voda-100-ml",
   "https://www.notino.co.uk/khadlaj/shiyaaka-snow-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "Shiyaaka Shadow",
  "marca": "Khadlaj",
  "clave": "shiyaaka shadow khadlaj",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   "amaderado",
   "ambar",
   "fresco-especiado",
   "aromatico"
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
  "resumen": "Pomelo y pimienta rosa que se secan rápido sobre cedro y ámbar. El cashmeran suaviza la madera y el musgo aporta una sombra terrosa. Moderno y polivalente, de la oficina a la cena.",
  "fuentes": [
   "https://klinq.com/en/khadlaj-shiyaaka-shadow-edp.html",
   "https://www.notino.co.uk/khadlaj/shiyaaka-shadow-eau-de-parfum-for-men/",
   "https://www.khaleejtimes.com/kt-network/khadlaj-perfumes-unveils-nafais-sharq-and-shiyaaka-shadow-at-exclusive-dubai-eve"
  ]
 },
 {
  "nombre": "Icon",
  "marca": "Khadlaj",
  "clave": "icon khadlaj",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "ambar",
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
  "resumen": "Lavanda e incienso tras una bergamota breve. El sándalo y la gamuza le dan un tacto suave, mientras el labdanum lo calienta. Masculino formal, sobrio y con fondo.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/khadlaj-icon",
   "https://scentverdict.com/perfume/khadlaj-perfumes-icon-eau-de-parfum",
   "https://www.notino.co.uk/khadlaj/icon-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "Veneno Bianco",
  "marca": "French Avenue",
  "clave": "veneno bianco french avenue",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Flor de tiaré",
    "normalizado": "flor de tiare",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "oriental",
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
  "resumen": "Tiaré y coco bañados en leche, con aire de crema solar cara. El ylang-ylang lo hace más carnal y la vainilla con gaiac le da un fondo cálido. Exótico y muy de verano.",
  "fuentes": [
   "https://www.primor.eu/es_es/french-avenue-veneno-bianco-eau-de-parfum-157235.html",
   "https://arabicparfums.com/products/veneno-bianco-french-avenue-100ml",
   "https://www.parfumo.com/Perfumes/french-avenue/veneno-bianco",
   "https://www.ferwer.com/product/15612"
  ]
 },
 {
  "nombre": "Royal Blend Sequoia",
  "marca": "French Avenue",
  "clave": "royal blend sequoia french avenue",
  "concentracion": "EXTRAIT",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Coñac",
    "normalizado": "conac",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Licor",
    "normalizado": "licor",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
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
    "nombre": "Madera de roble",
    "normalizado": "madera de roble",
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
   "amaderado",
   "afrutado",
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
  "resumen": "Frambuesa macerada en coñac, festiva y algo pegajosa. La rosa y el musgo la vuelven más adulta, y el roble con praliné recuerda a una barrica. Hecho para noches de invierno.",
  "fuentes": [
   "https://www.scento.com/perfumes/royal-blend-sequoia-french-avenue",
   "https://www.parfumo.com/Perfumes/french-avenue/royal-blend-sequoia",
   "https://www.bjutip.com/french-avenue-royal-blend-sequoia-exp-u-100-ml"
  ]
 },
 {
  "nombre": "Nomad",
  "marca": "French Avenue",
  "clave": "nomad french avenue",
  "concentracion": "EXTRAIT",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Cipriol",
    "normalizado": "cipriol",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "marino",
   "ambar",
   "amaderado",
   "calido-especiado"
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
  "resumen": "Azafrán y limón frente a un corazón de agua de mar, una mezcla de desierto y costa. El cipriol le da humo y el ámbar lo templa. Original, con más personalidad que un marino al uso.",
  "fuentes": [
   "https://scentverdict.com/perfume/french-avenue-nomad-extrait-de-parfum",
   "https://zaoud.it/products/french-avenue-nomad-exdp",
   "https://www.notino.co.uk/french-avenue/nomad-perfume-extract-unisex/"
  ]
 },
 {
  "nombre": "Royal Taboo",
  "marca": "French Avenue",
  "clave": "royal taboo french avenue",
  "concentracion": "EXTRAIT",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Maderas secas",
    "normalizado": "maderas secas",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "calido-especiado",
   "tabaco",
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
  "resumen": "Canela y cardamomo envueltos en resinas desde el inicio. El tabaco con heliotropo tiene un punto almendrado, y la vainilla con haba tonka lo endulza sin prisa. Opulento y de abrigo.",
  "fuentes": [
   "https://www.scento.com/perfumes/royal-taboo-french-avenue.md",
   "https://belvish.com/products/french-avenue-royal-taboo-aromatix-x-extrait-de-parfum-unisex",
   "https://www.bjutip.com/french-avenue/french-avenue-aromatix-royal-taboo-exp-u-100-ml",
   "https://www.notino.fr/french-avenue/aromatix-royal-taboo-extrait-de-parfum-mixte/p-16384188/"
  ]
 },
 {
  "nombre": "Cocoa Morado",
  "marca": "French Avenue",
  "clave": "cocoa morado french avenue",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Dátil",
    "normalizado": "datil",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Caña de azúcar",
    "normalizado": "cana de azucar",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Davana",
    "normalizado": "davana",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 18
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 21
   },
   {
    "nombre": "Mate",
    "normalizado": "mate",
    "nivel": "FONDO",
    "orden": 22
   }
  ],
  "familias": [
   "calido-especiado",
   "gourmand",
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
  "resumen": "Cargamento de especias sobre dátil y caramelo. El incienso y la mirra lo alejan de la repostería, y el cacao con cuero deja un final oscuro. Complejo, abundante y claramente invernal.",
  "fuentes": [
   "https://lyko.com/no/french-avenue/french-avenue-cocoa-morado-edp-u-100-ml",
   "https://fragplace.com/en/fragrances/98380/french-avenue/cocoa-morado",
   "https://www.bjutip.com/french-avenue-cocoa-morado-edp-u-100-ml",
   "https://www.parfumo.com/Perfumes/french-avenue/cocoa-morado"
  ]
 },
 {
  "nombre": "Coconut Leche",
  "marca": "French Avenue",
  "clave": "coconut leche french avenue",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "dulce",
   "gourmand",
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
  "resumen": "Coco tostado, más cálido que playero, unido a una tuberosa cremosa. La vainilla y el benjuí lo dejan meloso y pegado a la piel. Sencillo en notas y muy adictivo para fans del coco.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/french-avenue/coconut-leche",
   "https://lyko.com/en/french-avenue/french-avenue-coconut-leche-edp-w-100-ml",
   "https://scentverdict.com/perfume/french-avenue-coconut-leche-eau-de-parfum"
  ]
 },
 {
  "nombre": "Barakkat Ambre Eve",
  "marca": "Fragrance World",
  "clave": "barakkat ambre eve fragrance world",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "ambar",
   "resinoso",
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
  "resumen": "Ámbar resinoso con un destello de naranja amarga al abrir. El benjuí y la vainilla lo vuelven dorado y suave, con el cedro poniendo orden. Cálido, elegante y de tarde-noche.",
  "fuentes": [
   "https://fragplace.com/en/fragrances/74044/fragrance-world/barakkat-ambre-eve",
   "https://scentverdict.com/perfume/fragrance-world-barakkat-ambre-eve-eau-de-parfum",
   "https://perfumeoriental.com/en/products/perfume-barakkat-ambre-eve-fragrance-world"
  ]
 },
 {
  "nombre": "Berries Weekend Pink Edition",
  "marca": "Fragrance World",
  "clave": "berries weekend pink edition fragrance world",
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
    "nombre": "Reseda",
    "normalizado": "reseda",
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
    "nombre": "Nectarina",
    "normalizado": "nectarina",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Rosa silvestre y flor de melocotón con un arranque verde y cítrico. El jacinto la mantiene fresca y la nectarina deja un final jugoso. Ligera, primaveral y sin complicaciones.",
  "fuentes": [
   "https://scentverdict.com/perfume/fragrance-world-berries-weekend-pink-edition-eau-de-parfum",
   "https://tripletraders.com/collections/for-women/products/berries-weekend-pink-edition-eau-de-parfum-by-fragrance-world-1",
   "https://www.fragrancex.com/products/fragrance-world/berries-weekend-pink-perfume"
  ]
 },
 {
  "nombre": "Arabia Haya",
  "marca": "Le Chameau",
  "clave": "arabia haya le chameau",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Acorde gourmand",
    "normalizado": "acorde gourmand",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Frutas tropicales",
    "normalizado": "frutas tropicales",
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
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "dulce",
   "gourmand",
   "afrutado",
   "floral"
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
  "resumen": "Heliotropo y orquídea con un punto de mandarina, muy dulces desde el inicio. La fruta tropical se mezcla con un acorde goloso y la vainilla cierra cremosa. Llamativa y juvenil.",
  "fuentes": [
   "https://www.orientfragance.com/products/arabia-haya-100ml-eau-de-parfum-lechameau",
   "https://arabicparfums.com/collections/perfumes-de-mujer/products/haya-le-chameau"
  ]
 },
 {
  "nombre": "Casabella Midnight",
  "marca": "Le Chameau",
  "clave": "casabella midnight le chameau",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Higo",
    "normalizado": "higo",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Heno",
    "normalizado": "heno",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "tabaco",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Higo y laurel en una salida verde y poco dulce. El cedro con vetiver lo seca aún más, y el tabaco con heno recuerda al campo a final de verano. Discreto y distinto a la mayoría de árabes.",
  "fuentes": [
   "https://arabicparfums.com/collections/all/products/casabella-midnight-le-chameau-emper",
   "https://filledwithbarakah.com/products/casabella-midnight-eau-de-parfum-100ml-by-le-chameau",
   "https://scentverdict.com/perfume/le-chameau-casabella-midnight-eau-de-parfum"
  ]
 },
 {
  "nombre": "Intimation",
  "marca": "Milestone",
  "clave": "intimation milestone",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Cidra",
    "normalizado": "cidra",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Té negro",
    "normalizado": "te negro",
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
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
   "citrico",
   "fresco-especiado",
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
  "resumen": "Cítricos sicilianos con jengibre y una pizca de canela. El té negro del fondo es lo mejor: seco, limpio y algo ahumado por el olíbano. Fresco refinado para el buen tiempo.",
  "fuentes": [
   "https://www.orientfragance.com/products/intimation-by-emper-100ml-eau-de-parfum-milestone",
   "https://www.fragrancenet.com/cologne/emper/emper-intimation/eau-de-parfum",
   "https://arabicparfums.com/en/products/intimation-emper-100ml"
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
