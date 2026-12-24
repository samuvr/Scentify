-- Catalogo precargado: lote-022 (44 fichas).
-- Generado con `npm run catalogo -- lote-022` a partir de datos/catalogo/lote-022.json.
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
  "nombre": "Paragon",
  "marca": "Initio",
  "clave": "paragon initio",
  "concentracion": "EXTRAIT",
  "anio": 2022,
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Palo santo",
    "normalizado": "palo santo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 7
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
  "resumen": "Salvia y lavanda abren con un aire casi ritual, que la ciruela vuelve más jugoso. El palo santo y el sándalo lo llevan hacia una madera cremosa, con una sombra discreta de oud. Sereno y envolvente.",
  "fuentes": [
   "https://blog.myer.com.au/p/initio-paragon-extrait-de-parfum-spray-90ml",
   "https://www.venbafragrance.com/collections/all-bottles/products/initio-parfums-paragon-extrait",
   "https://www.parfumo.com/Perfumes/Initio/paragon"
  ]
 },
 {
  "nombre": "High Frequency",
  "marca": "Initio",
  "clave": "high frequency initio",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Almendra",
    "normalizado": "almendra",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Hedione",
    "normalizado": "hedione",
    "nivel": "CORAZON",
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
   "atalcado",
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
  "resumen": "Flores blancas muy transparentes sobre una almendra suave y empolvada. El heliotropo y la vainilla le dan una textura de piel cálida, sin llegar a ser un postre. Íntimo y luminoso.",
  "fuentes": [
   "https://www.escentual.com/initio010",
   "https://harveynichols.com/initio-parfums/high-frequency-eau-de-parfum-90ml-802292-94123",
   "https://www.scento.com/perfumes/high-frequency-initio-parfums-prives.md"
  ]
 },
 {
  "nombre": "Casamorati 1888",
  "marca": "Xerjoff",
  "clave": "casamorati 1888 xerjoff",
  "concentracion": "EDP",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Pimienta verde",
    "normalizado": "pimienta verde",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "calido-especiado",
   "amaderado",
   "floral",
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
  "resumen": "Un especiado de aire antiguo, con clavo y pimienta verde muy presentes desde el principio. La rosa y el ylang-ylang suavizan el centro antes de un fondo de sándalo, ámbar y abedul. Señorial y con mucho cuerpo.",
  "fuentes": [
   "https://xerjoff.com/USA/casamorati/288-1888eau-de-parfum-30ml-8033488154509.html",
   "https://www.harveynichols.com/xerjoff/casamorati-1888-1888-eau-de-parfum-100ml-600010-82700/",
   "https://www.venbafragrance.com/collections/all/products/xerjoff-mefisto-1888-edp-3-4-oz"
  ]
 },
 {
  "nombre": "Casamorati Dama Bianca",
  "marca": "Xerjoff",
  "clave": "casamorati dama bianca xerjoff",
  "concentracion": "EDP",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Lima",
    "normalizado": "lima",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Kumquat",
    "normalizado": "kumquat",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Lila",
    "normalizado": "lila",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Malta",
    "normalizado": "malta",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "floral",
   "atalcado",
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
  "resumen": "Floral empolvado que arranca con un chispazo de lima y kumquat. Violeta, lila e iris forman un corazón delicado, y la malta tostada con vainilla deja un fondo mullido y reconfortante.",
  "fuentes": [
   "https://www.dillards.com/p/xerjoff-casamorati-dama-bianca-eau-de-parfum/520792801",
   "https://www.parfumo.com/Perfumes/casamorati/dama-bianca-eau-de-parfum",
   "https://luckyscent.com/product/67403/dama-bianca-by-xerjoff-casamorati"
  ]
 },
 {
  "nombre": "Opera",
  "marca": "Xerjoff",
  "clave": "opera xerjoff",
  "concentracion": "EDP",
  "anio": 2019,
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "afrutado",
   "cuero",
   "ambar",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Fruta madura y rosa turca en una entrada opulenta, muy de noche de gala. El cuero y la nuez moscada le dan carácter, y la vainilla con pachulí lo redondea. Generoso y teatral.",
  "fuentes": [
   "https://xerjoff.com/products/opera-eau-de-parfum",
   "https://www.fragrancex.com/products/xerjoff/xerjoff-opera-perfume",
   "https://www.notino.co.uk/xerjoff/opera-eau-de-parfum-unisex/"
  ]
 },
 {
  "nombre": "Nio",
  "marca": "Xerjoff",
  "clave": "nio xerjoff",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
  "resumen": "Neroli y bergamota llenos de luz, con un pellizco de especias frías. El centro verde lo mantiene fresco mientras asoman el cedro y el vetiver. Un cítrico elegante para el buen tiempo.",
  "fuentes": [
   "https://www.niche-beauty.com/en-at/products/xerjoff-nio/691-025",
   "https://www.myer.com.au/p/xerjoff-nio-50ml-parfum",
   "https://www.parfumo.com/Perfumes/Xerjoff/Nio",
   "https://scentverdict.com/perfume/xerjoff-nio-eau-de-parfum"
  ]
 },
 {
  "nombre": "Sultan Vetiver",
  "marca": "Nishane",
  "clave": "sultan vetiver nishane",
  "concentracion": "EXTRAIT",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Absenta",
    "normalizado": "absenta",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
   "amaderado",
   "verde",
   "especiado",
   "cuero"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un estudio del vetiver que reúne varias procedencias de la raíz, de la más verde a la más ahumada. Absenta y pimienta afilan la salida, y el cuero oscurece el final. Seco, terroso y sin concesiones.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Nishane/Sultan_Vetiver",
   "https://www.notino.co.uk/nishane/sultan-vetiver-perfume-extract-unisex/",
   "https://www.fragrancex.com/products/nishane/sultan-vetiver-cologne"
  ]
 },
 {
  "nombre": "B-612",
  "marca": "Nishane",
  "clave": "b-612 nishane",
  "concentracion": "EXTRAIT",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   "fougere",
   "aromatico",
   "amaderado",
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
  "resumen": "Fougère moderno inspirado en el asteroide de El Principito. La lavanda y el geranio se apoyan en maderas suaves y cashmeran, y el musgo con tonka le da un poso clásico. Limpio y con presencia.",
  "fuentes": [
   "https://www.notino.co.uk/nishane/b-612-perfume-extract-unisex/",
   "https://www.myer.com.au/p/nishane-b-612-extrait-de-parfum-50ml",
   "https://www.venbafragrance.com/collections/unisex/products/nishane-b-612"
  ]
 },
 {
  "nombre": "Tempfluo",
  "marca": "Nishane",
  "clave": "tempfluo nishane",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
   "floral",
   "dulce",
   "amaderado",
   "gourmand"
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
  "resumen": "Azahar y jazmín bañados en praliné, con un toque de azafrán que evita el exceso de dulzor. El fondo de maderas suaves y vainilla es cálido y muy envolvente. Solar, pero con peso.",
  "fuentes": [
   "https://www.dillards.com/p/nishane-tempfluo-extrait-de-parfum/517419248",
   "https://www.myer.com.au/p/nishane-tempfluo-extrait-de-parfum-50ml",
   "https://www.scentsplit.com/products/nishane-tempfluo-sample-decants"
  ]
 },
 {
  "nombre": "Lemon Line",
  "marca": "Mancera",
  "clave": "lemon line mancera",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Limón directo y chispeante, con un matiz de lavanda que recuerda a las colonias de siempre. Las flores blancas pasan de puntillas y queda un almizcle limpio con algo de musgo. Fácil y muy refrescante.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mancera/Lemon_Line",
   "https://www.scentsplit.com/products/mancera-lemon-line-sample-decants",
   "https://www.fragrancex.com/products/mancera/mancera-lemon-line-perfume"
  ]
 },
 {
  "nombre": "Sicily",
  "marca": "Mancera",
  "clave": "sicily mancera",
  "concentracion": "EDP",
  "anio": 2016,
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "afrutado",
   "citrico",
   "floral",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Macedonia de cítricos y frutas dulces con mucho brillo. Un ramo floral ligero la acompaña y el almizcle blanco alarga la sensación de limpio. Alegre y vacacional.",
  "fuentes": [
   "https://www.scento.com/perfumes/sicily-mancera.md",
   "https://www.niche-beauty.com/en-at/products/mancera-paris-sicily/910-044",
   "https://scentverdict.com/perfume/mancera-sicily-eau-de-parfum"
  ]
 },
 {
  "nombre": "Vanilla Extasy",
  "marca": "Montale",
  "clave": "vanilla extasy montale",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "dulce",
   "gourmand",
   "afrutado",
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
  "resumen": "Vainilla soleada con piel de melocotón y albaricoque. El jazmín y el ylang-ylang le dan un aire floral cremoso, y el benjuí con sándalo la vuelve densa y duradera.",
  "fuentes": [
   "https://www.montaleparfums.com/en/gourmand/79-vanilla-extasy-argent.html",
   "https://www.notino.co.uk/montale/vanilla-extasy-eau-de-parfum-for-women/",
   "https://www.parfumo.com/Perfumes/Montale/Vanilla_Extasy"
  ]
 },
 {
  "nombre": "Pure Gold",
  "marca": "Montale",
  "clave": "pure gold montale",
  "concentracion": "EDP",
  "anio": 2009,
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "afrutado",
   "floral",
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
  "resumen": "Frutas doradas y mandarina en una salida jugosa y brillante. La rosa y la violeta suavizan el centro, y el ámbar con musgo aporta fondo. Femenino, vistoso y optimista.",
  "fuentes": [
   "https://montaleparfums.com/en/floral/63-pure-gold-or-brillant.html",
   "https://www.scento.com/perfumes/pure-gold-montale.md",
   "https://scentverdict.com/perfume/montale-pure-gold-eau-de-parfum"
  ]
 },
 {
  "nombre": "Darley",
  "marca": "Parfums de Marly",
  "clave": "darley parfums de marly",
  "concentracion": "EDP",
  "anio": 2009,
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "aromatico",
   "fresco-especiado",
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
  "resumen": "La menta y el limón dan un arranque frío que enseguida se templa con canela. La lavanda ordena el conjunto y el pachulí con ámbar lo cierra con calidez. Pulcro y caballeresco.",
  "fuentes": [
   "https://us.parfums-de-marly.com/products/darley",
   "https://www.osmoz.com/perfumes/parfums-de-marly/4885/darley",
   "https://www.fragrancenet.com/cologne/parfums-de-marly/parfums-de-marly-darley/eau-de-parfum"
  ]
 },
 {
  "nombre": "Safanad",
  "marca": "Parfums de Marly",
  "clave": "safanad parfums de marly",
  "concentracion": "EDP",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Petit grain",
    "normalizado": "petit grain",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "floral",
   "ambar",
   "dulce",
   "oriental"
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
  "resumen": "Flores blancas en su versión más señorial, con pera y naranja que las aligeran al principio. El ylang-ylang les da untuosidad y el fondo de ámbar, vainilla y sándalo las envuelve. Clásico y cálido.",
  "fuentes": [
   "https://johnlewis.com/parfums-de-marly-safanad-eau-de-parfum-75ml/p110425901",
   "https://www.harrods.com/en-ae/p/parfums-de-marly-safanad-eau-de-parfum-75ml-000000000005036975",
   "https://www.scento.com/perfumes/safanad-parfums-de-marly.md"
  ]
 },
 {
  "nombre": "Cassili",
  "marca": "Parfums de Marly",
  "clave": "cassili parfums de marly",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Grosella roja",
    "normalizado": "grosella roja",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Frangipani",
    "normalizado": "frangipani",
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
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Rosa jugosa con el punto ácido de la grosella roja. La mimosa y el frangipani la llevan a un terreno solar y empolvado, y la vainilla con tonka deja una estela golosa. Romántico y fácil de llevar.",
  "fuentes": [
   "https://niche-beauty.com/en-ee/products/parfums-de-marly-cassili/651-033",
   "https://zgoperfumery.com/products/parfums-de-marly-cassili-eau-de-parfum",
   "https://nstperfume.com/2019/05/27/parfums-de-marly-cassili-new-fragrance/"
  ]
 },
 {
  "nombre": "Palatine",
  "marca": "Parfums de Marly",
  "clave": "palatine parfums de marly",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Notas florales",
    "normalizado": "notas florales",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "floral",
   "atalcado",
   "afrutado",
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
  "resumen": "La violeta manda, tierna y empolvada, con la pera dándole jugo. La lavanda le añade un matiz aromático poco habitual y el pachulí con vainilla la asienta. Elegante y con aire de tocador actual.",
  "fuentes": [
   "https://us.parfums-de-marly.com/products/palatine",
   "https://www.dillards.com/p/parfums-de-marly-palatine-eau-de-parfum/519164733",
   "https://nstperfume.com/2024/09/10/parfums-de-marly-palatine-new-fragrance/"
  ]
 },
 {
  "nombre": "Lumière Noire pour Homme",
  "marca": "Maison Francis Kurkdjian",
  "clave": "lumiere noire pour homme maison francis kurkdjian",
  "concentracion": "EDT",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Comino",
    "normalizado": "comino",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Una rosa oscura pensada en masculino, rodeada de canela y artemisa. El comino le da un calor casi de piel y el pachulí la hunde en la sombra. Seductora y con personalidad.",
  "fuentes": [
   "https://www.scento.com/cz/perfumes/lumiere-noire-pour-homme-maison-francis-kurkdjian",
   "https://www.parfumo.com/Perfumes/Maison_Francis_Kurkdjian/lumiere-noire-homme",
   "https://selfridges.com/SG/en/cat/maison-francis-kurkdjian-lumiere-noire-pour-homme-eau-de-toilette-70ml_496-83022651-MFK"
  ]
 },
 {
  "nombre": "Isola Blu",
  "marca": "Roja Parfums",
  "clave": "isola blu roja parfums",
  "concentracion": "PARFUM",
  "anio": 2023,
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
    "nombre": "Lima",
    "normalizado": "lima",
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
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Champaca",
    "normalizado": "champaca",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Hierba",
    "normalizado": "hierba",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Mate",
    "normalizado": "mate",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Anís",
    "normalizado": "anis",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 19
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "FONDO",
    "orden": 20
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 21
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 22
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 23
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
    "nivel": "FONDO",
    "orden": 24
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 25
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 26
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 27
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Cítricos mediterráneos con tomillo y lavanda, como una brisa de isla. La manzana, la grosella y un hilo de coco le dan un tono vacacional, y un fondo larguísimo de hierbas, maderas y ámbar gris lo sostiene.",
  "fuentes": [
   "https://rojaparfums.com/collections/art/products/isola-travel",
   "https://rojaparfums.com/collections/art/products/isola",
   "https://www.santaeulalia.com/en/products/roja-parfums-perfume-isola-blu-890-001161-01",
   "https://cafleurebon.com/?p=267379"
  ]
 },
 {
  "nombre": "Oud Minérale",
  "marca": "Tom Ford",
  "clave": "oud minerale tom ford",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Algas",
    "normalizado": "algas",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Estoraque",
    "normalizado": "estoraque",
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
   "amaderado",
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
  "resumen": "Oud llevado a la orilla del mar: sal, algas y un golpe de abeto resinoso. La madera aparece seca y ahumada, sin dulzor, sobre ámbar y estoraque. Un contraste raro y con mucha estela.",
  "fuentes": [
   "https://www.lookfantastic.com/p/tom-ford-oud-minerale-eau-de-parfum-100ml/15056087/?rctxt=fbt",
   "https://www.theperfumeshop.com/tom-ford/oud-minerale/eau-de-parfum-spray/p/72981EDPJU",
   "https://kafkaesqueblog.com/2017/11/29/review-en-bref-tom-ford-oud-minerale/"
  ]
 },
 {
  "nombre": "Myrrhe Mystère",
  "marca": "Tom Ford",
  "clave": "myrrhe mystere tom ford",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Absenta",
    "normalizado": "absenta",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "resinoso",
   "oriental",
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
  "resumen": "Mirra en primer plano, balsámica y ligeramente amarga por la absenta. El sándalo le da cremosidad y la vainilla, con un punto de cuero negro, la vuelve golosa y nocturna. Denso y muy abrigado.",
  "fuentes": [
   "https://www.lookfantastic.com/p/tom-ford-myrrhe-mystere-eau-de-parfum-50ml/17784995",
   "https://nstperfume.com/2023/08/07/tom-ford-myrrhe-mystere-new-fragrance/"
  ]
 },
 {
  "nombre": "Café Rose",
  "marca": "Tom Ford",
  "clave": "cafe rose tom ford",
  "concentracion": "EDP",
  "anio": 2012,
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
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
   }
  ],
  "familias": [
   "floral",
   "calido-especiado",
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
  "resumen": "Tres rosas teñidas de azafrán y pimienta, con el café como sombra tostada más que como protagonista. Incienso, ámbar y pachulí le dan un fondo oscuro y suave. Sofisticado, para noches frescas.",
  "fuentes": [
   "https://kafkaesqueblog.com/2013/03/14/perfume-reviews-tom-ford-private-blend-cafe-rose-the-jardin-noir-collection/",
   "https://www.osmoz.com/perfumes/tom-ford/6800/cafe-rose",
   "https://www.tendance-parfums.com/en/cafe-rose-tom-ford.html"
  ]
 },
 {
  "nombre": "Santal Blush",
  "marca": "Tom Ford",
  "clave": "santal blush tom ford",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Alcaravea",
    "normalizado": "alcaravea",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Fenogreco",
    "normalizado": "fenogreco",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Semilla de zanahoria",
    "normalizado": "semilla de zanahoria",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "amaderado",
   "calido-especiado",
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
  "resumen": "Sándalo cremoso con un rubor de especias cálidas. El ylang-ylang y la rosa le dan una carnalidad discreta, y el benjuí con almizcle lo pega a la piel. Suave, sensual y poco estridente.",
  "fuentes": [
   "https://www.scentsplit.com/products/tom-ford-santal-blush-sample-decants",
   "https://www.osmoz.com/perfumes/tom-ford/2733/santal-blush"
  ]
 },
 {
  "nombre": "Jasmin Rouge",
  "marca": "Tom Ford",
  "clave": "jasmin rouge tom ford",
  "concentracion": "EDP",
  "anio": 2011,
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
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Pimienta blanca",
    "normalizado": "pimienta blanca",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Retama",
    "normalizado": "retama",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "floral",
   "calido-especiado",
   "ambar",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un jazmín voluptuoso, encendido por pimientas y canela. La salvia y la retama le ponen un matiz seco, y el fondo de labdanum, cuero y vainilla lo hace rotundo. Para vestirse de noche.",
  "fuentes": [
   "https://harrods.com/en-gb/p/tom-ford-jasmin-rouge-eau-de-parfum-50ml-000000000002600501",
   "https://www.tomfordbeauty.com/products/jasmin-rouge-eau-de-parfum",
   "https://www.fragrancenet.com/perfume/tom-ford/tom-ford-jasmin-rouge/eau-de-parfum"
  ]
 },
 {
  "nombre": "Velvet Orchid",
  "marca": "Tom Ford",
  "clave": "velvet orchid tom ford",
  "concentracion": "EDP",
  "anio": 2014,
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
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Narciso",
    "normalizado": "narciso",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Jacinto",
    "normalizado": "jacinto",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Bálsamo de Perú",
    "normalizado": "balsamo de peru",
    "nivel": "FONDO",
    "orden": 17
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
  "resumen": "Hermana más aterciopelada de Black Orchid, con miel y ron en la salida. Un ramo floral espeso rodea a la orquídea, y la vainilla con mirra y gamuza deja un final suave y licoroso. Opulento y nocturno.",
  "fuentes": [
   "https://johnlewis.com/tom-ford-velvet-orchid-eau-de-parfum/p1711259",
   "https://www.parfumo.com/Perfumes/Tom_Ford/Velvet_Orchid_Eau_de_Parfum",
   "https://fashiongonerogue.com/tom-ford-introduces-velvet-orchid-eau-de-parfum"
  ]
 },
 {
  "nombre": "Oud Wood",
  "marca": "Tom Ford",
  "clave": "oud wood tom ford",
  "concentracion": "PARFUM",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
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
  "resumen": "Relectura más densa del oud pulido de la casa. El romero y el cardamomo aportan una entrada aromática, el pachulí engrosa la madera y el ámbar con vainilla la calienta. Oscuro, pero igual de elegante.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Tom_Ford/oud-wood-parfum",
   "https://www.scento.com/se/perfumes/oud-wood-parfum-tom-ford",
   "https://www.tomfordbeauty.com/product/oud-wood-parfum",
   "https://fragplace.com/en/fragrances/28597/tom-ford/oud-wood-parfum"
  ]
 },
 {
  "nombre": "Orchid Soleil",
  "marca": "Tom Ford",
  "clave": "orchid soleil tom ford",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
    "nombre": "Lirio araña rojo",
    "normalizado": "lirio arana rojo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Castaña",
    "normalizado": "castana",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Nata montada",
    "normalizado": "nata montada",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "dulce",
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
  "resumen": "La orquídea de la casa se va a la playa, con tuberosa cremosa y un toque de naranja amarga. La castaña y la nata montada la vuelven golosa, casi de crema solar cara. Cálida y llamativa.",
  "fuentes": [
   "https://fraganty.ai/perfume/orchid-soleil",
   "https://scentsplit.com/products/tom-ford-orchid-soleil-sample-decants",
   "https://nstperfume.com/2016/05/16/tom-ford-orchid-soleil-new-fragrance"
  ]
 },
 {
  "nombre": "Mandarino di Amalfi",
  "marca": "Tom Ford",
  "clave": "mandarino di amalfi tom ford",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Estragón",
    "normalizado": "estragon",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Shiso",
    "normalizado": "shiso",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Civeta",
    "normalizado": "civeta",
    "nivel": "FONDO",
    "orden": 17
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
  "resumen": "Mandarina recién pelada entre menta, albahaca y estragón. El corazón de hierbas y azahar conserva el frescor más tiempo de lo habitual, y el vetiver lo deja limpio y seco. Verano italiano sin complicaciones.",
  "fuentes": [
   "https://harrods.com/en-at/p/tom-ford-mandarino-di-amalfi-eau-de-parfum-50ml-000000000004178683",
   "https://www.parfumo.com/Perfumes/Tom_Ford/Mandarino_di_Amalfi_Eau_de_Parfum",
   "https://www.fragrancenet.com/fragrances/tom-ford/tom-ford-mandarino-di-amalfi/eau-de-parfum"
  ]
 },
 {
  "nombre": "Eau Sauvage",
  "marca": "Dior",
  "clave": "eau sauvage dior",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "amaderado",
   "citrico",
   "aromatico",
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
  "resumen": "El clásico cítrico de la casa en una versión más grave y concentrada. La bergamota y la lavanda dan paso pronto a un vetiver serio, que el elemí tiñe de resina especiada. Sobrio y muy elegante.",
  "fuentes": [
   "https://www.theperfumeshop.com/ie/dior/eau-sauvage/eau-de-parfum-spray/p/65251EDPJU",
   "https://www.dior.com/en_sa/beauty/products/eau-sauvage-parfum",
   "https://scentgrail.com/holy-grail-scents/dior-eau-sauvage-parfum-2017-review/"
  ]
 },
 {
  "nombre": "Jicky",
  "marca": "Guerlain",
  "clave": "jicky guerlain",
  "concentracion": "EDT",
  "anio": 1889,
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
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "FONDO",
    "orden": 18
   }
  ],
  "familias": [
   "aromatico",
   "fougere",
   "dulce",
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
  "resumen": "Un monumento del siglo XIX que sigue sonando atrevido. Lavanda y romero chocan con una vainilla cálida y un fondo de cuero y maderas algo animal. Aromático, ambiguo y con mucha historia.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Guerlain/Jicky_Eau_de_Toilette",
   "https://fragplace.com/en/fragrances/26764/guerlain/jicky-eau-de-toilette",
   "https://en.wikipedia.com/wiki/Jicky"
  ]
 },
 {
  "nombre": "Vol de Nuit",
  "marca": "Guerlain",
  "clave": "vol de nuit guerlain",
  "concentracion": "EDT",
  "anio": 1933,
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Narciso",
    "normalizado": "narciso",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "chipre",
   "verde",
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
  "resumen": "El gálbano corta el aire con un verde afilado antes de que lleguen el narciso y el iris. Después todo se vuelve empolvado, con musgo, especias y vainilla. Misterioso y de una elegancia de otra época.",
  "fuentes": [
   "https://en.parfumdreams.de/GUERLAIN/Womens-fragrances/Vol-de-Nuit/Eau-de-Toilette-Spray/index_60477.aspx",
   "https://www.guerlain.com/int/en-int/p/les-legendaires-vol-de-nuit---eau-de-toilette-P014312.html",
   "https://guerlainperfumes.blogspot.com/2013/01/vol-de-nuit-c1933.html"
  ]
 },
 {
  "nombre": "Pour Monsieur",
  "marca": "Chanel",
  "clave": "pour monsieur chanel",
  "concentracion": "EDT",
  "anio": 1955,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Verbena",
    "normalizado": "verbena",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "chipre",
   "citrico",
   "aromatico",
   "fresco-especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Chipre masculino de manual: limón y neroli limpios sobre un musgo sobrio. El cardamomo le da un frescor especiado que lo distingue de una colonia. Discreto, refinado y sin edad.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/Pour_Monsieur_A_Gentleman_s_Cologne_For_Men",
   "https://www.chanel.com/gb/fragrance/p/117460/pour-monsieur-eau-de-toilette-spray/"
  ]
 },
 {
  "nombre": "Eau d'Orange Verte",
  "marca": "Hermès",
  "clave": "eau d'orange verte hermes",
  "concentracion": "EDC",
  "anio": 1979,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "citrico",
   "verde",
   "fresco",
   "chipre"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Naranja entera, con su piel y sus hojas, refrescada con menta. La yema de grosella acentúa el lado verde y un hilo de musgo y pachulí impide que se evapore sin más. Colonia tónica para el calor.",
  "fuentes": [
   "https://www.hermes.com/be/en/product/eau-d-orange-verte-eau-de-cologne-V101914V0/",
   "https://www.hermes.com/th/en/product/eau-d-orange-verte-eau-de-cologne-V24726/",
   "https://nstperfume.com/tag/francoise-caron/page/5"
  ]
 },
 {
  "nombre": "Équipage",
  "marca": "Hermès",
  "clave": "equipage hermes",
  "concentracion": "EDT",
  "anio": 1970,
  "notas": [
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Macis",
    "normalizado": "macis",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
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
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Estragón",
    "normalizado": "estragon",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Mejorana",
    "normalizado": "mejorana",
    "nivel": "SALIDA",
    "orden": 7
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Agujas de pino",
    "normalizado": "agujas de pino",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 18
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 19
   }
  ],
  "familias": [
   "amaderado",
   "especiado",
   "aromatico",
   "chipre"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "El primer masculino de la casa, con hierbas y nuez de macis en la salida. El clavel y el pino construyen un corazón seco y especiado, y el musgo con vetiver remite a sillas de montar y tweed. Serio y muy bien cortado.",
  "fuentes": [
   "https://www.scento.com/perfumes/equipage-hermes.md",
   "https://www.parfumo.com/Perfumes/Hermes/Equipage_Eau_de_Toilette",
   "https://www.hermes.com/be/en/product/equipage-eau-de-toilette-V107405V0/"
  ]
 },
 {
  "nombre": "Paris",
  "marca": "Yves Saint Laurent",
  "clave": "paris yves saint laurent",
  "concentracion": "EDT",
  "anio": 1983,
  "notas": [
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "CORAZON",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
   "atalcado",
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
  "resumen": "Rosa y violeta a lo grande, con todo el descaro de los ochenta. La mimosa y las flores blancas la ensanchan, y el iris con sándalo le da un acabado empolvado. Romántico y de estela larga.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/ysl-paris-toilette",
   "https://scentadvice.com/paris-edt-1983-yves-saint-laurent/",
   "https://www.parfumo.com/Perfumes/Yves_Saint_Laurent/Paris_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Rive Gauche",
  "marca": "Yves Saint Laurent",
  "clave": "rive gauche yves saint laurent",
  "concentracion": "EDT",
  "anio": 1971,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Madreselva",
    "normalizado": "madreselva",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "floral",
   "chipre",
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
  "resumen": "Aldehídos fríos y metálicos sobre un ramo floral muy vestido. El musgo y el vetiver le dan un final seco, casi andrógino. Un retrato de mujer independiente que conserva su carácter.",
  "fuentes": [
   "https://johnlewis.com/yves-saint-laurent-rive-gauche-eau-de-toilette-spray/p51466",
   "https://en.wikipedia.org/wiki/Rive_Gauche_(perfume)"
  ]
 },
 {
  "nombre": "Jazz",
  "marca": "Yves Saint Laurent",
  "clave": "jazz yves saint laurent",
  "concentracion": "EDT",
  "anio": 1988,
  "notas": [
   {
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Estragón",
    "normalizado": "estragon",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 7
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 8
   },
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "SALIDA",
    "orden": 9
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 21
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "especiado",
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
  "resumen": "Fougère especiado de finales de los ochenta, con anís, cardamomo y hierbas en plena improvisación. El clavel y el geranio lo mantienen seco, y el fondo de musgo, tabaco y cuero suena grave. Masculino y con ritmo.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Yves_Saint_Laurent/Jazz_1988_Eau_de_Toilette",
   "https://en.wikipedia.org/wiki/Jazz_(perfume)",
   "https://scentverdict.com/perfume/yves-saint-laurent-jazz-eau-de-toilette"
  ]
 },
 {
  "nombre": "Climat",
  "marca": "Lancôme",
  "clave": "climat lancome",
  "concentracion": "EDT",
  "anio": 1967,
  "notas": [
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Narciso",
    "normalizado": "narciso",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Bambú",
    "normalizado": "bambu",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Civeta",
    "normalizado": "civeta",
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
  "resumen": "Floral aldehídico de otra época, con lirio de los valles, violeta y narciso muy entrelazados. Los aldehídos le dan un brillo jabonoso y el fondo de sándalo y musgo, con un guiño animal, lo ancla. Delicado y ceremonioso.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/Lancome/Climat_Eau_de_Toilette",
   "https://fragplace.com/en/fragrances/47459/lancome/climat-vintage",
   "https://www.fragrancex.com/products/lancome/climat-perfume"
  ]
 },
 {
  "nombre": "Gentleman Original",
  "marca": "Givenchy",
  "clave": "gentleman original givenchy",
  "concentracion": "EDT",
  "anio": 1975,
  "notas": [
   {
    "nombre": "Estragón",
    "normalizado": "estragon",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "amaderado",
   "cuero",
   "especiado",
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
  "resumen": "El Gentleman de los setenta: pachulí terroso sin disimulo, con un golpe de estragón y canela. El vetiver lo seca y el cuero ruso le da un final áspero y elegante. Nada que ver con las versiones actuales de iris.",
  "fuentes": [
   "https://www.givenchybeauty.com/ca/en/p/gentleman-original-P000378.html",
   "https://www.givenchybeauty.com/gb/p/gentleman-original-P011181.html",
   "https://www.parfumo.com/Perfumes/Givenchy/Givenchy_Gentleman_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Insensé",
  "marca": "Givenchy",
  "clave": "insense givenchy",
  "concentracion": "EDT",
  "anio": 1993,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Lentisco",
    "normalizado": "lentisco",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "verde",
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
  "resumen": "Un floral para hombre cuando casi nadie se atrevía. Magnolia y lirio de los valles se cruzan con grosella y albahaca, y el lentisco con abeto les da una espina verde y resinosa. Fresco y muy singular.",
  "fuentes": [
   "https://basenotes.com/fragrances/insense-by-givenchy.26120837",
   "https://fragplace.com/fragrances/35053/givenchy/insense",
   "https://www.parfumo.com/Perfumes/Givenchy/Insense_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Femme",
  "marca": "Rochas",
  "clave": "femme rochas",
  "concentracion": "EDT",
  "anio": 1989,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 20
   }
  ],
  "familias": [
   "chipre",
   "afrutado",
   "calido-especiado",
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
  "resumen": "Chipre frutal de ciruela y melocotón maduros, con un velo de especias. Las flores quedan en segundo plano ante un fondo de musgo, cuero y ámbar. Carnal, elegante y de carácter fuerte.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Rochas/Rochas_Femme_1989_Eau_de_Toilette",
   "https://www.fragrancex.com/products/rochas/femme-rochas-perfume"
  ]
 },
 {
  "nombre": "Moustache Original 1949",
  "marca": "Rochas",
  "clave": "moustache original 1949 rochas",
  "concentracion": "EDT",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "aromatico",
   "citrico",
   "chipre"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Puesta al día del masculino histórico de la casa. Cítricos y lavanda huelen a barbería limpia, la violeta aporta un punto empolvado y el musgo con pachulí lo mantiene clásico. Cómodo y pulcro.",
  "fuentes": [
   "https://www.cosma-parfumeries.com/uk_en/rochas-moustache-eau-de-toilette.html",
   "https://www.tendance-parfums.com/en/moustache-original-1949-eau-de-toilette-rochas.html",
   "https://scentverdict.com/perfume/rochas-moustache-original-1949-eau-de-toilette"
  ]
 },
 {
  "nombre": "Pour un Homme",
  "marca": "Caron",
  "clave": "pour un homme caron",
  "concentracion": "EDT",
  "anio": 1934,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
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
   }
  ],
  "familias": [
   "aromatico",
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
  "resumen": "Lavanda generosa y vainilla: una idea sencilla que no ha envejecido. La rosa apenas se nota y el ámbar con almizcle le da un final tierno y afeitado. Reconfortante y elegante a cualquier edad.",
  "fuentes": [
   "https://parfumscaron.com/en/products/pour-un-homme-vaporisateur",
   "https://www.parfumo.com/Perfumes/Caron/pour-un-homme-de-caron-1934-eau-de-toilette"
  ]
 },
 {
  "nombre": "Tabac Blond",
  "marca": "Caron",
  "clave": "tabac blond caron",
  "concentracion": "PARFUM",
  "anio": 1919,
  "notas": [
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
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
   "cuero",
   "especiado",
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
  "resumen": "Cuero nacido en 1919, con clavel y clavo, creado para las mujeres que empezaban a fumar en público. El ylang-ylang lo suaviza y el cedro con pachulí lo deja seco y ahumado. Audaz y nada complaciente.",
  "fuentes": [
   "https://www.parfumscaron.com/en/products/tabac-blond-1",
   "https://parfumscaron.com/en/products/tabac-blond-recharge-100-ml",
   "https://nstperfume.com/2007/02/15/caron-tabac-blond-perfume-review/"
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
