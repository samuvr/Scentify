-- Catalogo precargado: lote-002 (40 fichas).
-- Generado con `npm run catalogo -- lote-002` a partir de datos/catalogo/lote-002.json.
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
  "nombre": "Sauvage",
  "marca": "Dior",
  "clave": "sauvage dior",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Pimienta de Sichuan",
    "normalizado": "pimienta de sichuan",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Versión más redonda del Sauvage original: mantiene la bergamota y la lavanda, pero el anís y la nuez moscada le dan un giro especiado. La vainilla suaviza el fondo de ambroxán y lo hace más cálido que el EDT.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/sauvage-eau-de-parfum/composition",
   "https://basenotes.com/fragrances/sauvage-eau-de-parfum-by-christian-dior.26154931"
  ]
 },
 {
  "nombre": "Sauvage",
  "marca": "Dior",
  "clave": "sauvage dior",
  "concentracion": "PARFUM",
  "anio": 2019,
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
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
   "amaderado",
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
  "resumen": "La lectura más amaderada y cremosa de Sauvage, con el sándalo como protagonista. Los cítricos de salida dan paso a un fondo de incienso, tonka y vainilla más suave y envolvente que el de las otras concentraciones.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/sauvage-parfum/composition",
   "https://basenotes.com/fragrances/sauvage-parfum-by-christian-dior.26159841"
  ]
 },
 {
  "nombre": "Sauvage Elixir",
  "marca": "Dior",
  "clave": "sauvage elixir dior",
  "concentracion": "PARFUM",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Regaliz",
    "normalizado": "regaliz",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "calido-especiado",
   "aromatico",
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
  "resumen": "Un Sauvage muy concentrado que arranca con especias en lugar de cítricos. La lavanda hace de puente hacia un fondo denso de regaliz, sándalo y pachulí, oscuro y muy duradero.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/sauvage-elixir/composition",
   "https://www.decantx.com/products/dior-sauvage-elixir-for-men"
  ]
 },
 {
  "nombre": "Dior Homme Intense",
  "marca": "Dior",
  "clave": "dior homme intense dior",
  "concentracion": "EDP",
  "anio": 2011,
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "atalcado",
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
  "resumen": "Gira en torno al iris, con un efecto empolvado y casi aterciopelado poco habitual en perfumería masculina. La pera y la ambreta lo endulzan ligeramente y el vetiver y el cedro le dan un cierre seco y elegante.",
  "fuentes": [
   "https://theperfumespot.com/dior-homme-intense-by-christian-dior-3-4-oz-edp-spray-for-men/",
   "https://heyscent.com/dior-homme-intense-2011-by-dior-review/"
  ]
 },
 {
  "nombre": "Dior Homme",
  "marca": "Dior",
  "clave": "dior homme dior",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Iso E Super",
    "normalizado": "iso e super",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "fresco-especiado",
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
  "resumen": "La reformulación de 2020 deja atrás el iris del original y se centra en las maderas. Abre con bergamota y pimienta rosa y se asienta en un fondo limpio de cedro, vetiver y almizcle, fácil de llevar a diario.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/dior-homme-2020-eau-de-toilette",
   "https://basenotes.com/fragrances/dior-homme-eau-de-toilette-2020-version-by-christian-dior.26160162"
  ]
 },
 {
  "nombre": "Fahrenheit",
  "marca": "Dior",
  "clave": "fahrenheit dior",
  "concentracion": "EDT",
  "anio": 1988,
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Madreselva",
    "normalizado": "madreselva",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Estoraque",
    "normalizado": "estoraque",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 17
   }
  ],
  "familias": [
   "cuero",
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
  "resumen": "Un clásico inconfundible que mezcla la hoja de violeta verde con un cuero ahumado de abedul. Tiene un matiz casi mineral, como de gasolina, que lo hace muy reconocible y distinto de cualquier otro masculino.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/fahrenheit/composition",
   "https://basenotes.com/fragrances/fahrenheit-by-christian-dior.26120610"
  ]
 },
 {
  "nombre": "Eau Sauvage",
  "marca": "Dior",
  "clave": "eau sauvage dior",
  "concentracion": "EDT",
  "anio": 1966,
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Clavel",
    "normalizado": "clavel",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "chipre"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Colonia cítrico-aromática de corte clásico, luminosa y muy limpia, con un jazmín transparente en el centro. El vetiver y el musgo de roble le dan un poso chipre sobrio y elegante.",
  "fuentes": [
   "https://basenotes.com/fragrances/eau-sauvage-by-christian-dior.26120547",
   "https://www.olfastory.com/en/perfume/eau-sauvage/composition"
  ]
 },
 {
  "nombre": "Bleu de Chanel",
  "marca": "Chanel",
  "clave": "bleu de chanel chanel",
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
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Iso E Super",
    "normalizado": "iso e super",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "amaderado",
   "citrico",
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
  "resumen": "Abre con un golpe cítrico de pomelo y limón animado por la menta y la pimienta rosa. El jengibre y la nuez moscada llevan a un fondo amaderado con un toque de incienso, versátil para casi cualquier ocasión.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/bleu-de-chanel/composition",
   "https://qudobeauty.com/product/chanel-bleu-de-eau-de-toilette-50ml/",
   "https://www.aromatrail.com/products/chanel-bleu-de-chanel-eau-de-toilette"
  ]
 },
 {
  "nombre": "Bleu de Chanel",
  "marca": "Chanel",
  "clave": "bleu de chanel chanel",
  "concentracion": "PARFUM",
  "anio": 2018,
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Iso E Super",
    "normalizado": "iso e super",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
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
  "resumen": "La versión más cremosa y profunda de la línea, con el sándalo en primer plano. La lavanda y el geranio aportan un corazón aromático, y el conjunto resulta más redondo y menos chispeante que el EDT.",
  "fuentes": [
   "https://basenotes.com/fragrances/bleu-de-chanel-parfum-by-chanel.26155217",
   "https://www.olfastory.com/en/perfume/bleu-de-chanel-parfum/composition",
   "https://www.michael84.co.uk/bleu-de-chanel-parfum-review/"
  ]
 },
 {
  "nombre": "Allure Homme Sport",
  "marca": "Chanel",
  "clave": "allure homme sport chanel",
  "concentracion": "EDT",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "citrico",
   "fresco",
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
  "resumen": "Fresco y deportivo, con una salida de naranja y aire marino muy luminosa. Se asienta sobre almizcle blanco, tonka y vainilla, lo que le da un cierre limpio con un punto suave y cálido.",
  "fuentes": [
   "https://basenotes.com/fragrances/allure-homme-sport-by-chanel.26122738",
   "https://www.aromatrail.com/products/chanel-allure-homme-sport-eau-de-toilette",
   "https://makeupstore.com/product/1227/"
  ]
 },
 {
  "nombre": "Allure Homme Sport Eau Extrême",
  "marca": "Chanel",
  "clave": "allure homme sport eau extreme chanel",
  "concentracion": "EDP",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "aromatico",
   "amaderado",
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
  "resumen": "Más aromático y denso que el Sport original, con menta y ciprés que dan una frescura casi helada. La pimienta y un fondo de tonka y sándalo lo hacen más cálido y persistente.",
  "fuentes": [
   "https://www.michael84.co.uk/chanel-allure-homme-sport-eau-extreme-fragrance-review/",
   "https://www.aromatrail.com/products/chanel-allure-homme-sport-eau-extreme-eau-de-parfum",
   "https://thescentbase.com/perfumes/chanel/allure-homme-sport-eau-extreme"
  ]
 },
 {
  "nombre": "Allure Homme",
  "marca": "Chanel",
  "clave": "allure homme chanel",
  "concentracion": "EDT",
  "anio": 1999,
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
   }
  ],
  "familias": [
   "amaderado",
   "calido-especiado",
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
  "resumen": "Un masculino sobrio que combina cítricos suaves con pimienta y cedro. El fondo de vetiver, tonka y labdanum le da calidez ambarada sin resultar pesado.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/allure-homme",
   "https://basenotes.com/fragrances/allure-homme-by-chanel.26120079"
  ]
 },
 {
  "nombre": "Platinum Égoïste",
  "marca": "Chanel",
  "clave": "platinum egoiste chanel",
  "concentracion": "EDT",
  "anio": 1993,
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
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "SALIDA",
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
    "nombre": "Gálbano",
    "normalizado": "galbano",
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
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Fougère aromático de líneas muy limpias, con lavanda, romero y geranio. El gálbano le da un filo verde y el musgo de roble y el vetiver lo cierran con aire clásico y pulido.",
  "fuentes": [
   "https://www.basenotes.net/ID26121301.html",
   "https://makeupstore.com/product/1202/"
  ]
 },
 {
  "nombre": "Y",
  "marca": "Yves Saint Laurent",
  "clave": "y yves saint laurent",
  "concentracion": "EDT",
  "anio": 2017,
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
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 10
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
  "resumen": "Fresco y luminoso, con aldehídos y jengibre que dan una salida chispeante. La salvia y el geranio forman un corazón aromático y el fondo de abeto y cedro lo mantiene limpio y moderno.",
  "fuentes": [
   "https://basenotes.com/fragrances/y-by-yves-saint-laurent.26153729",
   "https://www.scento.com/perfumes/y-eau-de-toilette-yves-saint-laurent"
  ]
 },
 {
  "nombre": "Y Le Parfum",
  "marca": "Yves Saint Laurent",
  "clave": "y le parfum yves saint laurent",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
   "aromatico",
   "fougere",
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
  "resumen": "Fougère ambarado más oscuro que el Y original. La manzana y el pomelo abren paso a lavanda y salvia, y el incienso, la tonka y el pachulí le dan un fondo cálido y ligeramente ahumado.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/y-le-parfum/composition",
   "https://www.decantx.com/products/yves-saint-laurent-y-le-parfum-for-men",
   "https://www.jomashop.com/yves-saint-laurent-y-le-parfum-eau-de-parfum-spray-100ml-3-4oz-3614273318105.html"
  ]
 },
 {
  "nombre": "Y L'Elixir",
  "marca": "Yves Saint Laurent",
  "clave": "y l'elixir yves saint laurent",
  "concentracion": "PARFUM",
  "anio": 2024,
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
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "aromatico",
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
  "resumen": "Composición corta y concentrada en la que la lavanda y el geranio llevan la voz cantante. El incienso y un toque de oud oscurecen el fondo y le dan un carácter más denso y nocturno que el resto de la línea Y.",
  "fuentes": [
   "https://www.yslbeauty.co.uk/fragrances/fragrances-for-him/y/y-l-elixir/WW-51155YSL.html",
   "https://scentverdict.com/perfume/yves-saint-laurent-y-elixir-parfum",
   "https://www.parfumo.com/Perfumes/Yves_Saint_Laurent/y-l-elixir"
  ]
 },
 {
  "nombre": "La Nuit de L'Homme",
  "marca": "Yves Saint Laurent",
  "clave": "la nuit de l'homme yves saint laurent",
  "concentracion": "EDT",
  "anio": 2009,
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Alcaravea",
    "normalizado": "alcaravea",
    "nivel": "FONDO",
    "orden": 8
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
   "NOCHE"
  ],
  "resumen": "El cardamomo marca su identidad desde la salida, con un aire especiado y algo seductor. La lavanda y el cedro le dan cuerpo y el vetiver con la tonka lo cierran suave y cálido, muy pensado para la noche.",
  "fuentes": [
   "https://www.yslbeauty.ca/en_CA/fragrances/fragrances-for-him/la-nuit-de-l-homme/la-nuit-de-l-homme-eau-de-toilette/426YS",
   "https://theperfumemag.com/review/la-nuit-de-lhomme/"
  ]
 },
 {
  "nombre": "L'Homme",
  "marca": "Yves Saint Laurent",
  "clave": "l'homme yves saint laurent",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Pimienta blanca",
    "normalizado": "pimienta blanca",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   }
  ],
  "familias": [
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
   "DIA"
  ],
  "resumen": "Masculino limpio y elegante que une cítricos y jengibre con un corazón verde de hoja de violeta. El cedro acaba dominando sobre la piel, con un leve dulzor de tonka en el fondo.",
  "fuentes": [
   "https://www.decantx.com/products/yves-saint-laurent-lhomme-eau-de-toilette-for-men",
   "https://www.parfumo.com/Perfumes/Yves_Saint_Laurent/L_Homme_Eau_de_Toilette",
   "https://www.fragranceoutlet.com/products/ysl-lhomme-yves-saint-laurent-mens-eau-de-toilette"
  ]
 },
 {
  "nombre": "MYSLF",
  "marca": "Yves Saint Laurent",
  "clave": "myslf yves saint laurent",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "floral",
   "amaderado",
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
  "resumen": "Un masculino que pone una flor en el centro: un azahar intenso enmarcado por bergamota. El pachulí y un fondo ambarado y almizclado le dan estructura amaderada y buena estela.",
  "fuentes": [
   "https://www.yslbeautyus.com/fragrance/mens-fragrances/myslf/myslf-eau-de-parfum/WW-51115YSL.html",
   "https://www.olfastory.com/en/perfume/myslf/composition",
   "https://theperfumespot.com/myslf-by-yves-saint-laurent-3-4-oz-edp-spray-for-men/"
  ]
 },
 {
  "nombre": "Kouros",
  "marca": "Yves Saint Laurent",
  "clave": "kouros yves saint laurent",
  "concentracion": "EDT",
  "anio": 1981,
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
    "nombre": "Estragón",
    "normalizado": "estragon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 18
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 19
   },
   {
    "nombre": "Civeta",
    "normalizado": "civeta",
    "nivel": "FONDO",
    "orden": 20
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 21
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 22
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "cuero",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Fougère potente y de otra época, con hierbas y aldehídos en la salida y un corazón especiado de clavel y canela. El fondo de miel, cuero y civeta le da un carácter animálico que no deja indiferente.",
  "fuentes": [
   "https://basenotes.com/fragrances/kouros-by-yves-saint-laurent.26120917",
   "https://en.wikipedia.org/wiki/Kouros_(perfume)",
   "https://www.olfastory.com/en/perfume/kouros/composition"
  ]
 },
 {
  "nombre": "Acqua di Giò Profondo",
  "marca": "Giorgio Armani",
  "clave": "acqua di gio profondo giorgio armani",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas ozónicas",
    "normalizado": "notas ozonicas",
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
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Lentisco",
    "normalizado": "lentisco",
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
    "nombre": "Notas minerales",
    "normalizado": "notas minerales",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "marino",
   "aromatico",
   "mineral",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una inmersión marina intensa, con notas acuáticas y ozónicas muy presentes desde el principio. Las hierbas mediterráneas aportan frescor y el fondo mineral le da un aire salino y profundo.",
  "fuentes": [
   "https://basenotes.com/fragrances/acqua-di-gio-profondo-by-giorgio-armani.26160651",
   "https://www.decantx.com/products/giorgio-armani-acqua-di-gio-profondo-eau-de-parfum-for-men"
  ]
 },
 {
  "nombre": "Acqua di Giò",
  "marca": "Giorgio Armani",
  "clave": "acqua di gio giorgio armani",
  "concentracion": "PARFUM",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Romero",
    "normalizado": "romero",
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
   "aromatico",
   "marino",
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
  "resumen": "La concentración más intensa de Acqua di Giò, menos acuática y más aromática. El geranio, el romero y la salvia llevan el peso, y el pachulí con incienso le da un fondo más serio y duradero.",
  "fuentes": [
   "https://www.armanibeauty.co.uk/perfume/fragrance-festival/acqua-di-gio-parfum/ww-00846-arm.html",
   "https://www.olfastory.com/en/perfume/acqua-di-gio-parfum/composition"
  ]
 },
 {
  "nombre": "Acqua di Giò Profumo",
  "marca": "Giorgio Armani",
  "clave": "acqua di gio profumo giorgio armani",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "marino",
   "aromatico",
   "resinoso"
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
  "resumen": "Combina el frescor marino de la línea con un fondo de incienso que le aporta un matiz mineral y ahumado. El romero y la salvia le dan un corazón aromático muy equilibrado.",
  "fuentes": [
   "https://basenotes.com/fragrances/acqua-di-gio-profumo-by-giorgio-armani.26145389",
   "https://thescentbase.com/perfumes/giorgio-armani/acqua-di-gio-profumo"
  ]
 },
 {
  "nombre": "Acqua di Giò",
  "marca": "Giorgio Armani",
  "clave": "acqua di gio giorgio armani",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Notas minerales",
    "normalizado": "notas minerales",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "marino",
   "aromatico",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Versión más aromática del clásico acuático, con mandarina verde y notas marinas en la salida. La salvia y el geranio le dan cuerpo y el vetiver con notas minerales lo asienta.",
  "fuentes": [
   "https://basenotes.com/fragrances/acqua-di-gio-eau-de-parfum-by-giorgio-armani.26185806",
   "https://thescentbase.com/perfumes/giorgio-armani/acqua-di-gio-eau-de-parfum",
   "https://www.decantx.com/products/giorgio-armani-acqua-di-gio-eau-de-parfum-for-men"
  ]
 },
 {
  "nombre": "Armani Code",
  "marca": "Giorgio Armani",
  "clave": "armani code giorgio armani",
  "concentracion": "EDT",
  "anio": 2004,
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
    "nombre": "Flor de olivo",
    "normalizado": "flor de olivo",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Anís",
    "normalizado": "anis",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "oriental",
   "amaderado",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oriental masculino de tono seductor, con la flor de olivo y el anís como sello. El fondo de gaiac, tonka, cuero y tabaco lo vuelve cálido e ideal para la noche.",
  "fuentes": [
   "https://basenotes.com/fragrances/armani-code-black-code-by-giorgio-armani.26122640",
   "https://www.chaosfragrances.com/products/armani-code-edt"
  ]
 },
 {
  "nombre": "Armani Code",
  "marca": "Giorgio Armani",
  "clave": "armani code giorgio armani",
  "concentracion": "PARFUM",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
  "resumen": "Lectura moderna de Code centrada en el iris, con un efecto empolvado y elegante. La salvia lo aligera y la tonka con cedro le da un fondo suave y amaderado.",
  "fuentes": [
   "https://www.giorgioarmanibeauty-usa.com/fragrances/mens-cologne/armani-code-parfum/ww-00650-arm.html",
   "https://www.olfastory.com/en/perfume/code-parfum/composition",
   "https://basenotes.com/fragrances/armani-code-parfum-by-giorgio-armani.26190881"
  ]
 },
 {
  "nombre": "Armani Code Profumo",
  "marca": "Giorgio Armani",
  "clave": "armani code profumo giorgio armani",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "oriental",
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
  "resumen": "Más dulce e intenso que el Code original, con cardamomo y manzana verde en la salida. El fondo de tonka, ámbar y cuero resulta envolvente y muy nocturno.",
  "fuentes": [
   "https://basenotes.com/fragrances/armani-code-profumo-by-giorgio-armani.26149945",
   "https://www.decantx.com/products/armani-code-profumo-eau-de-parfum-for-men"
  ]
 },
 {
  "nombre": "Stronger With You",
  "marca": "Giorgio Armani",
  "clave": "stronger with you giorgio armani",
  "concentracion": "EDT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Castaña",
    "normalizado": "castana",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "fougere",
   "calido-especiado",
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
  "resumen": "Fougère ambarado con un fondo de castaña glaseada y vainilla que lo hace muy goloso. Las especias de salida y la salvia equilibran el dulzor y le dan un aire juvenil y cálido.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/stronger-you/composition",
   "https://www.boots.com/emporio-armani-stronger-with-you-eau-de-oilette-100ml-10230891"
  ]
 },
 {
  "nombre": "Stronger With You Intensely",
  "marca": "Giorgio Armani",
  "clave": "stronger with you intensely giorgio armani",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "gourmand",
   "ambar",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Gourmand ambarado de gran intensidad, con toffee, canela y vainilla muy marcados. La lavanda y la salvia evitan que resulte empalagoso y el ante le da un cierre suave.",
  "fuentes": [
   "https://basenotes.com/fragrances/emporio-armani-stronger-with-you-intensely-by-giorgio-armani.26157632",
   "https://www.decantx.com/products/emporio-armani-stronger-with-you-intensely-eau-de-parfum-for-men",
   "https://www.michael84.co.uk/emporio-armani-stronger-with-you-intensely-review/"
  ]
 },
 {
  "nombre": "Stronger With You Absolutely",
  "marca": "Giorgio Armani",
  "clave": "stronger with you absolutely giorgio armani",
  "concentracion": "PARFUM",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Ron",
    "normalizado": "ron",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Davana",
    "normalizado": "davana",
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
    "nombre": "Castaña",
    "normalizado": "castana",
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
   }
  ],
  "familias": [
   "gourmand",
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
  "resumen": "Abre con un ron cálido y licoroso que lo distingue del resto de la línea. La lavanda y la davana dan un toque afrutado y aromático, y la castaña con vainilla lo vuelve denso y goloso.",
  "fuentes": [
   "https://basenotes.com/fragrances/stronger-with-you-absolutely-by-giorgio-armani.26162937",
   "https://theperfumemag.com/review/stronger-with-you-absolutely/",
   "https://shoparomatix.com/products/armani-emporio-stronger-with-you-absolutely"
  ]
 },
 {
  "nombre": "Stronger With You Leather",
  "marca": "Giorgio Armani",
  "clave": "stronger with you leather giorgio armani",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Castaña",
    "normalizado": "castana",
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
    "nombre": "Notas especiadas",
    "normalizado": "notas especiadas",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   "cuero",
   "gourmand",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Añade al ADN de castaña y vainilla de la línea un cuero suave y un toque de oud. El resultado es más oscuro y amaderado, con la lavanda y la salvia como contrapunto aromático.",
  "fuentes": [
   "https://scentverdict.com/perfume/giorgio-armani-emporio-armani-stronger-with-you-leather-eau-de-parfum",
   "https://bestmenscolognes.com/stronger-with-you-leather-armani/",
   "https://www.decanthouse.com/emporio-armani-stronger-with-you-leather-samples"
  ]
 },
 {
  "nombre": "1 Million",
  "marca": "Rabanne",
  "clave": "1 million rabanne",
  "concentracion": "PARFUM",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Monoi",
    "normalizado": "monoi",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Pino",
    "normalizado": "pino",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "floral",
   "ambar",
   "cuero",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Muy diferente del 1 Million original: una tuberosa salada y solar es la protagonista. El pomelo y el monoi le dan luminosidad y el fondo de cuero, labdanum y vainilla lo hace sensual y persistente.",
  "fuentes": [
   "https://www.rabanne.com/ww/en/fragrance/p/1-million-parfum--000000000065156001",
   "https://www.olfastory.com/en/perfume/1-million-parfum/composition"
  ]
 },
 {
  "nombre": "1 Million Elixir",
  "marca": "Rabanne",
  "clave": "1 million elixir rabanne",
  "concentracion": "PARFUM",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Davana",
    "normalizado": "davana",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "gourmand",
   "ambar",
   "afrutado",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Ámbar gourmand con una salida afrutada de manzana y davana. La rosa y el osmanthus aportan un matiz floral y el fondo de vainilla, tonka y pachulí lo hace rico y dulce.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/1-million-elixir/composition",
   "https://theperfumespot.com/1-million-elixir-by-paco-rabanne-3-4-oz-parfum-intense-spray-for-men/",
   "https://perfumania.com/products/paco-rabanne-1-million-elixir-intense-cologne-for-men"
  ]
 },
 {
  "nombre": "Invictus",
  "marca": "Rabanne",
  "clave": "invictus rabanne",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   "fresco",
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
  "resumen": "Fresco y deportivo, con pomelo y aire marino en la salida. El laurel aporta un matiz aromático y el fondo de gaiac y ámbar gris le da un cierre amaderado algo dulce.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/invictus/composition",
   "https://www.caretobeauty.com/us/paco-rabanne-invictus-eau-de-toilette/"
  ]
 },
 {
  "nombre": "Invictus Victory Elixir",
  "marca": "Rabanne",
  "clave": "invictus victory elixir rabanne",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
   }
  ],
  "familias": [
   "ambar",
   "calido-especiado",
   "resinoso",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Ámbar especiado muy intenso, con lavanda y especias en la salida. El incienso y el pachulí le dan profundidad y la vainilla con tonka lo cierra dulce y envolvente.",
  "fuentes": [
   "https://perfumania.com/products/paco-rabanne-invictus-victory-elixir-cologne-for-men",
   "https://www.beautybase.com/products/rabanne-invictus-victory-elixir-parfum-intense-100ml-spray"
  ]
 },
 {
  "nombre": "Invictus Platinum",
  "marca": "Rabanne",
  "clave": "invictus platinum rabanne",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Absenta",
    "normalizado": "absenta",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "aromatico",
   "fresco",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una variante herbal y muy fresca de Invictus, con absenta y pomelo en la salida. La menta y la lavanda forman un corazón aromático y el ciprés con pachulí aporta el fondo amaderado.",
  "fuentes": [
   "https://www.decantx.com/products/paco-rabanne-invictus-platinum-eau-de-parfum-for-men",
   "https://thescentbase.com/perfumes/rabanne/invictus-platinum",
   "https://www.olfastory.com/en/perfume/invictus-platinum/composition"
  ]
 },
 {
  "nombre": "Phantom",
  "marca": "Rabanne",
  "clave": "phantom rabanne",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Notas ahumadas",
    "normalizado": "notas ahumadas",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "aromatico",
   "fougere",
   "dulce",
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
  "resumen": "La lavanda recorre todo el perfume, desde una salida de limón hasta el fondo. La manzana y un matiz ahumado le dan un toque moderno, y la vainilla con vetiver lo suaviza.",
  "fuentes": [
   "https://www.decantx.com/products/paco-rabanne-phantom-eau-de-toilette-for-men",
   "https://refectbeauty.com/products/phantom-eau-de-toilette",
   "https://www.rainbowcosmetics.co.uk/paco-rabanne-phantom-100ml-eau-de-toilette-20ml-eau-de-toilette-gift-set-for-men"
  ]
 },
 {
  "nombre": "Phantom Intense",
  "marca": "Rabanne",
  "clave": "phantom intense rabanne",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Ron",
    "normalizado": "ron",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "aromatico",
   "ambar",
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
  "resumen": "Más cálido y denso que el Phantom original, con lavanda y salvia acompañadas de un toque de ron. El azahar ilumina la salida y la vainilla con cedro deja un fondo ambarado y suave.",
  "fuentes": [
   "https://www.ulta.com/p/phantom-eau-de-parfum-intense-pimprod2046661?sku=2626620",
   "https://www.harrods.com/en-us/p/paco-rabanne-phantom-intense-eau-de-parfum-50ml-000000000007577099",
   "https://www.sephora.com/product/paco-rabanne-phantom-intense-P513110",
   "https://www.nordstrom.com/s/rabanne-phantom-intense-eau-de-parfum/7931874"
  ]
 },
 {
  "nombre": "Pure XS",
  "marca": "Rabanne",
  "clave": "pure xs rabanne",
  "concentracion": "EDT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Tomillo",
    "normalizado": "tomillo",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Licor",
    "normalizado": "licor",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "calido-especiado",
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
  "resumen": "Oriental especiado y dulce, con jengibre y tomillo en la salida. La vainilla, la canela y un acorde licoroso dominan el corazón, y la mirra con azúcar deja un fondo cálido y seductor.",
  "fuentes": [
   "https://www.decantx.com/products/paco-rabanne-pure-xs-eau-de-toilette-for-men",
   "https://www.caretobeauty.com/us/paco-rabanne-pure-xs-for-men-eau-de-toilette-100ml/",
   "https://www.maxaroma.com/fragrance/men/pure-xs-paco-rabanne-cologne-for-men/pid/19317/locale"
  ]
 },
 {
  "nombre": "Le Male Le Parfum",
  "marca": "Jean Paul Gaultier",
  "clave": "le male le parfum jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2020,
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
   "dulce",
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
  "resumen": "Una versión más elegante y empolvada de Le Male, con el iris acompañando a la lavanda. El cardamomo abre con calidez y la vainilla con maderas ambaradas lo cierra suave y envolvente.",
  "fuentes": [
   "https://www.sephora.fr/p/le-male-le-parfum---eau-de-parfum-P10010217.html",
   "https://www.nordstrom.com/s/jean-paul-gaultier-le-male-le-parfum-eau-de-parfum-intense/5880373",
   "https://escentual.com/blogs/editorial/jean-paul-gaultier-le-male-le-parfum-eau-de-parfum-intense-review"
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
