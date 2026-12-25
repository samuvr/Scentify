-- Catalogo precargado: lote-053 (27 fichas).
-- Generado con `npm run catalogo -- lote-053` a partir de datos/catalogo/lote-053.json.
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
  "nombre": "Dior Addict Eau Fraîche",
  "marca": "Dior",
  "clave": "dior addict eau fraiche dior",
  "concentracion": "EDT",
  "anio": 2014,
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
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 4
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
  "resumen": "Comparte nombre con Addict, pero no su vainilla: aquí hay pomelo, muguete y almizcle limpio. Fresco, ligero y con ese aire de recién duchada. Para calor y para no molestar a nadie.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dior/Dior_Addict_Eau_Fraiche_2014",
   "https://www.tjhughes.co.uk/products/5073474-dior-addict-eau-fraiche-eau-de-toilette-100ml",
   "https://dior.com/en_cy/beauty/products/dior-addict-Y0062848.html"
  ]
 },
 {
  "nombre": "Poison Girl",
  "marca": "Dior",
  "clave": "poison girl dior",
  "concentracion": "EDT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "citrico",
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
  "resumen": "Poison Girl con más zumo de naranja y menos peso. El neroli y la rosa airean el haba tonka y la vainilla, que siguen poniendo el lado goloso. Una opción más diurna que el agua de perfume.",
  "fuentes": [
   "https://www.mightyape.co.nz/product/christian-dior-poison-girl-perfume-edt-100ml/32209468",
   "https://www.theperfumeshop.com/ie/dior/poison-girl/eau-de-toilette-for-her/p/17150EDTJU",
   "https://www.dillards.com/p/dior-poison-girl-eau-de-toilette/506914940"
  ]
 },
 {
  "nombre": "Idôle L'Intense",
  "marca": "Lancôme",
  "clave": "idole l'intense lancome",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
   }
  ],
  "familias": [
   "floral",
   "amaderado",
   "dulce",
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
  "resumen": "El Idôle de siempre con más cuerpo: la rosa y el jazmín se apoyan en sándalo, vainilla y pachulí. La naranja amarga le da una entrada chispeante. Más cálido y adulto que el original.",
  "fuentes": [
   "https://scentverdict.com/perfume/lancome-idole-lintense-eau-de-parfum",
   "https://www.notino.co.uk/lancome/idole-lintense-eau-de-parfum-for-women/",
   "https://www.lancome.co.uk/discover-lancome/discover-idole.html"
  ]
 },
 {
  "nombre": "Trésor in Love",
  "marca": "Lancôme",
  "clave": "tresor in love lancome",
  "concentracion": "EDP",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Nectarina",
    "normalizado": "nectarina",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
   "floral",
   "afrutado",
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
  "resumen": "Un Trésor rejuvenecido, con nectarina y pera en lugar de los melocotones densos del clásico. La rosa y el jazmín quedan ligeros y el cedro lo deja limpio. Alegre, para primavera.",
  "fuentes": [
   "https://www.notino.co.uk/lancome/tresor-in-love-eau-de-parfum-for-women/",
   "https://www.fragrancex.com/products/lancome/tresor-in-love-perfume",
   "https://www.fragrancedirect.co.uk/p/lancome-tresor-in-love-eau-de-parfum-30ml/11077819"
  ]
 },
 {
  "nombre": "Magnifique",
  "marca": "Lancôme",
  "clave": "magnifique lancome",
  "concentracion": "EDP",
  "anio": 2008,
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Nagarmotha",
    "normalizado": "nagarmotha",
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
   "floral",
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
  "resumen": "Rosa y azafrán sobre maderas secas, una idea poco habitual en la perfumería comercial de su época. La nagarmotha le da un fondo terroso y algo ahumado. Rojo, elegante y con más carácter del que aparenta.",
  "fuentes": [
   "https://nstperfume.com/2008/06/13/lancome-magnifique-new-perfume",
   "https://scentverdict.com/perfume/lancome-magnifique-eau-de-parfum",
   "https://www.osmoz.com/perfumes/lancome/3572/magnifique"
  ]
 },
 {
  "nombre": "Irresistible Fraîche",
  "marca": "Givenchy",
  "clave": "irresistible fraiche givenchy",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "floral",
   "fresco",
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
  "resumen": "La rosa de Irresistible aligerada con naranja dulce y pimienta rosa. El almizcle blanco y el cedro la dejan limpia y luminosa. Sencilla y alegre, para el día.",
  "fuentes": [
   "https://www.givenchybeauty.com/ca/en/p/irresistible-P036752.html",
   "https://johnlewis.com/givenchy-irresistible-eau-de-toilette-fraiche/p6048384",
   "https://www.ferwer.com/irresistible-givenchy-fraiche-eau-de-toilette-for-women"
  ]
 },
 {
  "nombre": "Gentleman Intense",
  "marca": "Givenchy",
  "clave": "gentleman intense givenchy",
  "concentracion": "EDT",
  "anio": 2021,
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "aromatico",
   "amaderado",
   "atalcado",
   "especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "El iris azul de Gentleman con cardamomo y albahaca al principio y un ciprés que lo vuelve más seco. La cumarina deja un final suave. Aseado, con más fondo que el agua de tocador normal.",
  "fuentes": [
   "https://www.givenchybeauty.com/int/en/p/gentleman-givenchy-F10100148.html",
   "https://www.notino.co.uk/givenchy/gentleman-givenchy-intense-eau-de-toilette-for-men/",
   "https://johnlewis.com/givenchy-gentleman-givenchy-eau-de-toilette-intense/p5542741"
  ]
 },
 {
  "nombre": "Aqua Allegoria Oud Yuzu Forte",
  "marca": "Guerlain",
  "clave": "aqua allegoria oud yuzu forte guerlain",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Yuzu",
    "normalizado": "yuzu",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "amaderado",
   "citrico",
   "ambar",
   "fresco"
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
  "resumen": "Oud para quien no se atreve con el oud: el yuzu ácido lo ilumina y el neroli lo limpia. El fondo es de madera seca, con vetiver y cedro. Un contraste bien resuelto entre frescura y hondura.",
  "fuentes": [
   "https://www.selfridges.com/FR/en/product/guerlain-aqua-allegoria-forte-oud-yuzu-eau-de-parfum_R04217162",
   "https://www.dillards.com/p/guerlain-aqua-allegoria-oud-yuzu-forte-eau-de-parfum/517339725",
   "https://nstperfume.com/2023/08/05/guerlain-aqua-allegoria-bosca-vanilla-forte-oud-yuzu-forte-rosa-palissandro-forte-new-"
  ]
 },
 {
  "nombre": "Aqua Allegoria Florabloom",
  "marca": "Guerlain",
  "clave": "aqua allegoria florabloom guerlain",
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
    "nombre": "Lima",
    "normalizado": "lima",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "fresco",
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
  "resumen": "Tuberosa con mango y un toque de coco, pero contada con ligereza. La violeta y el iris la empolvan un poco y la lima la despierta. Una flor blanca de verano para quien suele encontrarlas pesadas.",
  "fuentes": [
   "https://www.dillards.com/p/guerlain-aqua-allegoria-florabloom-eau-de-toilette/518192782",
   "https://harrods.com/en-ua/p/guerlain-aqua-allegoria-florabloom-eau-de-toilette-75ml-000000000007550101",
   "https://www.parfumo.com/Perfumes/Guerlain/aqua-allegoria-florabloom"
  ]
 },
 {
  "nombre": "Aqua Allegoria Bergamote Calabria",
  "marca": "Guerlain",
  "clave": "aqua allegoria bergamote calabria guerlain",
  "concentracion": "EDT",
  "anio": 2017,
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "CORAZON",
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
   "citrico",
   "fresco",
   "fresco-especiado",
   "almizclado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Bergamota de principio a fin, con la piel, el zumo y la hoja. El jengibre y el cardamomo le dan un cosquilleo picante y el almizcle la alarga algo. Unisex y muy refrescante.",
  "fuentes": [
   "https://nstperfume.com/2017/02/15/guerlain-bergamote-calabria-new-fragrance",
   "https://www.harrods.com/en-gb/p/guerlain-aqua-allegoria-bergamote-calabria-eau-de-toilette-125ml-000000000007159308",
   "https://johnlewis.com/guerlain-aqua-allegoria-bergamote-calabria-eau-de-toilette/p6090151"
  ]
 },
 {
  "nombre": "L'Homme Idéal Cool",
  "marca": "Guerlain",
  "clave": "l'homme ideal cool guerlain",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
  "resumen": "La almendra de L'Homme Idéal servida con hielo, menta y naranja. El neroli y las notas de agua la hacen muy veraniega sin perder su seña de identidad. Fácil, limpio y con un punto original.",
  "fuentes": [
   "https://www.notino.ie/guerlain/lhomme-ideal-cool",
   "https://www.parfumo.com/Perfumes/Guerlain/L_Homme_Ideal_Cool",
   "https://www.selfridges.com/CA/en/cat/guerlain-lhomme-ideal-cool-eau-de-toilette_397-77002296-G030391/"
  ]
 },
 {
  "nombre": "L'Instant de Guerlain",
  "marca": "Guerlain",
  "clave": "l'instant de guerlain guerlain",
  "concentracion": "EDP",
  "anio": 2003,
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
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "SALIDA",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "ambar",
   "dulce",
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
  "resumen": "Magnolia cremosa bañada en miel de cítricos y ámbar. Es cálida y envolvente, con el sello Guerlain pero sin polvo antiguo. Femenina, serena y muy bien hecha.",
  "fuentes": [
   "https://www.escentual.com/guerlain/fragrances-for-women/linstant-de-guerlain/linstantdeguerlain03/",
   "https://www.guerlain.com/ca/fr-ca/p/les-legendaires-linstant-de-guerlain---eau-de-parfum-G014319.html",
   "https://guerlainperfumes.blogspot.com/2015/02/linstant-de-guerlain-c2003.html",
   "https://www.osmoz.com/perfumes/guerlain/3535/l-instant-de-guerlain"
  ]
 },
 {
  "nombre": "Champs-Élysées",
  "marca": "Guerlain",
  "clave": "champs-elysees guerlain",
  "concentracion": "EDT",
  "anio": 1996,
  "notas": [
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Melón",
    "normalizado": "melon",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Flor de almendro",
    "normalizado": "flor de almendro",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Hibisco",
    "normalizado": "hibisco",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Lila",
    "normalizado": "lila",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Madera de almendro",
    "normalizado": "madera de almendro",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   "floral",
   "atalcado",
   "afrutado",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Mimosa amarilla y esponjosa con almendra, rosa y un ramo de flores de primavera. Alegre y muy de los noventa, con un final suave de vainilla y madera. Un Guerlain luminoso y sin misterio.",
  "fuentes": [
   "https://fragplace.com/fragrances/13259/guerlain/champs-elysees-eau-de-toilette",
   "https://www.guerlain.com/int/en-int/p/les-legendaires-champs-elysees---eau-de-toilette-G014322.html",
   "https://scentverdict.com/perfume/guerlain-champs-elysees-eau-de-toilette"
  ]
 },
 {
  "nombre": "24 Faubourg",
  "marca": "Hermès",
  "clave": "24 faubourg hermes",
  "concentracion": "EDP",
  "anio": 1995,
  "notas": [
   {
    "nombre": "Jacinto",
    "normalizado": "jacinto",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Flor de saúco",
    "normalizado": "flor de sauco",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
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
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "floral",
   "ambar",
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
  "resumen": "Un gran ramo de flores blancas al sol, dorado y opulento, sobre ámbar y vainilla. Tiene la elegancia de un pañuelo de seda, y también su formalidad. Para ocasiones y para quien no teme hacerse notar.",
  "fuentes": [
   "https://www.tendance-parfums.com/en/24-faubourg-eau-de-parfum-hermes.html",
   "https://www.parfumo.com/Perfumes/Hermes/24_Faubourg_Eau_de_Parfum",
   "https://www.hermes.com/us/en/product/24-faubourg-eau-de-parfum-V107376V0/"
  ]
 },
 {
  "nombre": "Calèche",
  "marca": "Hermès",
  "clave": "caleche hermes",
  "concentracion": "EDT",
  "anio": 1961,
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "floral",
   "chipre",
   "amaderado",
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
  "resumen": "El primer perfume femenino de Hermès: aldehídos chispeantes, flores bien peinadas y un fondo seco de maderas y musgo. Sobrio, distinguido y nada dulce. Un clásico para quien disfruta de lo clásico.",
  "fuentes": [
   "https://theperfumeshop.com/hermes/caleche/eau-de-toilette-spray/p/24500EDTJU",
   "https://www.parfumo.com/Perfumes/Hermes/Caleche",
   "https://www.hermes.com/us/en/product/caleche-eau-de-toilette-V107391V0/"
  ]
 },
 {
  "nombre": "Elixir des Merveilles",
  "marca": "Hermès",
  "clave": "elixir des merveilles hermes",
  "concentracion": "EDP",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Bálsamo de Perú",
    "normalizado": "balsamo de peru",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Roble",
    "normalizado": "roble",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "ambar",
   "amaderado",
   "gourmand",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Piel de naranja confitada con caramelo, resinas y maderas. Donde Eau des Merveilles es salada y seca, el Elixir es goloso y de abrigo. Acogedor, original y muy de invierno.",
  "fuentes": [
   "https://www.scento.com/perfumes/elixir-des-merveilles-hermes.md",
   "https://spacenk.com/uk/fragrance/personal-fragrance/fragrance/elixir-des-merveilles-eau-de-parfum-MUK200052781.html",
   "https://nstperfume.com/2006/09/08/hermes-elixir-des-merveilles-fragrance-review/"
  ]
 },
 {
  "nombre": "Eau de Citron Noir",
  "marca": "Hermès",
  "clave": "eau de citron noir hermes",
  "concentracion": "EDC",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Limón negro",
    "normalizado": "limon negro",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Té negro",
    "normalizado": "te negro",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "citrico",
   "amaderado",
   "fresco-especiado",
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
  "resumen": "Limón ácido junto a limón negro seco, con té y una madera ligeramente ahumada. Una colonia con sombra, más seria que las cítricas de siempre. Muy buena para el calor cuando hay que ir arreglado.",
  "fuentes": [
   "https://www.hermes.com/us/en/product/eau-de-citron-noir-eau-de-cologne-V40409/",
   "https://nstperfume.com/2018/04/18/hermes-eau-de-citron-noir-fragrance-review/"
  ]
 },
 {
  "nombre": "Terre d'Hermès Eau Très Fraîche",
  "marca": "Hermès",
  "clave": "terre d'hermes eau tres fraiche hermes",
  "concentracion": "EDT",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "citrico",
   "amaderado",
   "fresco",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Terre d'Hermès con la naranja recién exprimida y un golpe de agua fría. El geranio y el cedro mantienen el parecido, pero con mucha menos tierra. El Terre para julio y agosto.",
  "fuentes": [
   "https://www.decantx.com/products/hermes-terre-dhermes-eau-tres-fraiche-eau-de-toilette-for-men",
   "https://nstperfume.com/2014/02/27/hermes-terre-dhermes-eau-tres-fraiche-new-fragrance/",
   "https://osmoz.com/perfumes/hermes/7726/terre-d-hermes-eau-tres-fraiche"
  ]
 },
 {
  "nombre": "Cristalle",
  "marca": "Chanel",
  "clave": "cristalle chanel",
  "concentracion": "EDT",
  "anio": 1974,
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
    "nombre": "Gálbano",
    "normalizado": "galbano",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Jacinto",
    "normalizado": "jacinto",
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
    "nombre": "Madreselva",
    "normalizado": "madreselva",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   "chipre",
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
  "resumen": "Limón y gálbano cortantes sobre madreselva y musgo de roble. Fría, verde y con mucha clase, es la Chanel más afilada para el verano. Un chipre cítrico de los que ya apenas se hacen.",
  "fuentes": [
   "https://boisdejasmin.com/2005/07/chanel-cristalle-perfume-review.html",
   "https://www.chanel.com/us/fragrance/p/115690/cristalle-eau-de-toilette-spray/",
   "https://chanelperfumebottles.blogspot.com/2019/12/cristalle-by-chanel-c1974.html"
  ]
 },
 {
  "nombre": "N°5",
  "marca": "Chanel",
  "clave": "n°5 chanel",
  "concentracion": "EDT",
  "anio": 1924,
  "notas": [
   {
    "nombre": "Aldehídos",
    "normalizado": "aldehidos",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "El N°5 más seco y amaderado, con el sándalo y el vetiver más presentes que la vainilla. Los aldehídos chispean y las flores forman un todo abstracto. Una forma más ligera de llevar el clásico.",
  "fuentes": [
   "https://www.chanel.com/us/fragrance/p/105680/n5-eau-de-toilette-spray/",
   "https://www.chanel.com/ie/fragrance/p/105467/n5-eau-de-toilette-spray/",
   "https://bloomingdales.com/shop/makeup-perfume-beauty/chanel-n5?id=1001070"
  ]
 },
 {
  "nombre": "N°19 Poudré",
  "marca": "Chanel",
  "clave": "n°19 poudre chanel",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
   }
  ],
  "familias": [
   "floral",
   "atalcado",
   "verde",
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
  "resumen": "El N°19 sin aristas: el gálbano se suaviza y el iris se vuelve talco fino sobre almizcle blanco. Limpio, tranquilo y muy pulido. Buena entrada al mundo del iris.",
  "fuentes": [
   "https://nstperfume.com/2011/06/10/chanel-no-19-poudre-new-fragrance/",
   "https://www.parfumo.com/Parfums/Chanel/No_19_Poudre",
   "https://en.wikipedia.org/wiki/Chanel_No._19",
   "https://www.chanel.com/us/fragrance/p/119490/n19-poudre-eau-de-parfum-spray/"
  ]
 },
 {
  "nombre": "Bloom Nettare di Fiori",
  "marca": "Gucci",
  "clave": "bloom nettare di fiori gucci",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Enredadera de Rangún",
    "normalizado": "enredadera de rangun",
    "nivel": "CORAZON",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "chipre",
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
  "resumen": "Bloom con jengibre y rosa por delante y un pachulí que lo oscurece. La tuberosa y el jazmín siguen siendo el centro, pero con aire de chipre. Más nocturno y con más misterio que el original.",
  "fuentes": [
   "https://www.pressreader.com/canada/the-province/20181104/282196536961849",
   "https://www.selfridges.com/QA/en/cat/gucci-bloom-nettare-di-fiori-eau-de-parfum_210-76001415-99240009814/",
   "https://www.macys.com/shop/product/gucci-bloom-nettare-di-fiori-fragrance-collection?ID=6643026"
  ]
 },
 {
  "nombre": "Bloom Acqua di Fiori",
  "marca": "Gucci",
  "clave": "bloom acqua di fiori gucci",
  "concentracion": "EDT",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Madreselva",
    "normalizado": "madreselva",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "verde",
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
  "resumen": "Las flores blancas de Bloom todavía en capullo, rodeadas de hojas y tallos. El gálbano y la grosella le dan un verde ácido muy agradable. La más fresca de la familia.",
  "fuentes": [
   "https://www.selfridges.com/FR/en/cat/gucci-bloom-acqua-di-fiori-eau-de-toilette_210-76001415-99240006261/",
   "https://www.scento.com/perfume-database/perfumes/gucci-gucci-bloom-acqua-di-fiori",
   "https://nstperfume.com/2018/02/28/gucci-bloom-acqua-di-fiori-new-perfume/"
  ]
 },
 {
  "nombre": "Mémoire d'une Odeur",
  "marca": "Gucci",
  "clave": "memoire d'une odeur gucci",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Manzanilla",
    "normalizado": "manzanilla",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "aromatico",
   "almizclado",
   "floral",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Manzanilla como protagonista, algo que casi nadie hace, con jazmín y almizcle limpio alrededor. Huele a infusión, a hierba seca y a recuerdo. Unisex, discreto y diferente.",
  "fuentes": [
   "https://www.bloomingdales.com/shop/product/gucci-memoire-dune-odeur-eau-de-parfum?ID=3528245",
   "https://www.parfumo.com/Perfumes/Gucci/Memoire_d_une_Odeur",
   "https://www.notino.co.uk/gucci/memoire-dune-odeur-eau-de-parfum-unisex/"
  ]
 },
 {
  "nombre": "Nomade Jasmin Naturel Intense",
  "marca": "Chloé",
  "clave": "nomade jasmin naturel intense chloe",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Dátil",
    "normalizado": "datil",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "gourmand",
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
  "resumen": "El jazmín con dátil de Nomade, ahora con pera madura y más vainilla. El pachulí le da un fondo cálido que lo hace durar. Goloso y sensual, mejor para las noches frescas.",
  "fuentes": [
   "https://www.chloe.com/en-us/p/fragrances/eau-de-parfum/CHCA50153394.html",
   "https://nstperfume.com/2023/02/01/chloe-nomade-jasmin-naturel-intense-new-perfume",
   "https://www.theperfumeshop.com/chloe/nomade-jasmin-naturel-intense/eau-de-parfum-spray/p/59330EDPJU"
  ]
 },
 {
  "nombre": "Chloé L'Eau",
  "marca": "Chloé",
  "clave": "chloe l'eau chloe",
  "concentracion": "EDT",
  "anio": 2019,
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   "chipre",
   "fresco",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "La rosa de Chloé salpicada de pomelo y lichi, con un fondo de musgo que le da algo de chipre. Más fresca y menos jabonosa que la original. Muy cómoda para el día.",
  "fuentes": [
   "https://www.fragplace.com/en-PL/fragrances/1395/chloe/chloe-leau-eau-de-toilette",
   "https://theperfumegirl.com/perfumes/fragrances/chloe/chloe-l-eau/",
   "https://nstperfume.com/2019/07/30/chloe-leau-new-fragrance/"
  ]
 },
 {
  "nombre": "Chloé Rose Tangerine",
  "marca": "Chloé",
  "clave": "chloe rose tangerine chloe",
  "concentracion": "EDT",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
  "resumen": "Mandarina exprimida sobre una rosa blanca y un poco de grosella. Efervescente y optimista, es la Chloé más informal. Para primavera y fines de semana.",
  "fuentes": [
   "https://www.chloe.com/us/fragrance_cod46716254dw.html",
   "https://lookfantastic.com/p/chloe-rose-tangerine-eau-de-toilette-75ml/12613202/?rctxt=fbt",
   "https://www.parfumo.com/Perfumes/Chloe/chloe-rose-tangerine"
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
