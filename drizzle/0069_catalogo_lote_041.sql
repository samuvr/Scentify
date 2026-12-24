-- Catalogo precargado: lote-041 (45 fichas).
-- Generado con `npm run catalogo -- lote-041` a partir de datos/catalogo/lote-041.json.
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
  "nombre": "Dune",
  "marca": "Dior",
  "clave": "dune dior",
  "concentracion": "EDT",
  "anio": 1991,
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
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
    "nombre": "Liquen",
    "normalizado": "liquen",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "ambar",
   "floral",
   "oriental",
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
  "resumen": "Una duna al atardecer: flores cálidas sobre ámbar seco, con algo de mineral y de piel al sol. No busca ser dulce ni bonito, y ahí está su encanto. Un clásico de los noventa con mucha personalidad.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/Dune/reviews/574480",
   "https://www.dior.com/en_int/beauty/products/dune-Y0000411.html"
  ]
 },
 {
  "nombre": "Dolce Vita",
  "marca": "Dior",
  "clave": "dolce vita dior",
  "concentracion": "EDT",
  "anio": 1995,
  "notas": [
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "afrutado",
   "calido-especiado",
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
  "resumen": "Melocotón y albaricoque especiados con canela sobre un sándalo cremoso. Tiene el aire optimista y opulento de los noventa, sin llegar a empalagar. Cálido, femenino y muy reconocible.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/dolce-vita-1995-eau-de-toilette",
   "https://www.dior.com/en_int/beauty/products/dolce-vita-Y0000410.html"
  ]
 },
 {
  "nombre": "Diorissimo",
  "marca": "Dior",
  "clave": "diorissimo dior",
  "concentracion": "EDT",
  "anio": 1956,
  "notas": [
   {
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Lila",
    "normalizado": "lila",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Amarilis",
    "normalizado": "amarilis",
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
    "nombre": "Azucena",
    "normalizado": "azucena",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Boronia",
    "normalizado": "boronia",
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
    "nombre": "Civeta",
    "normalizado": "civeta",
    "nivel": "FONDO",
    "orden": 11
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
  "resumen": "El muguete por excelencia: campanillas blancas recién cortadas, con sus hojas verdes y el rocío. Limpio y primaveral, pero con un fondo floral más carnal de lo que parece. Delicado y atemporal.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/Diorissimo_1956_Eau_de_Toilette",
   "https://www.dior.com/en_int/beauty/products/diorissimo-Y0000409.html"
  ]
 },
 {
  "nombre": "Dior Addict Rosy Glow",
  "marca": "Dior",
  "clave": "dior addict rosy glow dior",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Nata montada",
    "normalizado": "nata montada",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Rosa jugosa con lichi que acaba en una nube de nata y vainilla. Alegre, juvenil y sin complicaciones, más cercano a un brillo de labios que al Addict oscuro de siempre.",
  "fuentes": [
   "https://www.dior.com/en_ca/beauty/products/dior-addict-rosy-glow-Y0000180.html",
   "https://www.sephora.com/product/P520291",
   "https://nstperfume.com/2025/12/27/christian-dior-addict-peachy-glow-purple-glow-rosy-glow-new-fragrances/"
  ]
 },
 {
  "nombre": "Dior Addict Peachy Glow",
  "marca": "Dior",
  "clave": "dior addict peachy glow dior",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
   },
   {
    "nombre": "Nata montada",
    "normalizado": "nata montada",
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
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "El jazmín visto por su lado de melocotón, tierno y aterciopelado, sobre vainilla batida. Es el más solar del trío Glow. Dulce y ligero, para llevarlo a diario.",
  "fuentes": [
   "https://www.dior.com/en_gb/beauty/products/dior-addict-peachy-glow-Y0000181.html",
   "https://nstperfume.com/2025/12/27/christian-dior-addict-peachy-glow-purple-glow-rosy-glow-new-fragrances/"
  ]
 },
 {
  "nombre": "J'adore Intense",
  "marca": "Dior",
  "clave": "j'adore intense dior",
  "concentracion": "PARFUM",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 0
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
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
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "afrutado",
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
  "resumen": "El ramo de J'adore, más denso y dorado, con el jazmín teñido de albaricoque. La vainilla y el sándalo lo llevan a un terreno meloso y goloso que el original no pisa. Vistoso, para lucirlo de noche.",
  "fuentes": [
   "https://www.dior.com/en_int/beauty/products/jadore-intense-Y0000179.html",
   "https://www.sephora.fr/p/j-adore-intense---parfum-aux-notes-florales-et-miellees-800892.html",
   "https://www.asiae.co.kr/en/article/2026022610173298004"
  ]
 },
 {
  "nombre": "Idôle Now",
  "marca": "Lancôme",
  "clave": "idole now lancome",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
  "resumen": "Rosa luminosa y orquídea sobre una vainilla suave, más cálido que el Idôle original. La fórmula es breve y se entiende a la primera. Limpio, femenino y fácil de regalar.",
  "fuentes": [
   "https://www.lancome.ca/en/fragrance/idole-now/00772-LAC.html",
   "https://www.bloomingdales.com/shop/product/lancome-idole-now-eau-de-parfum?ID=4872456",
   "https://www.harrods.com/en-bn/p/lancome-idole-now-eau-de-parfum-100ml-000000000007466733",
   "https://www.tendance-parfums.com/en/idole-now-lancome.html"
  ]
 },
 {
  "nombre": "Idôle Peach'N Roses",
  "marca": "Lancôme",
  "clave": "idole peach'n roses lancome",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "afrutado",
   "floral",
   "dulce",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Melocotón jugoso y frutos rojos con una rosa aterciopelada que los sostiene. Es el Idôle más frutal y desenfadado. Para primavera, para el día y para quien quiere algo alegre.",
  "fuentes": [
   "https://www.lancome.co.uk/idole-peach-n-roses-eau-de-parfum/3614274509779.html",
   "https://www.dillards.com/p/LANCOME-IDOLE-PEACH-N-ROSES-EAU-DE-PARFUM/521101800",
   "https://nstperfume.com/2025/12/10/lancome-idole-peach-n-roses-new-perfume/"
  ]
 },
 {
  "nombre": "La Vie Est Belle L'Élixir Very Cherry",
  "marca": "Lancôme",
  "clave": "la vie est belle l'elixir very cherry lancome",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Cereza negra",
    "normalizado": "cereza negra",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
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
   "amaderado",
   "gourmand",
   "dulce"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Cereza negra y madura sobre un oud amable, suavizado con cacao y vainilla. La hoja de violeta pone un punto verde que frena el azúcar. El lado más nocturno y amaderado de la familia.",
  "fuentes": [
   "https://escentual.com/products/lancome-la-vie-est-belle-lelixir-very-cherry-eau-de-parfum",
   "https://www.theperfumeshop.com/lancome/la-vie-est-belle-very-cherry/eau-de-parfum-spray/p/41650EDPJU",
   "https://nstperfume.com/2026/05/26/lancome-la-vie-est-belle-lelixir-very-cherry-new-fragrance/"
  ]
 },
 {
  "nombre": "La Vie Est Belle Rose Extraordinaire",
  "marca": "Lancôme",
  "clave": "la vie est belle rose extraordinaire lancome",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Acorde gourmand",
    "normalizado": "acorde gourmand",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "atalcado",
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
  "resumen": "La Vie Est Belle con la rosa en primer plano y el praliné en segundo. El tallo verde y los cítricos le dan frescura al principio, y el iris deja un acabado empolvado. Más floral y menos goloso que el clásico.",
  "fuentes": [
   "https://www.lancome.co.uk/new/summer-savings/la-vie-est-belle-rose-extraordinaire/3614274104448.html",
   "https://www.parfumo.com/Perfumes/Lancome/la-vie-est-belle-rose-extraordinaire",
   "https://www.sephora.co.uk/p/lancome-la-vie-est-belle-rose-extraordinaire"
  ]
 },
 {
  "nombre": "La Vie Est Belle L'Éclat",
  "marca": "Lancôme",
  "clave": "la vie est belle l'eclat lancome",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "citrico",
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
  "resumen": "La versión luminosa de La Vie Est Belle, con azahar y mandarina donde el original pone praliné. La vainilla sigue ahí, pero más ligera. Buena puerta de entrada para quien encuentra pesado el clásico.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/lancome-la-vie-est-belle-leclat",
   "https://ramfabeauty.com/collections/sweet/products/la-vie-est-belle-leclat-l",
   "https://www.fragrancex.com/products/lancome/la-vie-est-belle-l-eclat-perfume",
   "https://nstperfume.com/2017/07/18/lancome-la-vie-est-belle-eclat-new-fragrance/"
  ]
 },
 {
  "nombre": "La Nuit Trésor Nude",
  "marca": "Lancôme",
  "clave": "la nuit tresor nude lancome",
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
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Rosa con vainilla y un coco cremoso que recuerda a la piel después de la playa. Mucho más ligero que La Nuit Trésor, sin su incienso ni su praliné. Dulce, cercano y veraniego.",
  "fuentes": [
   "https://scentverdict.com/perfume/lancome-la-nuit-tresor-nude-eau-de-toilette",
   "https://www.tendance-parfums.com/en/la-nuit-tresor-nude-eau-de-toilette-lancome.html",
   "https://nstperfume.com/2020/01/31/lancome-la-nuit-tresor-nude-new-fragrance/"
  ]
 },
 {
  "nombre": "Irresistible Very Floral",
  "marca": "Givenchy",
  "clave": "irresistible very floral givenchy",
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
    "nombre": "Agua de coco",
    "normalizado": "agua de coco",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Notas solares",
    "normalizado": "notas solares",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
    "orden": 9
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Irresistible en versión solar: rosa con flores blancas y un toque de agua de coco. La grosella le da chispa y el fondo se queda limpio y almizclado. Radiante, para los meses de buen tiempo.",
  "fuentes": [
   "https://www.givenchybeauty.com/int/en/p/irresistible-F10100210.html",
   "https://dillards.com/p/givenchy-irresistible-very-floral-eau-de-parfum/517896215",
   "https://nstperfume.com/2023/11/24/givenchy-irresistible-very-floral-new-perfume"
  ]
 },
 {
  "nombre": "Irresistible Rose Velvet",
  "marca": "Givenchy",
  "clave": "irresistible rose velvet givenchy",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "floral",
   "chipre",
   "almizclado",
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
  "resumen": "Una rosa roja y aterciopelada apoyada en pachulí, con grosella negra para darle jugo. Tiene más cuerpo y más sombra que el Irresistible original. Elegante, de otoño y de noche.",
  "fuentes": [
   "https://www.givenchybeauty.com/ca/en/p/irresistible-rose-velvet-F10100199.html",
   "https://www.parfumo.com/Perfumes/Givenchy/irresistible-givenchy-eau-de-parfum-rose-velvet",
   "https://nstperfume.com/2022/12/28/givenchy-irresistible-rose-velvet-new-perfume"
  ]
 },
 {
  "nombre": "L'Interdit",
  "marca": "Givenchy",
  "clave": "l'interdit givenchy",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "floral",
   "amaderado",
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
  "resumen": "Las flores blancas de L'Interdit con más aire y un arranque de naranja amarga. El vetiver y el pachulí siguen debajo, pero sin la oscuridad del agua de perfume. Más cómodo para el día.",
  "fuentes": [
   "https://www.givenchybeauty.com/ca/en/p/linterdit-P069310.html",
   "https://theperfumeshop.com/givenchy/linterdit/eau-de-toilette-spray/p/20130EDTJU",
   "https://www.parfumo.com/Parfums/Givenchy/L_Interdit_2018"
  ]
 },
 {
  "nombre": "L'Interdit Intense",
  "marca": "Givenchy",
  "clave": "l'interdit intense givenchy",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Sésamo",
    "normalizado": "sesamo",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "oriental",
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
  "resumen": "Azahar y tuberosa sobre una vainilla acuerada con sésamo negro tostado, que es lo que lo hace distinto. El pachulí y el vetiver le dan profundidad. El L'Interdit de noche, denso y seductor.",
  "fuentes": [
   "https://www.givenchybeauty.com/int/en/p/l-interdit-intense-F10100146.html",
   "https://www.johnlewis.com/givenchy-l-interdit-eau-de-parfum-intense/p5130821?size=50ml",
   "https://www.parfumo.com/Perfumes/Givenchy/l-interdit-2020-eau-de-parfum-intense"
  ]
 },
 {
  "nombre": "Gentleman Boisée",
  "marca": "Givenchy",
  "clave": "gentleman boisee givenchy",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Humo",
    "normalizado": "humo",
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
   "amaderado",
   "especiado",
   "atalcado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "El iris de Gentleman vestido de maderas, con cacao seco y un rastro de leña quemada. La pimienta y el cilantro lo mantienen despierto. Sobrio y elegante, perfecto para oficina en invierno.",
  "fuentes": [
   "https://www.givenchybeauty.com/ca/en/p/gentleman-boisee-P011119.html",
   "https://www.parfumo.com/Perfumes/Givenchy/gentleman-eau-de-parfum-boisee"
  ]
 },
 {
  "nombre": "Xeryus Rouge",
  "marca": "Givenchy",
  "clave": "xeryus rouge givenchy",
  "concentracion": "EDT",
  "anio": 1995,
  "notas": [
   {
    "nombre": "Kumquat",
    "normalizado": "kumquat",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cactus",
    "normalizado": "cactus",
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
    "nombre": "Pimiento rojo",
    "normalizado": "pimiento rojo",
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
    "nombre": "Hoja de cedro",
    "normalizado": "hoja de cedro",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "calido-especiado",
   "amaderado",
   "oriental",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Pimiento rojo picante con kumquat y un cactus verde, una combinación que sigue sonando rara y buena. Se seca en cedro y ámbar cálidos. Masculino noventero de los que aún tienen fieles.",
  "fuentes": [
   "https://www.givenchybeauty.com/us/p/xeryus-rouge-F10100074.html",
   "https://osmoz.com/perfumes/givenchy/865/xeryus-rouge",
   "https://escentual.com/products/givenchy-xeryus-rouge-eau-de-toilette-spray"
  ]
 },
 {
  "nombre": "Aqua Allegoria Rosa Rossa",
  "marca": "Guerlain",
  "clave": "aqua allegoria rosa rossa guerlain",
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
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
  "resumen": "Rosa fresca con lichi y grosella negra, como un zumo de frutas rojas con pétalos. El fondo es suave y apenas dulce. Ligero y alegre, para primavera.",
  "fuentes": [
   "https://www.escentual.com/aquaallegoria34/",
   "https://guerlain.com/sa/en-sa/p/aqua-allegoria-rosa-rossa---eau-de-toilette-P014405.html",
   "https://www.fragrancereview.com/perfume/guerlain-aqua-allegoria-rosa-rossa/"
  ]
 },
 {
  "nombre": "Aqua Allegoria Rosa Rossa Forte",
  "marca": "Guerlain",
  "clave": "aqua allegoria rosa rossa forte guerlain",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "afrutado",
   "amaderado",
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
  "resumen": "La Rosa Rossa con más peso: la rosa se vuelve aterciopelada y se junta con melocotón blanco y pera. Sándalo, pachulí y vainilla alargan el fondo. Más envolvente que fresca.",
  "fuentes": [
   "https://www.dillards.com/p/guerlain-aqua-allegoria-rosa-rossa-forte-eau-de-parfum-refillable-spray/515520288",
   "https://www.notino.ie/-/pd/GUR14877",
   "https://www.guerlain.com/int/en-int/p/aqua-allegoria-forte-rosa-rossa-forte---eau-de-parfum-G014470.html"
  ]
 },
 {
  "nombre": "Aqua Allegoria Bosca Vanilla Forte",
  "marca": "Guerlain",
  "clave": "aqua allegoria bosca vanilla forte guerlain",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Eucalipto",
    "normalizado": "eucalipto",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Siempreviva",
    "normalizado": "siempreviva",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Madera flotante",
    "normalizado": "madera flotante",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "amaderado",
   "dulce",
   "aromatico",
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
  "resumen": "Una vainilla de playa salvaje, secada al sol y rodeada de madera de deriva y ciprés. El eucalipto y la siempreviva le dan un aire de monte mediterráneo. Para quien quiere vainilla sin postre.",
  "fuentes": [
   "https://www.selfridges.com/FR/en/product/guerlain-aqua-allegoria-forte-bosca-vanilla-eau-de-parfum_R04217160",
   "https://www.dillards.com/p/guerlain-aqua-allegoria-bosca-vanilla-forte-eau-de-parfum/517339719",
   "https://nstperfume.com/2023/08/05/guerlain-aqua-allegoria-bosca-vanilla-forte-oud-yuzu-forte-rosa-palissandro-forte-new-"
  ]
 },
 {
  "nombre": "Aqua Allegoria Nerolia Vetiver",
  "marca": "Guerlain",
  "clave": "aqua allegoria nerolia vetiver guerlain",
  "concentracion": "EDT",
  "anio": 2022,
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Higo",
    "normalizado": "higo",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Neroli limpio y soleado con un higo verde y un vetiver que lo deja seco. La albahaca y el petit grain refuerzan el frescor de huerto. Unisex, muy cómodo en verano.",
  "fuentes": [
   "https://www.scento.com/perfumes/aqua-allegoria-nerolia-vetiver-guerlain.md",
   "https://www.tendance-parfums.com/en/aqua-allegoria-nerolia-vetiver.html"
  ]
 },
 {
  "nombre": "Aqua Allegoria Herba Fresca",
  "marca": "Guerlain",
  "clave": "aqua allegoria herba fresca guerlain",
  "concentracion": "EDT",
  "anio": 1999,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Trébol",
    "normalizado": "trebol",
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
    "nombre": "Té verde",
    "normalizado": "te verde",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "verde",
   "fresco",
   "citrico",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Hierba mojada, menta y limón: como pisar descalzo un jardín recién regado. El té verde y el muguete lo dejan transparente. De los frescos más verdes y refrescantes que hay, aunque dura poco.",
  "fuentes": [
   "https://www.harrods.com/en-gb/p/guerlain-aqua-allegoria-herba-fresca-eau-de-toilette-125ml-000000000007159316",
   "https://www.escentual.com/blog/2014/06/18/guerlain-aqua-allegoria-collection-review/",
   "https://www.guerlain.com/int/en-int/p/aqua-allegoria-herba-fresca-eau-de-toilette-G014393.html"
  ]
 },
 {
  "nombre": "Insolence",
  "marca": "Guerlain",
  "clave": "insolence guerlain",
  "concentracion": "EDT",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "atalcado",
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
  "resumen": "Violeta a todo volumen con frutos rojos, entre el caramelo antiguo y la laca. El iris y el haba tonka lo rematan en polvos de tocador. Descarado y muy Guerlain: o encanta o cansa.",
  "fuentes": [
   "https://boisdejasmin.com/?p=645",
   "https://www.guerlain.com/int/en-int/p/les-legendaires-insolence---eau-de-toilette-G014324.html",
   "https://www.theperfumeshop.com/guerlain/insolence/eau-de-toilette-spray/p/22062EDTJU"
  ]
 },
 {
  "nombre": "La Petite Robe Noire Intense",
  "marca": "Guerlain",
  "clave": "la petite robe noire intense guerlain",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Arándano",
    "normalizado": "arandano",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Algodón de azúcar",
    "normalizado": "algodon de azucar",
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
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "gourmand",
   "afrutado",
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
  "resumen": "La cereza de la original deja sitio al arándano y la frambuesa, con algodón de azúcar alrededor. Rosa y pachulí evitan que se quede en golosina. Dulce, coqueta y con buena estela.",
  "fuentes": [
   "https://www.selfridges.com/NL/en/cat/guerlain-la-petite-robe-noire-intense-eau-de-parfum_397-77002296-G013198/",
   "https://www.notino.co.uk/guerlain/la-petite-robe-noire-intense-eau-de-parfum-for-women-239156",
   "https://www.guerlain.com/int/en-int/p/la-petite-robe-noire-eau-de-parfum-intense-G014565.html"
  ]
 },
 {
  "nombre": "Barénia Intense",
  "marca": "Hermès",
  "clave": "barenia intense hermes",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Lirio mariposa",
    "normalizado": "lirio mariposa",
    "nivel": "CORAZON",
    "orden": 0
   },
   {
    "nombre": "Roble",
    "normalizado": "roble",
    "nivel": "FONDO",
    "orden": 1
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "chipre",
   "cuero",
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
  "resumen": "Barénia con el cuero más marcado y la madera de roble en primer término. El lirio mariposa sigue dando luz, pero el pachulí lo arrastra hacia lo cálido y sensual. Un chipre actual con mucho porte.",
  "fuentes": [
   "https://www.hermes.com/us/en/product/barenia-eau-de-parfum-intense-V116304V0/",
   "https://www.hermes.com/uk/en/product/barenia-eau-de-parfum-intense-refill-V116305V0/",
   "https://www.parfumo.com/Perfumes/Hermes/barenia-eau-de-parfum-intense"
  ]
 },
 {
  "nombre": "H24",
  "marca": "Hermès",
  "clave": "h24 hermes",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Notas metálicas",
    "normalizado": "notas metalicas",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "aromatico",
   "verde",
   "fougere",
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
  "resumen": "El H24 más hondo: la salvia sigue fresca, pero el musgo de roble la oscurece y la vuelve boscosa. Queda ese acabado de metal caliente que distingue a la línea. Masculino moderno que no se parece a casi nada.",
  "fuentes": [
   "https://www.hermes.com/cz/en/product/h24-eau-de-parfum-V109329V0/",
   "https://www.spacenk.com/uk/fragrance/personal-fragrance/fragrance/h24-eau-de-parfum-UK200052757.html",
   "https://www.theperfumeshop.com/hermes/h24/eau-de-parfum-spray/p/71570EDPJU"
  ]
 },
 {
  "nombre": "Twilly d'Hermès Eau Poivrée",
  "marca": "Hermès",
  "clave": "twilly d'hermes eau poivree hermes",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
   "especiado",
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
  "resumen": "Rosa fresca con un buen golpe de pimienta rosa y pachulí de fondo. Más seca y con más carácter que la Twilly de jengibre y tuberosa. Sencilla de leer y nada cursi.",
  "fuentes": [
   "https://www.hermes.com/us/en/product/twilly-d-hermes-eau-poivree-eau-de-parfum-V107175V0/",
   "https://theperfumeshop.com/hermes/twilly-dhermes-eau-poivree/eau-de-parfum-spray/p/24541EDPJU"
  ]
 },
 {
  "nombre": "Twilly d'Hermès Eau Ginger",
  "marca": "Hermès",
  "clave": "twilly d'hermes eau ginger hermes",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "floral",
   "especiado",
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
  "resumen": "Jengibre confitado y peonía rosada con un cedro limpio debajo. Chispeante y un poco dulce, tiene el picante justo para no ser un floral más. La Twilly más primaveral.",
  "fuentes": [
   "https://www.hermes.com/us/en/product/twilly-d-hermes-eau-ginger-eau-de-parfum-V103949V0/",
   "https://www.woolworths.co.za/prod/_/A-505851434",
   "https://nstperfume.com/2021/06/01/hermes-twilly-dhermes-eau-ginger-new-fragrance"
  ]
 },
 {
  "nombre": "Un Jardin sur le Toit",
  "marca": "Hermès",
  "clave": "un jardin sur le toit hermes",
  "concentracion": "EDT",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Hierba",
    "normalizado": "hierba",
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Tierra",
    "normalizado": "tierra",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "verde",
   "afrutado",
   "floral",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "El jardín de la azotea de Hermès en París: manzana, pera y hierba con rosas en maceta. Un fondo de tierra húmeda le da realismo. Verde, amable y para cualquiera.",
  "fuentes": [
   "https://www.hermes.com/us/en/product/un-jardin-sur-le-toit-eau-de-toilette-V28103/",
   "https://osmoz.com/perfumes/hermes/2868/un-jardin-sur-le-toit",
   "https://www.scento.com/perfumes/un-jardin-sur-le-toit-hermes"
  ]
 },
 {
  "nombre": "Eau de Rhubarbe Écarlate",
  "marca": "Hermès",
  "clave": "eau de rhubarbe ecarlate hermes",
  "concentracion": "EDC",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Lantana",
    "normalizado": "lantana",
    "nivel": "CORAZON",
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
   "fresco",
   "afrutado",
   "almizclado",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Ruibarbo crujiente, ácido y un poco dulce, suavizado por almizcle blanco. Refresca como una colonia sin recurrir a los cítricos de siempre. Original y muy agradable con calor.",
  "fuentes": [
   "https://www.hermes.com/us/en/product/eau-de-rhubarbe-ecarlate-eau-de-cologne-V107155V0/",
   "https://www.tendance-parfums.com/en/eau-de-rhubarbe-ecarlate.html?variante=234008",
   "https://harrods.com/en-gb/p/hermes-eau-de-rhubarbe-ecarlate-eau-de-cologne-100ml-000000000005574858"
  ]
 },
 {
  "nombre": "Coco Mademoiselle Crush Absolu",
  "marca": "Chanel",
  "clave": "coco mademoiselle crush absolu chanel",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
  "resumen": "Coco Mademoiselle cambia la naranja por lichi y se vuelve más ambarada y cremosa. La rosa, el jazmín y el pachulí siguen siendo reconocibles, envueltos en vainilla. Más cálida y nocturna que la original.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/coco-mademoiselle-crush-absolu",
   "https://www.bustle.com/beauty/chanel-coco-mademoiselle-crush-absolu-olivier-polge",
   "https://nstperfume.com/2026/07/14/chanel-coco-mademoiselle-crush-absolu-new-fragrance/"
  ]
 },
 {
  "nombre": "Coco Mademoiselle",
  "marca": "Chanel",
  "clave": "coco mademoiselle chanel",
  "concentracion": "EDT",
  "anio": 2002,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "citrico",
   "chipre",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "La Mademoiselle más ligera, con pomelo chispeante y un lichi que alegra la rosa y el jazmín. El pachulí está, pero domesticado por el almizcle. Fresca y pulida, ideal para el día.",
  "fuentes": [
   "https://www.chanel.com/us/fragrance/p/116460/coco-mademoiselle-eau-de-toilette-spray/",
   "https://www.sephora.com/product/coco-mademoiselle-P246502",
   "https://johnlewis.com/chanel-coco-mademoiselle-eau-de-toilette-spray/p1701209"
  ]
 },
 {
  "nombre": "Allure Homme Sport Superleggera",
  "marca": "Chanel",
  "clave": "allure homme sport superleggera chanel",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un Allure Homme Sport más intenso y pegado a la piel, con pomelo jugoso y maderas ambaradas. El almizcle blanco le da presencia sin quitarle limpieza. Deportivo, pero apto para salir.",
  "fuentes": [
   "https://www.chanel.com/us/fragrance/p/123410/allure-homme-sport-superleggera-eau-de-parfum-spray/",
   "https://www.sephora.com/product/allure-homme-sport-superleggera-eau-de-parfum-spray-P520192"
  ]
 },
 {
  "nombre": "Allure Homme Sport Cologne",
  "marca": "Chanel",
  "clave": "allure homme sport cologne chanel",
  "concentracion": "EDC",
  "anio": 2007,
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "citrico",
   "fresco",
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
  "resumen": "Un chorro de cítricos con aldehídos, limpio como una camisa recién planchada. Las especias y el cedro le dan algo de cuerpo antes de quedarse en almizcle. El Allure Sport para los días de más calor.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/Chanel/Allure_Homme_Sport_Cologne_Sport",
   "https://makeup.uk/product/8728",
   "https://www.osmoz.com/perfumes/chanel/1633/allure-homme-sport-cologne-sport"
  ]
 },
 {
  "nombre": "Allure Homme Édition Blanche",
  "marca": "Chanel",
  "clave": "allure homme edition blanche chanel",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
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
   "citrico",
   "amaderado",
   "dulce",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Limón cremoso sobre sándalo y vainilla, a medio camino entre una tarta de limón y una madera pulida. El vetiver lo mantiene seco y elegante. De los frescos masculinos con más clase.",
  "fuentes": [
   "https://www.chanel.com/us/fragrance/p/127470/allure-homme-edition-blanche-eau-de-parfum-spray/",
   "https://www.chanel.com/fr/parfums/p/127450/allure-homme-edition-blanche-eau-de-parfum-vaporisateur/"
  ]
 },
 {
  "nombre": "Égoïste",
  "marca": "Chanel",
  "clave": "egoiste chanel",
  "concentracion": "EDT",
  "anio": 1990,
  "notas": [
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Caoba",
    "normalizado": "caoba",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "amaderado",
   "calido-especiado",
   "oriental",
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
  "resumen": "Sándalo cremoso con rosa y canela, un masculino opulento que no pide permiso. Nada que ver con el Platinum, que es fresco y metálico. Un clásico de Chanel para el frío y para arreglarse.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Chanel/Egoiste_Eau_de_Toilette",
   "https://www.tendance-parfums.com/en/chanel-egoiste.html",
   "https://www.chanel.com/hu/fragrance/p/114460/egoiste-eau-de-toilette-spray/"
  ]
 },
 {
  "nombre": "Bloom Intense",
  "marca": "Gucci",
  "clave": "bloom intense gucci",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Dama de noche",
    "normalizado": "dama de noche",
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
    "nombre": "Coco",
    "normalizado": "coco",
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
   "floral",
   "afrutado",
   "chipre",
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
  "resumen": "Las flores blancas de Bloom con más calor: jazmín, azahar y dama de noche sobre pachulí y coco. La pera y el jengibre le dan una salida más viva. Pleno y femenino, para quien Bloom se le quedaba corto.",
  "fuentes": [
   "https://www.ulta.com/p/bloom-eau-de-parfum-intense-pimprod2037961?sku=2607426",
   "https://refinery29.com/en-us/shop/product/bloom-eau-de-parfum-intense-11333701",
   "https://www.fragrancenet.com/write_review?variant_id=307816"
  ]
 },
 {
  "nombre": "Flora Gorgeous Orchid",
  "marca": "Gucci",
  "clave": "flora gorgeous orchid gucci",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Orquídea vainilla",
    "normalizado": "orquidea vainilla",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Notas ozónicas",
    "normalizado": "notas ozonicas",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "dulce",
   "floral",
   "gourmand",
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
  "resumen": "Vainilla con brisa marina: dulce, pero con un aire salino que la aligera. La orquídea hace de puente entre las dos caras. El Flora más goloso y a la vez el más fácil de llevar con calor.",
  "fuentes": [
   "https://www.lookfantastic.com/p/gucci-flora-gorgeous-orchid-eau-de-parfum-100ml/16712526/?rctxt=fbt",
   "https://bloomingdales.com/shop/product/gucci-flora-gorgeous-orchid-eau-de-parfum?ID=5268671",
   "https://nstperfume.com/2024/05/30/gucci-flora-gorgeous-orchid-new-fragrance"
  ]
 },
 {
  "nombre": "Guilty Absolu de Parfum pour Femme",
  "marca": "Gucci",
  "clave": "guilty absolu de parfum pour femme gucci",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Mandora",
    "normalizado": "mandora",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Glicinia",
    "normalizado": "glicinia",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Amaretto",
    "normalizado": "amaretto",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "gourmand",
   "floral",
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
  "resumen": "Café con amaretto y vainilla, con la glicinia de Guilty asomando entre medias. La almendra amarga y el pachulí le dan un punto adulto. Goloso, oscuro y claramente de noche.",
  "fuentes": [
   "https://niceonesa.com/en/gucci-guilty-absolu-de-parfum-pour-femme-for-women-parfum-n39347",
   "https://www.theperfumeshop.com/gucci/guilty-absolu-de-parfum-pour-femme/parfum-spray/p/33610PRFJU",
   "https://www.harrods.com/en-gb/p/gucci-guilty-absolu-de-parfum-pour-femme-60ml-000000000007830823"
  ]
 },
 {
  "nombre": "Chloé Intense",
  "marca": "Chloé",
  "clave": "chloe intense chloe",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "La rosa de Chloé con frambuesa y un fondo de maderas modernas que la hace durar. Pierde el aire jabonoso de la original y gana sensualidad. Más de tarde y noche que de mañana.",
  "fuentes": [
   "https://chloe.com/us/fragrance_cod31040647os.html?SizeId=2",
   "https://www.theperfumeshop.com/chloe/chloe-intense/eau-de-parfum-spray/p/14820EDPJU",
   "https://www.parfumo.com/Parfums/Chloe/chloe-l-eau-de-parfum-intense"
  ]
 },
 {
  "nombre": "Chloé Lumineuse",
  "marca": "Chloé",
  "clave": "chloe lumineuse chloe",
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
  "resumen": "Rosa y jazmín bañados en una vainilla ligera. Más cálida que la Chloé clásica, conserva su limpieza y suma un punto solar. Tierna y fácil de llevar.",
  "fuentes": [
   "https://www.chloe.com/en-gb/p/fragrances/eau-de-parfum/CHCA50187554.html",
   "https://www.woolworths.co.za/prod/_/A-508071494",
   "https://www.theperfumeshop.com/chloe/chloe-lumineuse/eau-de-parfum-spray/p/14810EDPJU"
  ]
 },
 {
  "nombre": "Chloé Naturelle",
  "marca": "Chloé",
  "clave": "chloe naturelle chloe",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Cidra",
    "normalizado": "cidra",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Mimosa",
    "normalizado": "mimosa",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Una rosa de jardín con cidra y grosella, menos pulida y más verde que la Chloé de siempre. La mimosa deja un final suave y empolvado. Natural y luminosa, para el día a día.",
  "fuentes": [
   "https://chloe.com/gb/fragrance_cod46774448gq.html",
   "https://eu.lookfantastic.com/p/chloe-eau-de-parfum-naturelle-50ml/13097993/"
  ]
 },
 {
  "nombre": "Nomade Jasmin Naturel",
  "marca": "Chloé",
  "clave": "nomade jasmin naturel chloe",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Dátil",
    "normalizado": "datil",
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
   "floral",
   "gourmand",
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
  "resumen": "Jazmín con dátil, una pareja golosa que huele a fruta seca y a flor caliente. La vainilla y el sándalo lo redondean sin pasarse de azúcar. También se ha vendido como Nomade Naturelle.",
  "fuentes": [
   "https://lookfantastic.com/p/chloe-nomade-eau-de-parfum-naturelle-75ml/13497083",
   "https://www.sephora.co.uk/p/chloe-nomade-jasmin-natural-eau-de-parfum?partnertype=Content",
   "https://www.parfumo.com/Perfumes/Chloe/nomade-jasmin-naturel"
  ]
 },
 {
  "nombre": "Nomade Lumière d'Égypte",
  "marca": "Chloé",
  "clave": "nomade lumiere d'egypte chloe",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Loto",
    "normalizado": "loto",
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
    "nombre": "Kyphi",
    "normalizado": "kyphi",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "floral",
   "resinoso",
   "fresco",
   "especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Loto azul y jazmín sobre un kyphi resinoso, el incienso del antiguo Egipto en clave luminosa. Es la cara diurna de Nuit d'Égypte: más aérea y acuática. Un floral distinto para primavera.",
  "fuentes": [
   "https://www.chloe.com/en-gb/p/fragrances/eau-de-parfum/CHCA50195374.html",
   "https://www.parfumo.com/Perfumes/Chloe/nomade-lumiere-d-egypte"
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
