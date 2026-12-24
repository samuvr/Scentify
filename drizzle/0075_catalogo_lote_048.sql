-- Catalogo precargado: lote-048 (45 fichas).
-- Generado con `npm run catalogo -- lote-048` a partir de datos/catalogo/lote-048.json.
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
  "nombre": "Vanilla Freak",
  "marca": "Lattafa",
  "clave": "vanilla freak lattafa",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Cupcake",
    "normalizado": "cupcake",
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
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Crema de mantequilla",
    "normalizado": "crema de mantequilla",
    "nivel": "FONDO",
    "orden": 6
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
  "resumen": "Una magdalena recién glaseada en versión perfume, con almendra y un toque de canela que la aleja del simple azúcar. El fondo es pura crema de mantequilla y vainilla. Para quien quiere oler a pastelería sin complejos.",
  "fuentes": [
   "https://www.perfumestars.com/?p=30288",
   "https://arabicparfums.com/en/products/give-ne-gourmand-vanilla-freak-lattafa",
   "https://www.boozyshop.com/products/lattafa-give-me-gourmand-vanilla-freak"
  ]
 },
 {
  "nombre": "Cookie Crave",
  "marca": "Lattafa",
  "clave": "cookie crave lattafa",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Manteca de cacao",
    "normalizado": "manteca de cacao",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Galleta",
    "normalizado": "galleta",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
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
    "nombre": "Nata montada",
    "normalizado": "nata montada",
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
  "resumen": "Galleta mojada en leche, con la untuosidad de la manteca de cacao desde el principio. La vainilla y la nata lo hacen esponjoso, y el sándalo pone un punto de madera suave. Goloso y casero.",
  "fuentes": [
   "https://lattafa.com/product/cookie-crave/",
   "https://www.boozyshop.com/products/lattafa-give-me-gourmand-cookie-crave",
   "https://www.perfumestars.com/?p=30297"
  ]
 },
 {
  "nombre": "Whipped Pleasure",
  "marca": "Lattafa",
  "clave": "whipped pleasure lattafa",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Palomitas",
    "normalizado": "palomitas",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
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
   "gourmand",
   "dulce",
   "ambar",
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
  "resumen": "Palomitas con caramelo salado sobre una base láctea y sedosa. El jazmín apenas se deja ver y el benjuí y la haba tonka alargan el dulzor. Divertido y adictivo, mejor con frío.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Lattafa/whipped-pleasure",
   "https://lattafa-usa.com/products/whipped-pleasure",
   "https://www.superdrug.com/fragrance/unisex-perfume/lattafa-whipped-pleasure-75ml-edp-give-me-gourmand-coll/p/mp-00430414"
  ]
 },
 {
  "nombre": "Berry on Top",
  "marca": "Lattafa",
  "clave": "berry on top lattafa",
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
    "nombre": "Nata montada",
    "normalizado": "nata montada",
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
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "gourmand",
   "afrutado",
   "dulce",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Fresas con nata, tal cual, que pasan a mermelada cuando se calientan en la piel. Unas flores blancas ligeras lo airean y la vainilla con almizcle lo deja limpio. Juvenil y alegre.",
  "fuentes": [
   "https://lattafa.com/?p=71486",
   "https://www.parfumo.com/Perfumes/Lattafa/berry-on-top",
   "https://www.aarfragrances.com/index.php/product/lattafa-give-me-gourmand-berry-on-top"
  ]
 },
 {
  "nombre": "Choco Overdose",
  "marca": "Lattafa",
  "clave": "choco overdose lattafa",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Chocolate negro",
    "normalizado": "chocolate negro",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Cupcake",
    "normalizado": "cupcake",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "gourmand",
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
  "resumen": "Chocolate de principio a fin: primero denso y fundido, después más seco, como cacao en polvo sobre bizcocho. El caramelo y el benjuí cierran calientes. Contundente, para tardes y noches frías.",
  "fuentes": [
   "https://www.perfumestars.com/?p=30311",
   "https://www.bjutip.com/lattafa-give-me-gourmand-choco-overdose-edp-75-ml",
   "https://arabicparfums.com/en/collections/all/products/choco-overdose-lattafa"
  ]
 },
 {
  "nombre": "Maahir Honor",
  "marca": "Lattafa",
  "clave": "maahir honor lattafa",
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
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Tomillo",
    "normalizado": "tomillo",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Flor de moringa",
    "normalizado": "flor de moringa",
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
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "aromatico",
   "citrico",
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
  "resumen": "El Maahir más fresco: limón y menta sobre un manojo de hierbas aromáticas. El jazmín lo suaviza y el cedro con almizcle deja una estela limpia. Muy cómodo para diario y calor.",
  "fuentes": [
   "https://www.superdrug.com/fragrance/unisex-perfume/lattafa-maahir-honor-100ml-eau-de-parfum/p/mp-00466877",
   "https://intenseoud.com/products/maahir-honor-eau-de-parfum-spray-100ml-3-4-oz-by-lattafa",
   "https://www.perfumestars.com/?p=35732"
  ]
 },
 {
  "nombre": "The Kingdom for Women",
  "marca": "Lattafa",
  "clave": "the kingdom for women lattafa",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
   "gourmand",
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
  "resumen": "Pera y grosella negra jugosas con un corazón de jazmín bañado en praliné. El secado es cálido, de vainilla y sándalo. Femenino y vistoso, funciona igual para una cena que para la oficina.",
  "fuentes": [
   "https://lattafa.com/product/kingdom-women/",
   "https://www.parfumo.com/Parfums/Lattafa/the-kingdom-for-women",
   "https://scentverdict.com/perfume/lattafa-the-kingdom-for-women-eau-de-parfum"
  ]
 },
 {
  "nombre": "Sheikh Al Shuyukh Khusoosi",
  "marca": "Lattafa",
  "clave": "sheikh al shuyukh khusoosi lattafa",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "amaderado",
   "especiado",
   "aromatico",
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
  "resumen": "Lavanda con pimienta que enseguida se vuelve seria gracias al azafrán y la salvia. La mirra y el oud oscurecen un fondo seco de cedro. Masculino, sobrio y con buena presencia.",
  "fuentes": [
   "https://lattafa-usa.com/products/lattafa-sheikh-al-shuyukh-khusoosi-eau-de-parfum-for-everyone",
   "https://www.parfumo.com/Parfums/Lattafa/S_Al_Shuykh_Khusoosi",
   "https://www.ferwer.com/lattafa_sheikh-al-shuyukh-khusoosi-unisex-eau-de-parfum"
  ]
 },
 {
  "nombre": "Raghba Wood Intense",
  "marca": "Lattafa",
  "clave": "raghba wood intense lattafa",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Regaliz",
    "normalizado": "regaliz",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "amaderado",
   "oriental",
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
  "resumen": "La versión maderera de Raghba: caramelo y regaliz sobre cedro y gaiac algo ahumados. El incienso recorre todo el perfume y equilibra el azúcar. Denso, cálido y muy de invierno.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Lattafa/Raghba_Wood_Intense",
   "https://perfumania.com/products/raghba-wood-intense-unisex-fragrance",
   "https://scentverdict.com/perfume/lattafa-raghba-wood-intense-eau-de-parfum"
  ]
 },
 {
  "nombre": "Ejaazi",
  "marca": "Lattafa",
  "clave": "ejaazi lattafa",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Mirto",
    "normalizado": "mirto",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "aromatico",
   "especiado",
   "amaderado",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Naranja, lavanda y cardamomo en una apertura de barbería bien llevada. La pimienta y la canela lo calientan y el musgo con vetiver lo asienta. Un todoterreno masculino muy económico.",
  "fuentes": [
   "https://fragrancemarket.com/products/ejaazi-eau-de-parfum",
   "https://perfumania.com/products/ejaazi-cologne",
   "https://www.notino.co.uk/lattafa/ejaazi-eau-de-parfum-unisex/"
  ]
 },
 {
  "nombre": "Qimmah for Men",
  "marca": "Lattafa",
  "clave": "qimmah for men lattafa",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "aromatico",
   "amaderado",
   "fresco-especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Cítricos con pimienta y un corazón muy herbal de lavanda, salvia y romero. El vetiver y el pachulí lo llevan a un terreno seco, con el oud en segundo plano. Clásico y masculino.",
  "fuentes": [
   "https://www.notino.co.uk/lattafa/qimmah-eau-de-parfum-for-men/",
   "https://www.intenseoud.com/en-gb/products/qimmah-for-men-edp-100ml-3-4-oz-by-lattafa",
   "https://luxurious-fragrances.com/en/product/qimmah-for-men"
  ]
 },
 {
  "nombre": "Rouat Al Musk",
  "marca": "Lattafa",
  "clave": "rouat al musk lattafa",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Azahar y mandarina abren un ramo blanco, suave y luminoso. El sándalo le da cremosidad y la vainilla ambarada lo redondea sin empalagar. Delicado, de los que se llevan pegados a la piel.",
  "fuentes": [
   "https://lyko.com/en/lattafa/lattafa-rouat-al-musk-edp-w-100-ml",
   "https://www.perfume.com/lattafa/lattafa-rouat-al-musk/women-perfume",
   "https://www.bjutip.com/lattafa-rouat-al-musk-edp-w-100-ml"
  ]
 },
 {
  "nombre": "Mahasin Crystal",
  "marca": "Lattafa",
  "clave": "mahasin crystal lattafa",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 11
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
  "resumen": "Manzana y grosella negra dan paso a un ramo claro de fresia y muguete. La vainilla y el sándalo quedan de fondo, discretos. Femenino, limpio y muy ponible a diario.",
  "fuentes": [
   "https://www.lattafa-usa.com/products/mahasin-crystal",
   "https://www.anabis.com/uk/Lattafa-Mahasin-Crystal-EDP-W-100-ml.html",
   "https://lattafa.com/product/mahasin-crystal/"
  ]
 },
 {
  "nombre": "Mohra Silky Rose",
  "marca": "Lattafa",
  "clave": "mohra silky rose lattafa",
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
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "almizclado",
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
  "resumen": "Una rosa sedosa y rosada, jugosa por el lichi y con el chispazo de la pimienta rosa. El almizcle la envuelve desde el centro hasta el final. Romántico y fácil de llevar.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/Lattafa/mohra-silky-rose",
   "https://dubaiperfumeshop.ie/products/mohra-silky-rose-100ml-lattafa",
   "https://arabicparfums.com/en/collections/perfumes-de-mujer/products/mohra-silky-rose-lattafa"
  ]
 },
 {
  "nombre": "Al Dur Al Maknoon Gold",
  "marca": "Lattafa",
  "clave": "al dur al maknoon gold lattafa",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "amaderado",
   "oriental",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Lavanda y limón se ahúman pronto con el incienso y la nuez moscada. El oud llega amable, sujeto por la vainilla y las maderas. Oriental y accesible, para estrenarse con el género.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Lattafa/Al_Dur_Al_Maknoon_Gold",
   "https://www.intenseoud.com/products/al-dur-al-maknoon-gold-edp-100ml-3-4oz-by-lattafa",
   "https://emiratesoud.co.uk/products/al-dur-al-maknoon-gold-eau-de-parfum-100ml-lattafa"
  ]
 },
 {
  "nombre": "Ajayeb Dubai Portrait",
  "marca": "Lattafa",
  "clave": "ajayeb dubai portrait lattafa",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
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
    "nombre": "Mango",
    "normalizado": "mango",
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
   "amaderado",
   "citrico",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Mango y osmanthus maduros con un arranque de naranja y limón. El sándalo y un oud muy contenido evitan que se quede en zumo tropical. Soleado y con más fondo del que aparenta.",
  "fuentes": [
   "https://emiratesoud.co.uk/products/ajayeb-dubai-portrait-perfume-100ml-edp-lattafa",
   "https://scentverdict.com/perfume/lattafa-ajayeb-dubai-portrait-eau-de-parfum",
   "https://www.superdrug.com/fragrance/unisex-perfume/lattafa-ajayeb-dubai-portrait-eau-de-parfum-100ml/p/mp-00070330"
  ]
 },
 {
  "nombre": "Adeeb",
  "marca": "Lattafa",
  "clave": "adeeb lattafa",
  "concentracion": "EDP",
  "anio": 2020,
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Tomillo",
    "normalizado": "tomillo",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Humo",
    "normalizado": "humo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "tabaco",
   "especiado",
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
  "resumen": "Tabaco dulce con canela y vainilla, y una nube de humo en el centro. El clavo y el tomillo lo vuelven más áspero y las maderas lo cierran con calma. Para noches frías y sillón.",
  "fuentes": [
   "https://lyko.com/en/lattafa/lattafa-adeeb-edp-u-80-ml",
   "https://scentverdict.com/perfume/lattafa-adeeb-eau-de-parfum",
   "https://fragrancemarket.com/products/adeeb-eau-de-parfum"
  ]
 },
 {
  "nombre": "Nasmaat",
  "marca": "Lattafa",
  "clave": "nasmaat lattafa",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 11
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
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Una macedonia de albaricoque y piña sobre un ramo amplio de magnolia y azahar. El caramelo asoma al final, bien apoyado en el sándalo. Festivo y con buena estela.",
  "fuentes": [
   "https://www.scento.com/perfumes/nasmaat-lattafa",
   "https://www.olfactoryfactoryllc.com/products/lattafa-nasamaat-edp",
   "https://www.anabis.com/uk/Lattafa-Nasmaat-EdP-100ml.html",
   "https://www.fragrancenet.com/fragrances/lattafa/lattafa-nasmaat/eau-de-parfum"
  ]
 },
 {
  "nombre": "Dalal",
  "marca": "Lattafa",
  "clave": "dalal lattafa",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "floral",
   "afrutado",
   "almizclado",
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
  "resumen": "Flores blancas solares con una entrada fresca de manzana y mandarina. La vainilla las endulza y el musgo de roble les da un aire de perfume clásico. Elegante sin resultar serio.",
  "fuentes": [
   "https://www.fragrancenet.com/fragrances/lattafa/lattafa-dalal/eau-de-parfum",
   "https://lyko.com/en/lattafa/lattafa-dalal-edp-u-100-ml",
   "https://emiratesoud.co.uk/products/dalal-lattafa"
  ]
 },
 {
  "nombre": "Al Qiam Silver",
  "marca": "Lattafa Pride",
  "clave": "al qiam silver lattafa pride",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "citrico",
   "amaderado",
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
  "resumen": "Pomelo amargo y jengibre picante sobre un ambroxán limpio y muy difusivo. El vetiver lo mantiene seco hasta el final. Moderno, fresco y de los que se notan al pasar.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/lattafa-pride/al-qiam-silver",
   "https://emiratesoud.co.uk/products/al-qiam-silver-perfume-100ml-edp-lattafa",
   "https://almanaar.co.uk/products/al-qiam-silver-eau-de-parfum-100ml-lattafa-pride"
  ]
 },
 {
  "nombre": "Winners Trophy Silver",
  "marca": "Lattafa Pride",
  "clave": "winners trophy silver lattafa pride",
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
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "aromatico",
   "amaderado",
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
  "resumen": "Mandarina con incienso, una combinación que da brillo y profundidad a la vez. La lavanda avainillada suaviza el centro y el cedro lo deja seco y pulcro. Muy versátil.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/lattafa-pride/winners-trophy-silver",
   "https://www.ferwer.com/product/14035",
   "https://tripletraders.com/en-ca/collections/lattafa/products/winners-trophy-silver-by-lattafa-100ml-3-4-fl-oz-eau-de-par"
  ]
 },
 {
  "nombre": "Al Areeq Gold",
  "marca": "Lattafa Pride",
  "clave": "al areeq gold lattafa pride",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Té negro",
    "normalizado": "te negro",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "cuero",
   "oriental",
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
  "resumen": "Té negro y azafrán en una salida oscura y poco habitual. El cuero se vuelve ante con el incienso y la vainilla lima las aristas. Sofisticado, para noches de otoño e invierno.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/lattafa-pride/al-areeq-gold",
   "https://www.intenseoud.com/en-au/products/al-areeq-gold-edp-100ml-3-4-oz-by-lattafa-pride",
   "https://www.notino.fr/lattafa/pride-al-areeq-gold-eau-de-parfum-mixte/"
  ]
 },
 {
  "nombre": "Breeze",
  "marca": "Lattafa Pride",
  "clave": "breeze lattafa pride",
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
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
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
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "fresco-especiado",
   "amaderado",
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
  "resumen": "Bergamota y cardamomo con un hilo de incienso que le quita obviedad. El ciclamen y el muguete aportan un aire acuoso y el fondo es de maderas claras. Tranquilo y muy limpio.",
  "fuentes": [
   "https://www.fragrancehub.co.uk/products/breeze-100ml-eau-de-parfum-by-lattafa-pride",
   "https://emiratesoud.co.uk/products/breeze-perfume-100ml-edp-lattafa",
   "https://dubaiperfumeshop.ie/products/breeze-100ml-lattafa"
  ]
 },
 {
  "nombre": "Art of Arabia I",
  "marca": "Lattafa Pride",
  "clave": "art of arabia i lattafa pride",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "aromatico",
   "citrico",
   "fresco-especiado",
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
  "resumen": "Menta y bergamota sobre té negro con jengibre, como un té moruno muy pulido. El ambroxán le da vuelo y la canela con incienso, calor al final. Fresco con carácter.",
  "fuentes": [
   "https://lattafa-usa.com/products/lattafa-pride-art-of-arabia-i-eau-de-parfum-for-everyone",
   "https://www.anabis.com/uk/Lattafa-Pride-Art-of-Arabia-I-20ml.html",
   "https://emiratesoud.co.uk/products/art-of-arabia-i-perfume-100ml-edp-lattafa-pride"
  ]
 },
 {
  "nombre": "Art of Arabia II",
  "marca": "Lattafa Pride",
  "clave": "art of arabia ii lattafa pride",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "amaderado",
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
  "resumen": "Almendra y heliotropo dan una textura casi de mazapán, avivada por el cardamomo. La vainilla se apoya en gaiac y oud para no quedarse en postre. Cálido y seductor.",
  "fuentes": [
   "https://tripletraders.com/collections/men-fragrance/products/art-of-arabia-ii-by-lattafa-pride-eau-de-parfum-100ml-3-4-f",
   "https://www.fragrancenet.com/fragrances/lattafa/lattafa-pride-art-of-arabia-ii/eau-de-parfum",
   "https://www.notino.co.uk/lattafa/pride-art-of-arabia-ii-eau-de-parfum-unisex/"
  ]
 },
 {
  "nombre": "Art of Arabia III",
  "marca": "Lattafa Pride",
  "clave": "art of arabia iii lattafa pride",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Davana",
    "normalizado": "davana",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
    "nombre": "Dátil",
    "normalizado": "datil",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "oriental",
   "tabaco",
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
  "resumen": "Dátil y tabaco en el centro, con la davana dando un tono licoroso desde el principio. Mirra, labdanum y vainilla forman un fondo espeso y resinoso. El más oriental de la serie.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/lattafa-pride/art-of-arabia-iii",
   "https://www.notino.co.uk/lattafa/pride-art-of-arabia-iii-eau-de-parfum-unisex/"
  ]
 },
 {
  "nombre": "Hala",
  "marca": "Lattafa Pride",
  "clave": "hala lattafa pride",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "calido-especiado",
   "ambar",
   "resinoso",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Pimienta y nuez moscada abren un perfume corto en notas y rotundo en carácter. El ámbar y el labdanum lo espesan y el incienso le da solemnidad. Cálido y nocturno.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/lattafa-pride/hala",
   "https://www.fragrancenet.com/lattafa-pride-hala-perfume/Lattafa/-Fragrances/wf/en_US/45253/451474",
   "https://makeup.uk/product/699002/"
  ]
 },
 {
  "nombre": "King of Arabia",
  "marca": "Lattafa Pride",
  "clave": "king of arabia lattafa pride",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
   }
  ],
  "familias": [
   "cuero",
   "amaderado",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Frambuesa ácida sobre un cuero suave con aire de ante. El iris y el osmanthus le ponen elegancia, y la vainilla con pachulí lo cierra cálido. Con porte y fácil de lucir de noche.",
  "fuentes": [
   "https://www.nahdionline.com/en-sa/lattafa-pride-king-of-arabia-eau-de-parfum-unisex-100-ml/pdp/103960557",
   "https://www.intenseoud.com/products/king-of-arabia-eau-de-parfum-spray-100ml-3-4-oz-by-lattafa-pride-crown-yourself-in-c",
   "https://aromatica.one/?p=51548"
  ]
 },
 {
  "nombre": "Queen of Arabia",
  "marca": "Lattafa Pride",
  "clave": "queen of arabia lattafa pride",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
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
  "resumen": "Coco con un punto de sal, más piel al sol que postre. El heliotropo y el sándalo lo vuelven cremoso y la vainilla ambarada lo sostiene. Veraniego, pero con calidez de sobra para el otoño.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/lattafa-pride/queen-of-arabia",
   "https://theperfumespot.com/pride-queen-of-arabia-by-lattafa-3-4-oz-edp-spray-for-women/",
   "https://www.superdrug.com/fragrance/perfume-for-women/womens-perfume/lattafa-pride-queen-of-arabia-100ml-edp/p/mp-004415"
  ]
 },
 {
  "nombre": "Inara White",
  "marca": "Afnan",
  "clave": "inara white afnan",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "amaderado",
   "ambar",
   "dulce",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Fruta y jazmín en una entrada ligera que se posa pronto sobre cedro avainillado. El fondo es ambarado y sencillo, sin aristas. Discreto y unisex, para llevar sin pensar.",
  "fuentes": [
   "https://www.notino.fr/afnan/inara-white-eau-de-parfum-mixte/",
   "https://scentverdict.com/perfume/afnan-inara-white-eau-de-parfum",
   "https://www.scento.com/fr/perfume-database/perfumes/afnan-inara-white"
  ]
 },
 {
  "nombre": "Rare Reef",
  "marca": "Afnan",
  "clave": "rare reef afnan",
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
    "nombre": "Cidra",
    "normalizado": "cidra",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Dátil",
    "normalizado": "datil",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "citrico",
   "afrutado",
   "aromatico",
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
  "resumen": "Grosella negra y cítricos con menta, muy vivos y jugosos. La albahaca y la hoja de violeta lo mantienen verde, y el higo con dátil le da un fondo afrutado poco visto. Verano con personalidad.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/afnan-rare-reef",
   "https://arabicparfums.com/en/products/rare-reef-afnan",
   "https://www.notino.co.uk/afnan/rare-reef-perfume-extract-unisex/"
  ]
 },
 {
  "nombre": "Stardust",
  "marca": "Afnan",
  "clave": "stardust afnan",
  "concentracion": "EXTRAIT",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Coñac",
    "normalizado": "conac",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Roble",
    "normalizado": "roble",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "ambar",
   "calido-especiado",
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
  "resumen": "Cítricos con burbujas de aldehídos que caen sobre coñac, canela y caramelo. El roble y la mirra le dan un fondo de barrica, cálido y resinoso. Festivo, para cenas y noches de frío.",
  "fuentes": [
   "https://www.scento.com/perfumes/stardust-afnan",
   "https://www.parfumo.com/Perfumes/Afnan_Perfumes/stardust",
   "https://www.perfumenetwork.in/blogs/news/afnan-stardust-perfume"
  ]
 },
 {
  "nombre": "Modest Deux",
  "marca": "Afnan",
  "clave": "modest deux afnan",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 8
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
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Rosa con frambuesa y grosella negra, afilada por la pimienta rosa. El pachulí y el cedro le dan una base seca que la hace más adulta. Femenino y con un punto de carácter.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Afnan_Perfumes/modest-deux",
   "https://www.nahdionline.com/en-sa/afnan-modest-deux-pour-femme-eau-de-parfum-for-women-100ml/pdp/103427226",
   "https://scentverdict.com/perfume/afnan-modest-deux-eau-de-parfum"
  ]
 },
 {
  "nombre": "Lynked Forever",
  "marca": "Afnan",
  "clave": "lynked forever afnan",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Maderas secas",
    "normalizado": "maderas secas",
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
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Un ramo carnoso de gardenia y tuberosa con bayas y mandarina por encima. El coco y el sándalo lo dejan cremoso y con aire de vacaciones. Muy femenino y expansivo.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/afnan-lynked-forever",
   "https://scentverdict.com/perfume/afnan-lynked-forever-eau-de-parfum",
   "https://emiratesoud.co.uk/products/lynked-forever-afnan"
  ]
 },
 {
  "nombre": "Lynked Freedom",
  "marca": "Afnan",
  "clave": "lynked freedom afnan",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
   "aromatico",
   "citrico",
   "fresco-especiado",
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
  "resumen": "Pomelo, salvia y enebro en una salida fresca y muy de hombre. La lavanda con cardamomo hace de puente hacia un caramelo medido, que el vetiver no deja engordar. Práctico de día y de noche.",
  "fuentes": [
   "https://www.scento.com/perfumes/lynked-freedom-afnan",
   "https://www.notino.fr/afnan/lynked-freedom-eau-de-parfum-pour-homme/",
   "https://www.giftexpress.com/lynked-freedom-gxp-15843.html"
  ]
 },
 {
  "nombre": "Mazaaj",
  "marca": "Zimaya",
  "clave": "mazaaj zimaya",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pimienta de Sichuan",
    "normalizado": "pimienta de sichuan",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Roble",
    "normalizado": "roble",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "calido-especiado",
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
  "resumen": "Caramelo con doble dosis de pimienta, dulce y picante a partes iguales. La canela lo calienta y el roble con ámbar le da un final de barrica. Pensado para el frío y para salir.",
  "fuentes": [
   "https://www.bjutip.com/zimaya/zimaya-mazaaj-edp-u-100-ml",
   "https://www.notino.co.uk/zimaya/mazaaj-eau-de-parfum-unisex/",
   "https://www.fragrancenet.com/zimaya-mazaaj-perfume/Zimaya/-Fragrances/wf/en_US/50174/478673"
  ]
 },
 {
  "nombre": "Taraf White",
  "marca": "Zimaya",
  "clave": "taraf white zimaya",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "FONDO",
    "orden": 7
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
   "DIA"
  ],
  "resumen": "Rosa y peonía frescas con lichi y pera, de las que huelen a recién duchada. El almizcle blanco alarga esa limpieza durante horas. Ligero, femenino y de diario.",
  "fuentes": [
   "https://www.anabis.com/uk/Zimaya-Taraf-White.html",
   "https://www.notino.fr/zimaya/taraf-white-eau-de-parfum-pour-femme/",
   "https://www.parfumo.com/Perfumes/zimaya/taraf-white"
  ]
 },
 {
  "nombre": "Phantom Paragon",
  "marca": "Zimaya",
  "clave": "phantom paragon zimaya",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "ambar",
   "atalcado",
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
  "resumen": "Almendra amarga y heliotropo sobre vainilla, con un tacto empolvado muy agradable. La lavanda y el sándalo lo mantienen equilibrado y apto para cualquiera. Abrigado sin ser pesado.",
  "fuentes": [
   "https://www.bjutip.com/zimaya-phantom-paragon-edp-u-100-ml",
   "https://llmperfume.pages.dev/perfumes/zimaya/phantom-paragon/",
   "https://lyko.com/en/zimaya/zimaya-phantom-paragon-edp-u-100-ml"
  ]
 },
 {
  "nombre": "Sharaf Divine",
  "marca": "Zimaya",
  "clave": "sharaf divine zimaya",
  "concentracion": "EXTRAIT",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Coñac",
    "normalizado": "conac",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 10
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
  "resumen": "Tarta de manzana al coñac, con canela y caramelo en primer plano. La frambuesa le da un punto ácido y el musgo un fondo menos previsible. Extracto potente para noches de invierno.",
  "fuentes": [
   "https://perfumeoriental.com/en/products/sharaf-divine-extrait-de-parfum-zimaya",
   "https://www.bjutip.com/zimaya-sharaf-divine-extrait-de-parfum-u-100-ml",
   "https://www.notino.fr/zimaya/sharaf-dvine-extrait-de-parfum-mixte/"
  ]
 },
 {
  "nombre": "Now White",
  "marca": "Rave",
  "clave": "now white rave",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   "citrico",
   "almizclado",
   "fresco",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Pomelo y manzana verde en un perfume claro, con sensación de camisa limpia. El almizcle y el cashmeran le dan un fondo suave y algo empolvado. Económico y perfecto para diario.",
  "fuentes": [
   "https://perfumania.com/products/rave-now-white-unisex-fragrance",
   "https://emiratesoud.co.uk/products/rave-now-white-lattafa"
  ]
 },
 {
  "nombre": "Luxure Man",
  "marca": "Rave",
  "clave": "luxure man rave",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "fresco-especiado",
   "citrico",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Manzana verde y limón con pimienta, frescos y directos. La nuez moscada enlaza con un fondo de cuatro maderas, seco y ordenado. Buen compañero de oficina por muy poco dinero.",
  "fuentes": [
   "https://www.intenseoud.com/products/luxure-man-edp-100ml-3-4oz-by-rave",
   "https://scentverdict.com/perfume/rave-luxure-man-eau-de-parfum",
   "https://www.notino.co.uk/rave/luxure-man-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "Musk Code",
  "marca": "Asdaaf",
  "clave": "musk code asdaaf",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Angélica",
    "normalizado": "angelica",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Madera de Bombay",
    "normalizado": "madera de bombay",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "almizclado",
   "ambar",
   "cuero",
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
  "resumen": "Almizcle con cuerpo, algo vegetal por la angélica y la ambreta. El ámbar y el labdanum lo oscurecen y el cuero le da un final casi animal. Íntimo y con más carácter que un almizcle limpio.",
  "fuentes": [
   "https://www.fragrancex.com/products/lattafa/lattafa-asdaaf-musk-code-perfume",
   "https://tripletraders.com/en-ca/products/musk-code-asdaaf-eau-de-pardum-100ml-3-4-fl-oz-by-lattafa",
   "https://www.target.com/p/asdaaf-musk-code-eau-de-parfum-for-everyone/-/A-1006856157"
  ]
 },
 {
  "nombre": "Shaghaf Man",
  "marca": "Asdaaf",
  "clave": "shaghaf man asdaaf",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Kalamansi",
    "normalizado": "kalamansi",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Tagete",
    "normalizado": "tagete",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cipriol",
    "normalizado": "cipriol",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Bálsamo de Tolú",
    "normalizado": "balsamo de tolu",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Ébano",
    "normalizado": "ebano",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "aromatico",
   "calido-especiado",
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
  "resumen": "Empieza cítrico y aromático, con lavanda, y se va llenando de especias y un soplo marino. El praliné y el bálsamo de Tolú endulzan un fondo de maderas oscuras. Cambiante y masculino.",
  "fuentes": [
   "https://arabicparfums.com/en/products/shaghaf-man-asdaaf",
   "https://llmperfume.pages.dev/perfumes/asdaaf/shaghaf-man/",
   "https://www.jameela.my/perfumes/brand/shaghaf-man"
  ]
 },
 {
  "nombre": "Dirham Wardi",
  "marca": "Ard Al Zaafaran",
  "clave": "dirham wardi ard al zaafaran",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "El Dirham rosa: grosella negra y pera con un corazón de iris, jazmín y praliné. La vainilla y la haba tonka lo endulzan y el pachulí lo sujeta. Coqueto y de buena estela para su precio.",
  "fuentes": [
   "https://www.fragrancex.com/products/al-zaafaran/ard-al-zaafaran-dirham-wardi-perfume",
   "https://www.boohooman.com/dirham-wardi-edp-perfume-100ml/P47079da005044a21a02a29b28f9a33db.html"
  ]
 },
 {
  "nombre": "Dirham Oud",
  "marca": "Ard Al Zaafaran",
  "clave": "dirham oud ard al zaafaran",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "floral",
   "oriental",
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
  "resumen": "Rosa y oud en su versión más amable, con frambuesa y cítricos al principio. La lavanda refresca el centro y el almizcle blanco limpia el fondo. Una entrada sencilla al oud, muy barata.",
  "fuentes": [
   "https://www.tjhughes.co.uk/collections/all/products/ard-al-zaafaran-dirham-oud-eau-de-parfum-100ml",
   "https://www.intenseoud.com/en-gb/collections/niche-premium-new-arrivals/products/dirham-wardi-dirham-gold-dirham-silver-"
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
