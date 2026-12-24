-- Catalogo precargado: lote-044 (45 fichas).
-- Generado con `npm run catalogo -- lote-044` a partir de datos/catalogo/lote-044.json.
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
  "nombre": "Daisy Ever So Fresh",
  "marca": "Marc Jacobs",
  "clave": "daisy ever so fresh marc jacobs",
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
    "nombre": "Mango",
    "normalizado": "mango",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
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
  "resumen": "La Daisy más tropical: mango y piña muy jugosos sobre un velo de rosa y azahar. El fondo de madera suave la hace durar algo más que sus hermanas. Alegre y despreocupada, para el buen tiempo.",
  "fuentes": [
   "https://www.theperfumeshop.com/marc-jacobs/daisy-ever-so-fresh/eau-de-parfum-spray/p/25810EDPJU",
   "https://www.notino.co.uk/marc-jacobs/daisy-ever-so-fresh-eau-de-parfum-for-women/",
   "https://www.myer.com.au/p/marc-jacobs-eau-de-parfum-917739730-1"
  ]
 },
 {
  "nombre": "Perfect Absolute",
  "marca": "Marc Jacobs",
  "clave": "perfect absolute marc jacobs",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "ambar",
   "dulce",
   "floral",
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
  "resumen": "Un higo caramelizado que se funde con jazmín y ámbar denso. Tiene pocos elementos y mucho cuerpo: es la versión más cálida y golosa de Perfect. Pide otoño y tardes largas.",
  "fuentes": [
   "https://www.theperfumeshop.com/marc-jacobs/perfect-absolute/eau-de-parfum-spray/p/14940EDPJU",
   "https://www.ulta.com/p/perfect-absolute-eau-de-parfum-pimprod2054176",
   "https://www.sephora.co.uk/p/marc-jacobs-perfect-absolute"
  ]
 },
 {
  "nombre": "Perfect Elixir",
  "marca": "Marc Jacobs",
  "clave": "perfect elixir marc jacobs",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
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
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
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
   "ambar",
   "dulce",
   "afrutado",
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
  "resumen": "Conserva el ruibarbo de la familia, pero lo baña en miel y ciruela. La mirra y la vainilla le dan un fondo resinoso y envolvente. Más nocturno y serio que el Perfect original.",
  "fuentes": [
   "https://theperfumeshop.com/marc-jacobs/perfect-elixir/eau-de-parfum-spray/p/18880EDPJU",
   "https://www.parfumo.com/Perfumes/Marc_Jacobs/perfect-elixir",
   "https://www.bloomingdales.com/shop/product/marc-jacobs-perfect-elixir-eau-de-parfum?ID=5326638"
  ]
 },
 {
  "nombre": "I Want Choo With Love",
  "marca": "Jimmy Choo",
  "clave": "i want choo with love jimmy choo",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Hibisco",
    "normalizado": "hibisco",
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
   "afrutado",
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
  "resumen": "Frambuesa y rosa en primer plano, con el hibisco poniendo un punto ácido. El fondo de vainilla y sándalo es cremoso sin resultar pesado. Romántico y luminoso, el más floral de la línea.",
  "fuentes": [
   "https://www.sephora.com/product/i-want-choo-with-love-eau-de-parfum-P517288",
   "https://www.dillards.com/p/jimmy-choo-i-want-choo-with-love-eau-de-parfum/520718777",
   "https://www.woolworths.co.za/prod/_/A-511772178",
   "https://nstperfume.com/2025/08/27/jimmy-choo-i-want-choo-with-love-new-perfume/"
  ]
 },
 {
  "nombre": "I Want Choo Le Parfum",
  "marca": "Jimmy Choo",
  "clave": "i want choo le parfum jimmy choo",
  "concentracion": "PARFUM",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Mora",
    "normalizado": "mora",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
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
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "ambar",
   "afrutado",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Pera y mora oscuras sobre un jazmín con mucho pachulí. El musgo le da un aire de chipre moderno y el praliné lo endulza lo justo. Más adulto y elegante que el I Want Choo de siempre.",
  "fuentes": [
   "https://us.jimmychoo.com/en/women/beauty/i-want-choo-le-parfum-40ml/jimmy-choo-i-want-choo-le-parfum-40ml-J000175704001.",
   "https://www.lookfantastic.com/p/jimmy-choo-i-want-choo-le-parfum-60ml/15367965/",
   "https://www.parfumo.com/Perfumes/Jimmy_Choo/i-want-choo-le-parfum"
  ]
 },
 {
  "nombre": "Jimmy Choo Man Aqua",
  "marca": "Jimmy Choo",
  "clave": "jimmy choo man aqua jimmy choo",
  "concentracion": "EDT",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "marino",
   "aromatico",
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
  "resumen": "Pomelo y brisa de mar con la salvia aportando un lado de hierbas. El pachulí y el musgo asoman al final y evitan que sea un acuático plano. Cómodo para el calor y para el trabajo.",
  "fuentes": [
   "https://www.primor.eu/es_es/jimmy-choo-aqua-man-eau-de-toilette-112507.html",
   "https://www.lookfantastic.com/p/jimmy-choo-man-aqua-eau-de-toilette-50ml/13763856/",
   "https://nstperfume.com/2022/05/11/jimmy-choo-man-aqua-new-fragrance/"
  ]
 },
 {
  "nombre": "Jimmy Choo Man Extreme",
  "marca": "Jimmy Choo",
  "clave": "jimmy choo man extreme jimmy choo",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
   "fougere",
   "aromatico",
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
  "resumen": "Tomillo y pimienta en un fougère cálido y con carácter. El geranio y la salvia lo mantienen aromático mientras la haba tonka redondea el secado. Varonil y muy apto para salir.",
  "fuentes": [
   "https://us.jimmychoo.com/en/men/man-extreme-100ml/jimmy-choo-man-extreme-eau-de-parfum-100ml-J000178470001.html",
   "https://escentual.com/blogs/editorial/jimmy-choo-man-extreme-eau-de-parfum-review",
   "https://nstperfume.com/2024/11/02/jimmy-choo-man-extreme-new-fragrance/"
  ]
 },
 {
  "nombre": "Rose Passion",
  "marca": "Jimmy Choo",
  "clave": "rose passion jimmy choo",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Agua de coco",
    "normalizado": "agua de coco",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Pese al nombre, manda un ramo tropical de frangipani y coco. La orquídea y el jazmín le dan cuerpo, y la vainilla con sándalo deja la piel cremosa. Huele a vacaciones con vestido de noche.",
  "fuentes": [
   "https://www.theperfumeshop.com/jimmy-choo/rose-passion/eau-de-parfum-spray/p/35970EDPJU",
   "https://nstperfume.com/2023/02/27/jimmy-choo-rose-passion-new-perfume/",
   "https://perfumania.com/products/jimmy-choo-rose-passion-perfume-for-women-eau-de-parfum"
  ]
 },
 {
  "nombre": "Illicit",
  "marca": "Jimmy Choo",
  "clave": "illicit jimmy choo",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "oriental",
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
  "resumen": "Jengibre chispeante que deja paso a una rosa cubierta de miel. El ámbar y el sándalo alargan ese dulzor sin volverlo empalagoso. Sensual, de noche y de temperaturas bajas.",
  "fuentes": [
   "https://www.escentual.com/jimmy-choo/illicit",
   "https://www.harveynichols.com/jimmy-choo/illicit-eau-de-parfum-60ml-557594-82345",
   "https://nstperfume.com/2015/08/20/jimmy-choo-illicit-perfume-review/",
   "https://www.notino.co.uk/jimmy-choo/illicit-eau-de-parfum-for-women/"
  ]
 },
 {
  "nombre": "Gorgeous!",
  "marca": "Michael Kors",
  "clave": "gorgeous! michael kors",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Estoraque",
    "normalizado": "estoraque",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "floral",
   "tabaco",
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
  "resumen": "Flores blancas opulentas con un acorde de tabaco que les quita la inocencia. El ante, la haba tonka y las resinas forman un fondo cálido y muy pulido. Llamativo, para quien no quiere pasar desapercibida.",
  "fuentes": [
   "https://www.theperfumeshop.com/michael-kors/gorgeous/eau-de-parfum-spray/p/11520EDPJU",
   "https://www.parfumo.com/Perfumes/Michael_Kors/gorgeous",
   "https://asos.com/michael-kors-fragrances/michael-kors-gorgeous-edp-50ml/prd/204615144"
  ]
 },
 {
  "nombre": "Pour Femme",
  "marca": "Michael Kors",
  "clave": "pour femme michael kors",
  "concentracion": "EDP",
  "anio": 2024,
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
  "resumen": "Grosella negra y pimienta rosa abren un ramo clásico de jazmín y rosa. La vainilla y el almizcle le dan un acabado limpio y cremoso. Femenino, fácil de llevar y pensado para todos los días.",
  "fuentes": [
   "https://www.theperfumeshop.com/michael-kors/michael-kors-pour-femme/eau-de-parfum-spray/p/14290EDPJU",
   "https://www.lookfantastic.com/p/michael-kors-pour-femme-eau-de-parfum-100ml/15302790/",
   "https://lyko.com/en/fragrance/womens-perfume/eau-de-parfum/michael-kors-pour-femme-eau-de-parfum-100-ml",
   "https://www.parfumo.com/Perfumes/Michael_Kors/michael-kors-pour-femme"
  ]
 },
 {
  "nombre": "Coach Green",
  "marca": "Coach",
  "clave": "coach green coach",
  "concentracion": "EDT",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Kiwi",
    "normalizado": "kiwi",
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
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 5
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
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Kiwi ácido y romero en un masculino verde y despejado. El geranio lo afeita un poco y el cedro con musgo lo deja con los pies en la tierra. Informal y fresco, de fin de semana.",
  "fuentes": [
   "https://www.escentual.com/coach/for-men/green/coachmen013/",
   "https://www.fragrancenet.com/fragrances/coach/coach-green",
   "https://www.notino.co.uk/coach/green-eau-de-toilette-for-men/"
  ]
 },
 {
  "nombre": "Wild Rose",
  "marca": "Coach",
  "clave": "wild rose coach",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Grosella roja",
    "normalizado": "grosella roja",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 5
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
   "DIA"
  ],
  "resumen": "Rosa silvestre recién cortada con la acidez de la grosella roja. El ambroxán y el musgo le dan aire y la alejan de cualquier rosa antigua. Ligera, joven y muy primaveral.",
  "fuentes": [
   "https://www.escentual.com/coach/coachwildrose001/",
   "https://www.lookfantastic.com/p/coach-wild-rose-eau-de-parfum-50ml/13722479/",
   "https://www.theperfumeshop.com/coach/wild-rose/eau-de-parfum-spray/p/35626EDPJU"
  ]
 },
 {
  "nombre": "Dreams Sunset",
  "marca": "Coach",
  "clave": "dreams sunset coach",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "gourmand",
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
  "resumen": "Sorbete de pera y magnolia cremosa con un atardecer de haba tonka. La vainilla suma dulzor sin convertirlo en postre. Amable y cálido, de los que gustan a la primera.",
  "fuentes": [
   "https://dillards.com/p/coach-coach-dreams-sunset-eau-de-parfum/513404746",
   "https://www.adorebeauty.com.au/p/coach/coach-dream-sunset-60ml.html",
   "https://www.parfumo.com/Perfumes/Coach/coach-dreams-sunset",
   "https://johnlewis.com/coach-dreams-sunset-eau-de-parfum/p5668102"
  ]
 },
 {
  "nombre": "Coach Gold",
  "marca": "Coach",
  "clave": "coach gold coach",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Flor de almendro",
    "normalizado": "flor de almendro",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "ambar",
   "floral",
   "dulce",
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
  "resumen": "Flor de almendro y vainilla dorada con una chispa de pimienta rosa. La fruta solo adorna la salida: lo que queda es un ámbar floral cálido. Festivo y con más presencia que otros Coach.",
  "fuentes": [
   "https://www.ulta.com/p/coach-gold-parfum-pimprod2052477",
   "https://www.zalora.com.ph/blog/beauty/introducing-coach-gold/",
   "https://nstperfume.com/2025/06/05/coach-gold-new-fragrance/"
  ]
 },
 {
  "nombre": "24/7",
  "marca": "DKNY",
  "clave": "24/7 dkny",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Membrillo",
    "normalizado": "membrillo",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "amaderado",
   "almizclado",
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
  "resumen": "Ruibarbo y membrillo crujientes sobre un ramo de flores blancas y rosa. Las maderas y el almizcle lo vuelven urbano y pegado a la piel. Versátil de verdad, de la oficina a la cena.",
  "fuentes": [
   "https://prnewswire.com/news-releases/dkny-introduces-dkny-247-eau-de-parfum-a-fragrance-thats-always-on-302264253.html",
   "https://www.theperfumeshop.com/dkny/dkny-24/7/eau-de-parfum-spray/p/16840EDPJU",
   "https://escentual.com/blogs/editorial/dkny-247-eau-de-parfum-review"
  ]
 },
 {
  "nombre": "Le Parfum Lumière",
  "marca": "Elie Saab",
  "clave": "le parfum lumiere elie saab",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "floral",
   "ambar",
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
  "resumen": "Flores blancas a pleno sol: jazmín, gardenia y tuberosa sin sombras. La mandarina las aligera y el fondo ambarado les da calor. Elegante y radiante, estupendo para una boda de día.",
  "fuentes": [
   "https://nstperfume.com/2021/09/27/elie-saab-le-parfum-lumiere-new-fragrance",
   "https://johnlewis.com/elie-saab-le-parfum-lumiere-eau-de-parfum/p5775615",
   "https://www.lookfantastic.com/p/elie-saab-le-parfum-lumiere-eau-de-parfum-90ml/13230309",
   "https://fragplace.com/fragrances/48862/elie-saab/le-parfum-lumiere"
  ]
 },
 {
  "nombre": "Elixir",
  "marca": "Elie Saab",
  "clave": "elixir elie saab",
  "concentracion": "EDP",
  "anio": 2023,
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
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
   "ambar",
   "atalcado",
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
  "resumen": "Un iris empolvado envuelto en mirra y benjuí. El neroli y la mandarina dan luz a la entrada, pero enseguida gana la parte resinosa. Sofisticado, con peso y hecho para la noche.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/Elie_Saab/elixir",
   "https://theperfumeshop.com/elie-saab/elixir/eau-de-parfum-spray/p/24206EDPJU",
   "https://www.johnlewis.com/elie-saab-elixir-eau-de-parfum/p109889602"
  ]
 },
 {
  "nombre": "Girl of Now Shine",
  "marca": "Elie Saab",
  "clave": "girl of now shine elie saab",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Pistacho",
    "normalizado": "pistacho",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
   "floral",
   "gourmand",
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
  "resumen": "La almendra y el pistacho de Girl of Now con piña y ylang-ylang que la vuelven más soleada. El iris y la vainilla dejan un fondo suave y algo empolvado. Golosa sin exceso y muy sonriente.",
  "fuentes": [
   "https://nstperfume.com/2018/04/30/elie-saab-girl-of-now-shine-new-perfume/",
   "https://www.fragrancex.com/products/elie-saab/girl-of-now-shine-perfume",
   "https://www.lookfantastic.com/p/elie-saab-girl-of-now-shine-eau-de-parfum-90ml/12262860"
  ]
 },
 {
  "nombre": "Le Parfum Royal",
  "marca": "Elie Saab",
  "clave": "le parfum royal elie saab",
  "concentracion": "EDP",
  "anio": 2019,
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Rosa abundante sobre pachulí, vainilla y ámbar, con la mandarina apenas como saludo. Tiene la pompa que anuncia el nombre, pero bien pulida. Para ocasiones señaladas y meses fríos.",
  "fuentes": [
   "https://www.lookfantastic.com/p/elie-saab-le-parfum-royal-eau-de-parfum-90ml/12316027",
   "https://theperfumeshop.com/elie-saab/le-parfum-royal/eau-de-parfum-spray/p/24290EDPJU",
   "https://fragplace.com/fragrances/48863/elie-saab/le-parfum-royal"
  ]
 },
 {
  "nombre": "Tiffany & Love for Her",
  "marca": "Tiffany & Co.",
  "clave": "tiffany & love for her tiffany & co.",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Secuoya",
    "normalizado": "secuoya",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "amaderado",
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
  "resumen": "Albahaca y pomelo para un femenino con más hierba y madera que azúcar. El neroli ocupa el centro y la secuoya con vetiver lo termina en seco. Limpio, moderno y fácil de compartir.",
  "fuentes": [
   "https://www.international.tiffany.com/fragrance/tiffany-fragrance/tiffany-love-eau-de-parfum-for-her-68112257",
   "https://m.johnlewis.com/tiffany-co-tiffany-love-for-her-eau-de-parfum/p4573057",
   "https://www.fragrancex.com/products/tiffany/tiffany-and-love-perfume"
  ]
 },
 {
  "nombre": "Tiffany & Co Intense",
  "marca": "Tiffany & Co.",
  "clave": "tiffany & co intense tiffany & co.",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "atalcado",
   "ambar",
   "floral",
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
  "resumen": "El iris de Tiffany con más abrigo: benjuí y ámbar lo vuelven denso y avainillado. La pimienta rosa y la mandarina le dan brillo al abrir. Refinado y discreto, con buena duración.",
  "fuentes": [
   "https://www.tiffany.co.uk/fragrance/tiffany-fragrance/tiffany-eau-de-parfum-intense-63220337",
   "https://www.theperfumeshop.com/tiffany/tiffany-intense/eau-de-parfum-spray/p/21501EDPJU",
   "https://nstperfume.com/2018/08/06/tiffany-intense-new-perfume"
  ]
 },
 {
  "nombre": "Eau de Cartier",
  "marca": "Cartier",
  "clave": "eau de cartier cartier",
  "concentracion": "EDT",
  "anio": 2001,
  "notas": [
   {
    "nombre": "Yuzu",
    "normalizado": "yuzu",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "citrico",
   "verde",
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
  "resumen": "Yuzu transparente con el frescor acuoso de la hoja de violeta. El cedro y el almizcle apenas susurran al final. Un unisex pulcro y silencioso, perfecto para oficina y verano.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/Cartier/Eau_de_Cartier",
   "https://www.osmoz.com/perfumes/cartier/516/eau-de-cartier",
   "https://scentverdict.com/perfume/cartier-eau-de-cartier-eau-de-toilette",
   "https://www.notino.co.uk/cartier/eau-de-cartier-eau-de-toilette-unisex/"
  ]
 },
 {
  "nombre": "My Fifth Avenue",
  "marca": "Elizabeth Arden",
  "clave": "my fifth avenue elizabeth arden",
  "concentracion": "EDP",
  "anio": 2018,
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
    "nombre": "Notas ozónicas",
    "normalizado": "notas ozonicas",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Flor de loto",
    "normalizado": "flor de loto",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "La nieta moderna de 5th Avenue: cítricos con aire limpio y flor de loto. El iris y el almizcle le dan un final suave, casi de ropa recién lavada. Discreta y muy cómoda a diario.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Elizabeth_Arden/My_Fifth_Avenue",
   "https://www.lookfantastic.com/p/elizabeth-arden-my-5th-avenue-eau-de-parfum-50ml/11845688/",
   "https://nstperfume.com/2018/06/23/elizabeth-arden-my-fifth-avenue-new-perfume/"
  ]
 },
 {
  "nombre": "Beautiful Belle",
  "marca": "Estée Lauder",
  "clave": "beautiful belle estee lauder",
  "concentracion": "EDP",
  "anio": 2018,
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
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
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
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "almizclado",
   "atalcado"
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
  "resumen": "Un Beautiful puesto al día, con lichi y pétalos de rosa delante. Las flores blancas mantienen el aire nupcial y el fondo de ante e iris lo hace suave al tacto. Femenino y pulido.",
  "fuentes": [
   "https://www.selfridges.com/DE/en/cat/estee-lauder-beautiful-belle-eau-de-parfum-spray-100ml_327-81004877-RW5C010000/",
   "https://www.notino.co.uk/estee-lauder/beautiful-belle-eau-de-parfum-for-women/",
   "https://www.parfumo.com/Perfumes/Estee_Lauder/Beautiful_Belle"
  ]
 },
 {
  "nombre": "Impact",
  "marca": "Tommy Hilfiger",
  "clave": "impact tommy hilfiger",
  "concentracion": "EDT",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "especiado",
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
  "resumen": "Manzana roja y naranja amarga antes de un corazón de ciprés con salvia. Las maderas especiadas del fondo son lo que más dura. Un masculino actual y correcto, para no complicarse.",
  "fuentes": [
   "https://www.lookfantastic.com/p/tommy-hilfiger-impact-eau-de-toilette-100ml/12505989",
   "https://www.escentual.com/tommy-hilfiger/impact/thimpact001/",
   "https://nstperfume.com/2020/03/14/tommy-hilfiger-impact-new-fragrance"
  ]
 },
 {
  "nombre": "Guess 1981",
  "marca": "Guess",
  "clave": "guess 1981 guess",
  "concentracion": "EDT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
   "almizclado",
   "floral",
   "amaderado",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Violeta y ambreta en un almizclado con aire retro. La pera lo aligera y las maderas claras lo dejan pegado a la piel. Suave, económico y agradable para el día a día.",
  "fuentes": [
   "https://www.notino.co.uk/guess/1981-eau-de-toilette-for-women/",
   "https://www.perfume.com/guess/guess-1981/women-perfume",
   "https://nstperfume.com/2017/02/24/guess-1981-new-fragrance"
  ]
 },
 {
  "nombre": "Bella Vita",
  "marca": "Guess",
  "clave": "bella vita guess",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Orquídea vainilla",
    "normalizado": "orquidea vainilla",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 9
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
   "NOCHE"
  ],
  "resumen": "Cereza ácida y tuberosa con un fondo goloso de praliné y haba tonka. Dulce y extrovertido, con más noche que mañana. De los Guess más vistosos.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Guess/bella-vita",
   "https://www.perfume.com/guess/guess-bella-vita/women-perfume",
   "https://rustans.com/products/guess-bella-vita-eau-de-parfum"
  ]
 },
 {
  "nombre": "Seductive Homme",
  "marca": "Guess",
  "clave": "seductive homme guess",
  "concentracion": "EDT",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Orquídea vainilla",
    "normalizado": "orquidea vainilla",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "especiado",
   "amaderado",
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
  "resumen": "Cardamomo y pimienta rosa sobre un corazón de orquídea y hojas de violeta. El fondo de ámbar y sándalo es dulce y tranquilo. Resultón para salir sin gastar mucho.",
  "fuentes": [
   "https://www.notino.co.uk/guess/seductive-homme-eau-de-toilette-for-men/",
   "https://perfumania.com/products/seductive-homme-eau-de-toilette-spray-for-men-by-guess",
   "https://www.chemistwarehouse.com.au/buy/69601/guess-seductive-man-eau-de-toilette-100ml"
  ]
 },
 {
  "nombre": "Riflesso",
  "marca": "Trussardi",
  "clave": "riflesso trussardi",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "aromatico",
   "fresco",
   "cuero",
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
  "resumen": "Manzana verde y pomelo sobre un corazón de geranio y lavanda bien afeitado. El cuero y la haba tonka lo calientan al secar. Masculino urbano que sirve casi para cualquier ocasión.",
  "fuentes": [
   "https://www.lookfantastic.com/trussardi-riflesso-edt-50ml/11599644.html",
   "https://www.scento.com/perfume-database/perfumes/trussardi-riflesso",
   "https://perfumania.com/products/riflesso-by-trussardi-for-men-eau-de-toilette-spray"
  ]
 },
 {
  "nombre": "Riflesso Blue Vibe",
  "marca": "Trussardi",
  "clave": "riflesso blue vibe trussardi",
  "concentracion": "EDT",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Ron",
    "normalizado": "ron",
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
    "nombre": "Davana",
    "normalizado": "davana",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Avellana",
    "normalizado": "avellana",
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
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "oriental",
   "cuero",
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
  "resumen": "El frasco es azul, pero dentro hay ron, avellana y tabaco. El yuzu pone un destello ácido y el cuero remata un fondo cálido. Mucho más nocturno y goloso que el Riflesso original.",
  "fuentes": [
   "https://nstperfume.com/2019/01/23/trussardi-riflesso-blue-vibe-new-fragrance/",
   "https://www.druni.es/riflesso-blue-vibe-trussardi-eau-toilette-hombre",
   "https://www.fragrancenet.com/cologne/trussardi/trussardi-riflesso-blue-vibe/edt"
  ]
 },
 {
  "nombre": "Signorina Ribelle",
  "marca": "Salvatore Ferragamo",
  "clave": "signorina ribelle salvatore ferragamo",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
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
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "gourmand",
   "afrutado",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Frangipani y leche de coco en una Signorina de playa y helado de vainilla. La pera roja le da jugo al principio y el sándalo la deja cremosa. Dulce, solar y desenfadada.",
  "fuentes": [
   "https://www.escentual.com/salvatore-ferragamo/sfribelle001",
   "https://www.lookfantastic.com/p/salvatore-ferragamo-signorina-ribelle-eau-de-parfum-vapo-100ml/12479680/",
   "https://nstperfume.com/2019/08/16/salvatore-ferragamo-signorina-ribelle-new-perfume"
  ]
 },
 {
  "nombre": "Signorina Libera",
  "marca": "Salvatore Ferragamo",
  "clave": "signorina libera salvatore ferragamo",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "dulce",
   "atalcado"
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
  "resumen": "Iris mantecoso y rosa con néctar de ciruela, abiertos por una pera fresca. El azúcar del fondo es ligero y las maderas suaves lo equilibran. Coqueta pero más madura que otras Signorina.",
  "fuentes": [
   "https://www.theperfumeshop.com/ferragamo/signorina-libera/eau-de-parfum-spray/p/35430EDPJU",
   "https://www.escentual.com/salvatore-ferragamo/signorina/libera/sflibera001/",
   "https://nstperfume.com/2023/02/04/salvatore-ferragamo-signorina-libera-new-perfume"
  ]
 },
 {
  "nombre": "Ferragamo",
  "marca": "Salvatore Ferragamo",
  "clave": "ferragamo salvatore ferragamo",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "cuero",
   "aromatico",
   "verde",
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
  "resumen": "Un cuero limpio y verde, con la hoja de violeta como hilo conductor. Cítricos y salvia lo refrescan, y vetiver con musgo lo secan. Clásico en las formas y muy fácil de vestir.",
  "fuentes": [
   "https://www.escentual.com/ferragamoman001",
   "https://www.dillards.com/p/salvatore-ferragamo-ferragamo-eau-de-toilette-spray/515450571",
   "https://www.fragrancenet.com/cologne/salvatore-ferragamo/ferragamo/edt"
  ]
 },
 {
  "nombre": "Uomo",
  "marca": "Salvatore Ferragamo",
  "clave": "uomo salvatore ferragamo",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Tiramisú",
    "normalizado": "tiramisu",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "gourmand",
   "especiado",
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
  "resumen": "Un tiramisú especiado con cardamomo, original y nada infantil. El azahar y el ambroxán lo airean y el fondo de maderas y haba tonka lo deja mullido. Un goloso masculino para el frío.",
  "fuentes": [
   "https://www.escentual.com/ferragamouomo001/",
   "https://www.parfumo.com/Parfums/Salvatore_Ferragamo/Uomo_Eau_de_Toilette",
   "https://nstperfume.com/2016/06/21/salvatore-ferragamo-uomo-new-fragrance/"
  ]
 },
 {
  "nombre": "Paradiso",
  "marca": "Roberto Cavalli",
  "clave": "paradiso roberto cavalli",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Pino",
    "normalizado": "pino",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Laurel",
    "normalizado": "laurel",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "amaderado",
   "citrico",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Jazmín mediterráneo entre pinos, cipreses y laurel. La mandarina lo ilumina al empezar y el fondo arbolado lo mantiene seco. Evoca un jardín junto al mar en plena tarde.",
  "fuentes": [
   "https://nstperfume.com/2014/10/31/roberto-cavalli-paradiso-new-perfume/",
   "https://www.osmoz.com/perfumes/roberto-cavalli/7952/paradiso",
   "https://www.notino.co.uk/roberto-cavalli/paradiso-eau-de-parfum-for-women/p-466290/",
   "https://www.sweetcare.com/roberto-cavalli-paradiso-eau-parfum-women-p-016519rr"
  ]
 },
 {
  "nombre": "Sun Men",
  "marca": "Jil Sander",
  "clave": "sun men jil sander",
  "concentracion": "EDT",
  "anio": 2002,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
   "aromatico",
   "fresco-especiado",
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
  "resumen": "Bergamota y romero con especias secas y un sándalo suave detrás. Va de sencillo y ahí está su gracia: huele a verano sin recurrir a la colonia marina. Muy ponible a diario.",
  "fuentes": [
   "https://www.notino.co.uk/jil-sander/sun-for-men-eau-de-toilette-for-men/",
   "https://www.parfumo.com/Perfumes/Jil_Sander/Sun_Men_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Wow!",
  "marca": "Joop!",
  "clave": "wow! joop!",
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
    "nombre": "Abeto",
    "normalizado": "abeto",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   "fougere",
   "especiado",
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
  "resumen": "Cardamomo y abeto sobre un colchón de vainilla y haba tonka. El vetiver y el geranio lo sujetan para que no se vaya al postre. Cálido, sociable y más moderno que el Homme rosa.",
  "fuentes": [
   "https://www.notino.co.uk/joop/wow-eau-de-toilette-for-men/",
   "https://escentual.com/products/joop-wow-eau-de-toilette-spray",
   "https://nstperfume.com/2017/01/24/joop-wow-new-fragrance/",
   "https://scentverdict.com/perfume/joop-wow-eau-de-toilette"
  ]
 },
 {
  "nombre": "Girls Can Do Anything",
  "marca": "Zadig & Voltaire",
  "clave": "girls can do anything zadig & voltaire",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Helecho",
    "normalizado": "helecho",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "fougere",
   "dulce",
   "almizclado",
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
  "resumen": "Un fougère llevado al terreno femenino, con pera, haba tonka y vainilla almizclada. El ambroxán le da empuje y una estela larga. Dulce con actitud, para quien rehúye las flores.",
  "fuentes": [
   "https://nstperfume.com/2018/07/24/zadig-voltaire-girls-can-do-anything-new-fragrance/",
   "https://fraganty.ai/perfume/girls-can-do-anything-zadig-voltaire-perfume",
   "https://www.tendance-parfums.com/girls-can-do-anything.html"
  ]
 },
 {
  "nombre": "This is Really Her!",
  "marca": "Zadig & Voltaire",
  "clave": "this is really her! zadig & voltaire",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Castaña",
    "normalizado": "castana",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "ambar",
   "floral",
   "especiado",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La castaña de This is Her! se oscurece aquí con una rosa metálica y ládano. La albahaca y la pimienta rosa dan una entrada afilada, y el pachulí un fondo denso. Rockera y nocturna.",
  "fuentes": [
   "https://www.theperfumeshop.com/zadig-voltaire/this-is-really-her/eau-de-parfum-spray/p/18440EDPJU",
   "https://www.notino.co.uk/zadig-voltaire/this-is-really-her-eau-de-parfum-for-women/",
   "https://www.woolworths.co.za/prod/_/A-508126274"
  ]
 },
 {
  "nombre": "Lagerfeld Classic",
  "marca": "Karl Lagerfeld",
  "clave": "lagerfeld classic karl lagerfeld",
  "concentracion": "EDT",
  "anio": 1978,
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "oriental",
   "tabaco",
   "ambar",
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
  "resumen": "Un oriental de los setenta con tabaco dulce, ámbar y talco. Los aldehídos y la salvia abren a la antigua y el musgo le da peso. Cálido y con historia, para quien disfruta de los clásicos.",
  "fuentes": [
   "https://www.notino.co.uk/karl-lagerfeld/lagerfeld-classic-eau-de-toilette-for-men/",
   "https://scentgrail.com/perfume-reviews/lagerfeld-classic-review/",
   "https://www.parfumo.com/Perfumes/Lagerfeld/Lagerfeld_Classic_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Princess",
  "marca": "Vera Wang",
  "clave": "princess vera wang",
  "concentracion": "EDT",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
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
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Guayaba",
    "normalizado": "guayaba",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Flor de tiaré",
    "normalizado": "flor de tiare",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Chocolate negro",
    "normalizado": "chocolate negro",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "gourmand",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Manzana, guayaba y chocolate en un frasco con forma de corazón. Las flores tropicales suavizan el golpe de azúcar y la vainilla cierra redonda. Juvenil, nostálgico y sin pretensiones.",
  "fuentes": [
   "https://www.theperfumeshop.com/vera-wang/princess/eau-de-toilette-spray/p/25430EDTJU",
   "https://scentverdict.com/perfume/vera-wang-princess-eau-de-toilette",
   "https://www.notino.co.uk/vera-wang/princess-eau-de-toilette-for-women/"
  ]
 },
 {
  "nombre": "Viva La Juicy",
  "marca": "Juicy Couture",
  "clave": "viva la juicy juicy couture",
  "concentracion": "EDP",
  "anio": 2008,
  "notas": [
   {
    "nombre": "Frutos del bosque",
    "normalizado": "frutos del bosque",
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
    "nombre": "Madreselva",
    "normalizado": "madreselva",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "gourmand",
   "floral",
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
  "resumen": "Frutos del bosque y madreselva sobre un fondo de caramelo, praliné y vainilla. Dulce de principio a fin, pero con suficientes flores para no cansar. Icono dosmilero que sigue llamando la atención.",
  "fuentes": [
   "https://www.ulta.com/p/viva-la-juicy-eau-de-parfum-xlsImpprod810176",
   "https://www.lookfantastic.com/p/juicy-couture-viva-la-juicy-eau-de-parfum-30ml/11915132/",
   "https://nstperfume.com/2013/04/18/juicy-couture-viva-la-juicy-noir-new-perfume/"
  ]
 },
 {
  "nombre": "Noir",
  "marca": "Tom Ford",
  "clave": "noir tom ford",
  "concentracion": "EDP",
  "anio": 2012,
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Civeta",
    "normalizado": "civeta",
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
   "oriental",
   "atalcado",
   "especiado",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Iris y rosa empolvados con pimienta negra y nuez moscada. El fondo de resinas, cuero y vainilla recuerda a los grandes orientales masculinos de antes. Elegante, íntimo y de noche.",
  "fuentes": [
   "https://www.escentual.com/tomford031",
   "https://www.allbeauty.com/gb/es/930363-tom-ford-noir-eau-de-parfum-spray-100ml",
   "https://nstperfume.com/2012/07/20/tom-ford-noir-new-fragrance/",
   "https://johnlewis.com/tom-ford-noir-eau-de-parfum/p364902"
  ]
 },
 {
  "nombre": "Black Orchid Reserve",
  "marca": "Tom Ford",
  "clave": "black orchid reserve tom ford",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Trufa",
    "normalizado": "trufa",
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
    "nombre": "Orquídea negra",
    "normalizado": "orquidea negra",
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
    "nombre": "Pimienta de Timut",
    "normalizado": "pimienta de timut",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Chocolate negro",
    "normalizado": "chocolate negro",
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
   "oriental",
   "floral",
   "gourmand",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La orquídea negra con la trufa y el chocolate amargo en primer plano. La pimienta le añade un cosquilleo cítrico, y el pachulí con vainilla lo alarga hasta el día siguiente. Teatral y muy nocturno.",
  "fuentes": [
   "https://www.ferwer.com/product/16463",
   "https://www.scento.com/perfumes/black-orchid-reserve-tom-ford",
   "https://nstperfume.com/2025/07/11/tom-ford-black-orchid-reserve-new-fragrance/"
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
