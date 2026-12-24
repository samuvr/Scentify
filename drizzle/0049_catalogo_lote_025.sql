-- Catalogo precargado: lote-025 (43 fichas).
-- Generado con `npm run catalogo -- lote-025` a partir de datos/catalogo/lote-025.json.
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
  "nombre": "Alien Hypersense",
  "marca": "Mugler",
  "clave": "alien hypersense mugler",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Una lectura más jugosa y luminosa de Alien. La mandarina verde y la pera crujiente refrescan el jazmín característico de la casa, que se apoya en un cashmeran suave. Mantiene la presencia del original con menos peso.",
  "fuentes": [
   "https://www.mugler.com/fragrance/womens-fragrances/alien/alien-hypersense-eau-de-parfum/M020604329.html",
   "https://nstperfume.com/2024/01/30/mugler-alien-hypersense-new-perfume/"
  ]
 },
 {
  "nombre": "Angel Elixir",
  "marca": "Mugler",
  "clave": "angel elixir mugler",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
   "NOCHE"
  ],
  "resumen": "Angel llevado a un terreno floral y cremoso, sin el protagonismo del pachulí. La pimienta rosa enciende un corazón de flores blancas que se funde con sándalo, vainilla y ámbar. Intenso y claramente nocturno.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mugler/Angel-Elixir",
   "https://www.lookfantastic.com/p/mugler-angel-elixir-eau-de-parfum-50ml/14234073/",
   "https://www.cosma-parfumeries.com/ir_en/mugler-angel-elixir-eau-de-parfum.html"
  ]
 },
 {
  "nombre": "Flora Gorgeous Magnolia",
  "marca": "Gucci",
  "clave": "flora gorgeous magnolia gucci",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Mora",
    "normalizado": "mora",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "La magnolia de la familia Flora, cremosa y de pétalo fresco. Las moras le dan un arranque jugoso y el pachulí la asienta sin oscurecerla. Femenina, alegre y sencilla de llevar a diario.",
  "fuentes": [
   "https://www.theperfumeshop.com/gucci/flora-gorgeous-magnolia/eau-de-parfum-spray/p/29770EDPJU",
   "https://www.sephora.com/product/gucci-flora-gorgeous-magnolia-eau-de-parfum-P506538",
   "https://nstperfume.com/2023/07/11/gucci-flora-gorgeous-magnolia-new-fragrance/"
  ]
 },
 {
  "nombre": "Guilty Love Edition pour Femme",
  "marca": "Gucci",
  "clave": "guilty love edition pour femme gucci",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Narciso",
    "normalizado": "narciso",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "chipre"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Edición de San Valentín de Guilty, con un giro afrutado y algo retro. Frambuesa y cítricos rodean un corazón de violeta y jazmín, y el fondo de almizcle, pachulí y ámbar le da cuerpo chipre. Coqueta y versátil.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Gucci/Gucci-Guilty-Love-Edition-Pour-Femme-58767.html",
   "https://www.parfumo.com/Parfums/Gucci/guilty-love-edition-pour-femme-2020",
   "https://www.notino.ie/gucci/guilty-pour-femme-love-edition"
  ]
 },
 {
  "nombre": "Bloom Ambrosia di Fiori",
  "marca": "Gucci",
  "clave": "bloom ambrosia di fiori gucci",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Enredadera de Rangún",
    "normalizado": "enredadera de rangun",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Versión más densa y nocturna de Bloom. A la tuberosa y el jazmín de la original se suman la rosa de Damasco y un iris aterciopelado que la vuelven más opulenta. Un ramo floral sin concesiones.",
  "fuentes": [
   "https://lofficielusa.com/beauty/gucci-bloom-new-fragrance-ambrosia-di-fiori",
   "https://www.parfumo.com/Perfumes/Gucci/bloom-ambrosia-di-fiori",
   "https://nstperfume.com/2019/09/28/gucci-bloom-ambrosia-di-fiori-new-perfume/"
  ]
 },
 {
  "nombre": "Hero Parfum Intense",
  "marca": "Burberry",
  "clave": "hero parfum intense burberry",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Amyris",
    "normalizado": "amyris",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cipriol",
    "normalizado": "cipriol",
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
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La versión más oscura de Hero, construida en torno a tres cedros. La pimienta negra abre con nervio y el cuero del fondo le da un acabado profundo y seco. Pensada para noches frías.",
  "fuentes": [
   "https://row.burberry.com/burberry-hero-parfum-intense-100ml-p40848641",
   "https://www.parfumo.com/Perfumes/Burberry/hero-parfum-intense",
   "https://nstperfume.com/2025/02/21/burberry-hero-parfum-intense-new-fragrance/"
  ]
 },
 {
  "nombre": "Explorer Ultra Blue",
  "marca": "Montblanc",
  "clave": "explorer ultra blue montblanc",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "marino",
   "amaderado",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Explorer pasado por agua de mar. La bergamota y la pimienta rosa dan paso a un acorde marino con matiz salino, sostenido por pachulí y maderas. Fresco, limpio y muy cómodo para el día.",
  "fuentes": [
   "https://www.sephora.co.uk/p/montblanc-explorer-ultra-blue-eau-de-parfum",
   "https://www.montblanc.com/fr-fr/montblanc-explorer-ultra-blue-eau-de-parfum-100-ml-MB128801.html",
   "https://nstperfume.com/2021/05/04/montblanc-explorer-ultra-blue-new-fragrance"
  ]
 },
 {
  "nombre": "Man in Black Parfum",
  "marca": "Bvlgari",
  "clave": "man in black parfum bvlgari",
  "concentracion": "PARFUM",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "calido-especiado",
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
  "resumen": "Relectura más densa y refinada de Man in Black. Las especias y el elemí encienden un corazón poco habitual de tuberosa e iris, que acaba en maderas oscuras y benjuí. Cálido, elegante y de noche.",
  "fuentes": [
   "https://www.bulgari.com/en-us/42153.html",
   "https://www.parfumdreams.co.uk/Bvlgari/Mens-fragrances/BVLGARI-MAN/Parfum/index_129045.aspx",
   "https://www.notino.co.uk/bulgari/bvlgari-man-in-black-parfum-perfume-for-men/"
  ]
 },
 {
  "nombre": "H24 Herbes Vives",
  "marca": "Hermès",
  "clave": "h24 herbes vives hermes",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Acedera",
    "normalizado": "acedera",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ajedrea",
    "normalizado": "ajedrea",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Perejil",
    "normalizado": "perejil",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cáñamo",
    "normalizado": "canamo",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "CORAZON",
    "orden": 4
   }
  ],
  "familias": [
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
  "resumen": "El H24 más verde: un manojo de hierbas recién cortadas, crujiente y con un punto ácido. Un granizado de pera y una molécula de efecto frío le dan una frescura casi táctil. Moderno y muy diurno.",
  "fuentes": [
   "https://www.hermes.com/us/en/product/h24-herbes-vives-eau-de-parfum-refill-V113603V0/",
   "https://www.fragrantica.com/news/Hermes-H24-Herbes-Vives-19629.html",
   "https://www.fragrantica.com/perfume/Hermes/H24-Herbes-Vives-89146.html"
  ]
 },
 {
  "nombre": "Terre d'Hermès Eau Intense Vétiver",
  "marca": "Hermès",
  "clave": "terre d'hermes eau intense vetiver hermes",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Pimienta de Sichuan",
    "normalizado": "pimienta de sichuan",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "citrico",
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
  "resumen": "Terre d’Hermès con el vetiver en primer plano. Los cítricos y la pimienta de Sichuan aportan chispa, y debajo queda una raíz limpia, terrosa y elegante. Más fresco que el original, igual de versátil.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Hermes/Terre-D-Hermes-Eau-Intense-Vetiver-50672.html",
   "https://basenotes.com/fragrances/terre-dhermes-eau-intense-vetiver-by-hermes.26156632",
   "https://www.hermes.com/us/en/product/terre-d-hermes-eau-intense-vetiver-eau-de-parfum-V100056V0/"
  ]
 },
 {
  "nombre": "L'Homme Idéal Extrême",
  "marca": "Guerlain",
  "clave": "l'homme ideal extreme guerlain",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
   "calido-especiado",
   "tabaco",
   "dulce",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La almendra de L’Homme Idéal en su cara más oscura. Canela, ciruela y heliotropo la vuelven golosa, y el tabaco y el cuero le dan un fondo adulto. Un aroma envolvente para otoño e invierno.",
  "fuentes": [
   "https://harrods.com/en-ba/p/guerlain-lhomme-ideal-extreme-eau-de-parfum-50ml-000000000006640734",
   "https://www.guerlain.com/int/en-int/p/lhomme-ideal-de-guerlain-paris-extreme---eau-de-parfum-P030435.html",
   "https://nstperfume.com/2020/03/31/guerlain-lhomme-ideal-extreme-new-fragrance"
  ]
 },
 {
  "nombre": "Boss Bottled Absolu",
  "marca": "Hugo Boss",
  "clave": "boss bottled absolu hugo boss",
  "concentracion": "PARFUM",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Davana",
    "normalizado": "davana",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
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
  "resumen": "El Boss Bottled más serio: aquí la manzana deja sitio al cuero y al incienso. Pachulí y mirra forman un corazón resinoso y el cedro con davana cierra cálido y algo licoroso. Para noches con abrigo.",
  "fuentes": [
   "https://escentual.com/products/hugo-boss-boss-bottled-absolu-parfum-intense-spray",
   "https://www.hugoboss.com/boss-bottled-absolu-parfum-intense-50ml/hbeu58139180_999.html",
   "https://www.parfumo.com/Perfumes/Hugo_Boss/boss-bottled-absolu"
  ]
 },
 {
  "nombre": "Light Blue Summer Vibes",
  "marca": "Dolce&Gabbana",
  "clave": "light blue summer vibes dolce&gabbana",
  "concentracion": "EDT",
  "anio": 2023,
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
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "citrico",
   "afrutado",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Edición veraniega de Light Blue que cambia la manzana por un melocotón jugoso. La bergamota abre luminosa y el cedro deja un rastro limpio. Ligera, soleada y sin complicaciones.",
  "fuentes": [
   "https://dolcegabbana.com/beauty/perfumes-for-her/light-blue/light-blue-summer-vibes-eau-de-toilette---VT007KVT0009V000.h",
   "https://www.galaxus.ch/en/s6/product/dolce-gabbana-light-blue-summer-vibes-eau-de-toilette-100-ml-fragrances-38726340",
   "https://escentual.com/products/dolce-gabbana-light-blue-summer-vibes-eau-de-toilette-spray"
  ]
 },
 {
  "nombre": "The One Gold",
  "marca": "Dolce&Gabbana",
  "clave": "the one gold dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "The One en clave más golosa, con una ciruela madura como protagonista. Rosa y jazmín la visten de noche y el fondo de pachulí, vainilla y almizcle la deja cálida y pulida. Vistosa sin resultar pesada.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Dolce-Gabbana/The-One-Gold-69001.html",
   "https://dolcegabbana.com/en-gb/beauty/perfumes-for-her/the-one/the-one-gold-eau-de-parfum-intense---VT00LWVT0009V000.htm"
  ]
 },
 {
  "nombre": "Polo 67",
  "marca": "Ralph Lauren",
  "clave": "polo 67 ralph lauren",
  "concentracion": "EDT",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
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
  "resumen": "Un Polo deportivo y actual, con piña y bergamota en la salida. La lavanda, el geranio y la salvia le dan un corazón aromático clásico y el vetiver lo mantiene seco. Muy fácil para el día a día.",
  "fuentes": [
   "https://corporate.ralphlauren.com/pr_240314_Polo67.html",
   "https://www.ralphlauren.com/men-accessories-fragrance/polo-67-eau-de-toilette/100037847.html"
  ]
 },
 {
  "nombre": "Polo Black",
  "marca": "Ralph Lauren",
  "clave": "polo black ralph lauren",
  "concentracion": "EDT",
  "anio": 2005,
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Notas ozónicas",
    "normalizado": "notas ozonicas",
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
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "amaderado",
   "afrutado",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Mango helado sobre maderas oscuras, una mezcla que lo distingue del resto de los Polo. La artemisa aporta un matiz metálico y aromático, y el pachulí con tonka lo redondea. Urbano y algo nocturno.",
  "fuentes": [
   "https://www.ralphlauren.com/men-accessories-fragrance/polo-black-eau-de-toilette/0014213136.html",
   "https://www.ralphlaurenfragrances.com/en_US/men/polo-black/polo-black-eau-de-toilette/RLFE012.html",
   "https://www.parfumo.com/Perfumes/Ralph_Lauren/Polo_Black_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Polo Blue",
  "marca": "Ralph Lauren",
  "clave": "polo blue ralph lauren",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Verbena",
    "normalizado": "verbena",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
  "resumen": "Polo Blue con más fondo que la versión original. El arranque marino de bergamota y cardamomo sigue siendo fresco, pero el iris, el ante y las maderas le dan más empaque. Funciona en la oficina y también al salir.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Ralph-Lauren/Polo-Blue-Eau-de-Parfum-38051.html",
   "https://www.dillards.com/p/ralph-lauren-fragrances-polo-blue-men-eau-de-parfum-spray/506319927"
  ]
 },
 {
  "nombre": "Eternity Aromatic Essence",
  "marca": "Calvin Klein",
  "clave": "eternity aromatic essence calvin klein",
  "concentracion": "PARFUM",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Agua de coco",
    "normalizado": "agua de coco",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Un Eternity femenino de aire veraniego. El agua de coco y la peonía refrescan una lavanda herbal, que se posa en un sándalo cremoso. Suave, limpia y poco parecida al floral de 1988.",
  "fuentes": [
   "https://basenotes.com/fragrances/eternity-aromatic-essence-by-calvin-klein.26259729",
   "https://www.fragrantica.com/perfume/Calvin-Klein/Eternity-Aromatic-Essence-89707.html",
   "https://nstperfume.com/2024/01/25/calvin-klein-eternity-reflections-new-fragrances-2/"
  ]
 },
 {
  "nombre": "Bombshell",
  "marca": "Victoria's Secret",
  "clave": "bombshell victoria's secret",
  "concentracion": "EDP",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Fruta de la pasión",
    "normalizado": "fruta de la pasion",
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
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Fresa",
    "normalizado": "fresa",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Orquídea vainilla",
    "normalizado": "orquidea vainilla",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
   "afrutado",
   "floral",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "El clásico afrutado de Victoria’s Secret. La fruta de la pasión manda desde el principio y la acompañan peonía y orquídea en un corazón floral alegre. Llamativo, juvenil y de buen tiempo.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Victoria-s-Secret/Bombshell-10190.html",
   "https://www.victoriassecret.com/us/vs/beauty-catalog/5000010457",
   "https://www.parfumo.com/Perfumes/Victoria_s_Secret/Bombshell_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "Tease",
  "marca": "Victoria's Secret",
  "clave": "tease victoria's secret",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
  "resumen": "Pera jugosa, gardenia blanca y vainilla negra: una fórmula corta y muy directa. La fruta alivia el dulzor al principio y después queda una vainilla floral, cálida y coqueta. Más de tarde y noche que de oficina.",
  "fuentes": [
   "https://www.victoriassecret.com/us/vs/beauty/tease",
   "https://www.fragrantica.com/perfume/Victoria-s-Secret/Tease-Eau-de-Parfum-2020-64012.html",
   "https://refinery29.com/en-us/shop/product/tease-eau-de-parfum-11463230"
  ]
 },
 {
  "nombre": "A Thousand Wishes",
  "marca": "Bath & Body Works",
  "clave": "a thousand wishes bath & body works",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Champán rosado",
    "normalizado": "champan rosado",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Carambola",
    "normalizado": "carambola",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Membrillo",
    "normalizado": "membrillo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "afrutado",
   "floral",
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
  "resumen": "Un brindis de prosecco rosado con membrillo, chispeante y festivo. Las peonías suavizan la fruta y el amaretto del fondo lo vuelve goloso y ambarado. Alegre, dulce y muy de celebración.",
  "fuentes": [
   "https://basenotes.com/fragrances/a-thousand-wishes-by-bath-and-body-works.26145344",
   "https://www.parfumo.com/Perfumes/Bath_Body_Works/a-thousand-wishes-eau-de-parfum",
   "https://bathandbodyworks.ca/en/p/a-thousand-wishes-eau-de-parfum-026502548.html"
  ]
 },
 {
  "nombre": "Missing Person",
  "marca": "Phlur",
  "clave": "missing person phlur",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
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
    "nombre": "Maderas claras",
    "normalizado": "maderas claras",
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
  "resumen": "Un almizcle de piel que imita el olor que deja alguien en la ropa. Las flores blancas apenas se insinúan y el sándalo lo mantiene cálido y cercano. Íntimo, limpio y de proyección discreta.",
  "fuentes": [
   "https://phlur.com/products/missing-person-100ml",
   "https://www.fragrantica.com/perfume/Phlur/Missing-Person-72665.html",
   "https://basenotes.com/fragrances/missing-person-by-phlur.26186950"
  ]
 },
 {
  "nombre": "You",
  "marca": "Glossier",
  "clave": "you glossier",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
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
   "almizclado",
   "atalcado",
   "ambar"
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
  "resumen": "Un perfume de segunda piel, pensado para mezclarse con quien lo lleva. La pimienta rosa y el iris duran poco y dejan un fondo de ambreta, ambroxán y almizcle. Suave, cálido y apto para todo el año.",
  "fuentes": [
   "https://www.refinery29.com/2017/10/181412/glossier-you-fragrance",
   "https://www.yahoo.com/beauty/glossier-fragrance-happening-124405771.html",
   "https://www.glossier.com/products/glossier-you"
  ]
 },
 {
  "nombre": "Déjà Vu White Flower 57",
  "marca": "Kayali",
  "clave": "deja vu white flower 57 kayali",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Nectarina",
    "normalizado": "nectarina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Flores blancas con una entrada de pera verde y nectarina que las aligera. Jazmín, azahar y tuberosa forman un corazón pleno, y el sándalo con vainilla lo deja cremoso. Luminoso y con presencia.",
  "fuentes": [
   "https://www.beautybay.com/p/kayali/deja-vu-white-flower-57-eau-de-parfum",
   "https://hudabeauty.com/us/en_US/kayali/deja-vu-white-flower-57-KY00018M.html",
   "https://www.fragrantica.com/perfume/Kayali-Fragrances/Deja-Vu-White-Flower-57-59093.html"
  ]
 },
 {
  "nombre": "Replica Flower Market",
  "marca": "Maison Margiela",
  "clave": "replica flower market maison margiela",
  "concentracion": "EDT",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
   "floral",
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
  "resumen": "El olor de una floristería a primera hora, con tallos y hojas incluidos. La fresia y las notas verdes abren húmedas, y detrás llega un ramo de rosa, jazmín y tuberosa. Natural, fresco y primaveral.",
  "fuentes": [
   "https://eu.lookfantastic.com/p/maison-margiela-replica-flower-market-eau-de-toilette-100ml/13183533/",
   "https://www.johnlewis.com/maison-margiela-replica-flower-market-eau-de-toilette/p2115693",
   "https://www.fragrancenet.com/fn/fragrances/maison-margiela/replica-flower-market/edt"
  ]
 },
 {
  "nombre": "Replica Never Ending Summer",
  "marca": "Maison Margiela",
  "clave": "replica never ending summer maison margiela",
  "concentracion": "EDT",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Aperol",
    "normalizado": "aperol",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Té negro",
    "normalizado": "te negro",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
  "resumen": "Un aperitivo al atardecer en la costa de Amalfi: naranja amarga, burbujas y jengibre. El té Earl Grey y las especias lo llevan hacia un corazón más seco, y el vetiver lo cierra con sobriedad. Refrescante y algo amargo.",
  "fuentes": [
   "https://www.dillards.com/p/maison-margiela-replica-never-ending-summer-eau-de-toilette/520638315",
   "https://www.fragrantica.com/perfume/Maison-Martin-Margiela/Never-ending-Summer-103564.html",
   "https://nstperfume.com/2025/03/07/maison-margiela-never-ending-summer-new-fragrance/"
  ]
 },
 {
  "nombre": "Pomegranate Noir",
  "marca": "Jo Malone",
  "clave": "pomegranate noir jo malone",
  "concentracion": "EDC",
  "anio": 2005,
  "notas": [
   {
    "nombre": "Granada",
    "normalizado": "granada",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "afrutado",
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
  "resumen": "Granada y ciruela oscuras envueltas en especias y humo. La azucena aporta un toque floral carnoso antes de un fondo de gaiac, pachulí e incienso. Tiene mucho de cena de invierno.",
  "fuentes": [
   "https://basenotes.com/fragrances/pomegranate-noir-by-jo-malone-london.26124870",
   "https://www.fragrantica.com/perfume/Jo-Malone-London/Pomegranate-Noir-5581.html",
   "https://nstperfume.com/2005/12/15/jo-malone-pomegranate-noir-fragrance-review/"
  ]
 },
 {
  "nombre": "Red Roses",
  "marca": "Jo Malone",
  "clave": "red roses jo malone",
  "concentracion": "EDC",
  "anio": null,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Cera de abeja",
    "normalizado": "cera de abeja",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "floral",
   "verde",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Rosas rojas recién cortadas, con sus hojas y un golpe de limón. La violeta verde y la menta mantienen el conjunto fresco, y la cera de abeja del fondo lo endulza apenas. Una rosa realista y sin polvo.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Jo-Malone-London/Red-Roses-5484.html",
   "https://boisdejasmin.com/2012/01/jo-malone-red-roses-fragrance-chronicle-scarlet-velvet-rose-honeycomb-sweet-lemon.html",
   "https://basenotes.com/fragrances/red-roses-by-jo-malone-london.10211901"
  ]
 },
 {
  "nombre": "English Oak & Hazelnut",
  "marca": "Jo Malone",
  "clave": "english oak & hazelnut jo malone",
  "concentracion": "EDC",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Avellana",
    "normalizado": "avellana",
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
    "nombre": "Roble",
    "normalizado": "roble",
    "nivel": "FONDO",
    "orden": 2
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
   "DIA"
  ],
  "resumen": "Un paseo por el bosque en otoño, con avellana verde crujiente al empezar. El cedro y el roble tostado lo llevan a un terreno seco y acogedor. Sobrio, natural y nada goloso pese al fruto seco.",
  "fuentes": [
   "https://www.harrods.com/en-gb/p/jo-malone-london-english-oak-and-hazelnut-cologne-000000000006174942",
   "https://www.fragrancex.com/products/jo-malone/jo-malone-english-oak-and-hazelnut-perfume",
   "https://www.lookfantastic.com/p/jo-malone-london-english-oak-and-hazelnut-cologne-100ml/12079007/"
  ]
 },
 {
  "nombre": "Gaiac 10",
  "marca": "Le Labo",
  "clave": "gaiac 10 le labo",
  "concentracion": "EDP",
  "anio": 2008,
  "notas": [
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "CORAZON",
    "orden": 0
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 1
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
  "resumen": "La exclusiva de Tokio de Le Labo, austera y muy pegada a la piel. El gaiac lleva todo el peso, arropado por varios almizcles y con apenas un hilo de cedro e incienso. Calma, transparente y sin adornos.",
  "fuentes": [
   "https://www.lelabofragrances.com/gaiac-10-135.html",
   "https://www.fragrantica.com/perfume/Le-Labo/Gaiac-10-Tokyo-6335.html",
   "https://nstperfume.com/2008/09/30/le-labo-poivre-23-gaiac-10-new-fragrances/"
  ]
 },
 {
  "nombre": "Oud Immortel",
  "marca": "Byredo",
  "clave": "oud immortel byredo",
  "concentracion": "EDP",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Papiro",
    "normalizado": "papiro",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
   "amaderado",
   "resinoso",
   "tabaco"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un oud a la europea, más ahumado que animal. Incienso y cardamomo abren el camino a un corazón seco de papiro y palo de rosa, y el tabaco con musgo le da un final de bosque oscuro. Serio y elegante.",
  "fuentes": [
   "https://bluemercury.com/products/byredo-oud-immortel-eau-de-parfum",
   "https://www.parfumo.com/Perfumes/Byredo/Oud_Immortel_Eau_de_Parfum",
   "https://www.fragrancex.com/products/byredo/byredo-oud-immortel-perfume"
  ]
 },
 {
  "nombre": "Eau Capitale",
  "marca": "Diptyque",
  "clave": "eau capitale diptyque",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Georgywood",
    "normalizado": "georgywood",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "chipre",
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
  "resumen": "Un chipre moderno dedicado a París, con la rosa en el centro. La pimienta rosa y la canela le dan filo, y el pachulí la vuelve terrosa y elegante. Clásico de estructura pero actual al olerlo.",
  "fuentes": [
   "https://theperfumegirl.com/perfumes/fragrances/diptyque/eau-capitale-diptyque",
   "https://nstperfume.com/2020/02/06/diptyque-eau-capitale-fragrance-review/",
   "https://diptyqueparis.com/en-fr/pages/eau-capitale-collection"
  ]
 },
 {
  "nombre": "Colonia Pura",
  "marca": "Acqua di Parma",
  "clave": "colonia pura acqua di parma",
  "concentracion": "EDC",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Narciso",
    "normalizado": "narciso",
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
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "La Colonia de siempre en versión más ligera y transparente. Los cítricos italianos dejan paso a un floral discreto con cilantro, y el almizcle le da sensación de ropa limpia. Impecable para el calor.",
  "fuentes": [
   "https://www.acquadiparma.com/default/en/colonia-pura/PURAEDCRP.html",
   "https://www.parfumo.com/Perfumes/Acqua_di_Parma/Colonia_Pura",
   "https://scentverdict.com/perfume/acqua-di-parma-colonia-pura-cologne"
  ]
 },
 {
  "nombre": "Khamrah Dukhan",
  "marca": "Lattafa",
  "clave": "khamrah dukhan lattafa",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Especias",
    "normalizado": "especias",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "calido-especiado",
   "tabaco",
   "ambar",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El Khamrah ahumado. Las especias y el incienso oscurecen el dulzor de la saga, y el fondo mezcla tabaco, ámbar y praliné en un acorde denso. Potente y hecho para el frío.",
  "fuentes": [
   "https://scentverdict.com/perfume/lattafa-khamrah-dukhan-eau-de-parfum",
   "https://www.notino.ie/lattafa/khamrah-dukhan-eau-de-parfum-unisex/",
   "https://www.justmylook.com/products/lattafa-khamrah-dukhan-eau-de-parfum-100ml"
  ]
 },
 {
  "nombre": "9pm Elixir",
  "marca": "Afnan",
  "clave": "9pm elixir afnan",
  "concentracion": "EXTRAIT",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "calido-especiado",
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
  "resumen": "Se aleja de la manzana dulce del 9pm original para apostar por especias y cuero. El cardamomo domina la salida, la lavanda pone orden y el fondo de labdanum y vainilla lo deja cálido. Nocturno y con carácter.",
  "fuentes": [
   "https://afnan.com/products/9-pm-elixir",
   "https://www.fragrantica.com/perfume/Afnan/9PM-Elixir-111894.html",
   "https://basenotes.com/fragrances/9pm-elixir-by-afnan.26284969"
  ]
 },
 {
  "nombre": "Club de Nuit Precieux I",
  "marca": "Armaf",
  "clave": "club de nuit precieux i armaf",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Maderas blancas",
    "normalizado": "maderas blancas",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 18
   }
  ],
  "familias": [
   "afrutado",
   "chipre",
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
  "resumen": "Piña y pera con mucha pimienta, en la línea de los chipres afrutados que tanto gustan a la casa. El musgo y el anís complican el corazón y el fondo de ambroxán, cuero y cedro le da un final rotundo.",
  "fuentes": [
   "https://armaf.com/products/club-de-nuit-precieux-1-extrait-de-parfum-55ml",
   "https://www.fragrantica.com/perfume/Armaf/Club-de-Nuit-Precieux-I-93272.html",
   "https://basenotes.com/fragrances/club-de-nuit-precieux-1-by-armaf.26274971"
  ]
 },
 {
  "nombre": "Daarej pour Homme",
  "marca": "Rasasi",
  "clave": "daarej pour homme rasasi",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Artemisa",
    "normalizado": "artemisa",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "calido-especiado",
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
  "resumen": "Oriental especiado de dulzor marcado. El cardamomo y el comino dan una entrada cálida, la rosa y el iris la suavizan y el fondo de tonka, vainilla y sándalo lo deja denso y dulce. Muy de invierno.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Rasasi/Daarej-pour-Homme-19688.html",
   "https://www.parfumo.com/Perfumes/Rasasi/daarej-pour-homme",
   "https://www.notino.co.uk/rasasi/daarej-for-men-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "Coco Vanille",
  "marca": "Mancera",
  "clave": "coco vanille mancera",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Tiaré",
    "normalizado": "tiare",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 7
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
  "resumen": "Vacaciones tropicales con coco cremoso y melocotón blanco. La tiaré y el ylang-ylang recuerdan a un aceite solar de lujo, y la vainilla lo sostiene con dulzura. Playero y goloso.",
  "fuentes": [
   "https://escentual.com/products/mancera-coco-vanille-eau-de-parfum",
   "https://www.parfumo.com/Parfums/Mancera/Coco_Vanille",
   "https://en.parfumdreams.de/Mancera/Collections/Mancera-Classics/Eau-de-Parfum-Spray/index_68293.aspx"
  ]
 },
 {
  "nombre": "Honey Aoud",
  "marca": "Montale",
  "clave": "honey aoud montale",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "dulce",
   "oriental",
   "calido-especiado",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Miel espesa y canela sobre una base de oud y cuero. El pachulí le quita azúcar y la vainilla con ámbar lo redondea, de modo que el oud resulta amable. Contundente, para dosis cortas y noches frías.",
  "fuentes": [
   "https://montaleparfums.com/en/gourmand/203-honey-aoud.html",
   "https://scentverdict.com/perfume/montale-honey-aoud-eau-de-parfum",
   "https://www.parfumo.com/Perfumes/Montale/Honey_Aoud"
  ]
 },
 {
  "nombre": "Vodka on the Rocks",
  "marca": "Kilian",
  "clave": "vodka on the rocks kilian",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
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
   }
  ],
  "familias": [
   "fresco",
   "aromatico",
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
  "resumen": "La sensación de un vaso helado convertida en perfume. Aldehídos, cardamomo y cilantro dan el golpe de frío, el ruibarbo pone acidez y el musgo con ambroxán lo seca. Limpio, chispeante y distinto.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/By-Kilian/Vodka-on-the-Rocks-23899.html",
   "https://www.parfumo.com/Perfumes/Kilian/Vodka_on_the_Rocks",
   "https://nstperfume.com/2014/01/13/by-kilian-vodka-on-the-rocks-new-fragrance/"
  ]
 },
 {
  "nombre": "Lipstick Rose",
  "marca": "Frédéric Malle",
  "clave": "lipstick rose frederic malle",
  "concentracion": "EDP",
  "anio": 2000,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "atalcado",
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
  "resumen": "El olor de una barra de labios antigua, hecho con rosa y violeta. La frambuesa le da color, el iris lo empolva y la vainilla con almizcle lo deja mullido. Glamuroso, nostálgico y con sentido del humor.",
  "fuentes": [
   "https://fredericmalle.com/perfumes/lipstick-rose",
   "https://www.fragrantica.com/perfume/Frederic-Malle-Editions-de-Parfums/Lipstick-Rose-2799.html",
   "https://www.parfumo.com/Perfumes/Editions_de_Parfum_Frederic_Malle/Lipstick_Rose"
  ]
 },
 {
  "nombre": "Promise",
  "marca": "Frédéric Malle",
  "clave": "promise frederic malle",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Cipriol",
    "normalizado": "cipriol",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "especiado",
   "amaderado",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Rosa oscura de inspiración oriental firmada por Dominique Ropion. La manzana y la pimienta rosa la hacen brillar al principio, y el cipriol con pachulí la lleva a un terreno ahumado que sugiere oud. Potente y sofisticada.",
  "fuentes": [
   "https://fredericmalle.com/product/19566/54296/perfumes/promise/dominique-ropion",
   "https://www.harveynichols.com/frederic-malle/promise-eau-de-parfum-50ml-754488-83051/",
   "https://nstperfume.com/2017/10/11/frederic-malle-promise-new-fragrance/"
  ]
 },
 {
  "nombre": "Ambre Sultan",
  "marca": "Serge Lutens",
  "clave": "ambre sultan serge lutens",
  "concentracion": "EDP",
  "anio": 1993,
  "notas": [
   {
    "nombre": "Laurel",
    "normalizado": "laurel",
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
    "nombre": "Mirto",
    "normalizado": "mirto",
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
    "nombre": "Angélica",
    "normalizado": "angelica",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Resinas",
    "normalizado": "resinas",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "ambar",
   "resinoso",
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
  "resumen": "Un ámbar de referencia, más herbal que dulce. El laurel y el orégano le dan un arranque casi de cocina mediterránea, y después se abre una resina cálida de mirra, benjuí y vainilla. Denso y con mucha personalidad.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Serge-Lutens/Ambre-Sultan-2760.html",
   "https://www.sergelutens.com/us/ambre-sultan.html",
   "https://www.scento.com/perfumes/ambre-sultan-serge-lutens.md"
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
