-- Catalogo precargado: lote-032 (48 fichas).
-- Generado con `npm run catalogo -- lote-032` a partir de datos/catalogo/lote-032.json.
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
  "nombre": "Bad Boy Cobalt Elixir",
  "marca": "Carolina Herrera",
  "clave": "bad boy cobalt elixir carolina herrera",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Trufa",
    "normalizado": "trufa",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 5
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
  "resumen": "Versión más densa de Bad Boy Cobalt, con salvia y pimienta al principio y una trufa negra terrosa en el centro. La vainilla y el incienso lo cierran cálido y algo oscuro. Pensado para noches de frío.",
  "fuentes": [
   "https://www.dillards.com/p/carolina-herrera-bad-boy-cobalt-elixir/518072783",
   "https://ascotcosmetics.co.za/?p=255304",
   "https://www.theperfumeshop.com/carolina-herrera/bad-boy-cobalt-elixir/eau-de-parfum-spray/p/64310EDPJU"
  ]
 },
 {
  "nombre": "Bad Boy Elixir",
  "marca": "Carolina Herrera",
  "clave": "bad boy elixir carolina herrera",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "cuero",
   "aromatico",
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
  "resumen": "El Bad Boy más centrado en el cuero, que aquí se combina con salvia y un toque de cacao. Cedro e incienso le dan un final seco y elegante. Masculino y nocturno, con menos dulzor del que se espera en la línea.",
  "fuentes": [
   "https://www.carolinaherrera.com/ww/en/p-fragrance/badboy-elixir",
   "https://www.lookfantastic.com/p/carolina-herrera-bad-boy-elixir-eau-de-parfum-100ml/16374317/",
   "https://www.theperfumeshop.com/carolina-herrera/bad-boy-elixir/eau-de-parfum-spray/p/1309462"
  ]
 },
 {
  "nombre": "Good Girl Blush Elixir",
  "marca": "Carolina Herrera",
  "clave": "good girl blush elixir carolina herrera",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "chipre",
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
  "resumen": "Lleva la rosa de Good Girl Blush a un terreno más profundo, con ylang-ylang cremoso y pachulí ahumado. La vainilla suaviza el fondo y lo hace envolvente. Femenino y con más peso que el Blush original.",
  "fuentes": [
   "https://www.tendance-parfums.com/es/good-girl-blush-elixir-eau-de-parfum-carolina-herrera.html",
   "https://www.sephora.es/p/good-girl-blush-elixir---eau-de-parfum-719606.html",
   "https://www.johnlewis.com/carolina-herrera-good-girl-blush-elixir-eau-de-parfum/p111524343"
  ]
 },
 {
  "nombre": "212 VIP Rosé Elixir",
  "marca": "Carolina Herrera",
  "clave": "212 vip rose elixir carolina herrera",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Flor de melocotón",
    "normalizado": "flor de melocoton",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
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
  "resumen": "Cambia la burbuja de champán del 212 VIP Rosé por grosella y lichi jugosos. El ramo es suave, de rosa y flor de melocotonero, y la vainilla con pachulí le da más fondo. Festivo y juvenil.",
  "fuentes": [
   "https://www.carolinaherrera.com/pt/en/p-fragrance/212-vip-rose-elixir",
   "https://www.notino.co.uk/carolina-herrera/212-vip-rose-elixir-eau-de-parfum-for-women/"
  ]
 },
 {
  "nombre": "212 VIP Black Elixir",
  "marca": "Carolina Herrera",
  "clave": "212 vip black elixir carolina herrera",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Regaliz",
    "normalizado": "regaliz",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
   "especiado",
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
  "resumen": "Lavanda y regaliz negro marcan esta versión concentrada de 212 VIP Black, con un punto de azafrán en el centro. La vainilla oscura se apoya en roble y vetiver, que le quitan empalago. Muy de fiesta en meses fríos.",
  "fuentes": [
   "https://www.carolinaherrera.com/ww/en/p-fragrance/212-vip-black-elixir",
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/212-vip-black-elixir",
   "https://scentadvice.com/212-vip-black-elixir-2025-carolina-herrera/"
  ]
 },
 {
  "nombre": "212 VIP",
  "marca": "Carolina Herrera",
  "clave": "212 vip carolina herrera",
  "concentracion": "EDP",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Fruta de la pasión",
    "normalizado": "fruta de la pasion",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "dulce",
   "afrutado",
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
  "resumen": "Un cóctel de ron y fruta de la pasión con gardenia cremosa de por medio. El fondo de vainilla y haba tonka es goloso y cálido. Hecho para salir de noche, sin timidez.",
  "fuentes": [
   "https://bloomingdales.ae/carolina-herrera-212-vip-eau-de-parfum-spray-204765531.html",
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/212-vip-eau-de-parfum",
   "https://harrods.com/en-sg/p/carolina-herrera-212-vip-eau-de-parfum-80ml-000000000002228886"
  ]
 },
 {
  "nombre": "212 Heroes for Her",
  "marca": "Carolina Herrera",
  "clave": "212 heroes for her carolina herrera",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "afrutado",
   "floral",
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
  "resumen": "Frambuesa y mandarina alegres sobre un corazón de flores blancas. El sándalo y el cedro dan una base cremosa que evita que se quede en simple fruta. Desenfadado y cómodo para diario.",
  "fuentes": [
   "https://www.carolinaherrera.com/es/en/p-fragrance/212-heroes-for-her",
   "https://www.scento.com/es/perfume-database/perfumes/carolina-herrera-212-heroes",
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/212-heroes"
  ]
 },
 {
  "nombre": "212 Sexy Men",
  "marca": "Carolina Herrera",
  "clave": "212 sexy men carolina herrera",
  "concentracion": "EDT",
  "anio": 2006,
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "ambar",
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
  "resumen": "Vainilla y cardamomo dominan este oriental suave, con una salida cítrica breve. Las maderas y el almizcle lo dejan pegado a la piel, cálido y pulido. Un clásico fácil de llevar en citas y noches de otoño.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Carolina_Herrera/212_Sexy_Men_Eau_de_Toilette",
   "https://scentverdict.com/perfume/carolina-herrera-212-sexy-men-eau-de-toilette",
   "https://www.notino.co.uk/carolina-herrera/212-sexy-men-eau-de-toilette-for-men/"
  ]
 },
 {
  "nombre": "Herrera for Men",
  "marca": "Carolina Herrera",
  "clave": "herrera for men carolina herrera",
  "concentracion": "EDT",
  "anio": 1991,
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
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "aromatico",
   "especiado",
   "tabaco",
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
  "resumen": "Masculino clásico de los noventa, con lavanda y romero de barbería y un clavo muy presente. El tabaco y el sándalo dejan un fondo seco y señorial. Sobrio, con aire de traje y corbata.",
  "fuentes": [
   "https://www.primor.eu/es_es/carolina-herrera-herrera-men-edt-51057.html",
   "https://www.osmoz.com/perfumes/carolina-herrera/1603/herrera-for-men",
   "https://www.carolinaherrera.com/ww/en/p-fragrance/herrera-for-men"
  ]
 },
 {
  "nombre": "La Bomba Intensa",
  "marca": "Carolina Herrera",
  "clave": "la bomba intensa carolina herrera",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Frutos del bosque",
    "normalizado": "frutos del bosque",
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
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "afrutado",
   "floral",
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
  "resumen": "Flanker de La Bomba con bayas silvestres jugosas en lugar de la fruta tropical. La orquídea pone el lado floral y el ámbar con pachulí lo vuelve más cálido y nocturno. Llamativo y dulce.",
  "fuentes": [
   "https://www.carolinaherrera.com/br/en/p-fragrance/labomba-intensa",
   "https://www.sephora.com/product/la-bomba-intensa-P526166",
   "https://nstperfume.com/2026/06/10/carolina-herrera-la-bomba-intensa-new-perfume/"
  ]
 },
 {
  "nombre": "Fame",
  "marca": "Rabanne",
  "clave": "fame rabanne",
  "concentracion": "PARFUM",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Mango",
    "normalizado": "mango",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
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
   }
  ],
  "familias": [
   "chipre",
   "floral",
   "afrutado",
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
  "resumen": "El mango de Fame sigue ahí, pero con incienso y pachulí mucho más marcados. El musgo y el benjuí lo acercan a un chipre moderno, menos solar que el agua de perfume. Más serio y con más cuerpo.",
  "fuentes": [
   "https://m.johnlewis.com/rabanne-fame-parfum/p110922324",
   "https://www.theperfumeshop.com/rabanne/fame-parfum/parfum-spray/p/1285011",
   "https://m.myer.com.au/p/rabanne-fame-parfum-50ml"
  ]
 },
 {
  "nombre": "Fame Intense",
  "marca": "Rabanne",
  "clave": "fame intense rabanne",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Agua de coco",
    "normalizado": "agua de coco",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "amaderado",
   "almizclado",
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
  "resumen": "Agua de coco e ylang-ylang le dan un aire solar que contrasta con el incienso. El sándalo y un almizcle mineral lo mantienen cremoso y limpio. Sensual sin resultar pesado.",
  "fuentes": [
   "https://m.johnlewis.com/rabanne-fame-intense-eau-de-parfum-intense/p111524344",
   "https://www.lookfantastic.com/p/rabanne-fame-intense-eau-de-parfum-intense-50ml/15059500"
  ]
 },
 {
  "nombre": "Phantom",
  "marca": "Rabanne",
  "clave": "phantom rabanne",
  "concentracion": "PARFUM",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Bálsamo de Tolú",
    "normalizado": "balsamo de tolu",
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
   "fougere",
   "aromatico",
   "dulce",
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
  "resumen": "Lavanda y vainilla en un fougère dulce, más maduro que el Phantom original. El ruibarbo le da una chispa ácida y el bálsamo de tolú redondea el fondo. Duradero y fácil de gustar.",
  "fuentes": [
   "https://www.scento.com/perfumes/phantom-parfum-rabanne.md",
   "https://vivir.com/article/rabanne-phantom-parfum",
   "https://www.theperfumeshop.com/rabanne/phantom-parfum/parfum-spray/p/75020PRFJU"
  ]
 },
 {
  "nombre": "Phantom Elixir",
  "marca": "Rabanne",
  "clave": "phantom elixir rabanne",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Maderas preciosas",
    "normalizado": "maderas preciosas",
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
   "marino",
   "amaderado",
   "dulce",
   "mineral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Combina un acorde marino salado con un oud mineral, limpio y sin rasgos animales. La vainilla suaviza el conjunto y le da un punto adictivo. Un contraste curioso entre frescor y calidez.",
  "fuentes": [
   "https://rabanne.com/us/en_US/fragrance/p/phantom-elixir--000000000065215600",
   "https://escentual.com/products/rabanne-phantom-elixir-parfum-intense",
   "https://theperfumeshop.com/rabanne/phantom-elixir/eau-de-parfum-spray/p/73720PRFJU"
  ]
 },
 {
  "nombre": "Olympéa",
  "marca": "Rabanne",
  "clave": "olympea rabanne",
  "concentracion": "PARFUM",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
   }
  ],
  "familias": [
   "floral",
   "ambar",
   "verde",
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
  "resumen": "Una Olympéa más floral y con un matiz verde de salvia al principio. Rosa, jazmín y azahar se funden con la vainilla de la casa y un benjuí resinoso. Elegante y algo más oscura que la original.",
  "fuentes": [
   "https://www.theperfumeshop.com/rabanne/olympea-parfum/parfum-spray/p/21590PRFJU",
   "https://www.tendance-parfums.com/en/olympea-parfum-rabanne.html",
   "https://myer.com.au/p/rabanne-olympea-parfum"
  ]
 },
 {
  "nombre": "1 Million Royal",
  "marca": "Rabanne",
  "clave": "1 million royal rabanne",
  "concentracion": "PARFUM",
  "anio": 2023,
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "ambar",
   "aromatico",
   "amaderado",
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
  "resumen": "El 1 Million más pulcro, con lavanda y salvia en lugar de canela y chicle. El benjuí mantiene la calidez dorada de la línea sobre cedro y pachulí. Sirve tanto para vestir como para salir.",
  "fuentes": [
   "https://www.theperfumeshop.com/rabanne/1-million-royal/parfum-spray/p/1283184",
   "https://www.lookfantastic.com/p/paco-rabanne-1-million-royal-parfum-100ml/14513350",
   "https://well.co.uk/paco-rabanne-one-million-royal-100ml-parfum-spray"
  ]
 },
 {
  "nombre": "Invictus Victory",
  "marca": "Rabanne",
  "clave": "invictus victory rabanne",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
   "ambar",
   "dulce",
   "aromatico",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Deja atrás el mar de Invictus y apuesta por vainilla y haba tonka cremosas. La lavanda y el incienso aportan contraste y evitan que sea solo dulce. Potente, para frío y noche.",
  "fuentes": [
   "https://www.rabanne.com/uk/en_GB/fragrance/p/invictus-victory--000000000065164674",
   "https://www.lookfantastic.com/p/paco-rabanne-invictus-victory-extreme-eau-de-parfum-100ml/13026062/",
   "https://www.tendance-parfums.com/invictus-victory-paco-rabanne.html"
  ]
 },
 {
  "nombre": "Lady Million Fabulous",
  "marca": "Rabanne",
  "clave": "lady million fabulous rabanne",
  "concentracion": "EDP",
  "anio": 2021,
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "ambar",
   "chipre"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Flores blancas opulentas, con la tuberosa al frente, sobre una vainilla generosa. El musgo del fondo le da un guiño retro. Vistosa y de presencia notable, para arreglarse.",
  "fuentes": [
   "https://www.sephora.co.uk/p/Rabanne-Lady-Million-Fabulous-Eau-de-Parfum-30ml",
   "https://theperfumeshop.com/paco-rabanne/lady-million-fabulous/eau-de-parfum-spray/p/31330EDPJU"
  ]
 },
 {
  "nombre": "Pure XS for Her",
  "marca": "Rabanne",
  "clave": "pure xs for her rabanne",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Palomitas",
    "normalizado": "palomitas",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "gourmand",
   "floral",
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
  "resumen": "Ylang-ylang y palomitas entre dulces y saladas, una mezcla rara que funciona. La vainilla y el sándalo la dejan cremosa y cercana a la piel. Golosa y coqueta.",
  "fuentes": [
   "https://www.selfridges.com/AE/en/cat/paco-rabanne-pure-xs-for-her-eau-de-parfum-50ml_248-73037435-65115939/",
   "https://www.parfumo.com/Perfumes/Rabanne/Pure_XS_for_Her",
   "https://www.escentual.com/purexsforher001"
  ]
 },
 {
  "nombre": "Black XS",
  "marca": "Rabanne",
  "clave": "black xs rabanne",
  "concentracion": "EDT",
  "anio": 2005,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Kalamansi",
    "normalizado": "kalamansi",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Bálsamo de Tolú",
    "normalizado": "balsamo de tolu",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Ébano",
    "normalizado": "ebano",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "dulce",
   "calido-especiado",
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
  "resumen": "Cítricos ácidos que enseguida ceden ante el praliné y la canela. El pachulí y el ébano del fondo sostienen un dulzor rockero muy de los dos mil. Informal, nocturno y reconocible.",
  "fuentes": [
   "https://www.druni.es/black-xs-paco-rabanne-eau-toilette-hombre",
   "https://www.osmoz.com/perfumes/paco-rabanne/1365/black-xs",
   "https://www.parfumo.com/Perfumes/Rabanne/Black_XS_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Le Male Elixir Absolu",
  "marca": "Jean Paul Gaultier",
  "clave": "le male elixir absolu jean paul gaultier",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Davana",
    "normalizado": "davana",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "ambar",
   "aromatico",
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
  "resumen": "La ciruela licorosa sustituye al perfil meloso de Le Male Elixir. La lavanda sigue marcando el corazón, y el haba tonka lo cierra denso y resinoso. Más especiado y menos dulce que su hermano.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/uk/en/p/range-le-male/le-male-elixir-absolu-parfum-intense-000000000065214878",
   "https://www.scento.com/perfumes/le-male-elixir-absolu-by-jean-paul-gaultier.md",
   "https://nstperfume.com/2025/01/18/jean-paul-gaultier-le-male-elixir-absolu-new-fragrance"
  ]
 },
 {
  "nombre": "Scandal pour Homme Le Parfum",
  "marca": "Jean Paul Gaultier",
  "clave": "scandal pour homme le parfum jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "amaderado",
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
  "resumen": "Tres notas bastan para una versión más adulta de Scandal pour Homme. El haba tonka conserva el lado goloso, con un sándalo cremoso que gana peso al secar. Cálido y con mucha presencia.",
  "fuentes": [
   "https://www.theperfumeshop.com/jean-paul-gaultier/scandal-pour-homme-le-parfum/eau-de-parfum-spray/p/1273615",
   "https://www.jeanpaulgaultier.com/ww/en/fragrances/range-scandal-pour-homme/scandal-pour-homme-le-parfum-eau-de-parfum-in",
   "https://www.parfumo.com/Perfumes/Jean_Paul_Gaultier/scandal-pour-homme-le-parfum"
  ]
 },
 {
  "nombre": "Scandal pour Homme Absolu",
  "marca": "Jean Paul Gaultier",
  "clave": "scandal pour homme absolu jean paul gaultier",
  "concentracion": "PARFUM",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Ciruela mirabel",
    "normalizado": "ciruela mirabel",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Castaña",
    "normalizado": "castana",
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
   "gourmand",
   "amaderado",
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
  "resumen": "Ciruela mirabel y castaña en un gourmand amaderado con aire de otoño. El sándalo le da una textura lechosa que redondea la fruta. Denso y muy abrigado.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/uk/en/fragrances/range-scandal-pour-homme/scandal-pour-homme-absolu-parfum-concentre",
   "https://www.lookfantastic.com/p/jean-paul-gaultier-scandal-absolu-parfum-concentre-for-him-50ml/15271709",
   "https://www.bosshunting.com.au/style/grooming/jean-paul-gaultier-scandal-absolu"
  ]
 },
 {
  "nombre": "Scandal pour Homme Elixir",
  "marca": "Jean Paul Gaultier",
  "clave": "scandal pour homme elixir jean paul gaultier",
  "concentracion": "PARFUM",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Cereza negra",
    "normalizado": "cereza negra",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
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
  "resumen": "Cereza negra jugosa sobre un pachulí oscuro. El haba tonka mantiene el parentesco con la línea y lo deja goloso y cálido. Una novedad intensa, de noche y de invierno.",
  "fuentes": [
   "https://www.theperfumeshop.com/jean-paul-gaultier/scandal-pour-homme-elixir/eau-de-parfum-spray/p/74670EDPJU",
   "https://www.jeanpaulgaultier.com/uk/en/p/range-scandal-pour-homme/scandal-pour-homme-elixir-000000000065227820",
   "https://nstperfume.com/2026/01/07/jean-paul-gaultier-scandal-elixir-new-fragrances/"
  ]
 },
 {
  "nombre": "Scandal Le Parfum",
  "marca": "Jean Paul Gaultier",
  "clave": "scandal le parfum jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Sal",
    "normalizado": "sal",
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
   "gourmand",
   "floral",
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
  "resumen": "Jazmín luminoso bañado en caramelo salado. La vainilla del fondo la hace más cremosa y menos melosa que la Scandal original. Golosa, para ocasiones de noche.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/ww/en/fragrances/range-scandal/scandal-le-parfum-eau-de-parfum-intense",
   "https://johnlewis.com/jean-paul-gaultier-scandal-le-parfum/p109248789"
  ]
 },
 {
  "nombre": "La Belle Paradise Garden",
  "marca": "Jean Paul Gaultier",
  "clave": "la belle paradise garden jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "marino",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "La vainilla de La Belle se refresca con nenúfar azul y un iris suave. El resultado es acuoso y cremoso a la vez, con aire de jardín tropical. La opción de la línea para el buen tiempo.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/uk/en/fragrances/range-la-belle/la-belle-paradise-garden-eau-de-parfum",
   "https://www.theperfumeshop.com/jean-paul-gaultier/la-belle-paradise-garden/eau-de-parfum-spray/p/1309357",
   "https://www.tendance-parfums.com/en/la-belle-paradise-garden-jean-paul-gaultier.html"
  ]
 },
 {
  "nombre": "Divine Couture",
  "marca": "Jean Paul Gaultier",
  "clave": "divine couture jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Merengue",
    "normalizado": "merengue",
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
   "gourmand",
   "afrutado",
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
  "resumen": "El merengue de Divine se queda, ahora con frambuesa en lugar del toque marino. El benjuí le da un final ambarado y suave. Dulce, femenina y más de postre que la original.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Jean_Paul_Gaultier/gaultier-divine-couture",
   "https://nstperfume.com/2026/02/03/jean-paul-gaultier-divine-couture-new-perfume/"
  ]
 },
 {
  "nombre": "MYSLF Le Parfum",
  "marca": "Yves Saint Laurent",
  "clave": "myslf le parfum yves saint laurent",
  "concentracion": "PARFUM",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
   },
   {
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "floral",
   "amaderado",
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
  "resumen": "El azahar de MYSLF, con más densidad y una pimienta negra que lo despierta. La vainilla Bourbon y las maderas lo hacen más nocturno. Limpio, moderno y elegante.",
  "fuentes": [
   "https://www.theperfumeshop.com/yves-saint-laurent/myslf-le-parfum/parfum-spray/p/80710PRFJU",
   "https://escentual.com/blogs/editorial/ysl-myslf-le-parfum-review"
  ]
 },
 {
  "nombre": "MYSLF L'Absolu",
  "marca": "Yves Saint Laurent",
  "clave": "myslf l'absolu yves saint laurent",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "fresco-especiado",
   "floral",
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
  "resumen": "Jengibre y cardamomo dan a este MYSLF una salida fría y especiada. El azahar conecta con el original, y el pachulí aporta el fondo más terroso de la línea. Versátil y con carácter.",
  "fuentes": [
   "https://www.theperfumeshop.com/yves-saint-laurent/myslf-absolu/parfum-spray/p/74600PRFJU",
   "https://www.sephora.co.uk/p/yves-saint-laurent-myslf-l-absolu-eau-de-parfum",
   "https://nstperfume.com/2025/06/13/yves-saint-laurent-myslf-labsolu-new-fragrance/"
  ]
 },
 {
  "nombre": "Libre Berry Crush",
  "marca": "Yves Saint Laurent",
  "clave": "libre berry crush yves saint laurent",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "afrutado",
   "floral",
   "dulce",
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
  "resumen": "La lavanda y el azahar de Libre, cubiertos de frambuesa jugosa. El coco y la vainilla lo vuelven cremoso y más desenfadado. La versión más frutal de la familia.",
  "fuentes": [
   "https://www.yslbeauty.com/int/fragrance/feminine-fragrance/libre-berry-crush/WW-51508YSL.html",
   "https://www.superdrug.com/fragrance/perfume-for-women/womens-perfume/ysl-libre-berry-crush-edp-intense-30ml/p/861390",
   "https://www.dillards.com/p/yves-saint-laurent-libre-berry-crush-eau-de-parfum/521322802"
  ]
 },
 {
  "nombre": "Libre L'Absolu Platine",
  "marca": "Yves Saint Laurent",
  "clave": "libre l'absolu platine yves saint laurent",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "aromatico",
   "ambar",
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
  "resumen": "Los aldehídos dan un brillo metálico y frío a la lavanda blanca de esta Libre. El azahar y la vainilla la calientan poco a poco. Pulida, intensa y con aire de gala.",
  "fuentes": [
   "https://www.yslbeauty.com/int/fragrance/feminine-fragrance/libre/libre-l-absolu-platine/WW-51114YSL.html",
   "https://www.lookfantastic.com/p/yves-saint-laurent-libre-l-absolu-platine-eau-de-parfum-90ml/14850418",
   "https://johnlewis.com/yves-saint-laurent-libre-labsolu-platine-eau-de-parfum/p110752241"
  ]
 },
 {
  "nombre": "Black Opium Glitter",
  "marca": "Yves Saint Laurent",
  "clave": "black opium glitter yves saint laurent",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "almizclado",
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
  "resumen": "Un Black Opium más tierno, con el malvavisco almizclado por delante del café. La pera y la mandarina dan una salida alegre y la vainilla lo une todo. La purpurina es solo del frasco.",
  "fuentes": [
   "https://www.harrods.com/en-il/p/ysl-black-opium-glitter-eau-de-parfum-90ml-000000000007743792",
   "https://www.notino.co.uk/-/pd/YSL12674",
   "https://www.fashionsnap.com/article/2024-12-13/ysl-black-op-glitter/"
  ]
 },
 {
  "nombre": "Acqua di Giò Profondo",
  "marca": "Giorgio Armani",
  "clave": "acqua di gio profondo giorgio armani",
  "concentracion": "PARFUM",
  "anio": 2024,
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Siempreviva",
    "normalizado": "siempreviva",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Notas minerales",
    "normalizado": "notas minerales",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "marino",
   "aromatico",
   "ambar",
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
  "resumen": "El lado más hondo de Profondo: el mar sigue presente, pero sobre labdanum y siempreviva balsámicos. La lavanda y el ciprés aportan frescor mediterráneo. Vale todo el año y dura más que el resto de la línea.",
  "fuentes": [
   "https://www.dillards.com/p/giorgio-armani-acqua-di-gio-profondo-parfum/518939369",
   "https://www.lookfantastic.com/p/armani-acqua-di-gio-profondo-parfum-spray-200ml/15372516/",
   "https://www.parfumo.com/Perfumes/Giorgio_Armani/acqua-di-gio-profondo-parfum"
  ]
 },
 {
  "nombre": "Acqua di Giò pour Femme",
  "marca": "Giorgio Armani",
  "clave": "acqua di gio pour femme giorgio armani",
  "concentracion": "EDT",
  "anio": 1995,
  "notas": [
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Jacinto",
    "normalizado": "jacinto",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Estoraque",
    "normalizado": "estoraque",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "floral",
   "fresco",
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
  "resumen": "La Acqua di Giò femenina es un ramo de flores húmedas con fruta clara de piña y melocotón. Fresia, jacinto y muguete mandan sobre un fondo limpio de maderas y almizcle. Transparente y muy de los noventa.",
  "fuentes": [
   "https://www.primor.eu/es_es/armani-giorgio-armani-acqua-di-gio-111557.html",
   "https://en.parfumdreams.de/Armani/Womens-fragrances/Acqua-di-Gio-Femme/Eau-de-Toilette-Spray/index_11070.aspx",
   "https://www.armanibeauty.co.uk/perfume/womens-perfumes/acqua-di-gio/AP35103.html"
  ]
 },
 {
  "nombre": "Armani Code for Women",
  "marca": "Giorgio Armani",
  "clave": "armani code for women giorgio armani",
  "concentracion": "EDP",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
   "floral",
   "dulce",
   "ambar",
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
  "resumen": "Azahar meloso con una chispa de jengibre y naranja amarga. La miel y la vainilla lo vuelven sensual sin perder luminosidad. Un floral cálido, elegante y fácil de llevar.",
  "fuentes": [
   "https://www.johnlewis.com/giorgio-armani-code-for-women-eau-de-parfum/p102639",
   "https://www.mightyape.co.nz/product/giorgio-armani-armani-code-for-women-perfume-edp-75ml/33856740",
   "https://www.fragrancenet.com/perfume/giorgio-armani/armani-code/eau-de-parfum"
  ]
 },
 {
  "nombre": "My Way",
  "marca": "Giorgio Armani",
  "clave": "my way giorgio armani",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
    "nombre": "Ambreta",
    "normalizado": "ambreta",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 8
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
  "resumen": "Añade iris a la tuberosa de My Way, y eso la hace más empolvada y elegante. La vainilla y el cedro sostienen un fondo suave y duradero. Más madura que el agua de perfume.",
  "fuentes": [
   "https://www.theperfumeshop.com/armani/my-way/parfum-refillable-spray/p/28100PRFJU",
   "https://www.notino.co.uk/armani/my-way-le-parfum-perfume-refillable-for-women-6837078/",
   "https://nstperfume.com/2022/12/28/giorgio-armani-my-way-le-parfum-new-perfume/"
  ]
 },
 {
  "nombre": "Power of You",
  "marca": "Giorgio Armani",
  "clave": "power of you giorgio armani",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Fruta de la pasión",
    "normalizado": "fruta de la pasion",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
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
  "resumen": "La pareja femenina de Stronger With You apuesta por la fruta de la pasión, ácida y tropical. El frangipani la hace cremosa y la vainilla de Madagascar, golosa. Alegre y directa.",
  "fuentes": [
   "https://www.theperfumeshop.com/armani/power-of-you/eau-de-parfum-spray/p/14840EDPJU",
   "https://nstperfume.com/2026/01/06/giorgio-armani-power-of-you-new-fragrance/",
   "https://www.tendance-parfums.com/marque/armani/parfum-femme/power-of-you"
  ]
 },
 {
  "nombre": "Stronger With You",
  "marca": "Giorgio Armani",
  "clave": "stronger with you giorgio armani",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Castaña",
    "normalizado": "castana",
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
   "dulce",
   "aromatico",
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
  "resumen": "La castaña de la casa, más oscura y con una vainilla de matiz cuero. La lavanda y la salvia le dan una estructura clásica que contiene el azúcar. Cálido y más serio que el agua de toilette.",
  "fuentes": [
   "https://www.scento.com/perfumes/emporio-armani-stronger-with-you-parfum-giorgio-armani",
   "https://www.dillards.com/p/giorgio-armani-emporio-armani-stronger-with-you-parfum/519856818",
   "https://www.parfumo.com/Perfumes/Giorgio_Armani/emporio-armani-stronger-with-you-parfum"
  ]
 },
 {
  "nombre": "Stronger With You Powerfully",
  "marca": "Giorgio Armani",
  "clave": "stronger with you powerfully giorgio armani",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Especias",
    "normalizado": "especias",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Castaña",
    "normalizado": "castana",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "dulce",
   "afrutado",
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
  "resumen": "Suma cereza a la castaña azucarada de Stronger With You, con un fondo ligeramente ahumado. La lavanda y las especias lo mantienen en terreno masculino. Dulce, potente y de noche.",
  "fuentes": [
   "https://www.theperfumeshop.com/armani/stronger-with-you-powerfully/eau-de-parfum-spray/p/74840EDPJU",
   "https://www.sephora.co.uk/p/armani-stronger-with-you-powefully-eau-de-parfum",
   "https://www.lookfantastic.com/p/emporio-armani-stronger-with-you-powerfully-eau-de-parfum-50ml/17585907/"
  ]
 },
 {
  "nombre": "Born in Roma Donna Yellow Dream",
  "marca": "Valentino",
  "clave": "born in roma donna yellow dream valentino",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
   "citrico",
   "almizclado",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Limón y rosa en una versión soleada de Born in Roma. La peonía la mantiene fresca, y el almizcle con vainilla deja un rastro limpio y suave. Muy de primavera y de día.",
  "fuentes": [
   "https://theperfumeshop.com/ie/valentino/born-in-roma-yellow-dream-donna/eau-de-parfum-for-her/p/31931EDPJU",
   "https://nstperfume.com/2020/12/28/valentino-born-in-roma-yellow-dream-new-fragrances/",
   "https://www.johnlewis.com/valentino-born-in-roma-yellow-dream-for-her-eau-de-parfum/p5344410"
  ]
 },
 {
  "nombre": "Born in Roma Uomo Yellow Dream",
  "marca": "Valentino",
  "clave": "born in roma uomo yellow dream valentino",
  "concentracion": "EDT",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Pan de jengibre",
    "normalizado": "pan de jengibre",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "afrutado",
   "calido-especiado",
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
  "resumen": "Piña y mandarina jugosas sobre un acorde de pan de jengibre. La vainilla y el cedro lo hacen cálido y goloso, sin llegar a pesar. Simpático, juvenil y muy versátil.",
  "fuentes": [
   "https://www.lookfantastic.com/p/valentino-born-in-roma-uomo-yellow-dream-eau-de-toilette-for-him-100ml/12852737/",
   "https://nstperfume.com/2020/12/28/valentino-born-in-roma-yellow-dream-new-fragrances/",
   "https://johnlewis.com/valentino-born-in-roma-yellow-dream-for-him-eau-de-toilette/p5344420"
  ]
 },
 {
  "nombre": "Born in Roma Donna Coral Fantasy",
  "marca": "Valentino",
  "clave": "born in roma donna coral fantasy valentino",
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
    "nombre": "Kiwi",
    "normalizado": "kiwi",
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
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
   "afrutado",
   "floral",
   "almizclado",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Kiwi y naranja le dan una entrada ácida y veraniega. El jazmín y la rosa siguen el estilo de la línea, con un almizcle limpio al final. Ligera, luminosa y para el calor.",
  "fuentes": [
   "https://www.fragrancex.com/products/valentino/valentino-donna-born-in-roma-coral-fantasy-perfume",
   "https://www.sephora.co.uk/p/valentino-donna-born-in-roma-coral-fantasy-eau-de-parfum",
   "https://nstperfume.com/2022/02/07/valentino-born-in-roma-coral-fantasy-new-fragrances/"
  ]
 },
 {
  "nombre": "Paradoxe Radical Essence",
  "marca": "Prada",
  "clave": "paradoxe radical essence prada",
  "concentracion": "PARFUM",
  "anio": 2025,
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
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Pistacho",
    "normalizado": "pistacho",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "floral",
   "gourmand",
   "amaderado",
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
  "resumen": "El neroli de Paradoxe se encuentra con un pistacho salado que lo lleva hacia lo gourmand. El sándalo aporta una base cremosa y duradera. La más concentrada y golosa de la familia.",
  "fuentes": [
   "https://www.prada.com/us/en/p/paradoxe-radical-essence-50ml/1A1355_2H0P_F0Z99_P_ML050",
   "https://www.parfumo.com/Perfumes/Prada/paradoxe-radical-essence"
  ]
 },
 {
  "nombre": "Luna Rossa Ocean",
  "marca": "Prada",
  "clave": "luna rossa ocean prada",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
   "citrico",
   "resinoso",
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
  "resumen": "Un pomelo vivo da paso a un incienso limpio y a una vainilla discreta. Es más cálida y envolvente que el agua de toilette del mismo nombre, que tira a fresca. Encaja en la oficina y por la noche.",
  "fuentes": [
   "https://www.prada.com/es/en/p/luna-rossa-ocean-edp-50-ml/2A1157_2HEB_F0Z99_P_ML050",
   "https://www.theperfumeshop.com/prada/luna-rossa-ocean/eau-de-parfum-spray/p/76230EDPJU"
  ]
 },
 {
  "nombre": "Luna Rossa",
  "marca": "Prada",
  "clave": "luna rossa prada",
  "concentracion": "EDT",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "aromatico",
   "fresco",
   "citrico",
   "fougere"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Lavanda y naranja amarga muy limpias, con menta y salvia que refrescan. El ambroxán deja un fondo aireado y moderno. Deportivo pero fino, para el día a día.",
  "fuentes": [
   "https://www.lookfantastic.com/p/prada-luna-rossa-eau-de-toilette-50ml/12271391",
   "https://johnlewis.com/prada-luna-rossa-eau-de-toilette/p6213043",
   "https://nstperfume.com/2012/05/23/prada-luna-rossa-new-fragrance"
  ]
 },
 {
  "nombre": "L'Homme Intense",
  "marca": "Prada",
  "clave": "l'homme intense prada",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "atalcado",
   "ambar",
   "amaderado",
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
  "resumen": "El iris limpio de L'Homme gana calor con ámbar y haba tonka tostada. El pachulí y el sándalo lo oscurecen sin quitarle esa pulcritud de camisa recién planchada. Formal y elegante.",
  "fuentes": [
   "https://www.prada.com/ca/en/p/lhomme-prada-intense-edp-100-ml/2A1252_2HC1_F0Z99_P_ML100",
   "https://www.escentual.com/prada/lhomme/pradalhomme011/",
   "https://johnlewis.com/prada-lhomme-intense-eau-de-parfum/p3295064"
  ]
 },
 {
  "nombre": "Paradigme Le Parfum",
  "marca": "Prada",
  "clave": "paradigme le parfum prada",
  "concentracion": "PARFUM",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "ambar",
   "amaderado",
   "cuero",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Lleva el geranio de Paradigme a un registro más goloso, con vainilla y cuero en el centro. Las maderas ambaradas le dan proyección y un final seco. Denso y nocturno.",
  "fuentes": [
   "https://www.prada.com/us/en/p/paradigme-le-parfum-30-ml/2A1452_B00B_F0Z99_P_ML030",
   "https://www.tendance-parfums.com/en/marque/prada/parfum-homme/paradigme",
   "https://www.theperfumeshop.com/ie/prada/paradigme/parfum-spray/p/1334130"
  ]
 },
 {
  "nombre": "Twist",
  "marca": "Miu Miu",
  "clave": "twist miu miu",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Flor de manzano",
    "normalizado": "flor de manzano",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 4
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
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Flor de manzano chispeante con bergamota, seguida de un almizcle rosado y suave. El cedro y el ámbar le ponen un fondo más cálido de lo que sugiere su salida. Juguetona y fácil para diario.",
  "fuentes": [
   "https://www.notino.co.uk/miu-miu/twist-eau-de-parfum-for-women/",
   "https://www.miumiu.com/tr/tr/miumiu-club/fragrances/miumiu-twist.html",
   "https://www.galaxus.ch/en/s6/product/miu-miu-twist-eau-de-parfum-30-ml-fragrances-15747210"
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
