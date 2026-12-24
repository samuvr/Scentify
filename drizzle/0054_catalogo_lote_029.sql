-- Catalogo precargado: lote-029 (37 fichas).
-- Generado con `npm run catalogo -- lote-029` a partir de datos/catalogo/lote-029.json.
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
  "nombre": "Island",
  "marca": "Khadlaj",
  "clave": "island khadlaj",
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
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
   "afrutado",
   "dulce",
   "amaderado",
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
  "resumen": "Un extracto de aire tropical con coco y piña en primer plano y una chispa de jengibre. El haba tonka y el sándalo lo vuelven cremoso y dulce al secar. Pide calor y ambiente de vacaciones.",
  "fuentes": [
   "https://beautyworld-dubai.ae.messefrankfurt.com/dubai/en/exhibitor-search.detail.html/al-khadlaj-perfumes-ind-llc/mf_7_a",
   "https://scentverdict.com/perfume/khadlaj-perfumes-island-extrait-de-parfum"
  ]
 },
 {
  "nombre": "Island Vanilla Dunes",
  "marca": "Khadlaj",
  "clave": "island vanilla dunes khadlaj",
  "concentracion": "EXTRAIT",
  "anio": 2025,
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   "gourmand",
   "calido-especiado",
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
  "resumen": "La cara cálida de la línea Island: vainilla especiada con canela y cardamomo en lugar de frutas. La madera de gaiac pone un punto ahumado y el praliné remata un fondo goloso. Muy de noches frías.",
  "fuentes": [
   "https://www.scento.com/perfumes/island-vanilla-dunes-khadlaj",
   "https://www.nahdionline.com/en-sa/khadlaj-island-vanilla-dunes-extrait-de-parfum-spray-unisex-100-ml/pdp/103913419",
   "https://www.notino.co.uk/khadlaj/island-vanilla-dunes-perfume-extract-for-men/"
  ]
 },
 {
  "nombre": "Hareem Al Sultan Gold",
  "marca": "Khadlaj",
  "clave": "hareem al sultan gold khadlaj",
  "concentracion": "ACEITE",
  "anio": null,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
   "afrutado",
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
  "resumen": "Aceite concentrado de flores luminosas y fruta madura, con el melocotón y la ciruela dando jugosidad. El fondo de almizcle, sándalo y pachulí lo asienta sobre la piel. Femenino, vistoso y muy fácil de llevar.",
  "fuentes": [
   "https://www.perfume.com/khadlaj/khadlaj-hareem-al-sultan-gold/women-perfume",
   "https://www.fragrancex.com/products/khadlaj/khadlaj-hareem-al-sultan-gold-perfume"
  ]
 },
 {
  "nombre": "Shiyaaka for Men",
  "marca": "Khadlaj",
  "clave": "shiyaaka for men khadlaj",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
   }
  ],
  "familias": [
   "aromatico",
   "floral",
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
  "resumen": "Un masculino pulcro que cruza hierbas aromáticas con flores blancas e iris. Las maderas secas del fondo le quitan dulzor y le dan porte. Encaja en la oficina y en ocasiones formales.",
  "fuentes": [
   "https://perfumebox.com/products/mc-khashy",
   "https://www.nahdionline.com/en-sa/khadlaj-shiyaaka-for-men-edp-100-ml/pdp/103913371"
  ]
 },
 {
  "nombre": "Oud 24 Hours",
  "marca": "Ard Al Zaafaran",
  "clave": "oud 24 hours ard al zaafaran",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Chocolate negro",
    "normalizado": "chocolate negro",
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
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "oriental",
   "floral",
   "amaderado",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Chocolate oscuro y flores blancas densas sobre un fondo de pachulí, oud e incienso. Tiene un aire nocturno y algo teatral, con más flor y tierra que oud. Para noches de frío.",
  "fuentes": [
   "https://www.fragrancex.com/products/al-zaafaran/ard-al-zaafaran-oud-24-hours-cologne",
   "https://www.perfume.com/al-zaafaran/ard-al-zaafaran-oud-24-hours/men-cologne",
   "https://www.boohooman.com/oud-24-hours-50ml-edp/P156335fd198e4643a91a3da7f5442d1b.html"
  ]
 },
 {
  "nombre": "Mousuf",
  "marca": "Ard Al Zaafaran",
  "clave": "mousuf ard al zaafaran",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Uva",
    "normalizado": "uva",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Notas florales",
    "normalizado": "notas florales",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "gourmand",
   "oriental",
   "tabaco",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Uva y cacao abren un perfume dulce y espeso con el oud y el almizcle en el centro. El caramelo y el tabaco del fondo lo hacen goloso y algo ahumado. Contundente, para el frío.",
  "fuentes": [
   "https://www.intenseoud.com/en-au/products/the-mousuf-collection-mousuf-mousuf-azure-mousuf-daisy-mousuf-wardi-mousuf-ram",
   "https://www.fragrancenet.com/fragrances/ard-al-zaafaran/ard-al-zaafaran-mousuf/eau-de-parfum"
  ]
 },
 {
  "nombre": "Midnight Oud",
  "marca": "Ard Al Zaafaran",
  "clave": "midnight oud ard al zaafaran",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "oriental",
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
  "resumen": "Especias secas y orégano dan una entrada poco habitual, casi culinaria. Después mandan las resinas y el ámbar, con cuero y oud oscuros al fondo. Seco, serio y de noche cerrada.",
  "fuentes": [
   "https://www.fragrancex.com/products/al-zaafaran/ard-al-zaafaran-midnight-oud-cologne",
   "https://www.fragrancereview.com/?p=23691",
   "https://arabicparfums.com/en/collections/frasco-original/products/midnight-oud-ard-al-zaafaran-100ml"
  ]
 },
 {
  "nombre": "Al Dirgham Limited Edition",
  "marca": "Ard Al Zaafaran",
  "clave": "al dirgham limited edition ard al zaafaran",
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
    "nombre": "Lemongrass",
    "normalizado": "lemongrass",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Notas florales",
    "normalizado": "notas florales",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "citrico",
   "floral",
   "especiado",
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
  "resumen": "Mandarina y lemongrass chispeantes sobre un ramo de flores con clavo y canela. La vainilla y el haba tonka redondean un fondo limpio y dulce. Versátil, con carácter deportivo pero cálido.",
  "fuentes": [
   "https://www.intenseoud.com/en-ca/products/al-dirgham-limited-edition-edp-spray-100ml-by-ard-al-zaafaran-long-lasting-lux",
   "https://almanaar.co.uk/a/p/products/al-dirgham-limited-edition-100ml-edp-unisex-by-ard-al-zaafaran"
  ]
 },
 {
  "nombre": "Bint Hooran",
  "marca": "Ard Al Zaafaran",
  "clave": "bint hooran ard al zaafaran",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Loto",
    "normalizado": "loto",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 17
   }
  ],
  "familias": [
   "especiado",
   "aromatico",
   "amaderado",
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
  "resumen": "Cítricos y hierbas dan paso a un corazón muy especiado, con nuez moscada, azafrán y canela entre flores. Cierra con tabaco, ámbar y maderas. Complejo y más unisex de lo que promete su nombre.",
  "fuentes": [
   "https://www.notino.co.uk/ard-al-zaafaran/bint-hooran-eau-de-parfum-for-women/",
   "https://www.intenseoud.com/en-ca/products/bint-hooran-edp-for-women-100ml-3-4oz-by-ard-al-zaafaran"
  ]
 },
 {
  "nombre": "Shaghaf Oud Aswad",
  "marca": "Swiss Arabian",
  "clave": "shaghaf oud aswad swiss arabian",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Tomillo",
    "normalizado": "tomillo",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
   "oriental",
   "amaderado",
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
  "resumen": "La versión negra de Shaghaf cambia el praliné por especias, cuero y un oud más áspero. La rosa con azafrán sigue ahí, pero en clave oscura y ahumada. Intenso, para noches de invierno.",
  "fuentes": [
   "https://swissarabian.com/products/shaghaf-oud-aswad-2",
   "https://www.notino.fr/swiss-arabian/shaghaf-oud-aswad-eau-de-parfum-mixte/",
   "https://www.fragrancex.com/products/swiss-arabian/shaghaf-oud-aswad-perfume"
  ]
 },
 {
  "nombre": "Shaghaf Oud Abyad",
  "marca": "Swiss Arabian",
  "clave": "shaghaf oud abyad swiss arabian",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "resinoso",
   "ambar",
   "oriental",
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
  "resumen": "Pese a llamarse blanco, es un perfume de resinas: mirra, incienso y ámbar con un toque herbal de orégano. El cuero y el oud asoman al fondo sin imponerse. Cálido, seco y ceremonioso.",
  "fuentes": [
   "https://us.swissarabian.com/products/shaghaf-oud-abyad-2",
   "https://en.parfumdreams.de/Swiss-Arabian/Collections/Shaghaf/Eau-de-Parfum-Spray/index_135614.aspx",
   "https://www.nahdionline.com/en-sa/swiss-arabian-shaghaf-oud-abyad-edp-75ml/pdp/103421297",
   "https://scentverdict.com/perfume/swiss-arabian-shaghaf-abyad-eau-de-parfum"
  ]
 },
 {
  "nombre": "Shaghaf Oud Ahmar",
  "marca": "Swiss Arabian",
  "clave": "shaghaf oud ahmar swiss arabian",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Melón",
    "normalizado": "melon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Piña",
    "normalizado": "pina",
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
   }
  ],
  "familias": [
   "afrutado",
   "floral",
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
  "resumen": "El Shaghaf más frutal: melón, melocotón y piña en lugar de la rosa oscura de sus hermanos. La vainilla y el almizcle lo dejan suave y dulce. A pesar del nombre, el oud apenas cuenta.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Swiss_Arabian/shaghaf-oud-ahmar-eau-de-parfum",
   "https://www.next.co.uk/style/sv105667/g39338",
   "https://www.perfume.com/swiss-arabian/shaghaf-oud-ahmar/men-cologne",
   "https://www.ferwer.com/product/15578"
  ]
 },
 {
  "nombre": "Casablanca",
  "marca": "Swiss Arabian",
  "clave": "casablanca swiss arabian",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Uva",
    "normalizado": "uva",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Maderas blancas",
    "normalizado": "maderas blancas",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Bálsamo de Perú",
    "normalizado": "balsamo de peru",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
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
  "resumen": "Manzana y uva jugosas sobre maderas claras e iris. El fondo mezcla caramelo, ante y bálsamo en un acorde dulce y aterciopelado. Goloso sin perder elegancia.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Swiss_Arabian/casablanca-eau-de-parfum",
   "https://www.fragrancex.com/products/swiss-arabian/casablanca-perfume"
  ]
 },
 {
  "nombre": "Layali",
  "marca": "Swiss Arabian",
  "clave": "layali swiss arabian",
  "concentracion": "ACEITE",
  "anio": null,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
   "floral",
   "afrutado",
   "oriental",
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
  "resumen": "Aceite floral con un arranque oscuro de grosella y ciruela. Rosa, jazmín e ylang-ylang forman un ramo clásico que descansa sobre oud y ámbar. Tradicional, femenino y cercano a la piel.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Swiss_Arabian/Layali_Concentrated_Perfume_Oil",
   "https://www.scento.com/perfume-database/perfumes/swiss-arabian-layali"
  ]
 },
 {
  "nombre": "Aristocrat for Him",
  "marca": "Ajmal",
  "clave": "aristocrat for him ajmal",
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
    "nombre": "Sandía",
    "normalizado": "sandia",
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
    "nombre": "Lirio",
    "normalizado": "lirio",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "fresco",
   "afrutado",
   "amaderado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Sandía y lima dan una salida acuosa y muy refrescante. El corazón floral almizclado lo mantiene limpio y las maderas del fondo le añaden algo de peso. Correcto y fácil para el día.",
  "fuentes": [
   "https://www.fragrancex.com/products/ajmal/ajmal-aristocrat-cologne",
   "https://www.tjhughes.co.uk/products/ajmal-aristocrat-eau-de-parfum-75ml",
   "https://www.notino.co.uk/ajmal/aristocrat-for-him-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "Amber Wood Noir",
  "marca": "Ajmal",
  "clave": "amber wood noir ajmal",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Especias",
    "normalizado": "especias",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Notas florales",
    "normalizado": "notas florales",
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
    "nombre": "Maderas",
    "normalizado": "maderas",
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
   "amaderado",
   "ambar",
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
  "resumen": "Lectura más oscura de Amber Wood, con especias aromáticas y un golpe cítrico al principio. Enseguida se instala en maderas y ámbar almizclado. Cálido, sobrio y duradero.",
  "fuentes": [
   "https://in.ajmal.com/products/amber-wood-noir-eau-de-parfum-woody-perfume-made-in-dubai-for-unisex-100ml",
   "https://www.tjhughes.co.uk/products/ajmal-amber-wood-noir-eau-de-parfum-50ml",
   "https://scentsplit.com/collections/masculine/products/ajmal-amber-wood-noir-sample-decants"
  ]
 },
 {
  "nombre": "Wisal Dhahab",
  "marca": "Ajmal",
  "clave": "wisal dhahab ajmal",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "afrutado",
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
  "resumen": "Un mukhallat moderno que empieza como una macedonia fresca de pera, manzana y pomelo. El centro es floral y el fondo, de maderas suaves con almizcle. Alegre y muy versátil.",
  "fuentes": [
   "https://corporate.ajmalperfume.com/single_product.php?id=53",
   "https://www.scento.com/perfume-database/perfumes/ajmal-wisal-dhahab"
  ]
 },
 {
  "nombre": "Wisal",
  "marca": "Ajmal",
  "clave": "wisal ajmal",
  "concentracion": "EDP",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas florales",
    "normalizado": "notas florales",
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
    "nombre": "Especias",
    "normalizado": "especias",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   "especiado",
   "almizclado",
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
  "resumen": "La rosa es la protagonista de principio a fin, abrigada con un toque de especias. El sándalo y el almizcle le dan una base cremosa. Femenino, clásico y acogedor.",
  "fuentes": [
   "https://in.ajmal.com/products/wisal-eau-de-parfum-perfume-50ml-for-women",
   "https://www.anabis.com/us/Ajmal-Wisal-EdP-50ml.html",
   "https://scentverdict.com/perfume/ajmal-wisal-eau-de-parfum"
  ]
 },
 {
  "nombre": "Mukhallat Dahn Al Oudh Moattaq",
  "marca": "Ajmal",
  "clave": "mukhallat dahn al oudh moattaq ajmal",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Notas animales",
    "normalizado": "notas animales",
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
    "nombre": "Notas atalcadas",
    "normalizado": "notas atalcadas",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "oriental",
   "amaderado",
   "especiado",
   "almizclado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oud añejo a la manera tradicional, con rosa turca y especias desde el primer momento. Tiene un lado animal que el almizcle y un velo atalcado van suavizando. Para quien ya disfruta del oud sin rebajar.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/ajmal-dahn-al-oudh-moattaq",
   "https://www.fragrancesline.com/products/ajmal-mukhallat-dahn-al-oudh-moattaq-perfume-sample",
   "https://www.intenseoud.com/products/mukhallat-dahn-al-oudh-moattaq-edp-60-ml-2-0-oz-by-ajmal"
  ]
 },
 {
  "nombre": "Evoke Gold Edition for Him",
  "marca": "Ajmal",
  "clave": "evoke gold edition for him ajmal",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "fresco-especiado",
   "ambar",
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
  "resumen": "Neroli y pimienta forman una apertura fresca y picante. El geranio y el iris le dan un corte de barbería elegante sobre ámbar, pachulí y cedro. Buen comodín para vestir.",
  "fuentes": [
   "https://uk.ajmal.com/products/evokegoldeditionhim_edp_90ml",
   "https://www.parfumo.com/Perfumes/Ajmal/Evoke_Gold_Edition_for_Him"
  ]
 },
 {
  "nombre": "Blu",
  "marca": "Ajmal",
  "clave": "blu ajmal",
  "concentracion": "EDP",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Sandía",
    "normalizado": "sandia",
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
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Loto",
    "normalizado": "loto",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   }
  ],
  "familias": [
   "fresco",
   "marino",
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
  "resumen": "Fresco acuático con sandía y lavanda en la salida y un corazón de loto muy ligero. El almizcle y el sándalo lo cierran limpio, como recién duchado. Para calor y uso diario.",
  "fuentes": [
   "https://in.ajmal.com/products/blu-eau-de-parfum-perfume-90ml-for-men",
   "https://www.fragrancex.com/products/ajmal/ajmal-blu-cologne"
  ]
 },
 {
  "nombre": "Madawi",
  "marca": "Arabian Oud",
  "clave": "madawi arabian oud",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "afrutado",
   "floral",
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
  "resumen": "Piña dulce y azahar en una fórmula directa y luminosa. El pachulí con almizcle y ámbar gris le da profundidad y una estela notable. Festivo y reconocible.",
  "fuentes": [
   "https://www.scento.com/fr/perfume-database/perfumes/arabian-oud-madawi",
   "https://www.notino.fr/arabian-oud/madawi-eau-de-parfum-mixte/",
   "https://www.fragrancenet.com/perfume/arabian-oud/arabian-oud-madawi/eau-de-parfum"
  ]
 },
 {
  "nombre": "Resala",
  "marca": "Arabian Oud",
  "clave": "resala arabian oud",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "gourmand",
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
  "resumen": "Un postre en frasco: haba tonka, caramelo y vainilla con un matiz de cacao. Lineal, denso y muy acogedor. Pide frío y dosis comedidas.",
  "fuentes": [
   "https://www.notino.co.uk/arabian-oud/resala-eau-de-parfum-unisex/",
   "https://www.maxaroma.com/fragrance/niche-fragrances/arabian-oud-resala/pid/39224/2",
   "https://www.fragrancex.com/products/arabian-oud/arabian-oud-resala-perfume"
  ]
 },
 {
  "nombre": "Kalemat Black",
  "marca": "Arabian Oud",
  "clave": "kalemat black arabian oud",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
   }
  ],
  "familias": [
   "oriental",
   "resinoso",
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
  "resumen": "Hermano oscuro de Kalemat, con incienso y una albahaca que le da un giro herbal. La vainilla suaviza el oud y el ámbar del fondo. Cálido, ahumado y nocturno.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Arabian_Oud/Kalemat_Black/reviews/36194",
   "https://scentverdict.com/perfume/arabian-oud-kalemat-black-eau-de-parfum"
  ]
 },
 {
  "nombre": "Rosewood",
  "marca": "Arabian Oud",
  "clave": "rosewood arabian oud",
  "concentracion": "EDP",
  "anio": null,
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
  "resumen": "Rosa envuelta en frutos rojos, jugosa y algo confitada. La vainilla y el cedro le ponen una base cálida que evita el exceso de azúcar. Romántico y vistoso.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Arabian_Oud/rosewood-eau-de-parfum",
   "https://www.justmylook.com/products/arabian-oud-rosewood-eau-de-parfum-100ml"
  ]
 },
 {
  "nombre": "Silver",
  "marca": "Al Rehab",
  "clave": "silver al rehab",
  "concentracion": "ACEITE",
  "anio": null,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Hierba",
    "normalizado": "hierba",
    "nivel": "CORAZON",
    "orden": 3
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Aceite fresco y sencillo de cítricos con un verde de hierba cortada. El jengibre añade un punto picante. Económico y limpio, pensado para el calor.",
  "fuentes": [
   "https://www.anabis.com/uk/Silver-CPO6.html",
   "https://makeup.ie/product/599728/"
  ]
 },
 {
  "nombre": "Soft",
  "marca": "Al Rehab",
  "clave": "soft al rehab",
  "concentracion": "ACEITE",
  "anio": null,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Flor de pomelo",
    "normalizado": "flor de pomelo",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Hibisco",
    "normalizado": "hibisco",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "dulce",
   "afrutado",
   "floral",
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
  "resumen": "Mandarina y grosella con flores suaves en un aceite dulce y amable. El almizcle y el ámbar lo dejan mullido sobre la piel. Hace honor a su nombre sin quedarse corto de duración.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Al_Rehab/Soft_Concentrated_Perfume_Oil"
  ]
 },
 {
  "nombre": "Sultan Al Oud",
  "marca": "Al Rehab",
  "clave": "sultan al oud al rehab",
  "concentracion": "ACEITE",
  "anio": null,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "oriental",
   "especiado",
   "amaderado",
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
  "resumen": "Oud accesible en aceite, presentado con azafrán, cardamomo y un corazón de rosa. El conjunto es más suave y almizclado que animal. Buena puerta de entrada al género por poco dinero.",
  "fuentes": [
   "https://almanaar.co.uk/products/al-rehab-sultan-al-oud-perfume-oil-6ml-x-6"
  ]
 },
 {
  "nombre": "Safari Extreme",
  "marca": "Abdul Samad Al Qurashi",
  "clave": "safari extreme abdul samad al qurashi",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "amaderado",
   "citrico",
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
  "resumen": "Cítricos brillantes que se abren a un corazón floral con cedro. La vainilla y el ámbar endulzan un oud muy domesticado en el fondo. Elegante y con presencia.",
  "fuentes": [
   "https://www.amsons.co.uk/product/safari-extreme/",
   "https://scentsplit.com/products/abdul-samad-al-qurashi-safari-extreme-sample-decants",
   "https://www.parfumo.com/Parfums/Abdul_Samad_Al_Qurashi/Safari_Extreme"
  ]
 },
 {
  "nombre": "Kaaf",
  "marca": "Ahmed Al Maghribi",
  "clave": "kaaf ahmed al maghribi",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Loto",
    "normalizado": "loto",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "marino",
   "afrutado",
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
  "resumen": "Sandía, naranja y frutos rojos sobre un corazón acuático de loto y brisa marina. El ambroxán y el almizcle blanco le dan una estela limpia y duradera. Muy de verano.",
  "fuentes": [
   "https://www.bjutip.com/ahmed-al-maghribi-kaaf-edp-u-100-ml",
   "https://www.centrepointstores.com/sa/en/buy-ahmed-al-maghribi-kaaf-eau-de-parfum-100-ml/p/167371296",
   "https://scentverdict.com/perfume/ahmed-al-maghribi-kaaf-eau-de-parfum"
  ]
 },
 {
  "nombre": "Marj",
  "marca": "Ahmed Al Maghribi",
  "clave": "marj ahmed al maghribi",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 14
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
    "orden": 19
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 20
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 21
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "FONDO",
    "orden": 22
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 23
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 24
   }
  ],
  "familias": [
   "especiado",
   "amaderado",
   "cuero",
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
  "resumen": "Composición cargada en la que miel y especias se cruzan con rosa y azafrán. El fondo de cuero, frambuesa y oud le da un aire opulento. Llena la habitación, mejor con frío.",
  "fuentes": [
   "https://www.superdrug.com/fragrance/unisex-perfume/ahmed-al-maghribi-marj-edp-60ml/p/mp-00529576",
   "https://amsons.co.uk/products/marj-60ml",
   "https://www.parfumo.com/Perfumes/Ahmed_Al_Maghribi/marj-eau-de-parfum"
  ]
 },
 {
  "nombre": "Bidun Esam",
  "marca": "Ahmed Al Maghribi",
  "clave": "bidun esam ahmed al maghribi",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "oriental",
   "floral",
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
  "resumen": "Rosa y azafrán a la manera árabe, con flores blancas que aportan luz. El oud camboyano se funde con ámbar y almizcle en un fondo redondo. Clásico regional bien pulido.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Ahmed_Al_Maghribi/bidun-esam-eau-de-parfum",
   "https://www.nahdionline.com/en-sa/ahmed-al-maghribi-perfumes-bidun-esam-hair-mist-50ml/pdp/103297636",
   "https://thesnifftest.co.uk/ahmed-al-maghribi/ahmed-al-maghribi-bidun-esam/"
  ]
 },
 {
  "nombre": "Ana Al Awwal Malaki",
  "marca": "Nusuk",
  "clave": "ana al awwal malaki nusuk",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "aromatico",
   "dulce",
   "especiado",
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
  "resumen": "El Ana Al Awwal del frasco rojo une pomelo fresco con lavanda y praliné. El azafrán le da calor y el musgo de roble un cierre seco. Dulce, pero con contrapunto.",
  "fuentes": [
   "https://www.bjutip.com/nusuk-ana-al-awwal-malaki-edp-w-100-ml",
   "https://www.ferwer.com/nusuk-ana-al-awwal-malaki-w-parfemovana-voda",
   "https://www.fragrancenet.com/perfume/nusuk/nusuk-ana-al-awwal-malaki/eau-de-parfum"
  ]
 },
 {
  "nombre": "Stallion 53",
  "marca": "Emper",
  "clave": "stallion 53 emper",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Papiro",
    "normalizado": "papiro",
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
   "amaderado",
   "cuero",
   "especiado",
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
  "resumen": "Sándalo seco con cardamomo, violeta e iris, de textura entre madera y papel. El cuero y el papiro refuerzan su carácter urbano y unisex. Discreto en forma, no en duración.",
  "fuentes": [
   "https://fragplace.com/en/fragrances/98505/emper/stallion-53",
   "https://arabicparfums.com/en/collections/frascos-premium/products/stallion-53-milestone-emper"
  ]
 },
 {
  "nombre": "Epic Adventure",
  "marca": "Emper",
  "clave": "epic adventure emper",
  "concentracion": "EDT",
  "anio": null,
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "aromatico",
   "citrico",
   "amaderado",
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
  "resumen": "Cítricos con artemisa y un corazón herbal de lavanda y albahaca. El musgo de roble y el cuero le dan un acabado masculino de corte clásico. Informal y muy asequible.",
  "fuentes": [
   "https://welzo.com/products/emper-epic-adventure-eau-de-toilette-100ml",
   "https://shopwice.com/product/emper-epic-adventure-eau-de-toilette-spray",
   "https://www.notino.co.uk/emper/epic-adventure-eau-de-toilette-for-men/"
  ]
 },
 {
  "nombre": "Ameerat Al Arab Prive Rose",
  "marca": "Asdaaf",
  "clave": "ameerat al arab prive rose asdaaf",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Uva",
    "normalizado": "uva",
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
    "nombre": "Gardenia",
    "normalizado": "gardenia",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "CORAZON",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "dulce",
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
  "resumen": "Fresa y uva muy jugosas sobre un ramo amplio de flores blancas y rosa. El haba tonka y el sándalo lo dejan cremoso y dulce. Juvenil, coqueto y fácil de gustar.",
  "fuentes": [
   "https://www.fragrancex.com/products/lattafa/lattafa-asdaaf-ameerat-al-arab-prive-rose-perfume",
   "https://arabicparfums.com/en/collections/frasco-original/products/ameerat-al-arab-prive-rose-asdaaf-lattafa",
   "https://www.notino.fr/asdaaf/ameer-al-arab-prive-rose-eau-de-parfum-pour-femme/"
  ]
 },
 {
  "nombre": "Shaghaf",
  "marca": "Asdaaf",
  "clave": "shaghaf asdaaf",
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
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "oriental",
   "floral",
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
  "resumen": "Cítricos breves que ceden pronto a la rosa y el jazmín. El ámbar, las maderas y el almizcle marcan un secado cálido de aire oriental. Correcto y versátil para su precio.",
  "fuentes": [
   "https://www.fragrancex.com/products/lattafa/lattafa-asdaaf-shaghaf-cologne",
   "https://www.perfume.com/lattafa/lattafa-asdaaf-shaghaf/men-cologne"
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
