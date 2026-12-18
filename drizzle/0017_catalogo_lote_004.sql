-- Catalogo precargado: lote-004 (40 fichas).
-- Generado con `npm run catalogo -- lote-004` a partir de datos/catalogo/lote-004.json.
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
  "nombre": "Chrome",
  "marca": "Azzaro",
  "clave": "chrome azzaro",
  "concentracion": "EDT",
  "anio": 1996,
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
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
   "fresco",
   "citrico",
   "aromatico",
   "marino"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un clásico limpio y luminoso que abre con cítricos jugosos, romero y un punto de piña. El fondo de almizcle y maderas suaves le da una sensación de ropa recién lavada. Muy fácil de llevar a diario y en épocas de calor.",
  "fuentes": [
   "https://nuestrasfragancias.com/tienda/perfumes/azzaro/chrome-azzaro-100ml-edt/",
   "https://magnaperfumes.com/Azzaro_Chrome_100ml",
   "https://www.perfumeriamiracle.com/product-page/azzaro-chrome"
  ]
 },
 {
  "nombre": "Azzaro pour Homme",
  "marca": "Azzaro",
  "clave": "azzaro pour homme azzaro",
  "concentracion": "EDT",
  "anio": 1978,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Anís estrellado",
    "normalizado": "anis estrellado",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "SALIDA",
    "orden": 7
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 18
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "amaderado",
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
  "resumen": "Fougère de la vieja escuela, con mucha lavanda, hierbas y un toque anisado en la salida. Se asienta sobre musgo, cuero y maderas con un carácter maduro y elegante. Un perfume con personalidad clásica que funciona tanto en la oficina como de noche.",
  "fuentes": [
   "https://perfumecity.com/products/azzaro-cologne-by-azzaro",
   "https://basenotes.com/fragrances/azzaro-pour-homme-by-azzaro.26120152",
   "https://www.olfastory.com/en/perfume/azzaro-pour-homme"
  ]
 },
 {
  "nombre": "A*Men",
  "marca": "Mugler",
  "clave": "a*men mugler",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Alquitrán",
    "normalizado": "alquitran",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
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
   "gourmand",
   "oriental",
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
  "resumen": "Una bomba gourmand masculina donde el café tostado y el pachulí chocan con caramelo y cacao. La lavanda y la menta del arranque le dan un contraste fresco antes de que domine la dulzura. Muy potente y duradero, pensado para el frío y la noche.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/amen/composition",
   "https://www.olfastory.com/en/perfume/amen",
   "https://www.fragrancesamplesuk.com/mugler-a-men"
  ]
 },
 {
  "nombre": "A*Men Pure Havane",
  "marca": "Mugler",
  "clave": "a*men pure havane mugler",
  "concentracion": "EDT",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Estoraque",
    "normalizado": "estoraque",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "tabaco",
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
  "resumen": "Gira en torno a un tabaco rubio empapado en miel, cálido y casi licoroso. Cacao, vainilla y pachulí lo hacen más denso, y el ámbar resinoso alarga la estela. Un perfume envolvente y dulce para noches frías.",
  "fuentes": [
   "https://www.mugler.com/en_CA/fragrance/selections/best-sellers/a-men-pure-havane/M020101013.html",
   "https://www.parfumo.com/Perfumes/mugler/AMen_Pure_Havane",
   "https://www.fragrancesamplesuk.com/mugler-a-men-pure-havane"
  ]
 },
 {
  "nombre": "Alien Man",
  "marca": "Mugler",
  "clave": "alien man mugler",
  "concentracion": "EDT",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Anís",
    "normalizado": "anis",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Eneldo",
    "normalizado": "eneldo",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Tomillo",
    "normalizado": "tomillo",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Ámbar blanco",
    "normalizado": "ambar blanco",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "ambar",
   "amaderado",
   "aromatico",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Abre con un golpe herbal de anís, menta y tomillo bastante inusual. Después aparece un cuero suave con osmanthus que se funde en un fondo de ámbar blanco y maderas cálidas. Es intenso y proyecta mucho, mejor para salir de noche.",
  "fuentes": [
   "https://www.thebeautyinformer.com/2018/07/mugler-alien-man-review.html",
   "https://basenotes.com/fragrances/alien-man-by-thierry-mugler.26155610",
   "https://nstperfume.com/2018/04/13/mulger-alien-man-new-fragrance/"
  ]
 },
 {
  "nombre": "L'Homme Idéal",
  "marca": "Guerlain",
  "clave": "l'homme ideal guerlain",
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
    "nombre": "Notas especiadas",
    "normalizado": "notas especiadas",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Tomillo",
    "normalizado": "tomillo",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "gourmand",
   "cuero",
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
  "resumen": "Una versión más oscura y golosa del original, con la almendra amarga como hilo conductor. La cereza, la rosa y el incienso le dan profundidad antes de un fondo de cuero y tonka. Elegante y seductor, ideal para la noche en los meses fríos.",
  "fuentes": [
   "https://chicagofragrance.com/products/guerlain-lhomme-ideal",
   "https://www.scentbox.com/shop/details.cfm?id=129336",
   "https://basenotes.com/fragrances/lhomme-ideal-eau-de-parfum-by-guerlain.26148906"
  ]
 },
 {
  "nombre": "L'Homme Idéal",
  "marca": "Guerlain",
  "clave": "l'homme ideal guerlain",
  "concentracion": "EDT",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "amaderado",
   "gourmand",
   "aromatico",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Combina una salida fresca de cítricos y romero con una almendra tipo amaretto que lo recorre de principio a fin. El fondo de vetiver, cedro y un poco de cuero lo mantiene sobrio. Versátil y agradable, sirve para casi cualquier ocasión.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/lhomme-ideal",
   "https://www.notino.co.uk/guerlain/lhomme-ideal-eau-de-toilette-for-men/",
   "https://basenotes.com/fragrances/lhomme-ideal-eau-de-toilette-by-guerlain.26143038"
  ]
 },
 {
  "nombre": "Habit Rouge",
  "marca": "Guerlain",
  "clave": "habit rouge guerlain",
  "concentracion": "EDT",
  "anio": 1965,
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
    "nombre": "Lima",
    "normalizado": "lima",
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
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Clavel",
    "normalizado": "clavel",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 18
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 19
   }
  ],
  "familias": [
   "oriental",
   "citrico",
   "cuero",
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
  "resumen": "Uno de los primeros orientales masculinos: cítricos brillantes sobre un corazón de rosa y clavel especiado. El fondo de vainilla, cuero y benjuí deja una estela empolvada y aristocrática. Un clásico refinado que pide tiempo fresco.",
  "fuentes": [
   "https://makeupstore.com/product/19947/",
   "https://www.mensfragrance.co.uk/product/habit-rouge-by-guerlain/",
   "https://leavenocologneunturned.com/2022/05/01/reviews-guerlain-habit-rouge/"
  ]
 },
 {
  "nombre": "Vétiver",
  "marca": "Guerlain",
  "clave": "vetiver guerlain",
  "concentracion": "EDT",
  "anio": 1961,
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
   "amaderado",
   "verde",
   "citrico",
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
  "resumen": "Un vetiver seco y terroso aligerado por una salida cítrica muy limpia. El tabaco y las especias del fondo le dan algo de calidez sin restarle sobriedad. Perfume de caballero clásico, perfecto para el día y el trabajo.",
  "fuentes": [
   "https://www.scentsamples.uk.com/guerlain-vetiver/perfume/734",
   "https://decantboutique.com/product/guerlain-vetiver-edt/",
   "https://www.basenotes.net/ID26121658.html"
  ]
 },
 {
  "nombre": "Terre d'Hermès",
  "marca": "Hermès",
  "clave": "terre d'hermes hermes",
  "concentracion": "EDT",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Sílex",
    "normalizado": "silex",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "amaderado",
   "citrico",
   "mineral",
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
  "resumen": "Naranja y pomelo amargos se apoyan en un acorde mineral, como de piedra caliente. El vetiver y el cedro aportan un fondo terroso y seco muy elegante. Un perfume sereno y adulto para el día a día.",
  "fuentes": [
   "https://en.wikipedia.org/wiki/Terre_d'Herm%C3%A8s",
   "https://basenotes.com/fragrances/terre-dhermes-by-hermes.26125219",
   "https://chicagofragrance.com/products/hermes-terre-dhermes-edt"
  ]
 },
 {
  "nombre": "Terre d'Hermès",
  "marca": "Hermès",
  "clave": "terre d'hermes hermes",
  "concentracion": "PARFUM",
  "anio": 2009,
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
    "nombre": "Shiso",
    "normalizado": "shiso",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Sílex",
    "normalizado": "silex",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Notas minerales",
    "normalizado": "notas minerales",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "amaderado",
   "mineral",
   "resinoso",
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
  "resumen": "La concentración más densa de la línea: menos chispeante, más mineral y resinosa. El shiso da un matiz verde especiado a los cítricos, y el benjuí y el musgo redondean el fondo. Más cálido y cercano a la piel que la versión de toilette.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Hermes/Terre_d_Hermes_Parfum",
   "https://basenotes.com/fragrances/terre-dhermes-parfum-by-hermes.26132654",
   "https://www.olfastory.com/en/perfume/terre-dhermes-parfum"
  ]
 },
 {
  "nombre": "H24",
  "marca": "Hermès",
  "clave": "h24 hermes",
  "concentracion": "EDT",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Narciso",
    "normalizado": "narciso",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Notas metálicas",
    "normalizado": "notas metalicas",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "aromatico",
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
  "resumen": "Un fougère moderno y minimalista construido sobre la salvia esclarea y un narciso verde. Su rasgo distintivo es un acorde metálico, como de plancha caliente sobre tela húmeda. Fresco, limpio y nada convencional, muy de diario.",
  "fuentes": [
   "https://www.hermes.com/us/en/product/h24-eau-de-toilette-V101563V0/",
   "https://www.nordstrom.com/s/h24-eau-de-toilette/5872565",
   "https://www.sephora.com/product/hermes-h24-eau-de-toilette-P471034"
  ]
 },
 {
  "nombre": "Un Jardin sur le Nil",
  "marca": "Hermès",
  "clave": "un jardin sur le nil hermes",
  "concentracion": "EDT",
  "anio": 2005,
  "notas": [
   {
    "nombre": "Mango verde",
    "normalizado": "mango verde",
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
    "nombre": "Loto",
    "normalizado": "loto",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Jacinto",
    "normalizado": "jacinto",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Cálamo",
    "normalizado": "calamo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Sicomoro",
    "normalizado": "sicomoro",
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
   "verde",
   "afrutado",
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
  "resumen": "Huele a mango verde todavía ácido, a tallos frescos y a flor de loto junto al agua. Un fondo ligero de maderas e incienso le da un poco de sombra. Delicado, unisex y muy apetecible en días de calor.",
  "fuentes": [
   "https://www.hermes.com/us/en/product/un-jardin-sur-le-nil-eau-de-toilette-V20396/",
   "https://en.wikipedia.org/wiki/Un_Jardin_sur_le_Nil",
   "https://www.costco.com/p/-/hermes-un-jardin-sur-le-nil-eau-de-toilette-33-fl-oz/4000216179"
  ]
 },
 {
  "nombre": "CK One",
  "marca": "Calvin Klein",
  "clave": "ck one calvin klein",
  "concentracion": "EDT",
  "anio": 1994,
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
    "nombre": "Papaya",
    "normalizado": "papaya",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Té verde",
    "normalizado": "te verde",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "citrico",
   "fresco",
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
  "resumen": "El unisex fresco por excelencia: cítricos, frutas tropicales y té verde con sensación de limpieza. Las flores blancas y el almizcle del fondo le dan un aire de piel recién duchada. Ligero y sin pretensiones, ideal para el calor.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/ck-one/composition",
   "https://www.caretobeauty.com/en/calvin-klein-ck-one-eau-de-toilette/",
   "https://basenotes.com/fragrances/ck-one-by-calvin-klein.26120368"
  ]
 },
 {
  "nombre": "Eternity for Men",
  "marca": "Calvin Klein",
  "clave": "eternity for men calvin klein",
  "concentracion": "EDT",
  "anio": 1989,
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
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
   "fresco",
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
  "resumen": "Un fougère limpio y pulcro de lavanda, hierbas y un toque cítrico. El fondo de sándalo y vetiver le da un acabado suave y ordenado. Muy cómodo para el trabajo y el uso diario.",
  "fuentes": [
   "https://basenotes.com/fragrances/eternity-for-men-by-calvin-klein.26120591",
   "https://www.sabina.com/en/mens-perfumes/223-eternity-men-eau-de-toilette-de-calvin-klein.html",
   "https://www.boots.com/calvin-klein-eternity-for-men-eau-de-toilette-spray-100ml-10012028"
  ]
 },
 {
  "nombre": "Obsession for Men",
  "marca": "Calvin Klein",
  "clave": "obsession for men calvin klein",
  "concentracion": "EDT",
  "anio": 1986,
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Pino",
    "normalizado": "pino",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
    "nivel": "CORAZON",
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
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 20
   }
  ],
  "familias": [
   "oriental",
   "especiado",
   "ambar",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oriental especiado de los ochenta, con canela, mirra y nuez moscada sobre una base ambarada y vainillada. Los cítricos del arranque duran poco y enseguida domina la calidez. Intenso y retro, pensado para noches de invierno.",
  "fuentes": [
   "https://basenotes.com/fragrances/obsession-for-men-by-calvin-klein.26121205",
   "https://www.fragrancex.com/products/calvin-klein/obsession-cologne",
   "https://www.fragrancenet.com/cologne/calvin-klein/obsession/edt"
  ]
 },
 {
  "nombre": "Euphoria Men",
  "marca": "Calvin Klein",
  "clave": "euphoria men calvin klein",
  "concentracion": "EDT",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Secuoya",
    "normalizado": "secuoya",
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
   "especiado",
   "aromatico",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Arranca con jengibre y pimienta bastante vivos, seguidos de albahaca y salvia. El fondo de ante, ámbar y maderas rojizas lo vuelve suave y sensual. Un amaderado especiado discreto para salir de noche.",
  "fuentes": [
   "https://www.fragrancefragrance.com/fragrances/calvin-klein-euphoria-men-eau-de-toilette",
   "https://www.olfastory.com/en/perfume/euphoria-men",
   "https://perfumania.com/products/calvin-klein-euphoria-mens-edt"
  ]
 },
 {
  "nombre": "L.12.12 Blanc",
  "marca": "Lacoste",
  "clave": "l.12.12 blanc lacoste",
  "concentracion": "EDT",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Hoja de cedro",
    "normalizado": "hoja de cedro",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 9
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
  "resumen": "Fresco y deportivo, con un pomelo muy presente acompañado de romero y cardamomo. Un corazón floral discreto y un fondo de cedro y ante le dan acabado limpio. Sensación de camiseta blanca recién planchada, ideal para el día.",
  "fuentes": [
   "https://www.fragrancenet.com/cologne/lacoste/lacoste-l.12.12-blanc/edt",
   "https://perfumecity.com/products/lacoste-eau-de-lacoste-l-12-12-blanc-cologne-by-lacoste",
   "https://www.parfumo.com/Perfumes/Lacoste/l-12-12-blanc-eau-de-lacoste-l-12-12-blanc-eau-de-toilette"
  ]
 },
 {
  "nombre": "Lacoste Essential",
  "marca": "Lacoste",
  "clave": "lacoste essential lacoste",
  "concentracion": "EDT",
  "anio": 2005,
  "notas": [
   {
    "nombre": "Hoja de tomate",
    "normalizado": "hoja de tomate",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
   "verde",
   "aromatico",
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
  "resumen": "Su seña de identidad es la hoja de tomate, que le da un verdor crujiente y vegetal. Los cítricos y una pimienta suave lo mantienen vivo, con un fondo amaderado ligero. Original y desenfadado, para días templados.",
  "fuentes": [
   "https://www.basenotes.net/ID26124673.html",
   "https://www.leparfumier.com/en/lacoste-essential-for-men-eau-de-toilette.html",
   "https://en.wikipedia.org/wiki/Lacoste_Essential"
  ]
 },
 {
  "nombre": "L'Eau d'Issey pour Homme",
  "marca": "Issey Miyake",
  "clave": "l'eau d'issey pour homme issey miyake",
  "concentracion": "EDT",
  "anio": 1994,
  "notas": [
   {
    "nombre": "Yuzu",
    "normalizado": "yuzu",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
   "citrico",
   "marino",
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
  "resumen": "El yuzu le da una salida ácida y chispeante muy reconocible. Un toque acuático de nenúfar con especias suaves conduce a un fondo amaderado. Un fresco de los noventa que sigue siendo muy agradable en verano.",
  "fuentes": [
   "https://basenotes.com/fragrances/leau-dissey-pour-homme-by-issey-miyake.26120927",
   "https://www.parfumo.com/Perfumes/Issey_Miyake/L_Eau_d_Issey_pour_Homme_Eau_de_Toilette",
   "https://www.theperfumeshop.com/issey-miyake/leau-dissey-pour-homme/eau-de-toilette-spray/p/70550EDTJU"
  ]
 },
 {
  "nombre": "L'Eau d'Issey pour Homme Intense",
  "marca": "Issey Miyake",
  "clave": "l'eau d'issey pour homme intense issey miyake",
  "concentracion": "EDT",
  "anio": 2007,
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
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
    "nombre": "Papiro",
    "normalizado": "papiro",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "calido-especiado",
   "amaderado",
   "ambar",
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
  "resumen": "Parte del yuzu del original pero gira hacia especias cálidas como canela, cardamomo y azafrán. El incienso y el benjuí le dan un fondo seco y resinoso. Más profundo y adulto que la versión clásica, para tiempo fresco.",
  "fuentes": [
   "https://www.fragrancenet.com/cologne/issey-miyake/leau-dissey-pour-homme-intense/edt",
   "https://www.parfumo.com/Perfumes/Issey_Miyake/L_Eau_d_Issey_pour_Homme_INTENSE",
   "https://www.osmoz.com/perfumes/issey-miyake/1842/l-eau-d-issey-pour-homme-intense"
  ]
 },
 {
  "nombre": "Kenzo pour Homme",
  "marca": "Kenzo",
  "clave": "kenzo pour homme kenzo",
  "concentracion": "EDT",
  "anio": 1991,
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Pino",
    "normalizado": "pino",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   }
  ],
  "familias": [
   "marino",
   "aromatico",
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
  "resumen": "Uno de los pioneros de la ola marina: brisa salina, cítricos y hierbas. Por debajo, un bosque de pino y maderas le da más cuerpo que a otros acuáticos. Fresco pero con carácter, muy de día.",
  "fuentes": [
   "https://basenotes.com/fragrances/kenzo-pour-homme-by-kenzo.26120906",
   "https://www.parfumo.com/Perfumes/Kenzo/Kenzo_pour_Homme_Eau_de_Toilette",
   "https://www.olfastory.com/en/perfume/kenzo-homme/composition"
  ]
 },
 {
  "nombre": "L'Eau Kenzo pour Homme",
  "marca": "Kenzo",
  "clave": "l'eau kenzo pour homme kenzo",
  "concentracion": "EDT",
  "anio": 1999,
  "notas": [
   {
    "nombre": "Yuzu",
    "normalizado": "yuzu",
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
    "nombre": "Pimienta verde",
    "normalizado": "pimienta verde",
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
    "nombre": "Loto",
    "normalizado": "loto",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Menta acuática",
    "normalizado": "menta acuatica",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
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
  "resumen": "Muy ligero y transparente, con yuzu, pimienta verde y una menta acuática refrescante. El fondo de almizcle blanco deja una sensación de limpieza. Ideal para calor intenso, aunque dura poco en la piel.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Kenzo/L_Eau_par_Kenzo_pour_Homme_Eau_de_Toilette",
   "https://basenotes.com/fragrances/leau-par-kenzo-pour-homme-by-kenzo.26120931",
   "https://www.osmoz.com/perfumes/kenzo/1047/l-eau-par-kenzo-for-men"
  ]
 },
 {
  "nombre": "Polo Blue",
  "marca": "Ralph Lauren",
  "clave": "polo blue ralph lauren",
  "concentracion": "EDT",
  "anio": 2003,
  "notas": [
   {
    "nombre": "Melón",
    "normalizado": "melon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pepino",
    "normalizado": "pepino",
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
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Verbena",
    "normalizado": "verbena",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
   "fresco",
   "marino",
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
  "resumen": "Melón y pepino abren un perfume acuático, verde y muy refrescante. La salvia y la albahaca le dan un toque herbal antes de un fondo suave de ante y almizcle. Un clásico de verano, cómodo y fácil.",
  "fuentes": [
   "https://www.ralphlauren.com/men-accessories-fragrance/polo-blue-eau-de-toilette/111518.html",
   "https://www.ralphlaurenfragrances.com/en_US/men/polo-blue/",
   "https://www.theperfumeshop.com/ralph-lauren/polo-blue/eau-de-toilette-spray/p/74250EDTJU?varSel=1024793"
  ]
 },
 {
  "nombre": "Polo Red",
  "marca": "Ralph Lauren",
  "clave": "polo red ralph lauren",
  "concentracion": "EDT",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Arándano rojo",
    "normalizado": "arandano rojo",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Secuoya",
    "normalizado": "secuoya",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "calido-especiado",
   "citrico",
   "amaderado",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Abre con pomelo y arándano rojo jugosos, y pasa a un corazón de azafrán y lavanda. El fondo de maderas ambaradas con un toque de café lo hace cálido y llamativo. Juvenil y enérgico, pensado para salir.",
  "fuentes": [
   "https://www.ralphlaurenfragrances.com/en_US/men/polo-red/",
   "https://basenotes.com/fragrances/polo-red-by-ralph-lauren.26139347",
   "https://www.olfastory.com/en/perfume/ralph-lauren-polo-red/composition"
  ]
 },
 {
  "nombre": "Polo",
  "marca": "Ralph Lauren",
  "clave": "polo ralph lauren",
  "concentracion": "EDT",
  "anio": 1978,
  "notas": [
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Alcaravea",
    "normalizado": "alcaravea",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Pino",
    "normalizado": "pino",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Manzanilla",
    "normalizado": "manzanilla",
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
    "nombre": "Clavel",
    "normalizado": "clavel",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 20
   }
  ],
  "familias": [
   "chipre",
   "verde",
   "aromatico",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un verde muy masculino de pino, hierbas y artemisa con fondo de musgo, tabaco y cuero. Es seco, resinoso y con aire de bosque y club inglés. Un clásico potente que luce más en otoño e invierno.",
  "fuentes": [
   "https://fragrancerackshop.com/products/polo-green-by-ralph-lauren-eau-de-toilette",
   "https://www.mensfragrance.co.uk/product/polo-green-by-ralph-lauren/",
   "https://en.wikipedia.org/wiki/Polo_(fragrance)"
  ]
 },
 {
  "nombre": "Ralph's Club",
  "marca": "Ralph Lauren",
  "clave": "ralph's club ralph lauren",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 9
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
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Lavandín y salvia esclarea forman un corazón aromático muy pulido, con una chispa de pomelo y manzana. Cedro y vetiver le dan un fondo amaderado moderno y limpio. Versátil, funciona de día y en salidas informales.",
  "fuentes": [
   "https://www.ralphlaurenfragrances.com/en_US/men-ralphs-club/ralphs-club-eau-de-parfum/RLFE007.html",
   "https://basenotes.com/fragrances/ralphs-club-by-ralph-lauren.26163757",
   "https://escentual.com/products/ralph-lauren-ralphs-club-eau-de-parfum-spray"
  ]
 },
 {
  "nombre": "Cool Water",
  "marca": "Davidoff",
  "clave": "cool water davidoff",
  "concentracion": "EDT",
  "anio": 1988,
  "notas": [
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "marino",
   "aromatico",
   "fougere",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "El acuático que marcó una época: menta, lavanda y brisa marina muy frescas. El musgo y el almizcle del fondo le dan algo de cuerpo a una composición limpia. Sencillo y eficaz para el calor.",
  "fuentes": [
   "https://www.fragranceoutlet.com/products/davidoff-cool-water-mens-eau-de-toilette-spray",
   "https://www.scento.com/perfumes/cool-water-davidoff",
   "https://www.olfastory.com/en/perfume/cool-water/composition"
  ]
 },
 {
  "nombre": "The Game",
  "marca": "Davidoff",
  "clave": "the game davidoff",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Ginebra",
    "normalizado": "ginebra",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Ébano",
    "normalizado": "ebano",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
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
  "resumen": "Abre con un acorde de ginebra y enebro algo amargo y chispeante. El iris le da un toque empolvado antes de un fondo de maderas oscuras. Discreto y fácil de llevar, sin grandes estridencias.",
  "fuentes": [
   "https://www.notino.ie/davidoff/the-game-eau-de-toilette-for-men/",
   "https://www.perfumesclub.co.uk/en/davidoff/the-game-eau-de-toilette-spray/p_13620/",
   "https://www.directcosmetics.com/the-game-eau-de-toilette-spray-100ml-davidoff-p789"
  ]
 },
 {
  "nombre": "Hypnôse Homme",
  "marca": "Lancôme",
  "clave": "hypnose homme lancome",
  "concentracion": "EDT",
  "anio": 2007,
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "fougere",
   "ambar",
   "aromatico",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Una lavanda cálida y algo dulce, envuelta en ámbar y pachulí. El cardamomo y la menta del arranque le dan frescura antes de que se vuelva envolvente. Un fougère ambarado cómodo para las noches frías.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/hypnose-homme",
   "https://www.le-parfum.fr/homme/edt/hypnose-homme-lancome-2007.html",
   "https://leparfumier.com/en/products/lancome-hypnose-for-men-eau-de-toilette"
  ]
 },
 {
  "nombre": "Man in Black",
  "marca": "Bvlgari",
  "clave": "man in black bvlgari",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas especiadas",
    "normalizado": "notas especiadas",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   "oriental",
   "cuero",
   "calido-especiado",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Ron especiado y tabaco abren paso a un cuero suavizado por tuberosa e iris. El benjuí y el gaiac dejan un fondo cálido, ambarado y algo ahumado. Seductor y denso, para noches de invierno.",
  "fuentes": [
   "https://www.bulgari.com/en-us/product/MAN-IN-BLACK-EDP",
   "https://basenotes.com/fragrances/bulgari-man-in-black-by-bulgari.26143814",
   "https://scentloft.com/products/bvlgari-man-in-black-eau-de-parfum-100ml-unboxed"
  ]
 },
 {
  "nombre": "Aqva pour Homme",
  "marca": "Bvlgari",
  "clave": "aqva pour homme bvlgari",
  "concentracion": "EDT",
  "anio": 2005,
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
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Posidonia",
    "normalizado": "posidonia",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Santolina",
    "normalizado": "santolina",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Maderas",
    "normalizado": "maderas",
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
   }
  ],
  "familias": [
   "marino",
   "citrico",
   "aromatico",
   "mineral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un acuático con aroma a algas y roca mojada gracias a la posidonia. La mandarina y el petit grain lo iluminan, y un fondo de ámbar mineral lo asienta. Fresco y sofisticado, perfecto para el verano.",
  "fuentes": [
   "https://basenotes.com/fragrances/aqua-pour-homme-by-bulgari.26122792",
   "https://leparfumier.com/en/products/bvlgari-aqva-bvlgari-for-men-eau-de-toilette",
   "https://en.excaliburshop.com/catalog/item/13719/bvlgari-aqva-pour-homme-edt-100ml/"
  ]
 },
 {
  "nombre": "Bvlgari Man Wood Essence",
  "marca": "Bvlgari",
  "clave": "bvlgari man wood essence bvlgari",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
   "amaderado",
   "aromatico",
   "citrico",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un amaderado natural y luminoso: ciprés y vetiver con un brillo de cítricos y cilantro. El cedro y un poco de benjuí le dan un fondo limpio y algo cálido. Elegante y versátil para el día.",
  "fuentes": [
   "https://www.bulgari.com/en-us/fragrances/mens/bvlgari-man-wood-essence-eau-de-parfum-46100",
   "https://www.macys.com/shop/product/bvlgari-man-wood-essence-eau-de-parfum-fragrance-collection?ID=6792301",
   "https://www.johnlewis.com/bvlgari-man-wood-essence-eau-de-parfum/p3653037"
  ]
 },
 {
  "nombre": "Bvlgari Man Glacial Essence",
  "marca": "Bvlgari",
  "clave": "bvlgari man glacial essence bvlgari",
  "concentracion": "EDP",
  "anio": 2020,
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "fresco",
   "amaderado",
   "aromatico",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Enebro y jengibre dan una salida fría y chispeante, casi helada. El iris y el sándalo aportan suavidad antes de un fondo de cedro y almizcle limpio. Fresco y moderno, ideal para el día.",
  "fuentes": [
   "https://www.bulgari.com/en-us/fragrances/mens/bvlgari-man-glacial-essence-eau-de-parfum-41194",
   "https://www.macys.com/shop/product/bvlgari-man-glacial-essence-eau-de-parfum-spray-3.4-oz.?ID=23692921",
   "https://escentual.com/products/bvlgari-man-glacial-essence-eau-de-parfum-spray"
  ]
 },
 {
  "nombre": "Pour Homme",
  "marca": "Bvlgari",
  "clave": "pour homme bvlgari",
  "concentracion": "EDT",
  "anio": 1995,
  "notas": [
   {
    "nombre": "Té",
    "normalizado": "te",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   "aromatico",
   "almizclado",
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
  "resumen": "Construido sobre un té Darjeeling suave y casi transparente. Un toque de cardamomo y maderas lleva a un fondo de almizcle limpio y ámbar ligero. Sereno y elegante, muy cómodo para el día.",
  "fuentes": [
   "https://www.bulgari.com/en-us/product/42539",
   "https://www.nordstrom.com/s/pour-homme-eau-de-toilette/9407037",
   "https://www.olfastory.com/en/perfume/bvlgari-pour-homme"
  ]
 },
 {
  "nombre": "Declaration",
  "marca": "Cartier",
  "clave": "declaration cartier",
  "concentracion": "EDT",
  "anio": 1998,
  "notas": [
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Alcaravea",
    "normalizado": "alcaravea",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "SALIDA",
    "orden": 7
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 14
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 19
   },
   {
    "nombre": "Té",
    "normalizado": "te",
    "nivel": "FONDO",
    "orden": 20
   }
  ],
  "familias": [
   "fresco-especiado",
   "amaderado",
   "aromatico",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "El cardamomo y la alcaravea le dan un carácter especiado muy personal sobre cítricos amargos. Debajo hay maderas secas, vetiver y un toque de cuero. Elegante y algo atrevido, sobre todo para el día.",
  "fuentes": [
   "https://chicagofragrance.com/products/cartier-declaration-edt",
   "https://basenotes.com/fragrances/declaration-by-cartier.26120439",
   "https://www.olfastory.com/en/perfume/declaration/composition"
  ]
 },
 {
  "nombre": "L'Envol de Cartier",
  "marca": "Cartier",
  "clave": "l'envol de cartier cartier",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "almizclado",
   "dulce",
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
  "resumen": "Una miel ligera y luminosa envuelta en almizcle, lejos de la miel densa habitual. El gaiac y el iris le dan un fondo amaderado y empolvado muy suave. Íntimo y aireado, para llevar cerca de la piel.",
  "fuentes": [
   "https://www.cartier.com/en-sa/home-%26-stationery/fragrances/lenvol-de-cartier-CRFW080002.html",
   "https://basenotes.com/fragrances/lenvol-eau-de-parfum-by-cartier.26150183",
   "https://nstperfume.com/2016/09/14/cartier-lenvol-fragrance-review/"
  ]
 },
 {
  "nombre": "Pasha de Cartier",
  "marca": "Cartier",
  "clave": "pasha de cartier cartier",
  "concentracion": "EDT",
  "anio": 1992,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Alcaravea",
    "normalizado": "alcaravea",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "amaderado",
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
  "resumen": "Un fougère de lavanda y menta con un matiz anisado muy característico. El fondo de musgo, sándalo y pachulí le da solidez y elegancia clásica. Pulido y masculino, válido de día y de noche.",
  "fuentes": [
   "https://www.decantx.com/products/cartier-pasha-de-cartier-eau-de-toilette-for-men",
   "https://makeupstore.com/product/1107/",
   "https://basenotes.com/fragrances/pasha-by-cartier.26121261"
  ]
 },
 {
  "nombre": "Ombré Leather",
  "marca": "Tom Ford",
  "clave": "ombre leather tom ford",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "cuero",
   "amaderado",
   "especiado",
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
  "resumen": "Un cuero suave y ahumado que arranca con un toque de cardamomo. El jazmín lo suaviza y el fondo de pachulí, ámbar y musgo lo vuelve cálido. Potente y reconocible, ideal para otoño e invierno.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/ombre-leather/composition",
   "https://www.fragrancenet.com/fragrances/tom-ford/tom-ford-ombre-leather/eau-de-parfum",
   "https://www.fragranzy.com/products/tom-ford-ombre-leather-eau-de-parfum"
  ]
 },
 {
  "nombre": "Oud Wood",
  "marca": "Tom Ford",
  "clave": "oud wood tom ford",
  "concentracion": "EDP",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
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
    "nombre": "Pimienta de Sichuan",
    "normalizado": "pimienta de sichuan",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "oriental",
   "especiado",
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
  "resumen": "Un oud muy domesticado, suave y cremoso, lejos de las versiones animales. Las especias del arranque y el sándalo lo hacen elegante, y la tonka con vainilla lo redondea. Refinado y fácil de llevar para un perfume de oud.",
  "fuentes": [
   "https://basenotes.com/fragrances/oud-wood-by-tom-ford.26125942",
   "https://www.olfastory.com/en/perfume/oud-wood/composition",
   "https://www.thescentmasters.com/products/oud-wood-eau-de-parfum-spray"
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
