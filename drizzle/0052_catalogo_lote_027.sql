-- Catalogo precargado: lote-027 (39 fichas).
-- Generado con `npm run catalogo -- lote-027` a partir de datos/catalogo/lote-027.json.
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
  "nombre": "Supremacy in Heaven",
  "marca": "Afnan",
  "clave": "supremacy in heaven afnan",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Té verde",
    "normalizado": "te verde",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "citrico",
   "fresco",
   "almizclado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Cítrico limpio que se apoya en el té verde y en un toque ácido de grosella negra. El fondo de almizcle y sándalo es suave y no pesa. Buena opción para calor, oficina y diario.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/afnan-supremacy-in-heaven",
   "https://www.notino.co.uk/afnan/supremacy-in-heaven-eau-de-parfum-unisex/",
   "https://makeup.uk/product/520214/"
  ]
 },
 {
  "nombre": "Turathi Electric",
  "marca": "Afnan",
  "clave": "turathi electric afnan",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   }
  ],
  "familias": [
   "afrutado",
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
  "resumen": "Fruta jugosa y cítricos chispeantes, con la pera y el pomelo en primer plano. El azahar aporta luz y la vainilla con almizcle redondea sin volverlo empalagoso. Alegre y pensado para el buen tiempo.",
  "fuentes": [
   "https://www.galaxus.ch/en/s6/product/afnan-turathi-electric-eau-de-parfum-90-ml-fragrances-59273232",
   "https://www.notino.fr/afnan/turathi-electric-eau-de-parfum-mixte/",
   "https://www.fragrancenet.com/cologne/afnan/afnan-turathi-electric/eau-de-parfum"
  ]
 },
 {
  "nombre": "Turathi Brown",
  "marca": "Afnan",
  "clave": "turathi brown afnan",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Notas ozónicas",
    "normalizado": "notas ozonicas",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Notas especiadas",
    "normalizado": "notas especiadas",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Notas balsámicas",
    "normalizado": "notas balsamicas",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
    "nivel": "FONDO",
    "orden": 8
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
  "resumen": "Ámbar y pachulí con un punto aireado que evita que resulte espeso. Las especias y la vainilla le dan calor, y la rosa asoma sobre un fondo balsámico. Elegante para noches de entretiempo y frío.",
  "fuentes": [
   "https://www.perfume.com/afnan/afnan-turathi-brown/men-cologne",
   "https://www.parfumo.com/Perfumes/Afnan_Perfumes/turathi-brown",
   "https://beautyhouse.com/products/afnan-turathi-brown-eau-de-parfum-for-men",
   "https://scentverdict.com/perfume/afnan-turathi-brown-eau-de-parfum"
  ]
 },
 {
  "nombre": "Historic Olmeda",
  "marca": "Afnan",
  "clave": "historic olmeda afnan",
  "concentracion": "EDP",
  "anio": 2022,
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
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "fresco-especiado",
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
  "resumen": "Apertura viva de pimienta rosa, cardamomo y enebro, con el pomelo dando chispa. El cedro y la nuez moscada marcan un corazón seco, y el pachulí se suaviza con almizcle y un guiño de manzana. Versátil y con aire formal.",
  "fuentes": [
   "https://www.notino.co.uk/afnan/historic-olmeda-eau-de-parfum-unisex/p-16174520/",
   "https://www.anabis.com/uk/Afnan-Historic-Olmeda.html",
   "https://www.parfumo.com/Perfumes/Afnan_Perfumes/historic-olmeda"
  ]
 },
 {
  "nombre": "Modest Une pour Homme",
  "marca": "Afnan",
  "clave": "modest une pour homme afnan",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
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
  "resumen": "Bergamota y pimienta con lavanda limpia, en la línea de los masculinos frescos de gran proyección. El elemí añade un matiz resinoso y el ambroxán sostiene un fondo seco de vetiver y pachulí. Comodín para casi todo el año.",
  "fuentes": [
   "https://uae.afnan.com/products/modest-une",
   "https://www.bjutip.com/afnan/afnan-modest-une-homme-edp-m-100-ml",
   "https://www.notino.fr/afnan/modest-une-pour-homme-eau-de-parfum-pour-homme/"
  ]
 },
 {
  "nombre": "Inara Black",
  "marca": "Afnan",
  "clave": "inara black afnan",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Especias",
    "normalizado": "especias",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "calido-especiado",
   "amaderado",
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
  "resumen": "Maderas con un filo herbal que pronto se calientan con especias y ámbar. El cuero y el almizcle dejan un rastro oscuro y seco. Sobrio, más de noche y de frío que de diario.",
  "fuentes": [
   "https://www.notino.co.uk/afnan/inara-black-eau-de-parfum-unisex/",
   "https://www.bjutip.com/afnan-inara-black-edp-u-100-ml",
   "https://scentverdict.com/perfume/afnan-inara-black-eau-de-parfum"
  ]
 },
 {
  "nombre": "Sharaf Blend",
  "marca": "Zimaya",
  "clave": "sharaf blend zimaya",
  "concentracion": "EXTRAIT",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Dátil",
    "normalizado": "datil",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
   "gourmand",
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
  "resumen": "Dátil y especias en una salida de postre oriental. La vainilla y el praliné espesan el corazón, con la tuberosa apenas insinuada, y el benjuí y el haba tonka lo alargan. Dulce, denso y para noches frías.",
  "fuentes": [
   "https://arvellafragrance.com/collections/vendors/products/sharaf-blend-extrait-de-parfum",
   "https://www.notino.co.uk/zimaya/sharaf-blend-eau-de-parfum-unisex/",
   "https://lyko.com/da/zimaya/zimaya-sharaf-blend-exp-100-ml"
  ]
 },
 {
  "nombre": "Sharaf The Club",
  "marca": "Zimaya",
  "clave": "sharaf the club zimaya",
  "concentracion": "EXTRAIT",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
    "nombre": "Abedul",
    "normalizado": "abedul",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "afrutado",
   "chipre",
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
  "resumen": "Piña y manzana sobre un abedul ahumado, el contraste clásico entre fruta y humo. El azahar lo aclara y el musgo de roble le da un final seco y con cuerpo. Llamativo, sirve igual de día que para salir.",
  "fuentes": [
   "https://lyko.com/en/zimaya/zimaya-sharaf-the-club-exp-100-ml",
   "https://belvish.com/products/zimaya-sharaf-the-club-extrait-de-parfum-for-men",
   "https://www.notino.fr/zimaya/sharaf-the-club-eau-de-parfum-pour-femme/"
  ]
 },
 {
  "nombre": "Hawwa Pink",
  "marca": "Zimaya",
  "clave": "hawwa pink zimaya",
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
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
  "resumen": "Rosa y peonía con el jugo del lichi y la pera, en clave femenina y luminosa. El almizcle blanco y un vetiver discreto mantienen el final limpio. Fácil de llevar en primavera y a diario.",
  "fuentes": [
   "https://lyko.com/en/zimaya/zimaya-hawwa-pink-edp-u-100-ml",
   "https://www.notino.fr/zimaya/hawwa-pink-eau-de-parfum-pour-femme/",
   "https://scentverdict.com/perfume/zimaya-hawwa-pink-eau-de-parfum"
  ]
 },
 {
  "nombre": "Hawas Elixir",
  "marca": "Rasasi",
  "clave": "hawas elixir rasasi",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Artemisa",
    "normalizado": "artemisa",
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
    "nombre": "Chocolate negro",
    "normalizado": "chocolate negro",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "dulce",
   "aromatico",
   "gourmand",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La cara golosa de la familia Hawas. Menta y lavanda frescas chocan con el chocolate negro y el benjuí, y la vainilla con haba tonka se queda al final. Dulce, envolvente y muy de noche.",
  "fuentes": [
   "https://www.bjutip.com/rasasi-hawas-elixir-edp-u-100-ml",
   "https://scentverdict.com/perfume/rasasi-hawas-elixir-eau-de-parfum",
   "https://www.decantx.com/products/rasasi-hawas-elixir-eau-de-parfum-unisex"
  ]
 },
 {
  "nombre": "Hawas Fire",
  "marca": "Rasasi",
  "clave": "hawas fire rasasi",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Notas minerales",
    "normalizado": "notas minerales",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "marino",
   "ambar",
   "aromatico",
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
  "resumen": "Salvia esclarea que se abre a un corazón salino con un hilo de jazmín. El ámbar y las notas minerales calientan el conjunto, como roca al sol junto al mar. Más cálido que los Hawas acuáticos.",
  "fuentes": [
   "https://lyko.com/da/rasasi/rasasi-hawas-fire-edp-u-100-ml",
   "https://www.scento.com/perfumes/hawas-fire-rasasi.md",
   "https://www.decantx.com/products/rasasi-hawas-fire-eau-de-parfum-unisex"
  ]
 },
 {
  "nombre": "Hawas Malibu",
  "marca": "Rasasi",
  "clave": "hawas malibu rasasi",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "afrutado",
   "citrico",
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
  "resumen": "Piña y cítricos con aire de vacaciones en la salida. La lavanda y el iris lo vuelven más limpio, y el haba tonka con cashmeran deja un fondo dulce y mullido. Festivo, pensado para el verano.",
  "fuentes": [
   "https://www.scento.com/perfumes/hawas-malibu-rasasi.md",
   "https://www.decantx.com/products/rasasi-hawas-malibu-eau-de-parfum-unisex",
   "https://www.parfumo.com/Perfumes/Rasasi/hawas-malibu"
  ]
 },
 {
  "nombre": "Hawas for Her",
  "marca": "Rasasi",
  "clave": "hawas for her rasasi",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Granada",
    "normalizado": "granada",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "afrutado",
   "floral",
   "dulce",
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
  "resumen": "Granada y manzana con el amargor del pomelo, seguidas de un jazmín empolvado por el iris. El praliné endulza un fondo de pachulí y vetiver que le da estructura. Femenino moderno que aguanta de la tarde a la noche.",
  "fuentes": [
   "https://scentverdict.com/perfume/rasasi-hawas-for-her-eau-de-parfum",
   "https://www.ferwer.com/product/14789",
   "https://www.notino.co.uk/rasasi/hawas-for-her/"
  ]
 },
 {
  "nombre": "Dhan Al Oudh Al Nokhba",
  "marca": "Rasasi",
  "clave": "dhan al oudh al nokhba rasasi",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Fresa",
    "normalizado": "fresa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "oriental",
   "amaderado",
   "especiado",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oud especiado al que una fresa casi caramelizada quita aspereza. La madera sigue presente de principio a fin y el almizcle la suaviza. Curioso y con carácter, para quien quiera un oud menos severo.",
  "fuentes": [
   "https://www.bjutip.com/rasasi-dhan-al-oudh-al-nokhba-edp-40-ml",
   "https://makeup.jp/en/product/521148",
   "https://www.carrefouruae.com/mafuae/en/perfumes/rasasi-dhan-al-oudh-al-nokhba-for-unisex-eau-de-parfum-spray-1-3-ounce/p"
  ]
 },
 {
  "nombre": "La Yuqawam pour Femme",
  "marca": "Rasasi",
  "clave": "la yuqawam pour femme rasasi",
  "concentracion": "EDP",
  "anio": 2012,
  "notas": [
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Leche",
    "normalizado": "leche",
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
   "calido-especiado",
   "oriental",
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
  "resumen": "Incienso aclarado con cítricos que da paso a canela y ylang-ylang. El sándalo lechoso del fondo lo vuelve cremoso y muy pegado a la piel. Femenino, cálido y poco convencional.",
  "fuentes": [
   "https://www.notino.fr/rasasi/la-yuqawam-eau-de-parfum-pour-femme/",
   "https://www.fragrancex.com/products/rasasi/rasasi-layuqawam-pour-femme-perfume",
   "https://scentverdict.com/perfume/rasasi-la-yuqawam-femme-eau-de-parfum"
  ]
 },
 {
  "nombre": "Fattan pour Homme",
  "marca": "Rasasi",
  "clave": "fattan pour homme rasasi",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "citrico",
   "chipre",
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
  "resumen": "Pomelo y pimienta rosa sobre un armazón de vetiver y cedro. El musgo de roble y el benjuí dan un final algo terroso y cálido. Masculino clásico y pulcro, cómodo para trabajar.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Rasasi/Fattan_pour_Homme",
   "https://makeup.uk/product/502879",
   "https://www.intenseoud.com/products/fattan-for-men-edp-eau-de-parfum-50-ml-1-7-oz-by-rasasi-with-velvet-pouch"
  ]
 },
 {
  "nombre": "Club de Nuit Intense Woman",
  "marca": "Armaf",
  "clave": "club de nuit intense woman armaf",
  "concentracion": "EDP",
  "anio": 2015,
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Comino",
    "normalizado": "comino",
    "nivel": "CORAZON",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "floral",
   "calido-especiado",
   "oriental",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Rosa oscura cargada de azafrán y especias. El pachulí y el oud le dan profundidad, y la vainilla con ámbar evita que resulte áspera. Potente y nocturna, lejos del tono frutal del Club de Nuit femenino.",
  "fuentes": [
   "https://www.notino.co.uk/armaf/club-de-nuit-intense-woman-eau-de-parfum-for-women/p-16080973",
   "https://www.scento.com/perfume-database/perfumes/armaf-club-de-nuit-intense-woman",
   "https://scentverdict.com/perfume/armaf-club-de-nuit-intense-woman-eau-de-parfum"
  ]
 },
 {
  "nombre": "Club de Nuit Lionheart Man",
  "marca": "Armaf",
  "clave": "club de nuit lionheart man armaf",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "dulce",
   "aromatico",
   "tabaco",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Lavanda mentolada que se derrite en vainilla y benjuí. La miel y el tabaco dominan el final con un dulzor denso y masculino. Hecho para salir en los meses fríos.",
  "fuentes": [
   "https://fragplace.com/en/fragrances/98513/armaf/club-de-nuit-lionheart-man",
   "https://www.intenseoud.com/collections/fruity/products/club-de-nuit-lionheart-man-eau-de-parfum-spray-100ml-3-4-oz-by-ar",
   "https://www.parfumo.com/Perfumes/Armaf/lionheart-man"
  ]
 },
 {
  "nombre": "Club de Nuit Bling",
  "marca": "Armaf",
  "clave": "club de nuit bling armaf",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas florales",
    "normalizado": "notas florales",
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
   "citrico",
   "floral",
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
  "resumen": "Cítricos brillantes y un velo floral abstracto que Armaf describe más con imágenes que con ingredientes. Termina en vainilla y maderas suaves. Sencillo, limpio y dulce sin exceso.",
  "fuentes": [
   "https://armaf.com/products/club-de-nuit-bling",
   "https://www.intenseoud.com/en-ca/products/club-de-nuit-bling-eau-de-parfum-spray-75ml-2-5-oz-by-armaf",
   "https://www.parfumo.com/Perfumes/Armaf/club-de-nuit-bling"
  ]
 },
 {
  "nombre": "Club de Nuit Imperiale",
  "marca": "Armaf",
  "clave": "club de nuit imperiale armaf",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
   "floral",
   "afrutado",
   "almizclado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Rosa y lichi con una pizca de nuez moscada, entre lo fresco y lo cremoso. El almizcle y la vainilla redondean el corazón, y el cashmeran con cedro le da un fondo elegante. Femenina, pulida y con buena presencia.",
  "fuentes": [
   "https://www.argos.co.uk/product/9795529",
   "https://www.scento.com/perfume-database/perfumes/armaf-club-de-nuit-imperiale",
   "https://www.allbeauty.com/p/armaf-club-de-nuit-imperiale-eau-de-parfum-spray-105ml/14605821",
   "https://www.fragrancenet.com/perfume/armaf/armaf-club-de-nuit-imperiale/eau-de-parfum"
  ]
 },
 {
  "nombre": "Club de Nuit Oud",
  "marca": "Armaf",
  "clave": "club de nuit oud armaf",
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
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Fruta de la pasión",
    "normalizado": "fruta de la pasion",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Cipriol",
    "normalizado": "cipriol",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "afrutado",
   "amaderado",
   "oriental",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Cesta de fruta madura sobre un oud amable y muy arropado. Las flores hacen de puente hacia un fondo de sándalo, ámbar y vainilla. Opulento, más jugoso que ahumado.",
  "fuentes": [
   "https://www.ozhairandbeauty.com/products/armaf-club-de-nuit-oud-parfum-105ml",
   "https://www.anabis.com/uk/Armaf-Club-de-Nuit-Oud-PAR-U-105-ml.html",
   "https://www.perfumenz.co.nz/products/club-de-nuit-oud-by-armaf-105ml-parfum",
   "https://www.scento.com/perfume-database/perfumes/armaf-club-de-nuit-oud"
  ]
 },
 {
  "nombre": "Odyssey Mega",
  "marca": "Armaf",
  "clave": "odyssey mega armaf",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "fresco-especiado",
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
  "resumen": "Cítricos con jengibre y menta que arrancan con mucha energía. La piña y la salvia forman un corazón entre frutal y herbal, y el haba tonka suaviza el cedro del fondo. Masculino fresco para usar sin pensar.",
  "fuentes": [
   "https://www.notino.co.uk/armaf/odyssey-mega-eau-de-parfum-for-men/",
   "https://www.scento.com/perfume-database/perfumes/armaf-odyssey-mega",
   "https://lyko.com/en/armaf/armaf-odyssey-mega-limited-edition-edp-m-100-ml"
  ]
 },
 {
  "nombre": "Odyssey Candee",
  "marca": "Armaf",
  "clave": "odyssey candee armaf",
  "concentracion": "EDP",
  "anio": 2024,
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
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Fruta de la pasión",
    "normalizado": "fruta de la pasion",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "afrutado",
   "dulce",
   "gourmand"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Golosina de frutos rojos y melocotón bañada en caramelo. La fruta de la pasión pone el punto ácido y el pachulí evita que todo sea azúcar. Juvenil, divertida y muy dulce.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Armaf/odyssey-candee",
   "https://www.notino.co.uk/armaf/odyssey-candee-eau-de-parfum-for-women/",
   "https://www.fragrancenet.com/perfume/armaf/armaf-odyssey-candee/eau-de-parfum"
  ]
 },
 {
  "nombre": "Ventana pour Homme",
  "marca": "Armaf",
  "clave": "ventana pour homme armaf",
  "concentracion": "EDP",
  "anio": 2017,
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Maderas preciosas",
    "normalizado": "maderas preciosas",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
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
  "resumen": "Pomelo y mandarina sobre un corazón aromático de lavanda y geranio. El vetiver y el cedro marcan un fondo seco con algo de ámbar. Masculino equilibrado, adecuado para el día a día.",
  "fuentes": [
   "https://scentverdict.com/perfume/armaf-ventana-pour-homme-eau-de-parfum",
   "https://fragplace.com/en/fragrances/15990/armaf/ventana-pour-homme",
   "https://www.notino.co.uk/armaf/ventana-pour-homme-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "Hunter Intense",
  "marca": "Armaf",
  "clave": "hunter intense armaf",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "aromatico",
   "amaderado",
   "citrico",
   "fougere"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Salida cítrica con cardamomo y un corazón de geranio y lavanda de corte tradicional. El vetiver y el cedro lo llevan a un final seco y limpio. Masculino de siempre, discreto y práctico.",
  "fuentes": [
   "https://www.bjutip.com/men-perfumes/armaf-hunter-intense-edt-m-100-ml",
   "https://theskinfit.com/products/armaf-hunter-intense-for-men-eau-de-toilette-100ml",
   "https://www.parfumo.com/Perfumes/Armaf/hunter-intense-eau-de-toilette"
  ]
 },
 {
  "nombre": "Tres Nuit",
  "marca": "Armaf",
  "clave": "tres nuit armaf",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Notas especiadas",
    "normalizado": "notas especiadas",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "aromatico",
   "verde",
   "fresco",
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
  "resumen": "Limón y verbena muy verdes, con el tacto frío del iris y la violeta. La lavanda refuerza el aire de barbería fina y el sándalo cierra con suavidad. Fresco, clásico y con porte.",
  "fuentes": [
   "https://www.decantx.com/products/armaf-tres-nuit-eau-de-parfum-for-men",
   "https://arvellafragrance.com/collections/armaf/products/tres-nuit-edp",
   "https://www.intenseoud.com/en-gb/collections/swiss-arabian/products/tres-nuit-pour-homme-edp-spray-100ml-3-4-oz-by-armaf"
  ]
 },
 {
  "nombre": "Le Parfait pour Homme",
  "marca": "Armaf",
  "clave": "le parfait pour homme armaf",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Notas especiadas",
    "normalizado": "notas especiadas",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "afrutado",
   "chipre",
   "citrico",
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
  "resumen": "Piña y grosella negra con el filo del limón, sobre flores apenas especiadas. El pachulí y el ámbar gris dan cuerpo, con la vainilla puliendo el final. Frutal masculino que funciona en casi cualquier plan.",
  "fuentes": [
   "https://www.anabis.com/uk/Armaf-Le-Parfait-Homme-EDP-M-100-ml.html",
   "https://www.orientfragance.com/en/products/le-parfait-pour-homme-100ml-eau-de-parfum-armaf",
   "https://fragplace.com/en/fragrances/74292/armaf/le-parfait-pour-homme"
  ]
 },
 {
  "nombre": "Island Bliss",
  "marca": "Armaf",
  "clave": "island bliss armaf",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Frutos del bosque",
    "normalizado": "frutos del bosque",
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
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Notas lácteas",
    "normalizado": "notas lacteas",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "dulce",
   "afrutado",
   "gourmand",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Bayas silvestres y coco cremoso con un fondo de vainilla. El azahar y el nenúfar aportan frescura para que no sea solo postre. Playera, suave y de las que apetecen con calor.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/armaf-island-bliss",
   "https://www.notino.co.uk/armaf/island-bliss-eau-de-parfum-for-women/",
   "https://lyko.com/no/armaf/armaf-island-bliss-edp-100-ml"
  ]
 },
 {
  "nombre": "Yum Yum",
  "marca": "Armaf",
  "clave": "yum yum armaf",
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
    "nombre": "Frutos del bosque",
    "normalizado": "frutos del bosque",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Notas atalcadas",
    "normalizado": "notas atalcadas",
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
   "afrutado",
   "dulce",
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
  "resumen": "Cereza y bayas con un toque de naranja, como un batido con flores por encima. La vainilla lo hace cremoso y el fondo queda empolvado y suave. Coqueta y golosa sin llegar a densa.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/armaf-yum-yum",
   "https://perfumes.la/products/yum-yum-by-armaf-for-women-3-4-oz-edp-spray",
   "https://www.parfumo.com/Perfumes/Armaf/yum-yum",
   "https://scentverdict.com/perfume/armaf-yum-yum-eau-de-parfum"
  ]
 },
 {
  "nombre": "Amber Oud Tobacco Edition",
  "marca": "Al Haramain",
  "clave": "amber oud tobacco edition al haramain",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Anís estrellado",
    "normalizado": "anis estrellado",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Frutas desecadas",
    "normalizado": "frutas desecadas",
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
   "tabaco",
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
  "resumen": "Hoja de tabaco rodeada de canela, jengibre y clavo. La vainilla y el cacao la endulzan, y la fruta seca del fondo recuerda a una tienda de pipas. Cálido, abundante y claramente invernal.",
  "fuentes": [
   "https://www.anabis.com/uk/Al-Haramain-Amber-Oud-Tobacco-Edition-EdP-60ml.html",
   "https://perfumebox.com/collections/al-haramain/products/mc-alhtob",
   "https://www.parfumo.com/Perfumes/Al_Haramain/amber-oud-tobacco-edition"
  ]
 },
 {
  "nombre": "Amber Oud Carbon Edition",
  "marca": "Al Haramain",
  "clave": "amber oud carbon edition al haramain",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "aromatico",
   "marino",
   "amaderado",
   "fougere"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Lavanda y romero con brisa marina, más cerca de un fougère limpio que de un oud. La salvia y el geranio mantienen el tono herbal, y el cedro con musgo lo asienta. Fresco, serio y fácil de usar.",
  "fuentes": [
   "https://www.notino.co.uk/al-haramain/amber-oud-carbon-edition-eau-de-parfum-unisex/",
   "https://www.anabis.com/uk/Al-Haramain-Amber-Oud-Carbon-Edition-EDP-U-100-ml.html",
   "https://www.decantx.com/products/al-haramain-amber-oud-carbon-edition-eau-the-parfum-unisex"
  ]
 },
 {
  "nombre": "Amber Oud Aqua Dubai",
  "marca": "Al Haramain",
  "clave": "amber oud aqua dubai al haramain",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Melón",
    "normalizado": "melon",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "afrutado",
   "citrico",
   "dulce",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Melón y piña muy maduros sobre una salida verde y cítrica. El gálbano y el petit grain sostienen la frescura mientras el almizcle y la vainilla dulcifican. Exuberante y veraniego, con mucha presencia.",
  "fuentes": [
   "https://lyko.com/en/al-haramain/al-haramain-amber-oud-aqua-dubai-extrait-de-parfum-100-ml",
   "https://www.notino.fr/al-haramain/amber-oud-aqua-dubai-extrait-de-parfum-mixte/",
   "https://beautyworld-middle-east.ae.messefrankfurt.com/dubai/en/exhibitor-search.detail.html/al-haramain-perfumes-mfg--ou"
  ]
 },
 {
  "nombre": "Amber Oud Dubai Night",
  "marca": "Al Haramain",
  "clave": "amber oud dubai night al haramain",
  "concentracion": "EXTRAIT",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
   }
  ],
  "familias": [
   "oriental",
   "amaderado",
   "floral",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Rosa y oud encendidos por el azafrán y el toque resinoso del elemí. El haba tonka y el ámbar suavizan un fondo con algo de musgo. Nocturno y ceremonioso, para abrigo y ocasiones.",
  "fuentes": [
   "https://lyko.com/en/al-haramain/al-haramain-amber-oud-dubai-night-extrait-de-parfum-u-100-ml",
   "https://www.notino.fr/al-haramain/amber-oud-dubai-night-extrait-de-parfum-mixte/",
   "https://www.tjhughes.co.uk/collections/all/products/al-haramain-amber-oud-dubai-night-extrait-de-parfum-75ml"
  ]
 },
 {
  "nombre": "Amber Oud Ruby Edition",
  "marca": "Al Haramain",
  "clave": "amber oud ruby edition al haramain",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
   "ambar",
   "dulce",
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
  "resumen": "Almendra amarga y azafrán en una apertura brillante, casi de azúcar quemado. El jazmín y el cedro la airean y el ámbar gris la proyecta lejos. Muy difusivo, conviene dosificarlo.",
  "fuentes": [
   "https://www.notino.co.uk/al-haramain/amber-oud-ruby-edition-eau-de-parfum-unisex/p-16159778/",
   "https://www.superdrug.com/fragrance/unisex-perfume/al-haramain-amber-oud-ruby-edition-eau-de-parfum-120ml/p/mp-00285167",
   "https://www.anabis.com/uk/Al-Haramain-Amber-Oud-Ruby-Edition-EDP-U-60-ml.html"
  ]
 },
 {
  "nombre": "Amber Oud White Edition",
  "marca": "Al Haramain",
  "clave": "amber oud white edition al haramain",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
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
   }
  ],
  "familias": [
   "floral",
   "almizclado",
   "citrico",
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
  "resumen": "Ramo de flores claras con jazmín, rosa y fresia tras una salida de naranja. El pachulí y la vainilla dan un fondo pulido y ligeramente dulce. Pese al nombre, luminoso y sin rastro de oud pesado.",
  "fuentes": [
   "https://www.notino.co.uk/al-haramain/amber-oud-white-edition-eau-de-parfum-unisex/",
   "https://www.anabis.com/uk/Al-Haramain-Amber-Oud-White-Edition-EDP-U-100-ml.html",
   "https://www.decantx.com/products/al-haramain-amber-oud-white-edition-eau-the-parfum-unisex"
  ]
 },
 {
  "nombre": "Amber Oud Bleu Edition",
  "marca": "Al Haramain",
  "clave": "amber oud bleu edition al haramain",
  "concentracion": "EDP",
  "anio": 2022,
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "citrico",
   "amaderado",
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
  "resumen": "Pomelo y menta con pimienta rosa, en el molde de los azules masculinos. El jengibre prolonga la chispa y el olíbano añade seriedad a las maderas. Polivalente, válido para oficina y para salir.",
  "fuentes": [
   "https://www.anabis.com/uk/Al-Haramain-Amber-Oud-Bleu-Edition-EdP-60ml.html",
   "https://www.notino.fr/al-haramain/amber-oud-bleu-edition-eau-de-parfum-mixte/p-16159574/",
   "https://fragrancesline.com/products/amber-oud-bleu-edition",
   "https://www.decantx.com/products/al-haramain-amber-oud-bleu-edition-eau-the-parfum-unisex"
  ]
 },
 {
  "nombre": "L'Aventure Femme",
  "marca": "Al Haramain",
  "clave": "l'aventure femme al haramain",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Frutos del bosque",
    "normalizado": "frutos del bosque",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "almizclado",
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
  "resumen": "Piña y grosella negra con bayas silvestres en una entrada jugosa. La rosa y la fresia la hacen más femenina, y el sándalo con vainilla la cierra cálida. Frutal floral vistoso y fácil de combinar.",
  "fuentes": [
   "https://www.tjhughes.co.uk/products/al-haramain-laventure-femme-eau-de-parfum-100ml",
   "https://www.notino.fr/al-haramain/laventure-femme-eau-de-parfum-pour-femme/",
   "https://almanaar.co.uk/products/l-aventure-femme-eau-de-parfum-100ml-al-haramain",
   "https://scentverdict.com/perfume/al-haramain-perfumes-laventure-femme-eau-de-parfum"
  ]
 },
 {
  "nombre": "L'Aventure Intense",
  "marca": "Al Haramain",
  "clave": "l'aventure intense al haramain",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
   "citrico",
   "amaderado",
   "chipre",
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
  "resumen": "Limón y elemí con un punto resinoso sobre maderas y flores discretas. El pachulí con ámbar da un final más oscuro y persistente. Masculino directo, con más peso que un cítrico al uso.",
  "fuentes": [
   "https://scentverdict.com/perfume/al-haramain-perfumes-laventure-intense-eau-de-parfum",
   "https://www.galaxus.ch/en/s6/product/al-haramain-laventure-intense-eau-de-parfum-100-ml-fragrances-32370048",
   "https://www.superdrug.com/p/mp-00043685"
  ]
 },
 {
  "nombre": "L'Aventure Blanche",
  "marca": "Al Haramain",
  "clave": "l'aventure blanche al haramain",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "citrico",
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
  "resumen": "Cítricos y lavanda limpios con una rosa fresca al lado. La grosella negra y el iris animan un corazón de flores blancas, y el sándalo apenas calienta el final. Aireada, de sensación recién lavada.",
  "fuentes": [
   "https://www.maxaroma.com/fragrance/unisex/al-haramain-laventure-blanche/pid/14356/4",
   "https://tripletraders.com/en-ca/collections/unisex-fragrances/products/laventure-blanche-eau-de-parfum-by-al-haramain-10",
   "https://www.parfumo.com/Parfums/Al_Haramain/L_Aventure_Blanche"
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
