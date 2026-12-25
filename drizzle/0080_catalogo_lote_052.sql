-- Catalogo precargado: lote-052 (25 fichas).
-- Generado con `npm run catalogo -- lote-052` a partir de datos/catalogo/lote-052.json.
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
  "nombre": "Olympéa Legend",
  "marca": "Rabanne",
  "clave": "olympea legend rabanne",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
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
    "nombre": "Sal",
    "normalizado": "sal",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Flor de jengibre",
    "normalizado": "flor de jengibre",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Notas florales",
    "normalizado": "notas florales",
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
   "afrutado",
   "ambar",
   "dulce",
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
  "resumen": "La vainilla salada de Olympéa con ciruela y albaricoque maduros, casi de fruta seca. La flor de jengibre la aviva y el ámbar le da un calor de desierto. Golosa, densa y de las más recordadas de la línea.",
  "fuentes": [
   "https://www.lookfantastic.com/p/paco-rabanne-olympea-legend-eau-de-parfum-80ml/12040223",
   "https://www.parfumo.com/Perfumes/Paco_Rabanne/Olympea_Legend",
   "https://nstperfume.com/2019/03/16/paco-rabanne-invictus-legend-olympea-legend-new-fragrances/"
  ]
 },
 {
  "nombre": "Olympéa Blossom",
  "marca": "Rabanne",
  "clave": "olympea blossom rabanne",
  "concentracion": "EDP",
  "anio": 2021,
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Una rosa chispeante con sorbete de pera y grosella negra. La vainilla y el cashmeran la dejan suave y envolvente, sin el toque salado tan marcado de la original. Primaveral y fácil de querer.",
  "fuentes": [
   "https://www.lookfantastic.com/p/paco-rabanne-olympea-blossom-eau-de-parfum-50ml/12852278",
   "https://theperfumeshop.com/ie/rabanne/olympea-blossom/eau-de-parfum-spray/p/31340EDPJU",
   "https://www.parfumo.com/Perfumes/Rabanne/olympea-blossom"
  ]
 },
 {
  "nombre": "Invictus Legend",
  "marca": "Rabanne",
  "clave": "invictus legend rabanne",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Laurel",
    "normalizado": "laurel",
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
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   "marino",
   "especiado",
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
  "resumen": "Invictus con menos chicle y más sal. El pomelo marino da paso a laurel y especias secas, y el ámbar con madera de gaiac lo calienta. Conserva la frescura, pero aguanta mejor las noches.",
  "fuentes": [
   "https://www.lookfantastic.com/p/paco-rabanne-invictus-legend-eau-de-parfum-50ml/12040224",
   "https://www.notino.co.uk/paco-rabanne/invictus-legend-eau-de-parfum-for-men/",
   "https://nstperfume.com/2019/03/16/paco-rabanne-invictus-legend-olympea-legend-new-fragrances/"
  ]
 },
 {
  "nombre": "Invictus Aqua",
  "marca": "Rabanne",
  "clave": "invictus aqua rabanne",
  "concentracion": "EDT",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "marino",
   "fresco",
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
  "resumen": "El Invictus de piscina: pomelo, hoja de violeta y mucha brisa marina. Las maderas ambaradas le dan algo de cuerpo y un final salino y limpio. Ligero, deportivo y hecho para el calor.",
  "fuentes": [
   "https://www.notino.co.uk/paco-rabanne/invictus-aqua2018-eau-de-toilette-for-men/",
   "https://makeup.ie/product/437484/",
   "https://perfumania.com/products/invictus-aqua-cologne",
   "https://www.parfumo.com/Perfumes/Rabanne/Invictus_Aqua_2018"
  ]
 },
 {
  "nombre": "1 Million Privé",
  "marca": "Rabanne",
  "clave": "1 million prive rabanne",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "tabaco",
   "oriental",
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
  "resumen": "La canela de 1 Million envuelta en humo de narguile. El tabaco y la mirra lo hacen más oscuro y serio, y el haba tonka conserva el dulzor. De invierno y de noche, para quien encuentra el original demasiado juvenil.",
  "fuentes": [
   "https://www.lookfantastic.com/paco-rabanne-1million-prive-for-him-eau-de-parfum-100ml/11364929.html",
   "https://www.mightyape.co.nz/product/paco-rabanne-1-million-prive-fragrance-edp-100ml/28382864",
   "https://www.parfumo.com/Perfumes/Paco_Rabanne/1_Million_Prive"
  ]
 },
 {
  "nombre": "Lady Million Privé",
  "marca": "Rabanne",
  "clave": "lady million prive rabanne",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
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
   "gourmand",
   "dulce",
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
  "resumen": "Frambuesa bañada en cacao, con la miel de Lady Million bien espesa. El heliotropo le da un aire almendrado y el pachulí evita que se quede en postre. Cálido, sensual y de abrigo.",
  "fuentes": [
   "https://www.scento.com/fr/perfume-database/perfumes/rabanne-lady-million-prive",
   "https://www.notino.co.uk/paco-rabanne/lady-million-prive-eau-de-parfum-for-women/"
  ]
 },
 {
  "nombre": "Ultraviolet Man",
  "marca": "Rabanne",
  "clave": "ultraviolet man rabanne",
  "concentracion": "EDT",
  "anio": 2001,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "aromatico",
   "ambar",
   "fresco-especiado",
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
  "resumen": "Menta helada y cilantro sobre un ámbar dulce, un contraste que en 2001 sonaba a futuro. La pimienta le da chispa y el musgo con vetiver lo asienta. Raro, reconocible y con seguidores fieles.",
  "fuentes": [
   "https://escentual.com/products/rabanne-ultraviolet-man-eau-de-toilette-spray",
   "https://www.airpointsstore.co.nz/Product/A3233/Ultraviolet-Man-by-Paco-Rabanne-Eau-De-Toilette",
   "https://www.theperfumeshop.com/ie/rabanne/ultraviolet-man/eau-de-toilette-spray/p/76200EDTJU"
  ]
 },
 {
  "nombre": "Scandal à Paris",
  "marca": "Jean Paul Gaultier",
  "clave": "scandal a paris jean paul gaultier",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "dulce",
   "chipre"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Scandal en versión paseo de día: pera jugosa y jazmín en lugar de tanto caramelo. La miel sigue siendo la firma, aunque más transparente. Ligero, coqueto y el más fácil para el trabajo.",
  "fuentes": [
   "https://www.lookfantastic.com/p/jean-paul-gaultier-scandal-a-paris-eau-de-toilette-spray-80ml/12040232",
   "https://www.perfumesclub.co.uk/en/jean-paul-gaultier/scandal-a-paris-eau-de-toilette-spray/p_022040/",
   "https://nstperfume.com/2019/03/21/jean-paul-gaultier-scandal-a-paris-new-perfume/"
  ]
 },
 {
  "nombre": "Scandal by Night",
  "marca": "Jean Paul Gaultier",
  "clave": "scandal by night jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 10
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
  "resumen": "Miel densa desde el principio, con una cereza que la vuelve más frutal que Scandal. La tuberosa pone la parte carnal y el haba tonka con sándalo la alarga. Muy dulce y rotunda, para noches de frío.",
  "fuentes": [
   "https://niceonesa.com/en/jean-paul-gaultier-scandal-by-night-for-women-eau-de-perfum-intense-n15070",
   "https://theskinfit.com/collections/all-sold-product/products/jean-paul-gaultier-scandal-by-night-intense-women-eau-de-pa",
   "https://www.fragrancex.com/products/jean-paul-gaultier/jean-paul-gaultier-scandal-by-night-perfume"
  ]
 },
 {
  "nombre": "Black Opium Extreme",
  "marca": "Yves Saint Laurent",
  "clave": "black opium extreme yves saint laurent",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Cereza",
    "normalizado": "cereza",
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
   "dulce",
   "floral",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Más café y más negro que el Black Opium de siempre. La pera y la cereza endulzan la salida, y el pachulí con haba tonka le da un fondo denso. Para quien quiere la versión con más pegada.",
  "fuentes": [
   "https://www.theperfumeshop.com/yves-saint-laurent/black-opium-extreme/eau-de-parfum-spray/p/33660EDPJU",
   "https://www.harveynichols.com/yves-saint-laurent/black-opium-extreme-eau-de-parfum-90ml-869673-85149/",
   "https://www.yslbeauty.com.au/fragrance/womens-perfume/black-opium/black-opium-extreme-eau-de-parfum/WW-50840YSL.html"
  ]
 },
 {
  "nombre": "Black Opium Illicit Green",
  "marca": "Yves Saint Laurent",
  "clave": "black opium illicit green yves saint laurent",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "CORAZON",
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
   "gourmand",
   "afrutado",
   "floral",
   "verde"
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
  "resumen": "Black Opium pasado por la coctelera, con mandarina verde e higo meloso. El café y la vainilla siguen en el fondo, pero el conjunto respira más. El más fresco de la familia sin dejar de ser goloso.",
  "fuentes": [
   "https://www.escentual.com/yves-saint-laurent/fragrance/black-opium/illicit-green/yslblackopium043/",
   "https://www.yslbeauty.com/int/fragrance/fragrance-for-her/black-opium/black-opium-eau-de-parfum-illicit-green/WW-50916YS",
   "https://www.parfumo.com/Perfumes/Yves_Saint_Laurent/black-opium-eau-de-parfum-illicit-green"
  ]
 },
 {
  "nombre": "Black Opium Neon",
  "marca": "Yves Saint Laurent",
  "clave": "black opium neon yves saint laurent",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Pitaya",
    "normalizado": "pitaya",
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
    "nombre": "Cidra",
    "normalizado": "cidra",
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
    "nombre": "Hibisco",
    "normalizado": "hibisco",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "afrutado",
   "floral",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Fruta del dragón y cítricos dan a Black Opium un arranque eléctrico y tropical. El hibisco y el azahar lo mantienen alegre, y el café aparece más tarde con la vainilla. Festivo y más ligero que el clásico.",
  "fuentes": [
   "https://www.lookfantastic.com/p/yves-saint-laurent-black-opium-neon-eau-de-parfum-30ml/12435235",
   "https://www.johnlewis.com/yves-saint-laurent-black-opium-neon-eau-de-parfum/p4889968"
  ]
 },
 {
  "nombre": "Mon Paris Intensément",
  "marca": "Yves Saint Laurent",
  "clave": "mon paris intensement yves saint laurent",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Datura",
    "normalizado": "datura",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "floral",
   "chipre",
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
  "resumen": "La fruta de Mon Paris se vuelve más oscura con la grosella negra. La rosa gana todo el protagonismo y el pachulí con cashmeran la hace profunda y aterciopelada. Romántico, más adulto y de mayor presencia.",
  "fuentes": [
   "https://www.scento.com/fr/perfume-database/perfumes/ysl-mon-paris-intensement",
   "https://en.parfumdreams.de/Yves-Saint-Laurent/Womens-fragrances/Mon-Paris/Eau-de-Parfum-Spray/index_91088.aspx",
   "https://www.parfumo.com/Perfumes/Yves_Saint_Laurent/mon-paris-intensement"
  ]
 },
 {
  "nombre": "Libre Vanille Couture",
  "marca": "Yves Saint Laurent",
  "clave": "libre vanille couture yves saint laurent",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "gourmand",
   "ambar",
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
  "resumen": "Libre remojado en ron, con una vainilla oscura y espesa que ocupa casi todo. La lavanda y el azahar abren y dejan claro de qué familia viene. Cálido, licoroso y muy de invierno.",
  "fuentes": [
   "https://escentual.com/products/yves-saint-laurent-libre-vanille-couture-eau-de-parfum",
   "https://vivir.com/article/ysl-libre-vanilla-couture",
   "https://www.yslbeauty.com/int/fragrance/feminine-fragrance/libre-vanille-couture/WW-51448YSL.html",
   "https://nstperfume.com/2025/08/27/yves-saint-laurent-libre-vanille-couture-new-fragrance/"
  ]
 },
 {
  "nombre": "L'Homme Ultime",
  "marca": "Yves Saint Laurent",
  "clave": "l'homme ultime yves saint laurent",
  "concentracion": "EDP",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
   }
  ],
  "familias": [
   "amaderado",
   "fresco-especiado",
   "aromatico",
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
  "resumen": "El jengibre de L'Homme con una rosa masculina en el centro, seca y nada dulce. El cardamomo la especia y el cedro con vetiver cierra limpio. Elegante y con algo más de fondo que la versión de siempre.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Yves_Saint_Laurent/L_Homme_Ultime",
   "https://www.fragrancex.com/products/yves-saint-laurent/l-homme-ultime-cologne",
   "https://theperfumegirl.com/perfumes/fragrances/yves-saint-laurent/l-homme-ultime/"
  ]
 },
 {
  "nombre": "Parisienne",
  "marca": "Yves Saint Laurent",
  "clave": "parisienne yves saint laurent",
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
    "nombre": "Mora",
    "normalizado": "mora",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Rosa y violeta con un zumo ácido de frutos rojos por encima. El sándalo y el pachulí le dan un fondo amaderado que la aleja de lo infantil. Muy francesa, femenina y con un punto rebelde.",
  "fuentes": [
   "https://www.fragrancenet.com/parisienne-perfume/Yves-Saint-Laurent/womens-Fragrances/wf/en_US/20786/182695",
   "https://www.theperfumegirl.com/perfumes/fragrances/yves-saint-laurent/parisienne-yves-saint-laurent/",
   "https://www.fragrancex.com/products/yves-saint-laurent/parisienne-perfume"
  ]
 },
 {
  "nombre": "Elle",
  "marca": "Yves Saint Laurent",
  "clave": "elle yves saint laurent",
  "concentracion": "EDP",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "amaderado",
   "chipre",
   "afrutado"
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
  "resumen": "Peonía y lichi sobre un pachulí limpio y muy presente. El vetiver y el cedro le dan un porte casi masculino, como un traje de chaqueta. Moderno en su día y todavía con mucha personalidad.",
  "fuentes": [
   "https://www.tendance-parfums.com/en/elle-eau-de-parfum-yves-saint-laurent.html",
   "https://www.theperfumeshop.com/yves-saint-laurent/elle/eau-de-parfum-spray/p/33810EDPJU",
   "https://escentual.com/products/yves-saint-laurent-elle-eau-de-parfum-spray"
  ]
 },
 {
  "nombre": "Body Kouros",
  "marca": "Yves Saint Laurent",
  "clave": "body kouros yves saint laurent",
  "concentracion": "EDT",
  "anio": 2000,
  "notas": [
   {
    "nombre": "Eucalipto",
    "normalizado": "eucalipto",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Madera de alcanfor",
    "normalizado": "madera de alcanfor",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "oriental",
   "resinoso",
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
  "resumen": "Tiene poco que ver con Kouros: aquí mandan el eucalipto y el incienso, fríos y ahumados. El benjuí lo endulza y lo deja pegado a la piel, balsámico y sensual. Peculiar, y muy apreciado por quien lo conoce.",
  "fuentes": [
   "https://www.lookfantastic.com/p/yves-saint-laurent-body-kouros-eau-de-toilette-100ml/11791491/",
   "https://www.perfumesclub.co.uk/en/yves-saint-laurent/body-kouros-eau-de-toilette-spray/p_44820/",
   "https://www.theperfumegirl.com/perfumes/fragrances/yves-saint-laurent/body-kouros-ysl"
  ]
 },
 {
  "nombre": "Voce Viva Intensa",
  "marca": "Valentino",
  "clave": "voce viva intensa valentino",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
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
   "floral",
   "ambar",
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
  "resumen": "Voce Viva con más azahar y una vainilla más honda. La mandarina la ilumina al empezar y el musgo le pone un fondo mineral que equilibra el dulzor. Luminosa, pero con cuerpo para la noche.",
  "fuentes": [
   "https://johnlewis.com/valentino-voce-viva-intensa-eau-de-parfum/p5771758",
   "https://www.lookfantastic.com/p/valentino-voce-viva-intensa-eau-de-parfum-50ml/13035934",
   "https://escentual.com/products/valentino-voce-viva-intensa-eau-de-parfum-spray"
  ]
 },
 {
  "nombre": "Candy Kiss",
  "marca": "Prada",
  "clave": "candy kiss prada",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "almizclado",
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
  "resumen": "Un almizcle suave y algodonoso que lo ocupa todo, como ropa recién planchada. El azahar lo aclara y la vainilla lo endulza sin convertirlo en caramelo. Íntimo, cómodo y el más discreto de los Candy.",
  "fuentes": [
   "https://www.notino.co.uk/prada/candy-kiss-eau-de-parfum-for-women/",
   "https://www.escentual.com/prada/candy/kiss/",
   "https://www.tendance-parfums.com/en/candy-kiss-eau-de-parfum-prada.html"
  ]
 },
 {
  "nombre": "Amber",
  "marca": "Prada",
  "clave": "amber prada",
  "concentracion": "EDP",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "ambar",
   "oriental",
   "resinoso",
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
  "resumen": "El primer gran perfume de la casa: un ámbar limpio, con pachulí y resinas, que no pesa. Los cítricos y la mimosa lo abren con claridad, y el benjuí con sándalo lo deja cremoso. Sobrio, cálido y muy elegante.",
  "fuentes": [
   "https://lookfantastic.com/p/prada-amber-eau-de-parfum-80ml/12271438",
   "https://www.scento.com/fr/perfume-database/perfumes/prada-amber",
   "https://www.fragrancenet.com/prada-amber-perfume/Prada/womens-Fragrances/wf/en_US/46757/157510",
   "https://www.parfumo.com/Perfumes/Prada/Prada_2004/reviews/20991"
  ]
 },
 {
  "nombre": "Infusion de Vanille",
  "marca": "Prada",
  "clave": "infusion de vanille prada",
  "concentracion": "EDP",
  "anio": 2022,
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Angélica",
    "normalizado": "angelica",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "ambar",
   "citrico",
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
  "resumen": "Una vainilla sin azúcar, transparente y con un leve humo. El neroli y la bergamota la airean, y la angélica le pone un matiz vegetal algo almizclado. Para quien no soporta las vainillas de pastelería.",
  "fuentes": [
   "https://www.prada.com/gb/en/p/prada-infusion-de-vanille-edp-100ml/1A1050_2HDX_F0Z99_P_ML100",
   "https://www.lookfantastic.com/p/prada-infusion-de-vanille-eau-de-parfum-100ml/15017779/?rctxt=default",
   "https://www.fragrancenet.com/prada-infusion-de-vanille-perfume/Prada/womens-Fragrances/wf/en_US/44166/443756"
  ]
 },
 {
  "nombre": "Luna Rossa Extreme",
  "marca": "Prada",
  "clave": "luna rossa extreme prada",
  "concentracion": "EDP",
  "anio": 2013,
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
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
   "especiado",
   "aromatico",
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
  "resumen": "La lavanda de Luna Rossa calentada con labdanum y pimienta negra. Es más oscuro y resinoso que el original, pero conserva la limpieza de la casa. Muy buen perfume de frío, ya difícil de encontrar.",
  "fuentes": [
   "https://nstperfume.com/2013/07/24/prada-luna-rossa-extreme-new-fragrance",
   "https://www.parfumdreams.co.uk/Prada/Mens-fragrances/Luna-Rossa/Eau-de-Parfum-Spray-Extreme/index_43009.aspx?p=2",
   "https://www.parfumo.com/Perfumes/Prada/Luna_Rossa_Extreme"
  ]
 },
 {
  "nombre": "Fleur d'Argent",
  "marca": "Miu Miu",
  "clave": "fleur d'argent miu miu",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
  "resumen": "Una tuberosa cremosa pero limpia, lejos de las versiones antiguas y recargadas. El Akigalawood le da un filo seco y pimentado, y el almizcle la acerca a la piel. Femenina y con más carácter que sus hermanas.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Miu_Miu/Miu_Miu_Fleur_d_Argent",
   "https://eu.lookfantastic.com/p/miu-miu-fleur-d-argent-eau-de-parfum-50ml/12032376/",
   "https://www.pradagroup.com/en/news-media/news-section/nuova-fragranza-fleur-dargent.html",
   "https://nstperfume.com/2018/07/21/miu-miu-fleur-dargent-new-fragrance"
  ]
 },
 {
  "nombre": "CH Privée",
  "marca": "Carolina Herrera",
  "clave": "ch privee carolina herrera",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Caviar",
    "normalizado": "caviar",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "cuero",
   "oriental",
   "floral",
   "almizclado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El cuero de los bolsos de la casa, suave y teñido de rojo, con el osmanthus dándole un aire de albaricoque. La vainilla y el almizcle lo envuelven y el pachulí lo oscurece. Sofisticado y de noche.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/CH_Privee",
   "https://makeup.uk/product/314149",
   "https://nstperfume.com/2017/01/06/carolina-herrera-ch-privee-new-fragrance/",
   "https://www.fragrancex.com/products/carolina-herrera/ch-privee-perfume"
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
