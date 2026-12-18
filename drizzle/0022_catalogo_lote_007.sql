-- Catalogo precargado: lote-007 (39 fichas).
-- Generado con `npm run catalogo -- lote-007` a partir de datos/catalogo/lote-007.json.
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
  "nombre": "Le Male Elixir",
  "marca": "Jean Paul Gaultier",
  "clave": "le male elixir jean paul gaultier",
  "concentracion": "PARFUM",
  "anio": 2023,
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "aromatico",
   "dulce",
   "ambar",
   "tabaco"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Toma la lavanda y la menta del Le Male clásico y las hunde en un fondo denso de miel, tonka y tabaco. Es mucho más dulce y resinoso que el original, con una estela espesa que pide frío. Va mejor de noche y en citas que en la oficina.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Jean_Paul_Gaultier/le-male-elixir",
   "https://www.olfastory.com/en/perfume/le-male-elixir/composition",
   "https://decantboutique.com/product/jean-paul-gaultier-le-male-elixir/"
  ]
 },
 {
  "nombre": "Le Beau",
  "marca": "Jean Paul Gaultier",
  "clave": "le beau jean paul gaultier",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "dulce",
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
  "resumen": "Composición minimalista de tres pasos: un destello de bergamota, un corazón cremoso de madera de coco y un fondo de tonka. Recuerda más al agua de coco que a una crema solar, y termina suave y algo dulce. Pensado para días de calor y uso informal.",
  "fuentes": [
   "https://elatlasdelperfume.com/perfume/le-beau-jean-paul-gaultier-eau-de-toilette/",
   "https://www.kohls.com/product/prd-7472410/jean-paul-gaultier-le-beau-eau-de-toilette-with-coconut-bergamot.jsp",
   "https://perfumelibrary.com.au/blogs/fragrance-journal/jean-paul-gaultier-le-beau-edt-review"
  ]
 },
 {
  "nombre": "Le Beau Le Parfum",
  "marca": "Jean Paul Gaultier",
  "clave": "le beau le parfum jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "ambar",
   "amaderado",
   "afrutado",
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
  "resumen": "Versión intensa de Le Beau que abre con piña jugosa, jengibre y un toque empolvado de iris. Debajo, el coco y las maderas se funden con tonka, sándalo y ámbar para dar un fondo cálido y cremoso. Más versátil que el original, sirve también para noches templadas.",
  "fuentes": [
   "https://www.jomashop.com/jean-paul-gaultier-le-beau-le-parfum-eau-de-parfum-intense-spray-75ml-2-5oz-8435415062213.html",
   "https://perfumeview.com/en/perfumes/le-beau-le-parfum",
   "https://whatscent.app/magazine/jean-paul-gaultier-le-beau-le-parfum-review-alternatives"
  ]
 },
 {
  "nombre": "Ultra Male",
  "marca": "Jean Paul Gaultier",
  "clave": "ultra male jean paul gaultier",
  "concentracion": "EDT",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Alcaravea",
    "normalizado": "alcaravea",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "dulce",
   "aromatico",
   "afrutado",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Es una Eau de Toilette Intense que lleva el ADN de Le Male hacia lo frutal: pera madura y lavanda sobre un fondo espeso de vainilla negra. Las especias del corazón le dan calidez y el resultado es dulce, potente y muy de discoteca. Mejor reservarlo para noches frías.",
  "fuentes": [
   "https://www.osmoz.com/perfumes/jean-paul-gaultier/8480/ultra-male-eau-de-toilette-intense",
   "https://www.olfastory.com/en/perfume/ultra-male/composition",
   "https://www.cosmeticsnow.com/iteminfo/jean-paul-gaultier-ultra-male-eau-de-toilette-intense-spray-75ml"
  ]
 },
 {
  "nombre": "Scandal pour Homme",
  "marca": "Jean Paul Gaultier",
  "clave": "scandal pour homme jean paul gaultier",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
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
   "gourmand",
   "dulce",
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
  "resumen": "Un gourmand masculino construido sobre caramelo y tonka, aligerado al principio por salvia y mandarina. El vetiver del fondo pone algo de sequedad para que el dulzor no empalague. Encaja en salidas nocturnas de otoño e invierno.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/scandal-pour-homme",
   "https://www.parfumo.com/Perfumes/Jean_Paul_Gaultier/scandal-pour-homme",
   "https://www.decantx.com/products/jean-paul-gaultier-scandal-pour-homme-eau-de-toilette-for-men"
  ]
 },
 {
  "nombre": "Eros",
  "marca": "Versace",
  "clave": "eros versace",
  "concentracion": "EDP",
  "anio": null,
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
   "aromatico",
   "dulce",
   "amaderado",
   "fresco"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Conserva la menta y la manzana confitada del Eros original pero se apoya más en maderas, con cedro, vetiver y pachulí bajo la vainilla. El geranio y la salvia le dan un perfil aromático algo más adulto. Es intenso y de larga estela, ideal para la noche.",
  "fuentes": [
   "https://www.versace.com/us/en/men/accessories/fragrances-body-care/eros/eros-edp-100-ml-blue/R740110-R100MLS_RNUL.html",
   "https://www.olfastory.com/en/perfume/gianni-versace-eros-eau-de-parfum/composition"
  ]
 },
 {
  "nombre": "Eros Flame",
  "marca": "Versace",
  "clave": "eros flame versace",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "calido-especiado",
   "citrico",
   "amaderado",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Abre con cítricos amargos tipo chinotto y pimienta negra que le dan chispa. El romero y las notas especiadas pasan a un fondo cálido de pachulí, vetiver y vainilla. Más especiado y menos dulce que el Eros azul, rinde bien en noches de otoño.",
  "fuentes": [
   "https://www.versace.com/us/en/men/accessories/fragrances-body-care/eros-flame/eros-flame-edp-100-ml-red/R741010-R100MLS_",
   "https://www.olfastory.com/en/perfume/eros-flame/composition",
   "https://southbeachperfumes.com/blogs/the-fragrance-encyclopedia-by-south-beach-perfumes/versace-eros-flame-notes-longevi"
  ]
 },
 {
  "nombre": "Eros Energy",
  "marca": "Versace",
  "clave": "eros energy versace",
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
    "nombre": "Naranja sanguina",
    "normalizado": "naranja sanguina",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Ámbar blanco",
    "normalizado": "ambar blanco",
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
   }
  ],
  "familias": [
   "citrico",
   "fresco",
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
  "resumen": "Una explosión de cítricos variados que se sostiene más de lo esperado gracias a la pimienta rosa y la grosella. El fondo de pachulí, almizcle y musgo le da un poso limpio y algo chipre. Es el Eros para el calor y el día.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/eros-energy",
   "https://southbeachperfumes.com/blogs/the-fragrance-encyclopedia-by-south-beach-perfumes/versace-eros-energy-eau-de-parfu",
   "https://www.wikiscents.com/perfume/versace/eros-energy/22279"
  ]
 },
 {
  "nombre": "Dylan Blue",
  "marca": "Versace",
  "clave": "dylan blue versace",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Higo",
    "normalizado": "higo",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Papiro",
    "normalizado": "papiro",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "aromatico",
   "fresco",
   "amaderado",
   "ambar"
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
  "resumen": "Combina una salida acuática y cítrica con hoja de higo y un corazón seco de ambroxán, pachulí y papiro. El fondo de incienso, tonka y almizcle lo hace más denso que un azul típico. Funciona casi todo el año, de día y de noche.",
  "fuentes": [
   "https://www.versace.com/us/en/men/accessories/fragrances-body-care/dylan-blue-pour-homme/dylan-blue-pour-homme-edt-100-m",
   "https://www.o2morny.com/products/versace-dylan-blue-cologne-200ml-oz-edt-for-men",
   "https://escentual.com/products/versace-pour-homme-dylan-blue-eau-de-toilette-spray"
  ]
 },
 {
  "nombre": "Pour Homme",
  "marca": "Versace",
  "clave": "pour homme versace",
  "concentracion": "EDT",
  "anio": 2008,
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
    "nombre": "Cidra",
    "normalizado": "cidra",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Jacinto",
    "normalizado": "jacinto",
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
  "resumen": "Fragancia mediterránea limpia, con neroli y cítricos brillantes sobre un corazón de salvia, geranio y jacinto. El fondo de tonka y almizcle lo deja suave y pulcro. Muy apropiado para la oficina y días calurosos.",
  "fuentes": [
   "https://www.basenotes.net/ID26128762.html",
   "https://www.parfumo.com/Perfumes/Versace/Versace_pour_Homme",
   "https://www.fragrancenet.com/cologne/gianni-versace/versace-pour-homme/edt"
  ]
 },
 {
  "nombre": "Explorer Platinum",
  "marca": "Montblanc",
  "clave": "explorer platinum montblanc",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "aromatico",
   "amaderado",
   "verde",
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
  "resumen": "Variación fresca y metálica del Explorer: hoja de violeta verde, salvia y un fondo limpio de cedro. Resulta más ligero y luminoso que el original, sin el pachulí terroso. Una opción discreta para trabajo y día a día.",
  "fuentes": [
   "https://www.montblanc.com/en-us/montblanc-explorer-platinum-eau-de-parfum-100ml-MB131294.html",
   "https://www.olfastory.com/en/perfume/explorer-platinum",
   "https://www.decantx.com/products/montblanc-explorer-platinum-eau-de-parfum-for-men"
  ]
 },
 {
  "nombre": "Legend Red",
  "marca": "Montblanc",
  "clave": "legend red montblanc",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Naranja sanguina",
    "normalizado": "naranja sanguina",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Caoba",
    "normalizado": "caoba",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "citrico",
   "afrutado",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "PRIMAVERA",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Arranca con naranja sanguina y cardamomo, jugoso y algo especiado. El corazón aromático de enebro y salvia lleva a un fondo de maderas rojizas como la caoba, suavizado con tonka. Va bien en entretiempo y en planes de tarde-noche.",
  "fuentes": [
   "https://www.montblanc.com/en-us/montblanc-legend-red-eau-de-parfum-100-ml-MB129755.html",
   "https://www.johnlewis.com/montblanc-legend-red-eau-de-parfum/p6091905",
   "https://escentual.com/products/montblanc-legend-red-eau-de-parfum-spray"
  ]
 },
 {
  "nombre": "The Most Wanted",
  "marca": "Azzaro",
  "clave": "the most wanted azzaro",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "calido-especiado",
   "dulce",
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
  "resumen": "La Eau de Parfum Intense de la saga: cardamomo brillante, un acorde de toffee y maderas ambarinas. Es dulce y especiado, con mucha proyección en las primeras horas. Hecho para noches de frío y ambientes festivos.",
  "fuentes": [
   "https://www.sephora.com/product/the-most-wanted-eau-de-parfum-intense-P503817",
   "https://www.olfastory.com/en/perfume/most-wanted/composition",
   "https://www.parfumo.com/Perfumes/Azzaro/the-most-wanted-eau-de-parfum-intense"
  ]
 },
 {
  "nombre": "The Most Wanted",
  "marca": "Azzaro",
  "clave": "the most wanted azzaro",
  "concentracion": "PARFUM",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
   "calido-especiado",
   "amaderado",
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
  "resumen": "Gira en torno al jengibre rojo, que aporta un picor jugoso, apoyado en maderas cálidas y vainilla Bourbon. Es menos meloso que la versión Intense y más ambarado y redondo. Ideal para la noche en los meses fríos.",
  "fuentes": [
   "https://scentdecided.com/azzaro-the-most-wanted-guide/",
   "https://vivir.com/article/azzaro-the-most-wanted-edp-review",
   "https://www.fragranzo.com/blog/what-does-the-most-wanted-parfum-by-azzaro-smell-like/"
  ]
 },
 {
  "nombre": "Wanted",
  "marca": "Azzaro",
  "clave": "wanted azzaro",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cade",
    "normalizado": "cade",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 5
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
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un amaderado especiado que abre con limón y jengibre y pasa a cardamomo con un toque ahumado de cade. El fondo de tonka y vetiver le da calidez sin volverse pesado. Polivalente para el día y las salidas informales.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/wanted-1/composition",
   "http://www.thehappysloths.com/2016/06/azaaro-wanted-review.html",
   "https://www.jeancoutu.com/en/shop/categories/beauty/fragrances/fragrance-for-men/azzaro-wanted-eau-de-toilette/p/3351500"
  ]
 },
 {
  "nombre": "Noir Extreme",
  "marca": "Tom Ford",
  "clave": "noir extreme tom ford",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Lentisco",
    "normalizado": "lentisco",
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
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "oriental",
   "calido-especiado",
   "gourmand",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un oriental especiado inspirado en el kulfi, el helado indio: cardamomo, azafrán y nuez moscada sobre flores blancas. El fondo de vainilla, ámbar y sándalo es cremoso y lácteo. Elegante y cálido, ideal para cenas y noches de invierno.",
  "fuentes": [
   "https://basenotes.com/fragrances/tom-ford-noir-extreme-by-tom-ford.26145210",
   "https://www.boots.com/tom-ford-noir-extreme-eau-de-parfum-100ml-10223496",
   "https://www.olfastory.com/en/perfume/tom-ford-noir-extreme/composition"
  ]
 },
 {
  "nombre": "Tuscan Leather",
  "marca": "Tom Ford",
  "clave": "tuscan leather tom ford",
  "concentracion": "EDP",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Tomillo",
    "normalizado": "tomillo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "cuero",
   "afrutado",
   "ambar",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un cuero crudo y animal con una frambuesa oscura y azafrán al principio. El olíbano y el jazmín pasan a un fondo de ante y maderas ambarinas que dura muchas horas. Muy potente: mejor con frío y para la noche.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/tuscan-leather/composition",
   "https://www.fragrancex.com/products/tom-ford/tuscan-leather-cologne",
   "https://www.decantx.com/products/tom-ford-tuscan-leather-eau-de-parfum-unisex"
  ]
 },
 {
  "nombre": "Fucking Fabulous",
  "marca": "Tom Ford",
  "clave": "fucking fabulous tom ford",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Maderas blancas",
    "normalizado": "maderas blancas",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "cuero",
   "atalcado",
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
  "resumen": "Lavanda y salvia abren paso a un cuero suave con almendra amarga e iris empolvado. El fondo de tonka, cashmeran y maderas claras lo vuelve cremoso y cálido. Es un cuero sofisticado para noches frías.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/fucking-fabulous/composition",
   "https://www.fragrancex.com/products/tom-ford/fucking-fabulous-perfume",
   "https://shopthefragrancevault.com/products/tom-ford-fucking-fabulous-eau-de-parfum"
  ]
 },
 {
  "nombre": "Grey Vetiver",
  "marca": "Tom Ford",
  "clave": "grey vetiver tom ford",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "citrico",
   "aromatico",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un vetiver pulido y limpio, con pomelo y azahar que le dan luz desde el principio. La nuez moscada y el iris aportan un matiz seco y empolvado antes de un fondo de vetiver, musgo y maderas. Perfecto para la oficina y el día.",
  "fuentes": [
   "https://basenotes.com/fragrances/grey-vetiver-by-tom-ford.26131217",
   "https://www.fragrancex.com/products/tom-ford/tom-ford-grey-vetiver-cologne",
   "https://www.cosmetize.com/products/tom-ford-grey-vetiver-eau-de-parfum-spray"
  ]
 },
 {
  "nombre": "Neroli Portofino",
  "marca": "Tom Ford",
  "clave": "neroli portofino tom ford",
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Mirto",
    "normalizado": "mirto",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Pitosporo",
    "normalizado": "pitosporo",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Angélica",
    "normalizado": "angelica",
    "nivel": "FONDO",
    "orden": 13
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
  "resumen": "Una colonia lujosa con cítricos italianos y hierbas mediterráneas sobre un corazón de azahar y neroli. El fondo de ambreta y ámbar es ligero y limpio. Pensada para el verano y para el día.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/neroli-portofino/composition",
   "https://www.fragrancenet.com/fragrances/tom-ford/tom-ford-neroli-portofino/eau-de-parfum",
   "https://www.fragrancex.com/products/tom-ford/neroli-portofino-cologne"
  ]
 },
 {
  "nombre": "Costa Azzurra",
  "marca": "Tom Ford",
  "clave": "costa azzurra tom ford",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Madera flotante",
    "normalizado": "madera flotante",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Algas",
    "normalizado": "algas",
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
    "nombre": "Apio",
    "normalizado": "apio",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Mirto",
    "normalizado": "mirto",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Roble",
    "normalizado": "roble",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Lentisco",
    "normalizado": "lentisco",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 17
   }
  ],
  "familias": [
   "marino",
   "amaderado",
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
  "resumen": "Evoca una costa rocosa: madera de deriva, algas y un toque salado, con cítricos y hierbas aromáticas. Se asienta en vetiver, roble e incienso, más seco y amaderado que un acuático clásico. Muy adecuado para el verano y el día.",
  "fuentes": [
   "https://basenotes.com/fragrances/costa-azzurra-by-tom-ford.26142951",
   "https://www.maxaroma.com/fragrance/unisex/tom-ford-costa-azzurra-edp/pid/30455/4",
   "https://www.fragrancenet.com/fragrances/tom-ford/tom-ford-costa-azzurra/eau-de-parfum"
  ]
 },
 {
  "nombre": "Beau de Jour",
  "marca": "Tom Ford",
  "clave": "beau de jour tom ford",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un fougère clásico de barbería con mucha lavanda y hierbas como romero, menta y albahaca. El musgo de roble, el pachulí y el ámbar le dan un fondo serio y masculino. Muy elegante para el trabajo y el día.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/beau-de-jour/composition",
   "https://www.fragrancefragrance.com/fragrances/tom-ford-beau-de-jour-eau-de-parfum",
   "https://www.michael84.co.uk/tom-ford-beau-de-jour-eau-de-parfum-review/"
  ]
 },
 {
  "nombre": "Ébène Fumé",
  "marca": "Tom Ford",
  "clave": "ebene fume tom ford",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Palo santo",
    "normalizado": "palo santo",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Cade",
    "normalizado": "cade",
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
    "nombre": "Papiro",
    "normalizado": "papiro",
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
    "nombre": "Ébano",
    "normalizado": "ebano",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   "amaderado",
   "resinoso",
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
  "resumen": "Un amaderado ahumado de palo santo y maderas oscuras, con pimienta y un toque verde de violeta. El cade y el labdanum aportan humo y resina, y la rosa asoma con discreción. Introspectivo e intenso, para tardes y noches frías.",
  "fuentes": [
   "https://www.tomfordbeauty.com/products/ebene-fume-eau-de-parfum",
   "https://www.fragrancenet.com/fragrances/tom-ford/tom-ford-ebene-fume/eau-de-parfum",
   "https://basenotes.com/fragrances/ebene-fume-by-tom-ford.26180121"
  ]
 },
 {
  "nombre": "Tobacco Oud",
  "marca": "Tom Ford",
  "clave": "tobacco oud tom ford",
  "concentracion": "EDP",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Whisky",
    "normalizado": "whisky",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Notas especiadas",
    "normalizado": "notas especiadas",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "tabaco",
   "amaderado",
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
  "resumen": "Abre con un toque licoroso de whisky y pasa a especias cálidas como canela y cilantro. El fondo de tabaco, oud, incienso y benjuí es denso, oscuro y muy duradero. Una fragancia de invierno y de noche.",
  "fuentes": [
   "https://www.fragrancenet.com/fragrances/tom-ford/tom-ford-tobacco-oud/eau-de-parfum",
   "https://basenotes.com/fragrances/tobacco-oud-by-tom-ford.26139776",
   "https://www.olfastory.com/en/perfume/tom-ford-tobacco-oud"
  ]
 },
 {
  "nombre": "Lost Cherry",
  "marca": "Tom Ford",
  "clave": "lost cherry tom ford",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Licor",
    "normalizado": "licor",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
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
    "nombre": "Cereza",
    "normalizado": "cereza",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Bálsamo de Perú",
    "normalizado": "balsamo de peru",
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
   "afrutado",
   "gourmand",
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
  "resumen": "Cereza negra y licor de cereza con almendra amarga, como un bombón de guinda. La rosa y el jazmín suavizan el corazón y el fondo de bálsamo de Perú y tonka lo hace cálido y goloso. Para noches frías y ocasiones especiales.",
  "fuentes": [
   "https://basenotes.com/fragrances/lost-cherry-by-tom-ford.26157249",
   "https://www.olfastory.com/en/perfume/lost-cherry/composition",
   "https://www.jomashop.com/tom-ford-lost-cherry-eau-de-parfum-1-7oz-888066082341.html"
  ]
 },
 {
  "nombre": "Replica Beach Walk",
  "marca": "Maison Margiela",
  "clave": "replica beach walk maison margiela",
  "concentracion": "EDT",
  "anio": 2012,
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "almizclado",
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
  "resumen": "Recrea un paseo por la playa con piel bronceada: cítricos y pimienta rosa sobre ylang-ylang, heliotropo y leche de coco. El fondo de almizcles blancos y cedro es limpio y suave. Muy veraniego y para el día.",
  "fuentes": [
   "https://www.maisonmargiela-fragrances.us/fragrances/replica-eau-de-toilette/replica-beach-walk/MM003.html",
   "https://www.sephora.com/product/replica-beach-walk-P385358",
   "https://www.nordstrom.com/s/maison-margiela-replica-beach-walk-eau-de-toilette-fragrance/4134881"
  ]
 },
 {
  "nombre": "Replica Autumn Vibes",
  "marca": "Maison Margiela",
  "clave": "replica autumn vibes maison margiela",
  "concentracion": "EDT",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Semilla de zanahoria",
    "normalizado": "semilla de zanahoria",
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
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "especiado",
   "verde",
   "resinoso"
  ],
  "estaciones": [
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Evoca un paseo por el bosque en otoño, con especias suaves como cardamomo, cilantro y pimienta rosa. La zanahoria y el olíbano dan un matiz terroso, y el fondo de cedro, musgo y abeto huele a hojas y madera húmeda. Ideal para días de otoño.",
  "fuentes": [
   "https://www.maisonmargiela.com/en-us/replica-autumn-vibes-eau-de-toilette-S33YX0128SV0049961.html",
   "https://basenotes.com/fragrances/autumn-vibes-by-martin-margiela.26163981",
   "https://www.decantx.com/products/maison-margiela-replica-autumn-vibes-eau-de-toilette-unisex"
  ]
 },
 {
  "nombre": "Dior Homme",
  "marca": "Dior",
  "clave": "dior homme dior",
  "concentracion": "PARFUM",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "atalcado",
   "cuero",
   "amaderado",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La versión más oscura de Dior Homme: el iris empolvado se envuelve en cuero y una rosa discreta. El fondo de sándalo, cedro y un poco de oud lo hace profundo y aterciopelado. Elegante para noches frías y ocasiones formales.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/dior-homme-parfum-2014",
   "https://www.olfastory.com/en/perfume/dior-homme-parfum",
   "https://thesillagebygb.com/homme-le-parfum/"
  ]
 },
 {
  "nombre": "Dior Homme Cologne",
  "marca": "Dior",
  "clave": "dior homme cologne dior",
  "concentracion": "EDC",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Flor de pomelo",
    "normalizado": "flor de pomelo",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Una colonia muy sencilla: bergamota chispeante, flor de pomelo y un fondo de almizcle blanco jabonoso. Resulta limpia y transparente, casi como recién salido de la ducha. Pensada para el calor y para el día.",
  "fuentes": [
   "https://www.osmoz.com/perfumes/dior/6981/dior-homme-cologne-2013",
   "https://www.parfumo.com/Perfumes/Dior/Dior_Homme_Cologne_2013",
   "https://www.decantx.com/products/dior-homme-cologne-cologne-for-men"
  ]
 },
 {
  "nombre": "Higher",
  "marca": "Dior",
  "clave": "higher dior",
  "concentracion": "EDT",
  "anio": 2001,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
  "resumen": "Fresco y deportivo, con cítricos, albahaca y pera al principio. El ciprés y el romero aportan un toque verde y el fondo de almizcle y maderas es ligero. Un perfume desenfadado para días de calor.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/higher/composition",
   "https://jack-giftscosmetica.com/products/dior-higher-eau-de-toilette",
   "https://www.jomashop.com/dior-mens-higher-edt-3-4-oz-tester-fragrances-3348900795716.html"
  ]
 },
 {
  "nombre": "Antaeus",
  "marca": "Chanel",
  "clave": "antaeus chanel",
  "concentracion": "EDT",
  "anio": 1981,
  "notas": [
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Mirto",
    "normalizado": "mirto",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Tomillo",
    "normalizado": "tomillo",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Castóreo",
    "normalizado": "castoreo",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "chipre",
   "cuero",
   "aromatico",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE",
   "DIA"
  ],
  "resumen": "Un chipre de cuero de los ochenta, con hierbas y cítricos que dan paso a rosa y jazmín. El fondo animal de castóreo, labdanum y pachulí lo hace muy masculino y de carácter. Para quien busca un clásico intenso en tiempo frío.",
  "fuentes": [
   "https://basenotes.com/fragrances/antaeus-by-chanel.26120105",
   "https://en.wikipedia.org/wiki/Antaeus_(perfume)",
   "https://www.olfastory.com/en/perfume/antaeus/composition"
  ]
 },
 {
  "nombre": "Héritage",
  "marca": "Guerlain",
  "clave": "heritage guerlain",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "aromatico",
   "especiado",
   "amaderado",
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
  "resumen": "Una lavanda clásica a la francesa con cítricos, matizada por cilantro y pimienta. El fondo de pachulí, sándalo y ámbar es cálido y algo resinoso, de estilo tradicional. Encaja en el otoño e invierno, tanto de día como de noche.",
  "fuentes": [
   "https://basenotes.com/fragrances/heritage-eau-de-toilette-by-guerlain.26120772",
   "https://www.olfastory.com/en/perfume/guerlain-heritage-eau-de-toilette/composition",
   "https://www.parfumo.net/Parfums/Guerlain/Heritage_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Y Eau Fraîche",
  "marca": "Yves Saint Laurent",
  "clave": "y eau fraiche yves saint laurent",
  "concentracion": "EDT",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "fresco",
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
  "resumen": "Versión helada de Y, con limón, jengibre y menta muy refrescantes. La lavanda y el enebro dan un corazón aromático y el fondo de cedro e incienso queda seco y discreto. Para días calurosos y uso deportivo.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/y-eau-fraiche",
   "https://www.decantx.com/products/yves-saint-laurent-y-eau-fraiche-eau-de-toilette-for-men",
   "https://labelleperfumes.com/products/y-by-ysl-eau-fraiche-3-4-oz-for-men"
  ]
 },
 {
  "nombre": "Terre d'Hermès Eau Givrée",
  "marca": "Hermès",
  "clave": "terre d'hermes eau givree hermes",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Cidra",
    "normalizado": "cidra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Notas minerales",
    "normalizado": "notas minerales",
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
   "citrico",
   "mineral",
   "amaderado",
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
  "resumen": "Lleva el fondo mineral y amaderado de Terre d'Hermès hacia algo más frío, con cidra ácida, enebro y pimienta timut. Resulta chispeante y seco a la vez. Muy apropiado para el día en primavera y verano.",
  "fuentes": [
   "https://basenotes.com/fragrances/terre-dhermes-eau-givree-by-hermes.26186940",
   "https://www.parfumo.com/Perfumes/Hermes/terre-d-hermes-eau-givree",
   "https://www.olfastory.com/en/perfume/terre-dhermes-eau-givree/composition"
  ]
 },
 {
  "nombre": "Gentleman",
  "marca": "Givenchy",
  "clave": "gentleman givenchy",
  "concentracion": "EDT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "atalcado",
   "amaderado",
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
  "resumen": "Un amaderado floral donde el iris empolvado y la pera jugosa se apoyan en pachulí. La vainilla negra y un toque de cuero suavizan el fondo. Pulido y versátil, sirve para la oficina y para salir.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/gentleman-givenchy-0",
   "https://www.parfumo.com/Perfumes/Givenchy/Gentleman_Givenchy_Eau_de_Toilette",
   "https://perfume-boutique.net/products/gentleman-by-givenchy-eau-de-toilette"
  ]
 },
 {
  "nombre": "Born in Roma Uomo Green Stravaganza",
  "marca": "Valentino",
  "clave": "born in roma uomo green stravaganza valentino",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "citrico",
   "aromatico",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Variación fresca del Born in Roma Uomo, con bergamota y mandarina verde sobre un corazón de café ligero. El vetiver y las maderas le dan un fondo seco y terroso. Funciona bien de día en primavera y verano.",
  "fuentes": [
   "https://www.valentino-beauty.us/fragrances/fragrances-men/fragrances-men-green-stravaganza/born-in-roma-uomo-green-strav",
   "https://www.venbafragrance.com/products/valentino-uomo-born-in-roma-green-stravaganza-edt",
   "https://ifragranceofficial.com/uomo-born-in-roma-green-stravaganza-review/"
  ]
 },
 {
  "nombre": "Black Opium Over Red",
  "marca": "Yves Saint Laurent",
  "clave": "black opium over red yves saint laurent",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Té",
    "normalizado": "te",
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
    "nombre": "Café",
    "normalizado": "cafe",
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
   "afrutado",
   "dulce",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Añade cereza jugosa al café y la vainilla de Black Opium. El jazmín, el azahar y un toque de té negro equilibran el dulzor. Es un gourmand afrutado para noches de otoño e invierno.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Yves_Saint_Laurent/black-opium-eau-de-parfum-over-red",
   "https://www.olfastory.com/en/perfume/black-opium-over-red",
   "https://nstperfume.com/2023/12/12/yves-saint-laurent-black-opium-over-red-new-fragrance/"
  ]
 },
 {
  "nombre": "Mon Paris",
  "marca": "Yves Saint Laurent",
  "clave": "mon paris yves saint laurent",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Datura",
    "normalizado": "datura",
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
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "afrutado",
   "floral",
   "chipre",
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
  "resumen": "Un chipre afrutado moderno con fresa, frambuesa y pera sobre un ramo de peonía y jazmín. El pachulí y los almizcles blancos dan un fondo limpio y algo sensual. Romántico y versátil, sirve de día y de noche.",
  "fuentes": [
   "https://www.yslbeautyth.com/en_TH/fragrance/fragrance-for-her/mon-paris/mon-paris-eau-de-parfum/WW-41800YSL.html",
   "https://www.fragrancenet.com/perfume/yves-saint-laurent/mon-paris-ysl/eau-de-parfum",
   "https://www.fragrancex.com/products/yves-saint-laurent/mon-paris-perfume"
  ]
 },
 {
  "nombre": "Opium",
  "marca": "Yves Saint Laurent",
  "clave": "opium yves saint laurent",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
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
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "oriental",
   "especiado",
   "resinoso",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un oriental especiado clásico: cítricos al inicio, un corazón de mirra y jazmín y un fondo resinoso de opopónaco, ámbar y vainilla. Es denso, cálido y opulento. Para noches de invierno y ocasiones especiales.",
  "fuentes": [
   "https://www.yslbeautyus.com/shop-all-ysl-beauty-products/opium-eau-de-parfum-spray/231YSL.html",
   "https://reblscents.com/products/ysl-opium-edp"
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
