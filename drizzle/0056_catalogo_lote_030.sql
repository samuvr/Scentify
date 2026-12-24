-- Catalogo precargado: lote-030 (36 fichas).
-- Generado con `npm run catalogo -- lote-030` a partir de datos/catalogo/lote-030.json.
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
  "nombre": "Como Tú Rose Nude",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu rose nude deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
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
   "fresco",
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
  "resumen": "La rosa fresca y limpia de Mercadona, uno de sus perfumes más conocidos. El lichi le da un punto jugoso y el almizcle la deja pegada a la piel, suave y arreglada. Fácil de llevar a diario.",
  "fuentes": [
   "https://www.trendencias.com/belleza/mercadona-tiene-perfume-floral-olor-a-limpio-perfecto-para-primavera",
   "https://www.parfumo.com/Perfumes/Mercadona/Rose_Nude",
   "https://tienda.mercadona.es/product/17684/eau-parfum-mujer-rose-nude-frasco"
  ]
 },
 {
  "nombre": "Como Tú Elección",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu eleccion deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Clementina",
    "normalizado": "clementina",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "chipre"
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
  "resumen": "Un veterano de la perfumería de Mercadona que arranca con mucha fruta y se vuelve floral con peonía y violeta. El musgo y la vainilla le dan un fondo elegante, más serio de lo que promete la salida.",
  "fuentes": [
   "https://miarevista.okdiario.com/belleza/perfume-mercadona-coco-mademoiselle-eleccion.html",
   "https://www.parfumo.com/Perfumes/Mercadona/eleccin",
   "https://tienda.mercadona.es/product/76937/eau-parfum-mujer-eleccion-frasco"
  ]
 },
 {
  "nombre": "Como Tú Atracción",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu atraccion deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 3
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
  "resumen": "Jazmín, azafrán y cedro en una mezcla cálida y algo dulce, con ese aire de perfume de noche que envuelve. El haba tonka redondea el secado. Mejor cuando refresca.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/atraccion",
   "https://www.fragrantica.com/perfume/Mercadona/Como-Tu-Atraccion-133100.html",
   "https://tienda.mercadona.es/product/60663/eau-parfum-mujer-atraccion-frasco"
  ]
 },
 {
  "nombre": "Como Tú Enciende",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu enciende deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Arándano",
    "normalizado": "arandano",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "dulce",
   "gourmand",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Dulzor sin complejos: arándano al abrir, violeta en el centro y caramelo de fondo. Es de los más golosos de la línea Como Tú y luce sobre todo con frío.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/Enciende_for_Her",
   "https://www.cronista.com/espana/actualidad-es/mercadona-lanzo-un-chollo-imperdible-de-12-perfumes-por-solo-26-euros-incl",
   "https://finditapp.es/product/7456713/eau-de-parfum-mujer-como-tu-enciende"
  ]
 },
 {
  "nombre": "Como Tú Gold",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu gold deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
   "floral",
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
  "resumen": "Flores blancas con sol: jazmín luminoso, frangipani cremoso y una vainilla suave que lo hace amable. Femenino y alegre, sirve tanto para el día como para salir.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/gold",
   "https://finditapp.es/product/7456646/eau-de-parfum-mujer-como-tu-gold"
  ]
 },
 {
  "nombre": "Como Tú The Rose",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu the rose deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
  "resumen": "Una rosa jugosa, con frambuesa por delante y vainilla por detrás que la vuelve un poco acaramelada. Romántico y sencillo, sin aristas.",
  "fuentes": [
   "https://www.trendencias.com/belleza/mercadona-tiene-perfume-floral-olor-a-limpio-perfecto-para-primavera",
   "https://www.parfumo.com/Perfumes/Mercadona/the-rose",
   "https://finditapp.es/product/7566171/eau-de-parfum-mujer-como-tu-the-rose"
  ]
 },
 {
  "nombre": "Como Tú Santal",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu santal deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "amaderado",
   "especiado",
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
  "resumen": "El sándalo manda, cremoso y seco a la vez, con una magnolia discreta y un pellizco de pimienta negra. Más amaderado y con más carácter que la mayoría de los femeninos de la casa.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Mercadona/Como-Tu-Santal-133104.html",
   "https://miarevista.okdiario.com/belleza/nuevo-perfume-mercadona-santal-8-euros.html",
   "https://tienda.mercadona.es/product/13023/eau-parfum-mujer-santal-frasco"
  ]
 },
 {
  "nombre": "Como Tú Sakai",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu sakai deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Gardenia y tuberosa en plena flor, asentadas sobre un fondo de oud que les quita inocencia. Un floral blanco intenso, para quien quiere que se note.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/sakai",
   "https://www.fragrantica.com/perfume/Mercadona/Como-Tu-Sakai-133105.html",
   "https://tienda.mercadona.es/product/19951/eau-parfum-mujer-sakai-frasco"
  ]
 },
 {
  "nombre": "Como Tú Soplo Intense",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu soplo intense deliplus (mercadona)",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "atalcado",
   "floral",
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
  "resumen": "La versión con más cuerpo de Soplo: bergamota breve, iris y violeta empolvados y un fondo cálido de almizcle, sándalo y ámbar. Huele a ropa limpia y a crema.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Mercadona/Como-Tu-Soplo-Intense-133101.html",
   "https://www.parfumo.com/Perfumes/Mercadona/soplo-intense",
   "https://finditapp.es/product/7566170/eau-de-parfum-mujer-como-tu-soplo-intense"
  ]
 },
 {
  "nombre": "Como Tú Sinfonía",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu sinfonia deliplus (mercadona)",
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
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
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
  "resumen": "Mandarina, nenúfar y almizcle blanco: tres ideas claras para un floral fresco y limpio. Ligero y muy de calor, pensado para usar sin pensarlo.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/sinfonia",
   "https://www.cronista.com/espana/actualidad-es/el-perfume-de-mercadona-que-enamora-y-huele-de-lujo-a-un-precio-muy-bajo-c",
   "https://tienda.mercadona.es/product/60662/eau-parfum-mujer-sinfonia-frasco"
  ]
 },
 {
  "nombre": "Como Tú Extratime Likes",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu extratime likes deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 3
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
  "resumen": "Ciruela madura, flores blancas y una vainilla envolvente. Es dulce y coqueto, más de tarde y noche que de oficina.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/extratime-for-her-i-have-a-lot-of-likes-but-not-yours",
   "https://www.cronista.com/espana/actualidad-es/el-perfume-de-8-euros-con-el-que-mercadona-logro-imitar-a-un-clasico-de-ca",
   "https://tienda.mercadona.es/product/60660/eau-parfum-mujer-extratime-likes-frasco"
  ]
 },
 {
  "nombre": "Como Tú Extratime A Day",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu extratime a day deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "FONDO",
    "orden": 2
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
  "resumen": "Abre con frambuesa, sigue con gardenia y acaba en miel. Una combinación dulce y floral con algo de cuerpo, que gana en tardes templadas.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/extratime-for-her-i-really-need-a-day-between-saturday-sunday",
   "https://www.fragrantica.com/perfume/Mercadona/Como-Tu-Extratime-A-Day-132983.html",
   "https://finditapp.es/product/7456644/eau-de-parfum-mujer-como-tu-extratime-a-day"
  ]
 },
 {
  "nombre": "Blue Shine",
  "marca": "Deliplus (Mercadona)",
  "clave": "blue shine deliplus (mercadona)",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
   "fresco",
   "atalcado",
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
  "resumen": "Bergamota chispeante, iris empolvado y sándalo suave. Limpio, sereno y bien educado: uno de los frescos femeninos más repetidos de Mercadona.",
  "fuentes": [
   "https://okdiario.com/economia/mercadona-desata-locura-novedad-colonias-no-he-visto-nada-igual-15561474",
   "https://www.cronista.com/espana/actualidad-es/el-perfume-que-aman-las-espanolas-mas-elegantes-y-se-consigue-en-mercadona",
   "https://www.parfumo.com/Perfumes/Mercadona/blue-shine-for-her",
   "https://tienda.mercadona.es/product/40387/eau-parfum-mujer-blue-shine-frasco"
  ]
 },
 {
  "nombre": "Éclat Shine",
  "marca": "Deliplus (Mercadona)",
  "clave": "eclat shine deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
   "dulce",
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
  "resumen": "Frambuesa negra bien dulce, peonía y vainilla en un perfume intenso y golosón. Nació como edición de Navidad y volvió por demanda; pide frío y poca timidez.",
  "fuentes": [
   "https://okdiario.com/economia/colonia-mercadona-esta-desatando-locura-clientes-navidad-10006085",
   "https://www.cronista.com/espana/actualidad-es/el-perfume-de-mercadona-de-12-euros-que-recuerda-a-dos-fragancias-famosas-",
   "https://www.parfumo.com/Perfumes/Mercadona/eclat-shine-for-her",
   "https://tienda.mercadona.es/product/60905/eau-parfum-mujer-eclat-shine-frasco"
  ]
 },
 {
  "nombre": "Boem Shine",
  "marca": "Deliplus (Mercadona)",
  "clave": "boem shine deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "almizclado",
   "ambar",
   "chipre"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un perfume de piel hecho con musgo, ámbar y almizcle blanco. Queda cremoso y discreto, más cálido que fresco, y combina con casi todo.",
  "fuentes": [
   "https://www.cronista.com/espana/actualidad-es/el-perfume-de-mujer-de-mercadona-que-vale-12-euros-y-tiene-una-fragancia-q",
   "https://www.parfumo.com/Perfumes/Mercadona/boem-shine-her-poem-shine-for-her",
   "https://tienda.mercadona.es/product/52571/eau-parfum-mujer-poem-shine-frasco"
  ]
 },
 {
  "nombre": "Cosmic Shine",
  "marca": "Deliplus (Mercadona)",
  "clave": "cosmic shine deliplus (mercadona)",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
  "resumen": "Cítricos y pera helada para empezar, azahar y rosa en medio y un final de vainilla y haba tonka. Alegre y dulce, con más recorrido que otros de la línea Shine.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/cosmic-shine-for-her",
   "https://www.trendencias.com/n/claves-que-hay-detras-creacion-fragancia-asi-nace-linea-cosmic-shine",
   "https://tienda.mercadona.es/product/23116/eau-parfum-mujer-cosmic-shine-frasco"
  ]
 },
 {
  "nombre": "My Soul for Her",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul for her deliplus (mercadona)",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
   "floral",
   "calido-especiado",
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
  "resumen": "El que abrió la línea My Soul: jazmín y neroli en primer plano, con canela y pachulí dándole calor. Un floral blanco con presencia, más vestido que informal.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/my-soul-for-her",
   "https://www.trendencias.com/belleza/mercadona-tiene-clon-perfume-dior-pure-poison-solo-12-euros"
  ]
 },
 {
  "nombre": "My Soul Supreme",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul supreme deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Pimienta roja",
    "normalizado": "pimienta roja",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
   "dulce",
   "especiado",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un golpe de pimienta roja sobre flores blancas y vainilla cremosa. Dulce y picante a partes iguales, para noches de otoño e invierno.",
  "fuentes": [
   "https://www.trendencias.com/belleza/perfume-mercadona-sensual-no-deja-indiferente-a-mujeres-que-saben-perfumeria",
   "https://www.parfumo.com/Perfumes/Mercadona/my-soul-supreme-for-her",
   "https://www.cronista.com/espana/actualidad-es/mercadona-lanzo-un-chollo-imperdible-de-12-perfumes-por-solo-26-euros-incl"
  ]
 },
 {
  "nombre": "My Soul Enchanted",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul enchanted deliplus (mercadona)",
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
    "nombre": "Mimosa",
    "normalizado": "mimosa",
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
   "citrico",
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
  "resumen": "Mandarina verde y brillante, mimosa suave y vainilla de fondo. Luminoso sin ser ácido, funciona de maravilla en noches de verano.",
  "fuentes": [
   "https://www.trendencias.com/n/cuando-esencia-parisina-se-concentra-unas-gotas-my-soul-enchanted-perfume-edicion-limitada",
   "https://www.parfumo.com/Perfumes/Mercadona/my-soul-enchanted-for-her",
   "https://tienda.mercadona.es/product/35177/eau-parfum-mujer-my-soul-enchanted-frasco"
  ]
 },
 {
  "nombre": "My Soul Soirée",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul soiree deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "atalcado",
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
  "resumen": "Iris empolvado que se funde con vainilla y haba tonka. Cálido, algo especiado y de los que dejan rastro; su terreno es la noche y el frío.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/my-soul-soiree-for-her",
   "https://www.trendencias.com/belleza/equivalencias-perfumes-mercadona-para-mujer-mejores-dupes-para-regalar-esta-navidad",
   "https://tienda.mercadona.es/product/52566/eau-parfum-mujer-soiree-my-soul-for-her-frasco"
  ]
 },
 {
  "nombre": "My Soul Rouge",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul rouge deliplus (mercadona)",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Rosa y azahar con un toque de pimienta rosa y un fondo atalcado de haba tonka y almizcle. Tiene un aire de tocador antiguo, dulce y cuidado. Salió en la Navidad de 2024.",
  "fuentes": [
   "https://officialpress.es/la-perfumeria-de-mercadona-lanza-esta-navidad-cuatro-exclusivas-fragancias-creadas-por-perfumis",
   "https://www.cronista.com/espana/actualidad-es/el-perfume-de-mercadona-que-cuesta-menos-de-15-euros-y-enamora-a-todas-sus",
   "https://www.parfumo.com/Perfumes/Mercadona/my-soul-rouge",
   "https://tienda.mercadona.es/product/9938/eau-parfum-mujer-my-soul-rouge-frasco"
  ]
 },
 {
  "nombre": "My Soul Celestial Night",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul celestial night deliplus (mercadona)",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "atalcado",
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
  "resumen": "Edición navideña de 2025 con el iris como protagonista, limpio y empolvado, y un sándalo cremoso que lo sostiene. Se vende para mujer, pero su lado amaderado lo hace fácil de compartir.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/my-soul-celestial-night",
   "https://www.marie-claire.es/belleza/nuevo-perfume-mercadona-iris-navidad-edicion-limitada.html",
   "https://tienda.mercadona.es/product/19954/eau-parfum-mujer-my-soul-celestial-night-frasco"
  ]
 },
 {
  "nombre": "Blue My Soul",
  "marca": "Deliplus (Mercadona)",
  "clave": "blue my soul deliplus (mercadona)",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
   "fresco",
   "atalcado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La novedad del otoño de 2026: bergamota fresca, iris atalcado y sándalo cremoso. Huele a limpio con un punto cálido y va bien de la mañana a la noche.",
  "fuentes": [
   "https://www.trendencias.com/belleza/acaba-llegar-a-mercadona-perfume-olor-a-limpio-perfecto-para-otono-toque-fresco-amad",
   "https://www.que.es/2026/10/07/perfume-mercadona-otono/",
   "https://tienda.mercadona.es/product/18255/eau-parfum-mujer-blue-my-soul-frasco"
  ]
 },
 {
  "nombre": "My Soul Rubis",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul rubis deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "calido-especiado"
  ],
  "estaciones": [
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Cereza negra con canela y pachulí, en frasco rojo. Afrutado y dulce, aunque las especias y la madera evitan que se quede en caramelo. Llegó en el verano de 2026.",
  "fuentes": [
   "https://miarevista.okdiario.com/belleza/mercadona-nuevo-perfume-cerezas-tom-ford.html",
   "https://www.esdiario.com/chismografo/tendencias/260616/190557/nadie-esperaba-esto-mercadona-perfume-my-soul-virent-viral",
   "https://tienda.mercadona.es/product/24063/eau-parfum-mujer-rubis-my-soul-frasco"
  ]
 },
 {
  "nombre": "My Soul Bright",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul bright deliplus (mercadona)",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
   "fresco",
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
  "resumen": "Bergamota, azahar y almizcle: luz, flor y piel limpia. Muy fácil de llevar en primavera y verano, sin dulzor ni excesos.",
  "fuentes": [
   "https://www.trendencias.com/belleza/cinco-perfumes-mercadona-olor-a-limpio-que-elegantes-reconfortantes",
   "https://miarevista.okdiario.com/belleza/el-perfume-de-mercadona-con-el-que-todo-el-mundo-me-pregunta-que-fragancia-llevo",
   "https://tienda.mercadona.es/product/17768/eau-parfum-mujer-bright-my-soul-frasco"
  ]
 },
 {
  "nombre": "Verissime Bright",
  "marca": "Deliplus (Mercadona)",
  "clave": "verissime bright deliplus (mercadona)",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
   "fresco",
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
  "resumen": "Un clásico reciente del «olor a limpio» de Mercadona. La bergamota abre paso a un azahar suave y el almizcle lo deja en la piel como recién planchado.",
  "fuentes": [
   "https://www.trendencias.com/belleza/perfume-mercadona-que-triunfa-este-verano-huele-a-lujo-silencioso-cuesta-solo-11-eur",
   "https://officialpress.es/perfume-mercadona/",
   "https://www.parfumo.com/Perfumes/Mercadona/verissime-bright",
   "https://finditapp.es/marca/verissime"
  ]
 },
 {
  "nombre": "Soplo",
  "marca": "Deliplus (Mercadona)",
  "clave": "soplo deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "atalcado",
   "floral",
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
  "resumen": "Cítricos ligeros, violeta y flores blancas sobre un fondo suave de almizcle y sándalo. Es el olor a limpio y empolvado que se agota cada primavera.",
  "fuentes": [
   "https://www.cronista.com/espana/actualidad-es/el-perfume-de-mercadona-que-huele-a-limpio-y-siempre-se-agota-en-primavera",
   "https://www.parfumo.com/Perfumes/Mercadona/soplo",
   "https://tienda.mercadona.es/product/46673/eau-toilette-mujer-soplo-frasco"
  ]
 },
 {
  "nombre": "Ikiru Femme",
  "marca": "Deliplus (Mercadona)",
  "clave": "ikiru femme deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Yuzu",
    "normalizado": "yuzu",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Flor de cerezo",
    "normalizado": "flor de cerezo",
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
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "fresco",
   "floral",
   "marino"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Fresco, acuático y floral, con yuzu y limón al abrir y nenúfar en el centro. Da esa sensación de recién duchada que apetece con calor.",
  "fuentes": [
   "https://www.merca2.es/2026/06/03/mercadona-issey-miyake-ikiru-2388635/",
   "https://www.parfumo.com/Perfumes/Mercadona/Ikiru_Femme",
   "https://tienda.mercadona.es/product/46659/eau-toilette-mujer-ikiru-frasco"
  ]
 },
 {
  "nombre": "Complicity Woman",
  "marca": "Deliplus (Mercadona)",
  "clave": "complicity woman deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Lima",
    "normalizado": "lima",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
   "citrico",
   "floral",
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
  "resumen": "Cítricos vivos y un ramo de iris, rosa y jazmín con final de almizcle y sándalo. Fresco y elegante, de los que no molestan a nadie en la oficina.",
  "fuentes": [
   "https://okdiario.com/economia/colonia-mercadona-identica-usa-reina-letizia-10799111",
   "https://miarevista.okdiario.com/belleza/19462.html",
   "https://www.parfumo.com/Perfumes/Mercadona/complicity-woman",
   "https://finditapp.es/product/24125/eau-de-toilette-mujer-complicity"
  ]
 },
 {
  "nombre": "Capítulo Chypre",
  "marca": "Deliplus (Mercadona)",
  "clave": "capitulo chypre deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   "floral",
   "chipre",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Peonía blanca fresca apoyada en musgo de roble, con algo de fruta roja y rosa. Un floral de diario en frasco grande, con un fondo más verde de lo habitual.",
  "fuentes": [
   "https://miarevista.okdiario.com/belleza/perfume-floral-luminoso-capitulo-chypre-mercadona.html",
   "https://www.parfumo.com/Perfumes/Mercadona/capitulo-chypre",
   "https://www.cronista.com/espana/actualidad-es/mercadona-trajo-de-regreso-uno-de-sus-perfumes-mas-elegidos-vale-750-euros",
   "https://tienda.mercadona.es/product/35881/eau-toilette-mujer-capitulo-chypre-frasco"
  ]
 },
 {
  "nombre": "Capítulo Floral",
  "marca": "Deliplus (Mercadona)",
  "clave": "capitulo floral deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
   "floral",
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
  "resumen": "Un ramo de flores blancas con cítricos y un almizcle discreto. Suave y nada empalagoso, para echarse generosamente en los meses de calor.",
  "fuentes": [
   "https://www.cronista.com/espana/actualidad-es/los-5-perfumes-de-mujer-que-nunca-defraudan-y-se-consiguen-en-mercadona-su",
   "https://miarevista.okdiario.com/belleza/perfume-mercadona-flores-blancas-verano.html",
   "https://www.parfumo.com/Perfumes/Mercadona/capitulo-floral",
   "https://finditapp.es/product/20348/eau-de-toilette-mujer-capitulo-floral"
  ]
 },
 {
  "nombre": "Elixir Fleur de Monoï",
  "marca": "Deliplus (Mercadona)",
  "clave": "elixir fleur de monoi deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Tiaré",
    "normalizado": "tiare",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "floral",
   "dulce"
  ],
  "estaciones": [
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Vacaciones en un frasco: tiaré, frangipani e ylang-ylang con vainilla y haba tonka. Cremoso y tropical, recuerda a aceite solar bueno. Vuelve por temporadas, en verano.",
  "fuentes": [
   "https://okdiario.com/economia/perfume-mas-vendido-mercadona-no-menos-fragancia-ideal-verano-11015071",
   "https://www.parfumo.com/Perfumes/Mercadona/elixir-fleur-de-monoi",
   "https://www.moncloa.com/2024/06/15/perfume-mercadona-lujo-2667912/4/"
  ]
 },
 {
  "nombre": "Aqua Royale Amber",
  "marca": "Deliplus (Mercadona)",
  "clave": "aqua royale amber deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "citrico",
   "ambar",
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
  "resumen": "Empieza cítrico, con limón y pomelo, y se va templando con jazmín, vainilla y ámbar. Frasco grande para usar a diario cuando se quiere frescor con algo de calidez.",
  "fuentes": [
   "https://www.trendencias.com/belleza/perfumes-citricos-mercadona-para-oler-al-mediterraneo-todo-ano-tener-mejor-animo",
   "https://www.moncloa.com/2026/04/07/mercadona-vende-botella-perfume-3369432/",
   "https://tienda.mercadona.es/product/21764/eau-toilette-mujer-aqua-royale-amber-frasco"
  ]
 },
 {
  "nombre": "Ámbar",
  "marca": "Deliplus (Mercadona)",
  "clave": "ambar deliplus (mercadona)",
  "concentracion": "EXTRAIT",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "ambar",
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
  "resumen": "Oud, ámbar y vainilla en formato extracto. Amaderado y cálido sin resultar bruto; se vende para mujer, pero lo puede llevar cualquiera.",
  "fuentes": [
   "https://www.trendencias.com/belleza/he-probado-uno-perfumes-mercadona-que-todas-mis-amigas-me-preguntan-porque-parece-lu",
   "https://www.parfumo.com/Perfumes/Mercadona/ambar",
   "https://finditapp.es/product/7436742/extrait-de-parfum-mujer-ambar"
  ]
 },
 {
  "nombre": "Petals",
  "marca": "Deliplus (Mercadona)",
  "clave": "petals deliplus (mercadona)",
  "concentracion": "EXTRAIT",
  "anio": 2024,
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
   "atalcado",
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
  "resumen": "Iris en primer plano, con la chispa de la pimienta rosa y un pachulí que lo oscurece. Un extracto empolvado y elegante, más adulto que dulce.",
  "fuentes": [
   "https://miarevista.okdiario.com/belleza/24217.html",
   "https://www.parfumo.com/Perfumes/Mercadona/petals",
   "https://officialpress.es/coleccion-exclusiva-perfumes-mercadona",
   "https://finditapp.es/product/7436564/extrait-de-parfum-mujer-petals"
  ]
 },
 {
  "nombre": "Vie",
  "marca": "Deliplus (Mercadona)",
  "clave": "vie deliplus (mercadona)",
  "concentracion": "EXTRAIT",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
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
  "resumen": "Neroli limpio, ylang-ylang carnoso y pachulí de base. Es el más floral y luminoso de los tres extractos femeninos de Mercadona.",
  "fuentes": [
   "https://miarevista.okdiario.com/belleza/24217.html",
   "https://www.parfumo.com/Perfumes/Mercadona/vie",
   "https://officialpress.es/coleccion-exclusiva-perfumes-mercadona"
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
