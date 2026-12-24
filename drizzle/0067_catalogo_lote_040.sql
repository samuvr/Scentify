-- Catalogo precargado: lote-040 (45 fichas).
-- Generado con `npm run catalogo -- lote-040` a partir de datos/catalogo/lote-040.json.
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
  "nombre": "Very Good Girl Elixir",
  "marca": "Carolina Herrera",
  "clave": "very good girl elixir carolina herrera",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Cereza negra",
    "normalizado": "cereza negra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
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
  "resumen": "La cara más golosa del tacón rojo: cereza oscura con un amargor de almendra que recuerda al licor. La tuberosa y la rosa mantienen el aire femenino de la línea, y el cacao con vainilla lo vuelve denso. De noche y con frío.",
  "fuentes": [
   "https://www.ulta.com/p/very-good-girl-elixir-eau-de-parfum-pimprod2050460?sku=2636668",
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/very-good-girl-elixir-eau-de-parfum",
   "https://www.sephora.com/product/carolina-herrera-very-good-girl-elixir-P514586"
  ]
 },
 {
  "nombre": "Bad Boy Cobalt Absolute",
  "marca": "Carolina Herrera",
  "clave": "bad boy cobalt absolute carolina herrera",
  "concentracion": "EDP",
  "anio": 2026,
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
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Trufa",
    "normalizado": "trufa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Madera de roble",
    "normalizado": "madera de roble",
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
   "aromatico",
   "amaderado",
   "ambar",
   "fougere"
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
  "resumen": "Cobalt llevado a un terreno más cálido. La lavanda y la salvia siguen limpias, pero la trufa y el oud le dan un fondo terroso y la vainilla redondea el roble. Masculino, moderno y con más cuerpo que el original.",
  "fuentes": [
   "https://www.next.co.uk/seasons/style/sv034302/y42281",
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/bad-boy-cobalt-absolute",
   "https://www.carolinaherrera.com/fr/en/p-fragrance/bad-boy-cobalt-absolute",
   "https://nstperfume.com/2026/01/17/carolina-herrera-bad-boy-cobalt-absolute-new-fragrance/"
  ]
 },
 {
  "nombre": "Chic",
  "marca": "Carolina Herrera",
  "clave": "chic carolina herrera",
  "concentracion": "EDP",
  "anio": 2002,
  "notas": [
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
   "floral",
   "almizclado",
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
  "resumen": "Un floral pulcro de principios de los 2000, con fresia y rosa en primer plano y la tuberosa muy domada. El sándalo y el almizcle blanco le dan un final suave, como de crema. Femenino y fácil de llevar a cualquier sitio.",
  "fuentes": [
   "https://www.carrefouruae.com/mafuae/en/perfumes/carolina-herrera-chic-eau-de-parfum-for-women-80ml/p/8411061071601",
   "https://perfumania.com/products/chic-by-carolina-herrera-for-women-edp-spray",
   "https://www.notino.co.uk/carolina-herrera/chic-eau-de-parfum-for-women/"
  ]
 },
 {
  "nombre": "Chic for Men",
  "marca": "Carolina Herrera",
  "clave": "chic for men carolina herrera",
  "concentracion": "EDT",
  "anio": 2003,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Sandía",
    "normalizado": "sandia",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "especiado",
   "amaderado",
   "fresco-especiado",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Arranca con una sandía jugosa que sorprende en un masculino y pronto se llena de canela y cardamomo. El cedro y el haba tonka lo dejan templado y elegante. Un clásico discreto de la casa, bueno para oficina y cena.",
  "fuentes": [
   "https://www.carolinaherrera.com/de/en/p-fragrance/chic-for-men",
   "https://www.carolinaherrera.com/pt/en/p-fragrance/chic-for-men",
   "https://www.notino.co.uk/carolina-herrera/chic-for-men-eau-de-toilette-for-men/"
  ]
 },
 {
  "nombre": "Olympéa Solar",
  "marca": "Rabanne",
  "clave": "olympea solar rabanne",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Tiaré",
    "normalizado": "tiare",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "ambar",
   "resinoso",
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
  "resumen": "Olympéa en versión de vacaciones: tiaré e ylang-ylang con la luz de la mandarina. El benjuí deja la piel cálida y algo dulce, y el musgo evita que resulte empalagoso. Huele a crema solar cara y a tarde de playa.",
  "fuentes": [
   "https://www.escentual.com/paco-rabanne/olympea/solar/pr_olympea026/",
   "https://www.lookfantastic.com/p/paco-rabanne-olympea-solar-eau-de-parfum-80ml/13656998",
   "https://www.fragrancex.com/products/paco-rabanne/olympea-solar-perfume"
  ]
 },
 {
  "nombre": "Olympéa Flora",
  "marca": "Rabanne",
  "clave": "olympea flora rabanne",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "La vainilla salada de Olympéa se viste de rosas. La grosella negra aporta un toque ácido de sorbete y el pachulí le da una base casi de chipre. Más floral y más vestida que la original.",
  "fuentes": [
   "https://www.escentual.com/paco-rabanne/olympea/pr_olympea030/",
   "https://www.sephora.co.uk/p/rabanne-fragrances-olympea-flora-eau-de-parfum",
   "https://www.rabanne.com/uk/en_GB/fragrance/p/olympea-flora--000000000065188723"
  ]
 },
 {
  "nombre": "Olympéa Elixir",
  "marca": "Rabanne",
  "clave": "olympea elixir rabanne",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Monoi",
    "normalizado": "monoi",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "afrutado",
   "floral",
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
  "resumen": "Piña muy madura sobre jazmín y monoi, con un aire de atardecer en la costa. Es la Olympéa más tropical y frutal, dulce sin llegar a postre. Pide calor y piel bronceada.",
  "fuentes": [
   "https://www.lookfantastic.com/p/rabanne-olympea-elixir-eau-de-parfum-intense-80ml/17694649/",
   "https://www.harrods.com/en-gb/p/rabanne-olympea-elixir-eau-de-parfum-intense-80ml-000000000000198531",
   "https://scentverdict.com/perfume/rabanne-olympea-elixir-eau-de-parfum"
  ]
 },
 {
  "nombre": "Lady Million Empire",
  "marca": "Rabanne",
  "clave": "lady million empire rabanne",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ciruela mirabel",
    "normalizado": "ciruela mirabel",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Coñac",
    "normalizado": "conac",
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
   "floral",
   "chipre",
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
  "resumen": "Una magnolia cremosa servida con una copa de coñac. La ciruela mirabel y el osmanthus ponen la fruta, y el pachulí limpio lo sostiene como un chipre actual. Más adulta y menos melosa que Lady Million.",
  "fuentes": [
   "https://www.lookfantastic.com/p/paco-rabanne-lady-million-empire-eau-de-parfum-80ml/12237770",
   "https://www.parfumo.com/Perfumes/Paco_Rabanne/Lady_Million_Empire",
   "https://www.mightyape.co.nz/product/paco-rabanne-lady-million-empire-edp-80ml/34009126"
  ]
 },
 {
  "nombre": "Million Gold for Her Pure Diamonds",
  "marca": "Rabanne",
  "clave": "million gold for her pure diamonds rabanne",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "afrutado",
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
  "resumen": "Melocotón aterciopelado con frambuesa y albaricoque, todo muy luminoso. El ylang-ylang y el jazmín le dan un centro solar, y el almizcle lo deja suave sobre la piel. La versión más frutal y ligera de Million Gold.",
  "fuentes": [
   "https://www.theperfumeshop.com/rabanne/million-gold-for-her-pure-diamonds/eau-de-parfum-spray/p/1326332",
   "https://www.woolworths.co.za/prod/_/A-511934130",
   "https://rabanne.com/ww/en/the-rabanne-edition/article/fragrance/million-gold-for-her-new-feminine-signature"
  ]
 },
 {
  "nombre": "Fame in Love",
  "marca": "Rabanne",
  "clave": "fame in love rabanne",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Fresa",
    "normalizado": "fresa",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Notas minerales",
    "normalizado": "notas minerales",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "afrutado",
   "gourmand",
   "atalcado",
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
  "resumen": "Una fresa jugosa que el iris empolva y vuelve más elegante de lo que cabría esperar. El incienso, marca de la línea Fame, asoma en el centro, y la vainilla cierra dulce y envolvente. Romántico y con mucha presencia.",
  "fuentes": [
   "https://www.theperfumeshop.com/rabanne/fame-in-love-elixir/parfum-spray/p/14330PRFJU",
   "https://www.sephora.co.uk/p/rabanne-fragrances-fame-in-love-parfum-elixir",
   "https://www.tendance-parfums.com/en/fame-in-love-parfum-elixir-rabanne.html"
  ]
 },
 {
  "nombre": "Phantom in Red",
  "marca": "Rabanne",
  "clave": "phantom in red rabanne",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "oriental",
   "especiado",
   "tabaco",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La lavanda de Phantom se oscurece con azafrán y licor de ciruela. El fondo de tabaco, benjuí y oud es ahumado y dulzón a la vez. El más nocturno de la línea, para frío y salidas.",
  "fuentes": [
   "https://www.ulta.com/p/phantom-in-red-parfum-elixir-pimprod2056975",
   "https://www.next.co.uk/style/sv033724/g98674",
   "https://www.sephora.fr/p/phantom-in-red---parfum-elixir-799886.html",
   "https://nstperfume.com/2025/12/20/paco-rabanne-fame-in-love-phantom-in-red-new-fragrances/"
  ]
 },
 {
  "nombre": "Invictus Victory Absolu",
  "marca": "Rabanne",
  "clave": "invictus victory absolu rabanne",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
   "ambar",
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
  "resumen": "Pimienta negra crujiente que cae enseguida en un ámbar espeso y sensual. El sándalo y el incienso lo hacen más serio y menos azucarado que Victory. Potente y de noche.",
  "fuentes": [
   "https://www.sephora.co.uk/p/rabanne-fragrances-invictus-victory-absolu-parfum-intense",
   "https://www.scento.com/perfumes/invictus-victory-absolu-rabanne",
   "https://www.parfumo.com/Perfumes/Rabanne/invictus-victory-absolu"
  ]
 },
 {
  "nombre": "1 Million Black",
  "marca": "Rabanne",
  "clave": "1 million black rabanne",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Ébano",
    "normalizado": "ebano",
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
  "resumen": "Piña tostada con naranja sanguina en un lingote negro. La vainilla y el coco forman un corazón cremoso y muy goloso, que la madera de ébano oscurece un poco. Dulce, llamativo y de fiesta.",
  "fuentes": [
   "https://www.lookfantastic.com/p/rabanne-1-million-black-eau-de-parfum-100ml/17854053/",
   "https://www.sephora.co.uk/p/rabanne-fragrances-1-million-black-eau-de-parfum",
   "https://www.harrods.com/en-gb/p/rabanne-1-million-black-eau-de-parfum-200ml-000000000000276982"
  ]
 },
 {
  "nombre": "1 Million Lucky",
  "marca": "Rabanne",
  "clave": "1 million lucky rabanne",
  "concentracion": "EDT",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Avellana",
    "normalizado": "avellana",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
   "gourmand",
   "amaderado",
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
  "resumen": "Una avellana tostada y melosa es la protagonista, con la ciruela dándole un punto ácido al empezar. Las maderas y el vetiver la mantienen seca y masculina. Más original y llevadero que el 1 Million clásico, y muy buscado.",
  "fuentes": [
   "https://www.ozhairandbeauty.com/products/paco-rabanne-1-million-lucky-edt-100ml",
   "https://www.perfumesclub.co.uk/en/paco-rabanne/1-million-lucky-eau-de-toilette-spray/p_66211/",
   "https://rabanne.com/us/en_US/fragrance/p/1-million-lucky--000000000065131404",
   "https://www.notino.co.uk/paco-rabanne/1-million-lucky-eau-de-toilette-for-men/"
  ]
 },
 {
  "nombre": "Paco Rabanne Pour Homme",
  "marca": "Rabanne",
  "clave": "paco rabanne pour homme rabanne",
  "concentracion": "EDT",
  "anio": 1973,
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
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Estragón",
    "normalizado": "estragon",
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
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "especiado",
   "tabaco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Uno de los fougère de referencia de los setenta. Hierbas aromáticas y geranio huelen a barbería y jabón, y el fondo de musgo, tabaco y miel le da un calor muy clásico. Limpio, viril y con historia.",
  "fuentes": [
   "https://escentual.com/products/rabanne-pour-homme-eau-de-toilette-spray",
   "https://www.parfumo.com/Perfumes/Rabanne/Paco_Rabanne_pour_Homme_Eau_de_Toilette",
   "https://www.rabanne.com/ww/en/fragrance/p/paco-rabanne-pour-homme--000000000065051929"
  ]
 },
 {
  "nombre": "Ultraviolet",
  "marca": "Rabanne",
  "clave": "ultraviolet rabanne",
  "concentracion": "EDP",
  "anio": 1999,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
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
    "nombre": "Almendra",
    "normalizado": "almendra",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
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
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "oriental",
   "floral",
   "especiado",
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
  "resumen": "Violeta especiada con albaricoque, metida en un frasco que parecía venir del futuro. La vainilla y el ámbar la calientan sin perder ese aire eléctrico y algo raro. Muy de finales de los noventa y con legión de fieles.",
  "fuentes": [
   "https://www.tjhughes.co.uk/products/paco-rabanne-ultraviolet-eau-de-parfum-80ml",
   "https://ramfabeauty.com/products/ultraviolet-edp-l",
   "https://www.notino.co.uk/paco-rabanne/ultraviolet-eau-de-parfum-for-women/"
  ]
 },
 {
  "nombre": "Black XS for Her",
  "marca": "Rabanne",
  "clave": "black xs for her rabanne",
  "concentracion": "EDT",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Arándano rojo",
    "normalizado": "arandano rojo",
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
    "nombre": "Tamarindo",
    "normalizado": "tamarindo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Eléboro",
    "normalizado": "eleboro",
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
    "nombre": "Flor de cacao",
    "normalizado": "flor de cacao",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Massoia",
    "normalizado": "massoia",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Fruta roja ácida con pimienta rosa y una flor oscura en el centro. La madera de massoia y la vainilla dejan un fondo lechoso y algo gamberro. Dulce con actitud rockera, para salir.",
  "fuentes": [
   "https://nstperfume.com/2007/06/15/paco-rabanne-black-xs-for-her-new-fragrance",
   "https://nstperfume.com/2007/12/13/paco-rabanne-black-xs-for-her-perfume-review/",
   "https://scentverdict.com/perfume/rabanne-black-xs-for-her-eau-de-toilette"
  ]
 },
 {
  "nombre": "So Scandal!",
  "marca": "Jean Paul Gaultier",
  "clave": "so scandal! jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
    "nivel": "FONDO",
    "orden": 3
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
  "resumen": "Un ramo de flores blancas bañado en leche. El azahar abre claro y la tuberosa manda, pero el acorde lácteo la vuelve suave y mimosa. La versión más floral y menos melosa de Scandal.",
  "fuentes": [
   "https://www.lookfantastic.com/p/jean-paul-gaultier-so-scandal-eau-de-parfum-80ml/12644208",
   "https://m.johnlewis.com/jean-paul-gaultier-so-scandal-eau-de-parfum/p5704076",
   "https://www.parfumo.com/Perfumes/Jean_Paul_Gaultier/so-scandal"
  ]
 },
 {
  "nombre": "Scandal Intense",
  "marca": "Jean Paul Gaultier",
  "clave": "scandal intense jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
   "oriental",
   "especiado",
   "floral",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Cambia la miel de Scandal por cardamomo y una vainilla profunda. El ylang-ylang hace de puente, solar y un punto carnoso. Cálido, envolvente y más elegante que travieso.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/uk/en/p/range-scandal/scandal-intense-eau-de-parfum-intense-000000000065214933",
   "https://www.theperfumeshop.com/jean-paul-gaultier/scandal-intense/eau-de-parfum-intense-spray/p/13870EDPJU",
   "https://www.parfumo.com/Perfumes/Jean_Paul_Gaultier/scandal-intense"
  ]
 },
 {
  "nombre": "Le Male In Blue",
  "marca": "Jean Paul Gaultier",
  "clave": "le male in blue jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "aromatico",
   "fresco-especiado",
   "ambar",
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
  "resumen": "El marinero de siempre con un golpe de anís en lugar de la menta. La lavanda conserva el aire de barbería y el benjuí la abriga con un dulzor balsámico. Fresco al principio y cálido después.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/uk/en/p/range-le-male/le-male-in-blue-eau-de-parfum-000000000065227873_BASE",
   "https://www.brownthomas.com/beauty/fragrance/men/le-male-in-blue-eau-de-parfum/2001352607.html",
   "https://nstperfume.com/2026/01/08/jean-paul-gaultier-le-male-in-blue-new-fragrance/"
  ]
 },
 {
  "nombre": "Le Beau Flower Edition",
  "marca": "Jean Paul Gaultier",
  "clave": "le beau flower edition jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Kumquat",
    "normalizado": "kumquat",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "afrutado",
   "verde",
   "amaderado",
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
  "resumen": "Le Beau sin coco: aquí manda un kumquat ácido con hoja de violeta, verde y casi acuosa. El cashmeran pone la parte cálida y suave. Muy de primavera y verano, para quien quiera algo distinto en la línea.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/uk/en/p/range-le-beau/le-beau-flower-edition-eau-de-parfum-000000000065214916",
   "https://www.theperfumeshop.com/jean-paul-gaultier/le-beau-flower-edition/eau-de-parfum-spray/p/73510EDPJU",
   "https://www.parfumo.com/Perfumes/Jean_Paul_Gaultier/le-beau-flower-edition"
  ]
 },
 {
  "nombre": "Le Beau Narcisse",
  "marca": "Jean Paul Gaultier",
  "clave": "le beau narcisse jean paul gaultier",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "almizclado",
   "ambar",
   "atalcado",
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
  "resumen": "Un Le Beau limpio y empolvado, con almizcle en el centro en vez de fruta. La bergamota lo ilumina un momento y el haba tonka lo endulza en la piel. Sencillo, sensual y pegado al cuerpo.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/uk/en/p/range-le-beau-narcisse/le-beau-narcisse-eau-de-parfum-000000000065228042",
   "https://escentual.com/products/jean-paul-gaultier-le-beau-narcisse-eau-de-parfum",
   "https://www.next.co.uk/style/sv144553/y84992"
  ]
 },
 {
  "nombre": "La Belle Flower Edition",
  "marca": "Jean Paul Gaultier",
  "clave": "la belle flower edition jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
   "afrutado",
   "floral",
   "ambar",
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
  "resumen": "Albaricoque maduro y osmanthus, que huele a flor y a piel de melocotón a la vez. La vainilla de La Belle sigue debajo, algo más ligera. Femenina, jugosa y muy de primavera.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/us/en/p/range-la-belle/la-belle-flower-edition-eau-de-parfum-000000000065214911",
   "https://www.theperfumeshop.com/jean-paul-gaultier/la-belle-flower-edition/eau-de-parfum-spray/p/13290EDPJU",
   "https://www.lookfantastic.com/p/jean-paul-gaultier-la-belle-flower-edition-eau-de-parfum-100ml/16374313"
  ]
 },
 {
  "nombre": "La Belle Rosea",
  "marca": "Jean Paul Gaultier",
  "clave": "la belle rosea jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
   "floral",
   "fresco",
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
  "resumen": "Una peonía recién regada, con un frescor acuático que La Belle no tenía. La vainilla aparece al final para recordar de qué familia viene. La opción de la línea para quien la encuentra demasiado densa.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/us/en/p/range-la-belle-rosea/la-belle-rosea-eau-de-parfum-000000000065227994",
   "https://www.parfumo.com/Perfumes/Jean_Paul_Gaultier/la-belle-rosea",
   "https://www.lookfantastic.com/p/jean-paul-gaultier-la-belle-rosea-eau-de-parfum-100ml/17694643/"
  ]
 },
 {
  "nombre": "La Favorite",
  "marca": "Jean Paul Gaultier",
  "clave": "la favorite jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Reina de la noche",
    "normalizado": "reina de la noche",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "floral",
   "ambar",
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
  "resumen": "Gira en torno a la reina de la noche, una flor blanca densa que se abre a oscuras. El benjuí y el haba tonka la envuelven en un ámbar dulce y resinoso. Teatral y pensado para después de cenar.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/uk/en/p/range-la-favorite/la-favorite-eau-de-parfum-000000000065220484",
   "https://escentual.com/products/jean-paul-gaultier-la-favorite-eau-de-parfum-spray",
   "https://nstperfume.com/2026/07/21/jean-paul-gaultier-la-favorite-new-perfume/"
  ]
 },
 {
  "nombre": "Libre Flowers & Flames",
  "marca": "Yves Saint Laurent",
  "clave": "libre flowers & flames yves saint laurent",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Flor de palmera",
    "normalizado": "flor de palmera",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "ambar",
   "aromatico",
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
  "resumen": "Libre con sol: azucena del desierto y flor de palmera se suman al azahar de siempre y le dan un aire casi tropical. La lavanda se queda en segundo plano y la vainilla lo calienta. De los más veraniegos de la línea.",
  "fuentes": [
   "https://www.harrods.com/en-gb/p/ysl-libre-flowers-and-flames-eau-de-parfum-50ml-000000000007658331",
   "https://www.brownthomas.com/brands/libre-flowers-and-flames-eau-de-parfum/2000910981.html?cgid=y",
   "https://www.parfumo.com/Perfumes/Yves_Saint_Laurent/libre-flowers-flames",
   "https://www.yslbeauty.com/int/fragrance/feminine-fragrance/libre-flowers-and-flames/WW-51280YSL.html"
  ]
 },
 {
  "nombre": "Libre Santal Couture",
  "marca": "Yves Saint Laurent",
  "clave": "libre santal couture yves saint laurent",
  "concentracion": "EDP",
  "anio": 2026,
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "aromatico",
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
  "resumen": "El dúo de lavanda y azahar de Libre se posa aquí sobre un sándalo cremoso. El cardamomo le da un punto especiado al empezar y la vainilla queda muy contenida. El Libre más amaderado y el más fácil de compartir.",
  "fuentes": [
   "https://www.johnlewis.com/yves-saint-laurent-libre-santal-couture-eau-de-parfum-50ml/p115504967",
   "https://www.parfumo.com/Perfumes/Yves_Saint_Laurent/libre-santal-couture",
   "https://nstperfume.com/2026/07/08/yves-saint-laurent-libre-santal-couture-new-fragrance/"
  ]
 },
 {
  "nombre": "Black Opium Pink Glaze",
  "marca": "Yves Saint Laurent",
  "clave": "black opium pink glaze yves saint laurent",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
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
  "resumen": "La adicción al café de Black Opium con un glaseado de fresa por encima. El jazmín y el azahar airean el conjunto, y la vainilla con benjuí lo deja redondo y dulce. Juvenil y muy goloso.",
  "fuentes": [
   "https://www.johnlewis.com/yves-saint-laurent-black-opium-pink-glaze-eau-de-parfum/p115504961",
   "https://www.sephora.co.uk/p/yves-saint-laurent-black-opium-pink-glaze-eau-de-parfum",
   "https://nstperfume.com/2026/07/08/yves-saint-laurent-black-opium-pink-glaze-new-fragrance/"
  ]
 },
 {
  "nombre": "La Nuit de L'Homme Bleu Électrique",
  "marca": "Yves Saint Laurent",
  "clave": "la nuit de l'homme bleu electrique yves saint laurent",
  "concentracion": "EDT",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "fresco-especiado",
   "aromatico",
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
  "resumen": "El cardamomo de La Nuit con una descarga de jengibre que lo hace más vivo. La lavanda y el geranio lo limpian, y el cedro con vetiver termina seco. Más fresco y enérgico que el original, pero igual de seductor.",
  "fuentes": [
   "https://www.scento.com/perfumes/la-nuit-de-lhomme-bleu-electrique-yves-saint-laurent",
   "https://nstperfume.com/2021/05/08/yves-saint-laurent-la-nuit-de-lhomme-bleu-electrique-new-fragrance",
   "https://www.yslbeauty.com/int/fragrance/fragrance-for-him/la-nuit-de-l-homme/la-nuit-de-l-homme-bleu-electrique/WW-50829"
  ]
 },
 {
  "nombre": "Manifesto",
  "marca": "Yves Saint Laurent",
  "clave": "manifesto yves saint laurent",
  "concentracion": "EDP",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "floral",
   "oriental",
   "ambar",
   "verde"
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
  "resumen": "Empieza verde y ácido, con grosella negra, y se va calentando poco a poco. El jazmín ocupa el centro y la vainilla con haba tonka cierra suave y elegante. Un floral cálido, de los que valen para casi todo.",
  "fuentes": [
   "https://johnlewis.com/yves-saint-laurent-manifesto-eau-de-parfum/p356485",
   "https://www.osmoz.com/perfumes/yves-saint-laurent/2362/manifesto",
   "https://www.parfumo.com/Perfumes/Yves_Saint_Laurent/Manifesto",
   "https://nstperfume.com/2012/06/08/yves-saint-laurent-manifesto-new-perfume"
  ]
 },
 {
  "nombre": "Opium pour Homme",
  "marca": "Yves Saint Laurent",
  "clave": "opium pour homme yves saint laurent",
  "concentracion": "EDT",
  "anio": 1995,
  "notas": [
   {
    "nombre": "Anís estrellado",
    "normalizado": "anis estrellado",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Galanga",
    "normalizado": "galanga",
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
    "nombre": "Bálsamo de Tolú",
    "normalizado": "balsamo de tolu",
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
   "oriental",
   "especiado",
   "resinoso",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oriental masculino de los noventa, especiado sin resultar pesado. El anís estrellado y la galanga dan un picante exótico, y la vainilla con bálsamo de Tolú lo envuelve en calor. De invierno y con mucha clase.",
  "fuentes": [
   "https://www.scento.com/perfumes/opium-pour-homme-yves-saint-laurent.md",
   "https://theperfumeshop.com/yves-saint-laurent/opium/eau-de-toilette-spray/p/77050EDTJU",
   "https://escentual.com/products/yves-saint-laurent-opium-pour-homme-eau-de-toilette-spray"
  ]
 },
 {
  "nombre": "Valentino Donna",
  "marca": "Valentino",
  "clave": "valentino donna valentino",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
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
   "floral",
   "atalcado",
   "chipre",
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
  "resumen": "Iris empolvado y rosa sobre un cuero muy suave, como el interior de un bolso bueno. El praliné y la vainilla lo endulzan lo justo, y el pachulí le da estructura. Elegante, con aire italiano y muy de otoño.",
  "fuentes": [
   "https://www.next.ie/en/style/su476556/ae3465",
   "https://www.myer.com.au/p/valentino-donna-eau-de-parfum",
   "https://nstperfume.com/2015/08/09/valentino-donna-new-perfume/",
   "https://www.notino.co.uk/valentino/donna-eau-de-parfum-for-women/p-520853/"
  ]
 },
 {
  "nombre": "Born in Roma Donna Purple Melancholia",
  "marca": "Valentino",
  "clave": "born in roma donna purple melancholia valentino",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "chipre",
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
  "resumen": "Una ciruela jugosa tiñe de morado el jazmín de Born in Roma. El osmanthus añade un matiz de piel de fruta y la vainilla conserva el final cremoso de la línea. Otoñal, dulce y algo nostálgico.",
  "fuentes": [
   "https://www.bloomingdales.com/shop/product/?ID=5890976",
   "https://www.woolworths.co.za/prod/_/A-511829516",
   "https://www.ulta.com/p/donna-born-in-roma-purple-melancholia-eau-de-parfum-pimprod2057501",
   "https://nstperfume.com/2025/12/16/valentino-born-in-roma-purple-melancholia-new-fragrances/"
  ]
 },
 {
  "nombre": "Born in Roma Uomo Purple Melancholia",
  "marca": "Valentino",
  "clave": "born in roma uomo purple melancholia valentino",
  "concentracion": "EDT",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "aromatico",
   "especiado",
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
  "resumen": "Cardamomo picante sobre un coco cremoso que no llega a oler a playa. La lavanda lo mantiene masculino y aseado, y la madera ambarada le da duración. Un Uomo más cálido y suave que el original.",
  "fuentes": [
   "https://escentual.com/products/valentino-uomo-born-in-roma-purple-melancholia-eau-de-toilette",
   "https://www.ulta.com/p/uomo-born-in-roma-purple-melancholia-eau-de-toilette-pimprod2057500",
   "https://www.attitude.co.uk/style/valentino-born-in-roma-purple-melancholia-colman-romingo-515874/"
  ]
 },
 {
  "nombre": "Born in Roma Donna Ruby",
  "marca": "Valentino",
  "clave": "born in roma donna ruby valentino",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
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
   }
  ],
  "familias": [
   "afrutado",
   "gourmand",
   "floral",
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
  "resumen": "La edición de Navidad de Born in Roma, con una fresa carnosa en primer plano. El jazmín de la casa la sostiene y la vainilla la vuelve golosa y cálida. Directo, alegre y dulce.",
  "fuentes": [
   "https://www.johnlewis.com/valentino-limited-edition-born-in-roma-ruby-donna-eau-de-parfum/p116040509",
   "https://www.lookfantastic.com/p/valentino-born-in-roma-ruby-donna-eau-de-parfum-100ml/18024883/",
   "https://nstperfume.com/2026/10/06/valentino-born-in-roma-ruby-new-fragrances/"
  ]
 },
 {
  "nombre": "Vendetta Donna",
  "marca": "Valentino",
  "clave": "vendetta donna valentino",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Naranja sanguina",
    "normalizado": "naranja sanguina",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Tuberosa narcótica desde el primer segundo, sin rodeos. Un néctar de naranja roja le da jugo y acidez, y el sándalo la alarga con cremosidad. Intenso y con mucho carácter, para quien quiere que se note.",
  "fuentes": [
   "https://www.valentino-beauty.com/int/fragrances/women-fragrances/vendetta/vendetta-donna/MPL02097.html",
   "https://www.escentual.com/products/valentino-vendetta-donna-eau-de-parfum",
   "https://www.dillards.com/p/valentino-vendetta-donna-eau-de-parfum/522427304"
  ]
 },
 {
  "nombre": "Vendetta Uomo",
  "marca": "Valentino",
  "clave": "vendetta uomo valentino",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Licor",
    "normalizado": "licor",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "especiado",
   "amaderado",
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
  "resumen": "Jengibre chispeante seguido de un licor de canela que calienta de golpe. El pachulí deja una estela oscura y amaderada, sin exceso de azúcar. Picante, seductor y claramente nocturno.",
  "fuentes": [
   "https://www.sephora.fr/p/vendetta-uomo---eau-de-parfum-boisee-epicee-pour-homme-826299.html",
   "https://www.scento.com/perfumes/vendetta-uomo-valentino.md",
   "https://www.happi.com/breaking-news/valentino-beauty-unveils-first-prestige-fragrance-franchise-launch-in-six-years/"
  ]
 },
 {
  "nombre": "Amber pour Homme",
  "marca": "Prada",
  "clave": "amber pour homme prada",
  "concentracion": "EDT",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "ambar",
   "fougere",
   "almizclado",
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
  "resumen": "El olor a jabón caro y camisa planchada hecho perfume. El neroli y el azahar lo mantienen impecable, mientras el ámbar y un ante muy suave ponen calor debajo. Sobrio, pulcro y perfecto para trabajar.",
  "fuentes": [
   "https://www.scento.com/perfumes/amber-pour-homme-prada",
   "https://www.mightyape.co.nz/product/prada-amber-pour-homme-fragrance-edt-100ml/31430758",
   "https://www.prada-beauty.com/fragrance/amber-homme/amber-homme-eau-de-toilette/MPL01404.html"
  ]
 },
 {
  "nombre": "Candy Florale",
  "marca": "Prada",
  "clave": "candy florale prada",
  "concentracion": "EDT",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Limoncello",
    "normalizado": "limoncello",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "citrico",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Candy aligerado con un sorbete de limoncello y mucha peonía. El caramelo sigue ahí, pero apenas como un velo sobre el almizcle. Alegre, limpio y más de día que el original.",
  "fuentes": [
   "https://www.escentual.com/prada/candy/florale/",
   "https://nstperfume.com/2014/03/16/prada-candy-florale-new-fragrance",
   "https://perfumeforever.com/products/prada-candy-florale-eau-de-toilette-50ml"
  ]
 },
 {
  "nombre": "La Femme Intense",
  "marca": "Prada",
  "clave": "la femme intense prada",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "amaderado",
   "atalcado",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Las flores blancas de La Femme con más sombra. La tuberosa y el frangipani suenan carnosos, y el pachulí con vetiver les da un fondo terroso y seco. Floral con peso, de noche y con frío.",
  "fuentes": [
   "https://www.prada.com/gr/en/p/la-femme-prada-intense-edp-100-ml/1A1201_2HCV_F0Z99_P_ML100",
   "https://www.lookfantastic.com/p/prada-la-femme-intense-eau-de-parfum-100ml/12271418",
   "https://www.fragrancenet.com/perfume/prada/prada-la-femme-intense/eau-de-parfum"
  ]
 },
 {
  "nombre": "Luna Rossa Ocean Le Parfum",
  "marca": "Prada",
  "clave": "luna rossa ocean le parfum prada",
  "concentracion": "PARFUM",
  "anio": 2024,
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
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Madera de roble",
    "normalizado": "madera de roble",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "amaderado",
   "especiado",
   "fougere",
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
  "resumen": "El Ocean menos marino de todos: un limón breve deja paso a un azafrán cálido y casi de cuero. La madera de roble lo cierra seco y con empaque. El más formal y otoñal de la línea.",
  "fuentes": [
   "https://www.prada.com/nl/en/p/luna-rossa-ocean-le-parfum-100-ml/2A1158_2HEF_F0Z99_P_ML100",
   "https://www.parfumo.com/Perfumes/Prada/luna-rossa-ocean-le-parfum",
   "https://www.sephora.co.uk/p/prada-luna-rossa-ocean-le-parfum"
  ]
 },
 {
  "nombre": "Infusion de Fleur d'Oranger",
  "marca": "Prada",
  "clave": "infusion de fleur d'oranger prada",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
   "floral",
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
  "resumen": "Azahar de principio a fin, claro y con un punto jabonoso. El neroli lo refresca, el jazmín le da algo de cuerpo y el sándalo apenas se nota. Para quien busca oler a patio andaluz sin complicaciones.",
  "fuentes": [
   "https://www.prada.com/us/en/p/prada-infusion-de-fleur-doranger-edp-100ml/1A1043_2HCJ_F0Z99_P_ML100",
   "https://www.johnlewis.com/prada-les-infusions-de-prada-fleur-d-oranger-eau-de-parfum-100ml/p2125543"
  ]
 },
 {
  "nombre": "Paradoxe Sweet Chemistry",
  "marca": "Prada",
  "clave": "paradoxe sweet chemistry prada",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "dulce",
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
  "resumen": "Sirope de grosella negra vertido sobre las flores blancas de Paradoxe. El neroli se mezcla con un acorde de leche que lo deja cremoso y tierno. La versión más dulce y juguetona de la línea.",
  "fuentes": [
   "https://www.prada-beauty.com/fragrance/paradoxe-sweet-chemistry-eau-de-parfum/MPL01870.html",
   "https://www.prada.com/gr/en/p/paradoxe-sweet-chemistry-edp-30ml/1A1356_B00A_F0Z99_P_ML030",
   "https://www.parfumo.com/Perfumes/Prada/paradoxe-sweet-chemistry",
   "https://nstperfume.com/2026/07/24/prada-paradoxe-sweet-chemistry-new-perfume/"
  ]
 },
 {
  "nombre": "L'Eau Bleue",
  "marca": "Miu Miu",
  "clave": "l'eau bleue miu miu",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Madreselva",
    "normalizado": "madreselva",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
    "nivel": "FONDO",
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
   "floral",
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
  "resumen": "Una mañana de primavera con rocío: lirio de los valles y madreselva muy frescos. El Akigalawood, seco y algo pimentado, evita que se quede en simple agua de flores. Ligero, bonito y muy de diario.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Miu_Miu/miu-miu-l-eau-bleue-2017",
   "https://www.escentual.com/en-GP/miu-miu/miumiulb001/",
   "https://www.harrods.com/en-gb/p/miu-miu-leau-bleue-eau-de-parfum-50ml-000000000007865142"
  ]
 },
 {
  "nombre": "L'Eau Rosée",
  "marca": "Miu Miu",
  "clave": "l'eau rosee miu miu",
  "concentracion": "EDT",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
   "floral",
   "afrutado",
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
  "resumen": "Grosella negra ácida sobre el lirio de los valles que identifica a la casa. El almizcle y el Akigalawood lo dejan limpio y un poco amaderado. Fresco, coqueto y sin esfuerzo.",
  "fuentes": [
   "https://www.lookfantastic.com/p/miu-miu-eau-rosee-eau-de-toilette-50ml/12032370",
   "https://www.miumiu.com/hk/en/miumiu-club/fragrances/miumiu-eau-rosee.html",
   "https://nstperfume.com/2018/01/16/miu-miu-leau-rosee-new-fragrance"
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
