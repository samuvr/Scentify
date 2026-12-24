-- Catalogo precargado: lote-028 (33 fichas).
-- Generado con `npm run catalogo -- lote-028` a partir de datos/catalogo/lote-028.json.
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
  "nombre": "Junoon",
  "marca": "Al Haramain",
  "clave": "junoon al haramain",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Notas atalcadas",
    "normalizado": "notas atalcadas",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
   }
  ],
  "familias": [
   "floral",
   "atalcado",
   "almizclado",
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
  "resumen": "Floral atalcado de corte clásico, con rosa, jazmín e ylang-ylang desde el primer momento. El iris y el heliotropo le dan textura de polvo cosmético, y la vainilla con almizcle deja un final suave y envolvente.",
  "fuentes": [
   "https://arabicparfums.com/en/collections/todos-los-productos/products/junoon-al-haramain",
   "https://www.ferwer.com/junoon-eau-de-parfum-for-women-tester",
   "https://perfumania.com/products/junoon-by-al-haramain-for-women-eau-de-parfum-spray",
   "https://airpointsstore.co.nz/product/junoon-by-al-haramain-eau-de-parfum-for-women-u1068"
  ]
 },
 {
  "nombre": "Jean Lowe Ombre",
  "marca": "Maison Alhambra",
  "clave": "jean lowe ombre maison alhambra",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Abedul",
    "normalizado": "abedul",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "oriental",
   "resinoso",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oud ahumado que entra sin rodeos, arropado por incienso. La rosa y la frambuesa ponen el contrapunto jugoso, mientras el abedul y el azafrán lo oscurecen hacia un fondo resinoso de ámbar y benjuí. Potente y nocturno.",
  "fuentes": [
   "https://tripletraders.com/en-ca/collections/fragrance/products/jean-lowe-ombre-eau-de-parfum-by-maison-alhambra-100ml-3-",
   "https://scentverdict.com/perfume/maison-alhambra-jean-lowe-ombre-eau-de-parfum"
  ]
 },
 {
  "nombre": "Jean Lowe Azure",
  "marca": "Maison Alhambra",
  "clave": "jean lowe azure maison alhambra",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "citrico",
   "fresco",
   "marino"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una mezcla de cítricos muy directa, con bergamota, mandarina y naranja en primer plano. El jengibre le da chispa y el ámbar gris un fondo limpio y algo salino. Pensado para calor y para ir cómodo.",
  "fuentes": [
   "https://www.justmylook.com/products/maison-alhambra-jean-lowe-azure-eau-de-parfum-100ml",
   "https://www.bjutip.com/unisex-perfumes/alhambra-jean-lowe-azzure-edp-u-100-ml",
   "https://scentverdict.com/perfume/maison-alhambra-jean-lowe-azure-eau-de-parfum"
  ]
 },
 {
  "nombre": "Kismet for Men",
  "marca": "Maison Alhambra",
  "clave": "kismet for men maison alhambra",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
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
   "calido-especiado",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Madera especiada con un lado goloso pero seco. La nuez moscada abre paso a un corazón de pachulí, cacao y café, y el fondo combina vainilla con vetiver para que no se vuelva empalagoso. Abrigado y masculino.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/maison-alhambra/kismet-for-men",
   "https://www.bjutip.com/alhambra-kismet-for-men-edp-m-100-ml",
   "https://www.perfume.com/maison-alhambra/maison-alhambra-kismet/men-cologne"
  ]
 },
 {
  "nombre": "Lovely Chèrie",
  "marca": "Maison Alhambra",
  "clave": "lovely cherie maison alhambra",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cereza negra",
    "normalizado": "cereza negra",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Bálsamo de Perú",
    "normalizado": "balsamo de peru",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "gourmand",
   "afrutado",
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
  "resumen": "Cereza licorosa con almendra amarga y un toque de rosa. Según avanza se vuelve más densa, con caramelo, haba tonka y bálsamo de Perú. Dulce, llamativa y más cómoda con frío.",
  "fuentes": [
   "https://www.intenseoud.com/en-au/collections/all-under-30/products/lovely-cherie-for-men-and-women-edp-80ml-2-7oz-by-mai",
   "https://www.fragrancenet.com/perfume/maison-alhambra/maison-alhambra-lovely-cherie/eau-de-parfum",
   "https://scentverdict.com/perfume/maison-alhambra-lovely-cherie-eau-de-parfum"
  ]
 },
 {
  "nombre": "Tobacco Touch",
  "marca": "Maison Alhambra",
  "clave": "tobacco touch maison alhambra",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Frutas desecadas",
    "normalizado": "frutas desecadas",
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
   "tabaco",
   "gourmand",
   "calido-especiado",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Tabaco dulce y especiado, con vainilla, cacao y haba tonka en el centro. Las frutas desecadas y la madera redondean un final denso y cálido. Muy de invierno y de sobremesa larga.",
  "fuentes": [
   "https://gush.com/f/eternal-touch",
   "https://fragplace.com/en/fragrances/98902/maison-alhambra/eternal-touch",
   "https://www.fragrancenet.com/fragrances/maison-alhambra/maison-alhambra-tobacco-touch",
   "https://www.parfumo.com/Parfums/maison-alhambra/eternal-touch-tobacco-touch"
  ]
 },
 {
  "nombre": "Woody Oud",
  "marca": "Maison Alhambra",
  "clave": "woody oud maison alhambra",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
  "resumen": "Oud pulido y fácil de llevar, más cremoso que animal. El cardamomo y el palo de rosa lo introducen con suavidad, el sándalo y el vetiver le dan cuerpo y la vainilla con tonka lo cierra en cálido.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/maison-alhambra/dark-aoud-woody-oud",
   "https://www.myperfumeshop.com.au/products/maison-alhambra-dark-aoud-edp",
   "https://perfumebox.com/products/wp-latdar",
   "https://scentverdict.com/perfume/maison-alhambra-dark-aoud-eau-de-parfum"
  ]
 },
 {
  "nombre": "Yeah! Man",
  "marca": "Maison Alhambra",
  "clave": "yeah! man maison alhambra",
  "concentracion": "EDP",
  "anio": 2023,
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "aromatico",
   "amaderado",
   "fresco-especiado",
   "afrutado"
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
  "resumen": "Manzana crujiente con jengibre sobre un corazón aromático de salvia y enebro. El fondo de amberwood, cedro y tonka le da pegada y un punto dulce. Versátil, para el día a día y también para salir.",
  "fuentes": [
   "https://www.fragrancenet.com/cologne/maison-alhambra/maison-alhambra-yeah-man/eau-de-parfum",
   "https://www.parfumo.com/Perfumes/maison-alhambra/yeah",
   "https://www.intenseoud.com/en-au/products/yeah-eau-de-parfum-spray-100ml-3-4-oz-by-maison-alhambra-a-vibrant-blend-of-fr"
  ]
 },
 {
  "nombre": "The Tux",
  "marca": "Maison Alhambra",
  "clave": "the tux maison alhambra",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
   "amaderado",
   "ambar",
   "fresco-especiado",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Pachulí elegante de aire formal. La hoja de violeta y el cilantro abren verdes y fríos, la pimienta y la rosa le dan presencia, y el ámbar gris con vainilla suaviza el final. Encaja en una cena o un evento.",
  "fuentes": [
   "https://www.intenseoud.com/en-au/products/the-tux-for-men-edp-90ml-3-04oz-by-maison-alhambra",
   "https://scentverdict.com/perfume/maison-alhambra-the-tux-eau-de-parfum",
   "https://www.parfumo.com/Perfumes/maison-alhambra/winsome-the-tux"
  ]
 },
 {
  "nombre": "Dark Door Intense",
  "marca": "Maison Alhambra",
  "clave": "dark door intense maison alhambra",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "atalcado",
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
  "resumen": "Lavanda e iris con acabado atalcado y pulcro. La pera aporta un matiz jugoso y la ambreta suaviza el centro antes de un fondo seco de cedro y vetiver. Sobrio, con aire de traje bien planchado.",
  "fuentes": [
   "https://klinq.com/en/maison-alhambra-dark-door-intense-edp.html",
   "https://www.ferwer.com/maison-alhambra_dark-door-intense-eau-de-parfum-unisex",
   "https://scentverdict.com/perfume/maison-alhambra-dark-door-intense-eau-de-parfum"
  ]
 },
 {
  "nombre": "Encode",
  "marca": "Maison Alhambra",
  "clave": "encode maison alhambra",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "cuero",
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
  "resumen": "Vetiver y cuero con una salida especiada de pimienta rosa y salvia. El ambroxán le da proyección y el pachulí con cacao deja un fondo oscuro, seco y ligeramente amargo. Moderno y con carácter.",
  "fuentes": [
   "https://www.bjutip.com/men-perfumes/alhambra-encode-edp-m-100-ml",
   "https://www.fragrancenet.com/cologne/maison-alhambra/maison-alhambra-encode/eau-de-parfum"
  ]
 },
 {
  "nombre": "Exclusif Rose",
  "marca": "Maison Alhambra",
  "clave": "exclusif rose maison alhambra",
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
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Notas florales",
    "normalizado": "notas florales",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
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
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Rosa luminosa que arranca jugosa con pera y lichi. La peonía la mantiene fresca y el fondo de palo de rosa, ámbar y almizcle le da calidez sin pesar. Femenina y sencilla de llevar a diario.",
  "fuentes": [
   "https://www.ferwer.com/maison-alhambra_exclusif-rose-eau-de-parfum-for-women",
   "https://www.fragrancenet.com/perfume/maison-alhambra/maison-alhambra-exclusif-rose/eau-de-parfum",
   "https://scentverdict.com/perfume/maison-alhambra-exclusif-rose-eau-de-parfum"
  ]
 },
 {
  "nombre": "Amberley Ombre Blue",
  "marca": "Maison Alhambra",
  "clave": "amberley ombre blue maison alhambra",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Higo",
    "normalizado": "higo",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "afrutado",
   "especiado",
   "cuero"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Higo especiado con pimienta rosa y negra sobre una rosa amaderada. El pachulí y el cedro le quitan dulzor, y el almizcle con cuero deja una estela seca y pegada a la piel. Unisex y poco obvio.",
  "fuentes": [
   "https://www.intenseoud.com/en-gb/products/amberley-ombre-blue-edp-100ml-3-4oz-by-maison-alhambra",
   "https://www.ecosmetics.com/product/amberley-ombre-blue-eau-de-parfum/",
   "https://scentverdict.com/perfume/maison-alhambra-amberley-ombre-blue-eau-de-parfum"
  ]
 },
 {
  "nombre": "Toro pour Homme",
  "marca": "Maison Alhambra",
  "clave": "toro pour homme maison alhambra",
  "concentracion": "EDP",
  "anio": 2022,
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "DIA"
  ],
  "resumen": "Naranja y pomelo sobre un vetiver terroso y seco. La pimienta y el geranio marcan un centro aromático, y el benjuí suaviza apenas el cedro del fondo. Un clásico masculino para la oficina.",
  "fuentes": [
   "https://www.intenseoud.com/en-gb/products/toro-pour-homme-eau-de-parfum-spray-100ml-3-4-oz-by-maison-alhambra",
   "https://www.bjutip.com/store-catalog/alhambra-toro-pour-homme-edp-m-100-ml",
   "https://scentverdict.com/perfume/maison-alhambra-toro-pour-homme-eau-de-parfum"
  ]
 },
 {
  "nombre": "Pink Shimmer Secret",
  "marca": "Maison Alhambra",
  "clave": "pink shimmer secret maison alhambra",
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
    "nombre": "Fresa",
    "normalizado": "fresa",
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
    "nombre": "Orquídea",
    "normalizado": "orquidea",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "CORAZON",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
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
  "resumen": "Cóctel rosa de fresa, piña y pomelo, alegre desde el primer golpe. Las flores blancas y la peonía lo llevan a un terreno más femenino, con un fondo discreto de musgo y almizcle. Juvenil y desenfadado.",
  "fuentes": [
   "https://scentverdict.com/perfume/maison-alhambra-pink-shimmer-secret-eau-de-parfum",
   "https://beautyhouse.com/products/maison-alhambra-pink-shimmer-secret-eau-de-parfum-for-women"
  ]
 },
 {
  "nombre": "Victorioso",
  "marca": "Maison Alhambra",
  "clave": "victorioso maison alhambra",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "marino",
   "fresco",
   "amaderado",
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
  "resumen": "Fresco marino con pomelo y mandarina en la salida. El laurel le da un giro aromático y el fondo de ámbar gris, gaiac y musgo aporta sal y madera. Deportivo, cómodo con calor y también de noche.",
  "fuentes": [
   "https://emiratesoud.co.uk/products/victoriaso-perfume-100ml-edp-alhambra",
   "https://www.bjutip.com/alhambra-victorioso-edp-m-100-ml",
   "https://www.superdrug.com/fragrance/unisex-perfume/maison-alhambra-victorioso-100ml-edp/p/mp-00412728"
  ]
 },
 {
  "nombre": "Spectre Wraith",
  "marca": "French Avenue",
  "clave": "spectre wraith french avenue",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Ron",
    "normalizado": "ron",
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
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Caña de azúcar",
    "normalizado": "cana de azucar",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "gourmand",
   "calido-especiado",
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
  "resumen": "Ron especiado y café tostado con dulzor de caña de azúcar. El sándalo, el pachulí y el vetiver sostienen el lado goloso con madera oscura. Denso y nocturno, para cuando refresca.",
  "fuentes": [
   "https://app.virginmegastore.ae/beauty/skin-body/perfumes-body-sprays/french-avenue-spectre-wraith-edp-men-s-perfume-80ml",
   "https://lyko.com/en/french-avenue/french-avenue-spectre-wraith-edp-m-80-ml",
   "https://scentverdict.com/perfume/french-avenue-spectre-wraith-eau-de-parfum"
  ]
 },
 {
  "nombre": "Royal Blend",
  "marca": "French Avenue",
  "clave": "royal blend french avenue",
  "concentracion": "EXTRAIT",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Coñac",
    "normalizado": "conac",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "CORAZON",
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
   "oriental",
   "gourmand",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Coñac con canela y ciruela, cálido y licoroso. La mirra y el iris le dan profundidad antes de un fondo cremoso de tonka, vainilla y sándalo. Un perfume de noche fría y copa en la mano.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/french-avenue/royal-blend",
   "https://www.scento.com/perfumes/royal-blend-french-avenue",
   "https://www.bjutip.com/french-avenue-royal-blend-extrait-de-parfum-u-100-ml"
  ]
 },
 {
  "nombre": "Vulcan Sable",
  "marca": "French Avenue",
  "clave": "vulcan sable french avenue",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Whisky",
    "normalizado": "whisky",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Estoraque",
    "normalizado": "estoraque",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "oriental",
   "gourmand",
   "calido-especiado",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Whisky y mandarina con un punto especiado de cilantro. El cashmeran y la tonka forman un centro mullido con destellos de anís, y la vainilla con benjuí lo alarga en clave balsámica. Dulce, pero adulto.",
  "fuentes": [
   "https://www.ferwer.com/product/13316",
   "https://www.notino.co.uk/french-avenue/vulcan-sable-eau-de-parfum-unisex/",
   "https://www.tjhughes.co.uk/collections/fragrance/products/french-avenue-vulcan-sable-eau-de-parfum-100ml"
  ]
 },
 {
  "nombre": "Vulcan Baie",
  "marca": "French Avenue",
  "clave": "vulcan baie french avenue",
  "concentracion": "EXTRAIT",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Vodka",
    "normalizado": "vodka",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "afrutado",
   "aromatico",
   "dulce",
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
  "resumen": "Frutos del bosque en versión cóctel, con grosella, mora y frambuesa subidas por un golpe de vodka. El romero y la albahaca cortan el dulzor, y el fondo mezcla fresa, ámbar y maderas. Vistoso y festivo.",
  "fuentes": [
   "https://www.notino.fr/french-avenue/vulcan-baie-eau-de-parfum-mixte/",
   "https://www.anabis.com/uk/French-Avenue-Vulcan-Baie-EdP-100ml.html",
   "https://theperfumespot.com/french-avenue-vulcan-baie-3-4oz-extrait-de-parfum-spray-women/",
   "https://scentverdict.com/perfume/french-avenue-vulcan-baie-extrait-de-parfum"
  ]
 },
 {
  "nombre": "Aether",
  "marca": "French Avenue",
  "clave": "aether french avenue",
  "concentracion": "EXTRAIT",
  "anio": 2024,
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "fresco",
   "citrico",
   "amaderado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Manzana verde y cítricos con un brillo limpio. El petit grain y la violeta lo mantienen fresco sobre cedro y cashmeran, y el musgo con amberwood le da base. Muy polivalente para diario.",
  "fuentes": [
   "https://www.ferwer.com/product/13280",
   "https://arvellafragrance.com/collections/trending/products/aether-extrait-de-parfum",
   "https://scentverdict.com/perfume/french-avenue-aether-extrait-de-parfum"
  ]
 },
 {
  "nombre": "Frostbite",
  "marca": "French Avenue",
  "clave": "frostbite french avenue",
  "concentracion": "EXTRAIT",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Arándano",
    "normalizado": "arandano",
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
    "nombre": "Mango",
    "normalizado": "mango",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 17
   }
  ],
  "familias": [
   "afrutado",
   "aromatico",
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
  "resumen": "Arándano, manzana y mango con un toque frío de cardamomo. El corazón de lavanda y geranio lo acerca a lo aromático, y las maderas con vainilla y ámbar le dan un final cálido. Nace de la colaboración entre Aromatix y French Avenue.",
  "fuentes": [
   "https://www.anabis.com/uk/French-Avenue-Aromatix-Frostbite-PEX-100ml.html",
   "https://www.bjutip.com/french-avenue-aromatix-frostbite-extrait-de-parfum-u-100-ml",
   "https://www.ferwer.com/french-avenue-aromatix-frostbite-u-parfemovy-extrakt"
  ]
 },
 {
  "nombre": "Suits",
  "marca": "Fragrance World",
  "clave": "suits fragrance world",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "ambar",
   "fresco-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Pachulí limpio y vestido de gala, con una salida verde de violeta y cilantro. La pimienta y la rosa marcan el centro, y la vainilla con ámbar gris lo deja suave y persistente. Para ocasiones de cierta etiqueta.",
  "fuentes": [
   "https://www.bjutip.com/fragrance-world-suits-edp-u-100-ml",
   "https://www.ferwer.com/fragrance-world-suits-eau-de-parfum-unisex",
   "https://scentverdict.com/perfume/fragrance-world-suits-eau-de-parfum"
  ]
 },
 {
  "nombre": "Proud of You Absolute",
  "marca": "Fragrance World",
  "clave": "proud of you absolute fragrance world",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 9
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
  "resumen": "Aromático dulce y especiado, con cardamomo y canela alrededor de la lavanda. La salvia aporta frescor y el fondo de tonka, vainilla y amberwood lo hace cálido y cercano. Para citas y noches frescas.",
  "fuentes": [
   "https://opulensi.com/products/proud-of-you-absolute-100ml-edp-by-fragrance-world",
   "https://www.walmart.com/ip/Proud-Of-You-Absolute-100ml-EDP-Perfume-By-Fragrance-World/5073062703",
   "https://scentverdict.com/perfume/fragrance-world-proud-of-you-absolute-eau-de-parfum"
  ]
 },
 {
  "nombre": "Imperium",
  "marca": "Fragrance World",
  "clave": "imperium fragrance world",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Lima",
    "normalizado": "lima",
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
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Cipriol",
    "normalizado": "cipriol",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 14
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 15
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 16
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 19
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 20
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 21
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Estallido de cítricos con hierbas aromáticas, amargo y muy refrescante. El corazón mezcla vetiver, enebro y frutas verdes, y un fondo suave de cuero y ámbar le da cierto porte. Fresco, pero con complejidad.",
  "fuentes": [
   "https://elixir-parfums.nl/en/products/fragrance-world-imperium-eau-de-parfum-100ml",
   "https://www.fragrancex.com/products/fragrance-world/imperium-cologne",
   "https://scentverdict.com/perfume/fragrance-world-imperium-eau-de-parfum",
   "https://www.fragrancenet.com/cologne/fragrance-world/imperium/eau-de-parfum"
  ]
 },
 {
  "nombre": "After Effect",
  "marca": "French Avenue",
  "clave": "after effect french avenue",
  "concentracion": "EXTRAIT",
  "anio": null,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Ron",
    "normalizado": "ron",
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
    "nombre": "Hedione",
    "normalizado": "hedione",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "tabaco",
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
  "resumen": "Ron con canela y azafrán que desemboca en tabaco avainillado. El sándalo le da cremosidad y el hedione un poco de aire entre tanta especia. Sensual, dulce y claramente nocturno.",
  "fuentes": [
   "https://www.justmylook.com/products/french-avenue-after-effect-extrait-de-parfum-80ml",
   "https://www.bjutip.com/french-avenue-after-effect-perfume-extract-u-80-ml",
   "https://emiratesoud.co.uk/products/after-effect-extrait-french-avenue"
  ]
 },
 {
  "nombre": "Barakkat Satin Oud",
  "marca": "Fragrance World",
  "clave": "barakkat satin oud fragrance world",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "oriental",
   "floral",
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
  "resumen": "Violeta azucarada y rosa casi confitada sobre un oud suave. El benjuí, el ámbar y la vainilla lo envuelven en una textura satinada y dulce. Opulento, con una estela notable en frío.",
  "fuentes": [
   "https://scentverdict.com/perfume/fragrance-world-barakkat-satin-oud-eau-de-parfum",
   "https://muscorient.com/gb/home/1072-barakkat-satin-oud-fragrance-world.html",
   "https://perfumetrading.co.uk/product/barakat-satin-oud-100ml-wholesale"
  ]
 },
 {
  "nombre": "Khair Pistachio",
  "marca": "Paris Corner",
  "clave": "khair pistachio paris corner",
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
    "nombre": "Pistacho",
    "normalizado": "pistacho",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Avellana",
    "normalizado": "avellana",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Nata montada",
    "normalizado": "nata montada",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Algodón de azúcar",
    "normalizado": "algodon de azucar",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 17
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "floral",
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
  "resumen": "Helado de pistacho con avellana y un chorrito de ron. Las flores y las frutas claras aligeran el centro, y el fondo es pura repostería de nata, malvavisco y tonka. Cremoso y muy goloso.",
  "fuentes": [
   "https://www.intenseoud.com/en-gb/products/khair-pistachio-eau-de-parfum-spray-100ml-3-4-oz-by-paris-corner",
   "https://www.notino.co.uk/paris-corner/oriental-collection-khair-pistachio-eau-de-parfum-unisex/",
   "https://www.fragrancenet.com/fragrances/paris-corner/paris-corner-khair-pistachio/eau-de-parfum"
  ]
 },
 {
  "nombre": "Khair Fusion",
  "marca": "Paris Corner",
  "clave": "khair fusion paris corner",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
   },
   {
    "nombre": "Azúcar moreno",
    "normalizado": "azucar moreno",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Lichi, grosella y manzana en una salida jugosa y brillante. La violeta y la rosa ponen un velo floral algo atalcado, y el azúcar moreno con vainilla y sándalo la vuelve golosa. Alegre y desenfadada.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/paris-corner/khair-fusion-eau-de-parfum",
   "https://www.orientfragance.com/en/products/khair-fusion-100ml-eau-de-parfum-paris-corner",
   "https://arabicparfums.com/en/collections/paris-corner/products/khair-fusion-paris-corner-100ml"
  ]
 },
 {
  "nombre": "Killer Oud",
  "marca": "Paris Corner",
  "clave": "killer oud paris corner",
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
    "nombre": "Orégano",
    "normalizado": "oregano",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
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
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
   "resinoso",
   "cuero",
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
  "resumen": "Oud áspero con cuero y resinas, sin apenas dulzor. El orégano y la pimienta de Jamaica le dan una entrada herbal poco común, y el incienso con labdanum lo vuelve ceremonial. Para quien busca un oriental serio.",
  "fuentes": [
   "https://www.bjutip.com/paris-corner-killer-oud-edp-u-100-ml",
   "https://perfumeoriental.com/en/products/perfume-killer-oud-paris-corner"
  ]
 },
 {
  "nombre": "Rifaaqat",
  "marca": "Paris Corner",
  "clave": "rifaaqat paris corner",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
   "calido-especiado",
   "cuero",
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
  "resumen": "Vainilla con tacto de ante, precedida por dos pimientas y elemí. El olíbano y el azafrán le dan un fondo especiado y seco que contiene el dulzor. Cálido, elegante y de buena presencia.",
  "fuentes": [
   "https://www.scento.com/perfumes/rifaaqat-paris-corner",
   "https://www.notino.fr/paris-corner/rifaaqat-eau-de-parfum-mixte/",
   "https://arabicparfums.com/en/collections/frascos-premium/products/rifaaqat-paris-corner-85ml",
   "https://scentverdict.com/perfume/paris-corner-rifaaqat-eau-de-parfum"
  ]
 },
 {
  "nombre": "Taskeen Caramel Cascade",
  "marca": "Paris Corner",
  "clave": "taskeen caramel cascade paris corner",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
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
  "resumen": "Caramelo con leche, tal cual, desde la primera pulverización. La miel y la tonka lo espesan y el almizcle blanco con vainilla lo deja suave sobre la piel. Un postre reconfortante para días fríos.",
  "fuentes": [
   "https://arabicparfums.com/en/collections/frascos-premium/products/taskeen-caramel-cascade-paris-corner-100ml",
   "https://fragplace.com/en/fragrances/31824/paris-corner/taskeen-caramel-cascade",
   "https://scentverdict.com/perfume/paris-corner-taskeen-caramel-cascade-eau-de-parfum"
  ]
 },
 {
  "nombre": "Marshmallow Blush",
  "marca": "Paris Corner",
  "clave": "marshmallow blush paris corner",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Nata montada",
    "normalizado": "nata montada",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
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
   "gourmand",
   "afrutado",
   "dulce",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Nube de azúcar con fresa y frambuesa, animada por un toque de limón. El azahar y la nata la hacen esponjosa y el almizcle la deja limpia en el secado. Dulce, tierna y juguetona.",
  "fuentes": [
   "https://www.notino.co.uk/paris-corner/marshmallow-blush-eau-de-parfum-unisex/",
   "https://www.parfumo.com/Perfumes/paris-corner/marshmallow-blush",
   "https://www.bjutip.com/paris-corner-marshmallow-blush-edp-u-100-ml"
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
