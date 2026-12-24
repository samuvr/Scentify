-- Catalogo precargado: lote-035 (45 fichas).
-- Generado con `npm run catalogo -- lote-035` a partir de datos/catalogo/lote-035.json.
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
  "nombre": "Aire Sutileza",
  "marca": "Loewe",
  "clave": "aire sutileza loewe",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Grosella roja",
    "normalizado": "grosella roja",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
   "afrutado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La cara más delicada de Aire: pera y grosella roja muy limpias sobre un ramo de muguete y magnolia. El fondo de almizcle y sándalo es suave y apenas pesa. Discreto y luminoso, de diario.",
  "fuentes": [
   "https://www.scento.com/es/perfumes/aire-sutileza-loewe",
   "https://www.primor.eu/es_es/loewe-aire-sutileza-edt-111918.html",
   "https://www.notino.co.uk/-/pd/LOW00974"
  ]
 },
 {
  "nombre": "Solo Ella",
  "marca": "Loewe",
  "clave": "solo ella loewe",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Té verde",
    "normalizado": "te verde",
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
    "nombre": "Maderas blancas",
    "normalizado": "maderas blancas",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "afrutado",
   "floral",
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
  "resumen": "Fruta jugosa y flores blancas con un toque de té verde que las refresca. Al secar se vuelve más cálido, con ámbar y maderas claras. Femenino, alegre y fácil de llevar casi todo el año.",
  "fuentes": [
   "https://www.scento.com/es/perfumes/solo-loewe-ella-loewe",
   "https://www.selfridges.com/AU/en/cat/loewe-solo-ella-eau-de-parfum-50ml_R03839313/",
   "https://nstperfume.com/2018/09/06/solo-loewe-ella-new-fragrance/"
  ]
 },
 {
  "nombre": "Solo Cedro",
  "marca": "Loewe",
  "clave": "solo cedro loewe",
  "concentracion": "EDT",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "amaderado",
   "fresco-especiado",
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
  "resumen": "Versión amaderada de Solo Loewe, con el cedro como protagonista claro. Mandarina y pimienta rosa le dan chispa al principio y el benjuí redondea el final. Elegante sin llamar la atención, muy apto para la oficina.",
  "fuentes": [
   "https://www.primor.eu/es_es/loewe-solo-loewe-cedro-edt-112452.html",
   "https://nstperfume.com/2015/03/22/loewe-solo-loewe-cedro-new-fragrance/",
   "https://www.notino.co.uk/-/pd/LOW01002"
  ]
 },
 {
  "nombre": "Loewe 7 Anónimo",
  "marca": "Loewe",
  "clave": "loewe 7 anonimo loewe",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
   "especiado",
   "resinoso",
   "amaderado",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Lectura más densa y oscura de Loewe 7. El incienso manda desde el primer momento, apoyado en cuero, benjuí y vetiver. Seco, serio y con presencia, pide frío y noche.",
  "fuentes": [
   "https://bloomingdales.ae/loewe-perfumes-7-anonimo-eau-de-parfum-216519960.html",
   "https://www.loewe.com/eur/en/men/fragrances/loewe-7-anonimo-edp-50ml/P000011X21-0000.html",
   "https://nstperfume.com/2016/01/26/loewe-7-anonimo-new-fragrance"
  ]
 },
 {
  "nombre": "Solo Esencial",
  "marca": "Loewe",
  "clave": "solo esencial loewe",
  "concentracion": "EDT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Mate",
    "normalizado": "mate",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "aromatico",
   "citrico",
   "fresco-especiado",
   "fougere"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "El Solo más veraniego: lima, menta y lavanda sobre un corazón de hierbas mediterráneas. Las especias y un fondo ligero de gaiac y tonka evitan que se quede en simple colonia. Fresco y masculino para el día.",
  "fuentes": [
   "https://nstperfume.com/2017/03/02/solo-loewe-esencial-new-fragrance/",
   "https://www.parfumo.com/Perfumes/Loewe/Solo_Loewe_Esencial",
   "https://www.libertylondon.com/uk/solo-esencial-eau-de-toilette-50ml-000742837.html"
  ]
 },
 {
  "nombre": "Earth",
  "marca": "Loewe",
  "clave": "earth loewe",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Trufa",
    "normalizado": "trufa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "almizclado",
   "ambar",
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
  "resumen": "Combinación poco habitual de trufa terrosa y pera, suavizada por violeta y mimosa. El resultado es floral y almizclado, con un punto de tierra húmeda. Unisex y con personalidad sin resultar difícil.",
  "fuentes": [
   "https://nstperfume.com/2022/08/12/loewe-earth-new-fragrance",
   "https://www.loewe.com/eur/en/women/fragrance/loewe-earth-eau-de-parfum-50-ml/P000011X68-6100.html",
   "https://www.libertylondon.com/uk/earth-eau-de-parfum-50ml-000770756.html"
  ]
 },
 {
  "nombre": "Aire Anthesis",
  "marca": "Loewe",
  "clave": "aire anthesis loewe",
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
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "verde",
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
  "resumen": "Aire con más cuerpo: el ruibarbo y el gálbano ponen acidez verde a una pera jugosa. La peonía domina el corazón y el sándalo deja un final cremoso. Fresco, pero con más fondo que el EDT.",
  "fuentes": [
   "https://nstperfume.com/2023/03/13/loewe-aire-anthesis-new-fragrance",
   "https://www.net-a-porter.com/en-gb/shop/product/loewe-perfumes/beauty/51-100ml/eau-de-parfum-aire-anthesis-100ml/1647597"
  ]
 },
 {
  "nombre": "Paula's Ibiza",
  "marca": "Loewe",
  "clave": "paula's ibiza loewe",
  "concentracion": "EDT",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Agua de coco",
    "normalizado": "agua de coco",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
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
    "nombre": "Madera flotante",
    "normalizado": "madera flotante",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "marino",
   "fresco"
  ],
  "estaciones": [
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Playa y verano en un frasco: agua de coco, frangipani y madera arrastrada por el mar. La vainilla y el pachulí le dan calidez sin volverlo un bronceador. Unisex, festivo y hecho para el calor.",
  "fuentes": [
   "https://www.walmart.com/ip/Loewe-Paulas-Ibiza-Eau-De-Toilette-Spray-50ml-1-7oz/946580520",
   "https://www.libertylondon.com/uk/paulas-ibiza-eau-de-toilette-100ml-000770759.html",
   "https://www.harrods.com/en-gb/p/loewe-x-paulas-ibiza-eau-de-toilette-100ml-000000000007254441"
  ]
 },
 {
  "nombre": "Solo Vulcan",
  "marca": "Loewe",
  "clave": "solo vulcan loewe",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Tomillo",
    "normalizado": "tomillo",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
   "aromatico",
   "amaderado",
   "resinoso",
   "calido-especiado"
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
  "resumen": "Masculino aromático que arranca con tomillo y lavanda secos, casi de monte. El azahar aporta luz y el labdanum con vetiver deja un fondo cálido y resinoso. Más intenso que el resto de la línea Solo.",
  "fuentes": [
   "https://www.notino.co.uk/loewe/solo-vulcan-eau-de-parfum-for-men/p-16227588/",
   "https://www.primor.eu/es_es/loewe-solo-vulcan-eau-de-parfum-112577.html",
   "https://www.parfumo.com/Perfumes/Loewe/solo-vulcan"
  ]
 },
 {
  "nombre": "Solo Mercurio",
  "marca": "Loewe",
  "clave": "solo mercurio loewe",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Hoja de higuera",
    "normalizado": "hoja de higuera",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Regaliz",
    "normalizado": "regaliz",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
   "tabaco",
   "dulce",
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
  "resumen": "Tabaco con miel envuelto en ámbar, con un arranque verde de higuera y lavanda que lo aligera. El regaliz añade un matiz oscuro y goloso. Cálido y seductor, para las noches frescas.",
  "fuentes": [
   "https://www.perfume.com/loewe/solo-loewe-mercurio/men-cologne",
   "https://nstperfume.com/2020/03/02/solo-loewe-mercurio-new-fragrance",
   "https://perfumesloewe.com/int/en_CA/men/loewe-solo/loewe-solo-mercurio-REBSoloMercurio.html"
  ]
 },
 {
  "nombre": "Oh! The Origin",
  "marca": "Tous",
  "clave": "oh! the origin tous",
  "concentracion": "EDP",
  "anio": 2018,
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "atalcado",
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
  "resumen": "Iris empolvado con una salida de grosella y mandarina que lo hace más juvenil. La vainilla y la tonka suavizan el fondo sin llegar a lo empalagoso. Femenino, pulido y versátil.",
  "fuentes": [
   "https://www.primor.eu/es_es/tous-oh-the-origin-edp-111785.html",
   "https://www.druni.es/oh-the-origin-eau-parfum-mujer-tous",
   "https://www.perfumesdupes.com/perfume/tous/oh-the-origin-tous-for-women"
  ]
 },
 {
  "nombre": "Touch",
  "marca": "Tous",
  "clave": "touch tous",
  "concentracion": "EDT",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Loto",
    "normalizado": "loto",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Tiaré",
    "normalizado": "tiare",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "dulce",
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
  "resumen": "Flores blancas y acuáticas que terminan en un fondo goloso de almendra, miel y frambuesa. Es dulce pero ligero, con un aire cariñoso muy de la casa.",
  "fuentes": [
   "https://www.druni.es/touch-tous-eau-toilette-mujer",
   "https://goldapple.ae/82250800001-touch",
   "https://makeup.uk/product/769122/"
  ]
 },
 {
  "nombre": "LoveMe The Emerald Elixir",
  "marca": "Tous",
  "clave": "loveme the emerald elixir tous",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Madreselva",
    "normalizado": "madreselva",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
   "afrutado",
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
   "NOCHE"
  ],
  "resumen": "Variante intensa de LoveMe que abre con néctar de pera y cítricos. Madreselva y jazmín dan paso a una vainilla acaramelada con pachulí. Dulce, envolvente y más pensada para salir que para diario.",
  "fuentes": [
   "https://www.druni.es/loveme-emerald-elixir-tous-eau-parfum",
   "https://tous.com/us-en/loveme-the-emerald-elixir-50ml-perfume/p/397711161",
   "https://www.parfumo.com/Perfumes/Tous/loveme-the-emerald-elixir"
  ]
 },
 {
  "nombre": "Bambú",
  "marca": "Adolfo Domínguez",
  "clave": "bambu adolfo dominguez",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Bambú",
    "normalizado": "bambu",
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
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
    "nivel": "SALIDA",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 6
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
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Clásico masculino de la casa que une el frescor verde del bambú con especias secas. Pachulí y un toque de cuero le dan un final sobrio. Natural y cómodo, muy de diario.",
  "fuentes": [
   "https://www.druni.es/bambu-adolfo-dominguez-toilette-hombre",
   "https://www.elpalaciodehierro.com/adolfo-dominguez-perfume-bambu-eau-toilette-120-ml-hombre-17624926.html"
  ]
 },
 {
  "nombre": "Agua Fresca Citrus Cedro",
  "marca": "Adolfo Domínguez",
  "clave": "agua fresca citrus cedro adolfo dominguez",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
   "amaderado",
   "fresco-especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Agua Fresca llevada hacia el pomelo y la verbena, con jengibre que pica un poco. El cedro la sostiene y la hace más seca que la original. Limpia, refrescante y sin complicaciones para el calor.",
  "fuentes": [
   "https://www.adolfodominguez.com/en-es/agua-fresca-citrus-cedro-120-ml-171140000081.html",
   "https://www.druni.es/agua-fresca-citrus-cedro-adolfo-dominguez-eau-toilette-hombre",
   "https://www.nutritienda.com/es/agua-fresca-citrus-cedro-edt"
  ]
 },
 {
  "nombre": "Nude Musk",
  "marca": "Adolfo Domínguez",
  "clave": "nude musk adolfo dominguez",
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
    "nombre": "Tagete",
    "normalizado": "tagete",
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
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 10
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
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Almizcle limpio y pegado a la piel, con albaricoque y flores blancas que le dan ternura. Los cítricos del inicio duran poco y queda un rastro suave. Íntimo y muy cómodo a diario.",
  "fuentes": [
   "https://simple.ripley.cl/set-perfume-adolfo-dominguez-nude-musk-mujer-edp-120-ml-megaspritzer-10-ml-locion-75-ml-2000397",
   "https://www.ferwer.com/nude-musk-eau-de-parfum-for-women"
  ]
 },
 {
  "nombre": "ADN Sándalo Sacro",
  "marca": "Adolfo Domínguez",
  "clave": "adn sandalo sacro adolfo dominguez",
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
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Eucalipto",
    "normalizado": "eucalipto",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Té negro",
    "normalizado": "te negro",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "calido-especiado",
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
  "resumen": "Sándalo cremoso con cardamomo y té negro, dentro de la colección unisex ADN. El higo aporta jugosidad y la tonka endulza el final. Cálido y actual, con un aire meditativo.",
  "fuentes": [
   "https://www.primor.eu/es_es/adolfo-dominguez-adn-sandalo-sacro-eau-de-parfum-126105.html",
   "https://www.marie-claire.es/?p=607422",
   "https://www.elcorteingles.es/contenidos/belleza/perfumes-otono-2025/"
  ]
 },
 {
  "nombre": "ADN Neroli Ecstasy",
  "marca": "Adolfo Domínguez",
  "clave": "adn neroli ecstasy adolfo dominguez",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "floral",
   "citrico",
   "dulce",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Neroli y azahar solares, con pera y cítricos que los vuelven jugosos. La vainilla del fondo los convierte en algo más sensual que una colonia. Luminoso y mediterráneo.",
  "fuentes": [
   "https://www.primor.eu/es_es/adolfo-dominguez-adn-neroli-ecstasy-eau-parfum-125867.html",
   "https://www.primor.eu/es_es/adolfo-dominguez-estuche-adn-neroli-ecstasy-eau-de-parfum-132719.html"
  ]
 },
 {
  "nombre": "The Secret",
  "marca": "Antonio Banderas",
  "clave": "the secret antonio banderas",
  "concentracion": "EDT",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "calido-especiado",
   "dulce",
   "cuero",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oriental especiado con canela y menta en contraste. El cuero y la tonka dejan un rastro dulce y cálido. Pensado para salir, con un precio muy contenido.",
  "fuentes": [
   "https://www.alimarket.es/nonfood/noticia_amp/47789/puig-amplia-las-fragancias-de-antonio-banderas-con--the-secret-",
   "https://nstperfume.com/2010/05/14/antonio-banderas-the-secret-new-fragrance/",
   "https://www.parfumo.com/Perfumes/Banderas/The_Secret_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Her Secret",
  "marca": "Antonio Banderas",
  "clave": "her secret antonio banderas",
  "concentracion": "EDT",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
  "resumen": "Pareja femenina de The Secret: fresa silvestre y azahar sobre flores blancas. La vainilla y el benjuí le dan un fondo tibio y goloso. Coqueto y sencillo de llevar.",
  "fuentes": [
   "https://www.tendance-parfums.com/es/marque/antonio-banderas",
   "https://www.mercadolibre.com.ar/blog/tr/perfumes-antonio-banderas"
  ]
 },
 {
  "nombre": "Her Secret Desire",
  "marca": "Antonio Banderas",
  "clave": "her secret desire antonio banderas",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Abeto",
    "normalizado": "abeto",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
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
  "resumen": "Frambuesa madura con un corazón de iris y jazmín que le quita azúcar. El fondo de vainilla y sándalo es cremoso y agradable. Femenino y con un punto nocturno.",
  "fuentes": [
   "https://www.primor.eu/es_es/antonio-banderas-her-secret-desire-eau-de-toilette-111483.html",
   "https://www.tendance-parfums.com/es/her-secret-desire-eau-de-toilette-antonio-banderas.html"
  ]
 },
 {
  "nombre": "Queen of Seduction",
  "marca": "Antonio Banderas",
  "clave": "queen of seduction antonio banderas",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Floral afrutado con una brisa marina que refresca la frambuesa. Peonía y pimienta rosa animan el corazón, y el ante lo deja suave al tacto. Alegre y desenfadado.",
  "fuentes": [
   "https://www.primor.eu/es_es/antonio-banderas-queen-of-seduction-eau-de-toilette-122212.html",
   "https://nstperfume.com/2016/03/21/antonio-banderas-queen-of-seduction-new-fragrance/"
  ]
 },
 {
  "nombre": "King of Seduction Absolute",
  "marca": "Antonio Banderas",
  "clave": "king of seduction absolute antonio banderas",
  "concentracion": "EDT",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Almendra verde",
    "normalizado": "almendra verde",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "fresco-especiado",
   "amaderado",
   "cuero",
   "marino"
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
  "resumen": "King of Seduction en tono más maduro: pomelo y almendra verde sobre lavanda y brisa de mar. El cuero y el vetiver secan el final. Fresco con algo de carácter, útil de día y de noche.",
  "fuentes": [
   "https://www.farmacity.com/eau-de-toilette-antonio-banderas-king-of-seduction-absolute-x-200-ml/p",
   "https://simple.ripley.cl/perfume-antonio-banderas-king-of-seduction-absolute-hombre-edt-200-ml-2000358380616p",
   "https://www.alimarket.es/nonfood/noticia_amp/168555/puig-amplia-la-oferta-de-fragancias-de--antonio-banderas-"
  ]
 },
 {
  "nombre": "The Icon",
  "marca": "Antonio Banderas",
  "clave": "the icon antonio banderas",
  "concentracion": "EDT",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "fresco-especiado",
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
  "resumen": "Fresco especiado de estilo muy actual, con pomelo y pimienta negra al frente. Lavanda y salvia le dan limpieza, y las maderas con tonka alargan el fondo. Un todoterreno económico.",
  "fuentes": [
   "https://www.farmatodo.com.co/producto/226500198-perfume-banderas-the-icon-frasco-x-50-ml",
   "https://www.notino.fr/antonio-banderas/the-icon-eau-de-toilette-pour-homme/p-16086239/",
   "https://www.nutritienda.com/es/antonio-banderas/the-icon-edt-100-ml"
  ]
 },
 {
  "nombre": "Power of Seduction",
  "marca": "Antonio Banderas",
  "clave": "power of seduction antonio banderas",
  "concentracion": "EDT",
  "anio": 2018,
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Abrótano",
    "normalizado": "abrotano",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "fougere",
   "aromatico",
   "afrutado",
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
  "resumen": "Fougère moderno con manzana jugosa y lavanda de barbería. El ámbar y la tonka ponen un dulzor moderado en el fondo. Limpio, juvenil y con vocación de gustar a todos.",
  "fuentes": [
   "https://simple.ripley.cl/power-of-seduction-edt-200ml-mpm10000055777",
   "https://www.primor.eu/es_es/antonio-banderas-power-of-seduction-edt-111508.html",
   "https://www.parfumo.com/Parfums/Banderas/Power_of_Seduction"
  ]
 },
 {
  "nombre": "Halloween Man",
  "marca": "Jesús del Pozo",
  "clave": "halloween man jesus del pozo",
  "concentracion": "EDT",
  "anio": 2012,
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Martini",
    "normalizado": "martini",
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
    "nombre": "Flor de jengibre",
    "normalizado": "flor de jengibre",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "calido-especiado",
   "aromatico",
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
  "resumen": "Versión masculina de Halloween, con una salida verde y algo alcohólica de violeta y martini. La canela y la lavanda llevan a un fondo dulce de vainilla y cuero. Para noches de otoño e invierno.",
  "fuentes": [
   "https://simple.ripley.cl/halloween-man-edt-125ml-mpm00080410822",
   "https://en.parfumdreams.de/Halloween/Mens-fragrances/Man/Eau-de-Toilette-Spray/index_96246.aspx",
   "https://www.notino.co.uk/jesus-del-pozo/halloween-man-eau-de-toilette-for-men/"
  ]
 },
 {
  "nombre": "Halloween Man X",
  "marca": "Jesús del Pozo",
  "clave": "halloween man x jesus del pozo",
  "concentracion": "EDT",
  "anio": 2019,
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
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Whisky",
    "normalizado": "whisky",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Notas minerales",
    "normalizado": "notas minerales",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "calido-especiado",
   "ambar",
   "dulce",
   "fougere"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El Halloween masculino más nocturno: café y whisky con canela y cuero. La lavanda del inicio lo mantiene dentro del fougère, y la tonka con ámbar lo hace dulce y pegajoso. Buena opción de fiesta con frío.",
  "fuentes": [
   "https://www.druni.es/halloween-man-x-eau-toilette-hombre",
   "https://www.primor.eu/es_es/halloween-halloween-man-x-edt-54030.html",
   "https://www.perfumesclub.co.uk/en/jesus-del-pozo/halloween-man-x-eau-de-toilette-spray/p_06031/"
  ]
 },
 {
  "nombre": "Halloween Man Hero",
  "marca": "Jesús del Pozo",
  "clave": "halloween man hero jesus del pozo",
  "concentracion": "EDT",
  "anio": 2021,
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "marino",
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
  "resumen": "Aromático acuático con manzana helada, jengibre y cítricos. El corazón marino con salvia lo hace muy refrescante, y el cashmeran le da algo de cuerpo. El Halloween de hombre para el buen tiempo.",
  "fuentes": [
   "https://www.druni.es/man-hero-halloween-eau-toilette-hombre",
   "https://www.paris.cl/perfume-hombre-jdp-halloween-man-hero-edt-125-ml-MKWW8KIEP8.html",
   "https://simple.ripley.cl/halloween-man-hero-edt-125ml-mpm10001587414"
  ]
 },
 {
  "nombre": "Gotas de Color",
  "marca": "Agatha Ruiz de la Prada",
  "clave": "gotas de color agatha ruiz de la prada",
  "concentracion": "EDT",
  "anio": null,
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
    "nombre": "Verbena",
    "normalizado": "verbena",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "citrico",
   "afrutado",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Colonia alegre y colorida, con naranja, manzana y melocotón muy a la vista. Rosa y jazmín la suavizan, y el jengibre le da una pizca de gracia. Joven, sencilla y para usar sin medida.",
  "fuentes": [
   "https://www.farmatodo.com.co/producto/1056242-perfume-agatha-ruiz-de",
   "https://www.farmacity.com/eau-de-toilette-gotas-de-color-x-100-ml/p",
   "https://www.falabella.com.co/falabella-co/product/3773550/Perfume-Agatha-Ruiz-de-la-Prada-Gotas-De-Color-Mujer-100-ml-ED"
  ]
 },
 {
  "nombre": "Boxing Club",
  "marca": "Scalpers",
  "clave": "boxing club scalpers",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pimienta blanca",
    "normalizado": "pimienta blanca",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "fougere",
   "fresco-especiado",
   "atalcado",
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
  "resumen": "Fougère elegante con iris empolvado y pimienta blanca. El ruibarbo le da un golpe ácido y la tonka con cachemira lo termina suave. Arreglado, pero con un lado informal.",
  "fuentes": [
   "https://www.primor.eu/es_es/scalpers-boxing-club-eau-de-parfum-estuche-de-regalo-154149.html",
   "https://simple.ripley.cl/perfume-scalpers-boxing-club-hombre-edp-125-ml-2000400005559p"
  ]
 },
 {
  "nombre": "The Club",
  "marca": "Scalpers",
  "clave": "the club scalpers",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "tabaco"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "El primero de los clubes de Scalpers mezcla pomelo con cacao amargo y tabaco. Lavanda y salvia mantienen el tono clásico, y las maderas lo cierran seco. Masculino y con buena planta.",
  "fuentes": [
   "https://www.druni.es/the-club-scalpers-eau-parfum-hombre",
   "https://www.primor.eu/es_es/scalpers-the-club-edp-112445.html"
  ]
 },
 {
  "nombre": "Yacht Club",
  "marca": "Scalpers",
  "clave": "yacht club scalpers",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "fresco-especiado",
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
  "resumen": "Maderas claras con un matiz de coco que recuerda a la cubierta de un barco al sol. Limón y especias frescas lo abren con energía. Veraniego sin ser el típico acuático.",
  "fuentes": [
   "https://www.druni.es/yacht-club-scalpers-eau-parfum-hombre",
   "https://www.delauz.es/detalle/-/producto/scalpers-yacht-club-edp-125-ml%2B-15ml/8434853004243",
   "https://makeup.uk/product/808120"
  ]
 },
 {
  "nombre": "Her & Here",
  "marca": "Scalpers",
  "clave": "her & here scalpers",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Bálsamo de Perú",
    "normalizado": "balsamo de peru",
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
   "floral",
   "afrutado",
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
  "resumen": "Ramo de azahar, jazmín y rosa con pulpa de albaricoque. La pimienta rosa le quita solemnidad y el almizcle con pachulí le da permanencia. Femenino, urbano y versátil.",
  "fuentes": [
   "https://www.druni.es/her-here-scalpers-eau-parfum-mujer",
   "https://www.primor.eu/es_es/scalpers-cofre-her-here-eau-de-parfum-112758.html",
   "https://www.paris.cl/perfume-her-and-here-edp-mujer-100-ml-scalpers-635098999.html"
  ]
 },
 {
  "nombre": "For Him",
  "marca": "Pepe Jeans",
  "clave": "for him pepe jeans",
  "concentracion": "EDT",
  "anio": 2018,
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
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "dulce",
   "afrutado",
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
  "resumen": "Piña y mandarina jugosas que se van volviendo dulces con vainilla y café. La lavanda y la nuez moscada ponen el lado masculino. Juvenil y pensado para salir sin gastar mucho.",
  "fuentes": [
   "https://www.primor.eu/es_es/pepe-jeans-for-him-edt-51839.html",
   "https://www.druni.es/pepe-jeans-for-him-pepe-jeans-eau-toilette-hombre",
   "https://luxury.tatacliq.com/pepe-jeans-london-eau-de-toilette-for-him--100-ml/p-mp000000023766698"
  ]
 },
 {
  "nombre": "Friday Edition",
  "marca": "El Ganso",
  "clave": "friday edition el ganso",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   "fougere",
   "aromatico",
   "fresco-especiado",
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
  "resumen": "Fougère con anís y cardamomo que resulta fresco y dulce a la vez. Menta y lavanda le dan un aire de barbería, y la tonka cremosa lo hace muy fácil de llevar.",
  "fuentes": [
   "https://www.druni.es/friday-el-ganso",
   "https://www.nutritienda.com/es/el-ganso/friday-edition-edt",
   "https://en.parfumdreams.de/EL-GANSO/Mens-fragrances/Friday-Edition/Eau-de-Toilette-Spray/index_120362.aspx"
  ]
 },
 {
  "nombre": "Gold Seduction",
  "marca": "Women'Secret",
  "clave": "gold seduction women'secret",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "afrutado",
   "floral",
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
  "resumen": "Frambuesa y melocotón sobre flores blancas, con cítricos que lo levantan al principio. El fondo de vainilla y pachulí sigue la línea dulce y femenina tan de moda. Muy agradecido para su precio.",
  "fuentes": [
   "https://www.primor.eu/es_es/women-s-secret-gold-seduction-estuche-51627.html",
   "https://www.fragrancenet.com/es/perfume/women-secret/womensecret-gold-seduction/eau-de-parfum",
   "https://www.drmax.cz/women-secret-gold-seduction-edp-100-ml-w"
  ]
 },
 {
  "nombre": "Intimate",
  "marca": "Women'Secret",
  "clave": "intimate women'secret",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Flor de almendro",
    "normalizado": "flor de almendro",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "floral",
   "almizclado",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Jazmín y flor de almendro muy suaves, con una chispa de pimienta rosa. El almizcle y la tonka lo dejan cerca de la piel, como ropa limpia y tibia. Tranquilo y diario.",
  "fuentes": [
   "https://www.farmacity.com/eau-de-parfum-women-secret-intimate-x-100-ml/p",
   "https://www.delauz.es/detalle/-/producto/women-secret-intimate-eau-de-parfum-200ml/8436581949230",
   "https://www.farmacialeloir.com.ar/6732-women-secret-intimate-edp"
  ]
 },
 {
  "nombre": "Don Algodón",
  "marca": "Don Algodón",
  "clave": "don algodon don algodon",
  "concentracion": "EDT",
  "anio": 1985,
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
   "floral",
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
  "resumen": "Colonia femenina de los ochenta que sigue a la venta. Cítricos limpios y un ramo blanco de muguete, jazmín y nardo sobre almizcle suave. Aseada, nostálgica y perfecta para diario.",
  "fuentes": [
   "https://www.druni.es/don-algodon-mujer-eau-de-toilette-mujer",
   "https://www.primor.eu/don-algodon/21469-mujer.html",
   "https://www.marie-claire.es/belleza/don-algodon-colonia-perfume-mujer-2026-notas-florales.html"
  ]
 },
 {
  "nombre": "Don Algodón Hombre",
  "marca": "Don Algodón",
  "clave": "don algodon hombre don algodon",
  "concentracion": "EDT",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "aromatico",
   "citrico",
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
  "resumen": "Colonia masculina de corte clásico, con limón, lavanda y menta. Nuez moscada y un hilo de tabaco le dan algo más de fondo que a una simple agua fresca. Limpia y sin pretensiones.",
  "fuentes": [
   "https://www.druni.es/don-algodon-hombre-eau-toilette-hombre",
   "https://www.druni.es/estuche-don-algodon-man-eau-toilette-hombre"
  ]
 },
 {
  "nombre": "Nº8 Atardecer Magnético",
  "marca": "Victorio & Lucchino",
  "clave": "nº8 atardecer magnetico victorio & lucchino",
  "concentracion": "EDT",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Tagete",
    "normalizado": "tagete",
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
    "nombre": "Yuzu",
    "normalizado": "yuzu",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "calido-especiado",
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
  "resumen": "Agua masculina de tono cálido, con yuzu y romero en la salida y un corazón de pimienta y cardamomo. El benjuí con sándalo la deja suave y algo dulce. Más de tarde que de mañana.",
  "fuentes": [
   "https://makeup.uk/product/752442/",
   "https://www.parfumo.com/Perfumes/Victorio__Lucchino/n-8-atardecer-magnetico"
  ]
 },
 {
  "nombre": "Nº15 Flor Oriental",
  "marca": "Victorio & Lucchino",
  "clave": "nº15 flor oriental victorio & lucchino",
  "concentracion": "EDP",
  "anio": null,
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
   }
  ],
  "familias": [
   "floral",
   "ambar",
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
  "resumen": "Floral ambarado con pera y cítricos al principio y un corazón de azahar, jazmín y orquídea. La vainilla y el sándalo mandan en el secado. Dulce, cálido y muy asequible.",
  "fuentes": [
   "https://www.druni.es/estuche-no15-victorio-lucchino-eau-parfum-mujer",
   "https://www.primor.eu/es_es/victorio-lucchino-aguas-femeninas-de-v-l-n-15-flor-oriental-eau-de-parfum-132594.html"
  ]
 },
 {
  "nombre": "Cherry Smoothie",
  "marca": "Zara",
  "clave": "cherry smoothie zara",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "gourmand",
   "afrutado",
   "dulce",
   "atalcado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Cereza y ciruela licuadas con almendra, en plan postre. El heliotropo le da un tacto empolvado y la tonka con vainilla lo hace denso. Goloso sin disimulo, mejor con frío.",
  "fuentes": [
   "https://www.zara.com/es/en/cherry-smoothie-edp-90ml--3-04-fl--oz---p20120931.html",
   "https://scentverdict.com/perfume/zara-cherry-smoothie-eau-de-parfum"
  ]
 },
 {
  "nombre": "Hypnotic Vanilla",
  "marca": "Zara",
  "clave": "hypnotic vanilla zara",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Flor de albaricoque",
    "normalizado": "flor de albaricoque",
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
    "nombre": "Dulce de leche",
    "normalizado": "dulce de leche",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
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
  "resumen": "Vainilla cálida con dulce de leche, aligerada por jazmín y flor de albaricoque. Un poco de musgo evita que sea solo azúcar. Goloso y abrigado.",
  "fuentes": [
   "https://www.zara.com/ca/en/hypnotic-vanilla-80-ml-p20110553.html",
   "https://www.zara.com/in/en/hypnotic-vanilla-edp-80ml--2-72-fl--oz---p20110553.html"
  ]
 },
 {
  "nombre": "Nude Bouquet",
  "marca": "Zara",
  "clave": "nude bouquet zara",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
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
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Peonía suave con un toque de cereza jugosa y un fondo discreto de vainilla. Sencillo, limpio y muy ponible. Buen comodín floral para el día a día.",
  "fuentes": [
   "https://www.zara.com/ie/en/nude-bouquet-30ml---1-01%C2%A0oz-p20130242.html",
   "https://www.zara.com/ca/en/nude-bouquet-edp-50-ml--1-7-fl--oz--p20130260.html",
   "https://scentverdict.com/perfume/zara-nude-bouquet-eau-de-parfum"
  ]
 },
 {
  "nombre": "Incense & Hinoki",
  "marca": "Massimo Dutti",
  "clave": "incense & hinoki massimo dutti",
  "concentracion": "EDP",
  "anio": null,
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "amaderado",
   "resinoso",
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
  "resumen": "Una fragancia unisex, sobria y minimalista. Bergamota y cardamomo la abren con frescura, el lirio de los valles la aclara y la jara le da un fondo cálido y ambarado.",
  "fuentes": [
   "https://www.massimodutti.com/ie/100ml-massimo-dutti-incense--hinoki-eau-de-parfum-l01550702"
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
