-- Catalogo precargado: lote-037 (45 fichas).
-- Generado con `npm run catalogo -- lote-037` a partir de datos/catalogo/lote-037.json.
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
  "nombre": "Now",
  "marca": "Rave",
  "clave": "now rave",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Abedul",
    "normalizado": "abedul",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "afrutado",
   "amaderado",
   "chipre"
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
  "resumen": "Piña y manzana jugosas sobre un corazón de abedul seco con un punto ahumado. El musgo de roble y el ámbar gris le dan el cierre serio de un chipre frutal. Versátil y de los más conocidos de la marca.",
  "fuentes": [
   "https://clothbase.com/items/092c76c4_lattafa-unisex-rave-now-gift-set-fragrances-6290362340287_lattafa",
   "https://emiratesoud.co.uk/products/now-rave-perfume-100ml-edp-lattafa",
   "https://www.fragrancex.com/products/lattafa/lattafa-rave-now-cologne"
  ]
 },
 {
  "nombre": "Now Women",
  "marca": "Rave",
  "clave": "now women rave",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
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
  "resumen": "Frutos rojos con textura de nube de azúcar y unas flores blancas discretas. La vainilla y el almizcle lo dejan suave, y el musgo evita que empalague. Dulce, juvenil y fácil de llevar a diario.",
  "fuentes": [
   "https://boozyshop.com/products/rave-now-woman-eau-de-parfum",
   "https://perfumania.com/products/rave-now-perfume",
   "https://www.lattafa.my/blog/product-guide/now-women-note-breakdown/"
  ]
 },
 {
  "nombre": "Now Rouge",
  "marca": "Rave",
  "clave": "now rouge rave",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Notas balsámicas",
    "normalizado": "notas balsamicas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Hierba",
    "normalizado": "hierba",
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
    "nombre": "Resinas",
    "normalizado": "resinas",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "resinoso",
   "amaderado",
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
  "resumen": "Un arranque balsámico con un matiz herbal que da paso a iris y resinas. El sándalo redondea un fondo de madera cálida. Más serio y envolvente que el resto de la línea Now.",
  "fuentes": [
   "https://lattafa.com/?p=2722",
   "https://www.parfumo.com/Perfumes/Rave/now-rouge",
   "https://perfumebox.com/products/mc-latnor"
  ]
 },
 {
  "nombre": "Now Intense",
  "marca": "Rave",
  "clave": "now intense rave",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Pepino",
    "normalizado": "pepino",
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
    "nombre": "Sandía",
    "normalizado": "sandia",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 7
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
  "resumen": "Pepino y sandía dan una salida acuosa y muy fresca, con la mandarina poniendo la chispa. Albahaca y salvia lo llevan a lo aromático antes de un fondo de cedro y cuero. Pide calor y ropa ligera.",
  "fuentes": [
   "https://www.anabis.com/uk/Lattafa-Rave-Now-Intense.html",
   "https://www.fragrancex.com/products/lattafa/lattafa-rave-now-intense-cologne",
   "https://www.myperfumeshop.co.uk/products/rave-now-edp-intense"
  ]
 },
 {
  "nombre": "Fatima",
  "marca": "Zimaya",
  "clave": "fatima zimaya",
  "concentracion": "EXTRAIT",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "CORAZON",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Una rosa jugosa y ácida gracias al ruibarbo, con la peonía dándole ligereza. El almizcle la vuelve limpia y el fondo de maderas e incienso le da cuerpo. Femenina, luminosa y con buena presencia.",
  "fuentes": [
   "https://scentverdict.com/perfume/zimaya-fatima-extrait-de-parfum",
   "https://www.myperfumeshop.com/products/zimaya-fatima-extrait-de-parfum"
  ]
 },
 {
  "nombre": "Tiramisu Caramel",
  "marca": "Zimaya",
  "clave": "tiramisu caramel zimaya",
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
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Whisky",
    "normalizado": "whisky",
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
   "gourmand",
   "dulce",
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
  "resumen": "Caramelo espeso desde el primer segundo, que la miel vuelve más denso. Un toque de whisky en el fondo de vainilla le da un aire de postre para adultos. Goloso sin disimulo y pensado para el frío.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/zimaya/tiramisu-caramel",
   "https://scentverdict.com/perfume/zimaya-tiramisu-caramel-eau-de-parfum",
   "https://www.notino.co.uk/zimaya/tiramisu-caramel-eau-de-parfum-unisex/"
  ]
 },
 {
  "nombre": "Tiramisu Coco",
  "marca": "Zimaya",
  "clave": "tiramisu coco zimaya",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Amaretto",
    "normalizado": "amaretto",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Helado",
    "normalizado": "helado",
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
    "nombre": "Galleta",
    "normalizado": "galleta",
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
    "nombre": "Azúcar moreno",
    "normalizado": "azucar moreno",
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
   "gourmand",
   "dulce",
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
  "resumen": "Café con un chorro de amaretto que se convierte en galleta y helado de vainilla. El azúcar moreno mantiene el tono tostado hasta el final. A pesar del nombre, manda el café y no el coco.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/zimaya/tiramisu-coco-1",
   "https://www.anabis.com/us/Zimaya-Tiramisu-Coco-EdP-100ml.html",
   "https://www.notino.co.uk/zimaya/tiramisu-coco-eau-de-parfum-unisex/p-16276376/"
  ]
 },
 {
  "nombre": "Mazaaj Infused",
  "marca": "Zimaya",
  "clave": "mazaaj infused zimaya",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Cidra",
    "normalizado": "cidra",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Cítricos amplios y brillantes con un neroli limpio en el centro. El jengibre aporta nervio y el ambroxán con olíbano sostiene el conjunto sin volverlo pesado. Un fresco elegante para días de calor.",
  "fuentes": [
   "https://scentverdict.com/perfume/zimaya-mazaaj-infused-eau-de-parfum",
   "https://www.notino.co.uk/zimaya/mazaaj-infused-eau-de-parfum-for-men/",
   "https://www.fragrancehub.co.uk/products/zimaya-mazaaj-infused-100ml-edp"
  ]
 },
 {
  "nombre": "Supremacy Pink",
  "marca": "Afnan",
  "clave": "supremacy pink afnan",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
   }
  ],
  "familias": [
   "floral",
   "atalcado",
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
  "resumen": "Violeta empolvada con una pizca de pimienta rosa que la despierta. El ramo de rosa y peonía es clásico y pulcro, y el almizcle lo deja muy limpio. Discreto y adecuado para el día.",
  "fuentes": [
   "https://www.nahdionline.com/en-sa/afnan-supremacy-pink-eau-de-parfum-for-women-100ml/pdp/103178071",
   "https://www.scento.com/perfume-database/perfumes/afnan-supremacy-pink",
   "https://www.anabis.com/uk/Afnan-Supremacy-Pink.html"
  ]
 },
 {
  "nombre": "Supremacy Purple",
  "marca": "Afnan",
  "clave": "supremacy purple afnan",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "almizclado",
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
  "resumen": "Melocotón y pera maduros envueltos en ámbar dulce. El almizcle blanco le da un tacto suave y la vainilla cierra sin exagerar el azúcar. Un frutal amable, de los que caen bien a todo el mundo.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/afnan-supremacy-purple",
   "https://www.nahdionline.com/en-sa/afnan-supremacy-purple-eau-de-parfum-for-women-100ml/pdp/103178098",
   "https://www.bjutip.com/afnan-supremacy-purple-edp-w-100-ml"
  ]
 },
 {
  "nombre": "Souvenir Floral Bouquet",
  "marca": "Afnan",
  "clave": "souvenir floral bouquet afnan",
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
    "nombre": "Lichi",
    "normalizado": "lichi",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   "afrutado",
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
  "resumen": "Rosa fresca con el jugo del lichi y la acidez del ruibarbo. La vainilla y el cashmeran la suavizan hasta dejar una estela aterciopelada. Muy femenina y de primavera.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/afnan-souvenir-floral-bouquet",
   "https://www.fragrancenet.com/perfume/afnan-perfumes/afnan-souvenir-floral-bouquet/eau-de-parfum",
   "https://www.fragrancex.com/products/afnan/souvenir-floral-bouquet-perfume"
  ]
 },
 {
  "nombre": "Historic Sahara",
  "marca": "Afnan",
  "clave": "historic sahara afnan",
  "concentracion": "EXTRAIT",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Azúcar",
    "normalizado": "azucar",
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
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "gourmand",
   "calido-especiado",
   "dulce",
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
  "resumen": "Vainilla azucarada con canela y cardamomo por encima. El praliné y la almendra le dan textura de repostería, y el elemí mete un hilo resinoso que lo aligera. Cálido, denso y de mucha estela.",
  "fuentes": [
   "https://www.scento.com/perfumes/historic-sahara-afnan.md",
   "https://www.giftexpress.com/historic-sahara-gxp-15203.html",
   "https://www.notino.co.uk/afnan/historic-sahara-perfume-extract-unisex/"
  ]
 },
 {
  "nombre": "Historic Doria",
  "marca": "Afnan",
  "clave": "historic doria afnan",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Flores blancas con la tuberosa al frente y un golpe de frambuesa que las hace más alegres. El ambroxán les da aire y el almizcle las deja limpias en la piel. Vistoso sin resultar pesado.",
  "fuentes": [
   "https://www.notino.co.uk/afnan/historic-doria-eau-de-parfum-unisex/",
   "https://makeup.uk/product/691582",
   "https://www.bjutip.com/afnan-historic-doria-edp-w-100-ml"
  ]
 },
 {
  "nombre": "Suqraat",
  "marca": "Lattafa",
  "clave": "suqraat lattafa",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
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
  "resumen": "Bergamota y jengibre abren con energía, y la lavanda lleva todo a terreno de barbería. La hoja de violeta añade un verdor metálico antes de un fondo limpio de sándalo y almizcle. Un masculino de oficina sin complicaciones.",
  "fuentes": [
   "https://scentverdict.com/perfume/lattafa-suqraat-eau-de-parfum",
   "https://www.notino.co.uk/lattafa/suqraat-eau-de-parfum-unisex/",
   "https://perfumebox.com/products/mc-latsuq"
  ]
 },
 {
  "nombre": "Confidential Private Gold",
  "marca": "Lattafa",
  "clave": "confidential private gold lattafa",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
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
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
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
  "resumen": "Una macedonia tropical con melocotón y fruta de la pasión en primer plano. El fondo de vainilla, heliotropo y almizcle la vuelve cremosa, y el pachulí le da algo de peso. Alegre, dulce y muy perceptible.",
  "fuentes": [
   "https://www.scento.com/perfumes/confidential-private-gold-lattafa",
   "https://www.lattafa-usa.com/products/confidential-private-gold",
   "https://www.notino.fr/lattafa/confidential-private-gold-eau-de-parfum-mixte/"
  ]
 },
 {
  "nombre": "Qimmah for Women",
  "marca": "Lattafa",
  "clave": "qimmah for women lattafa",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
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
   "gourmand",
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
  "resumen": "Almendra y café de entrada, con un corazón de tuberosa y jazmín que lo hace seductor. El cacao y la tonka oscurecen la vainilla del fondo. Un floral goloso claramente de noche.",
  "fuentes": [
   "https://www.scento.com/perfumes/qimmah-for-women-lattafa",
   "https://www.fragrancenet.com/fn/perfume/lattafa/lattafa-qimmah/eau-de-parfum",
   "https://www.nahdionline.com/en-sa/lattafa-qimmah-eau-de-parfum-for-women-100-ml/pdp/103564010"
  ]
 },
 {
  "nombre": "Khamrah Waha",
  "marca": "Lattafa",
  "clave": "khamrah waha lattafa",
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
    "nombre": "Yuzu",
    "normalizado": "yuzu",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Pepino",
    "normalizado": "pepino",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
    "nivel": "FONDO",
    "orden": 12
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
  "resumen": "La Khamrah de verano: yuzu y enebro en lugar de especias y dátil. El pepino y la sal dan sensación de agua fría, mientras la vainilla y la tonka recuerdan de fondo a la familia. Refrescante y muy distinta de sus hermanas.",
  "fuentes": [
   "https://www.scento.com/perfumes/khamrah-waha-lattafa.md",
   "https://zaoud.it/products/lattafa-khamrah-waha-edp"
  ]
 },
 {
  "nombre": "Fakhar Gold Extrait",
  "marca": "Lattafa",
  "clave": "fakhar gold extrait lattafa",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Notas solares",
    "normalizado": "notas solares",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "ambar",
   "calido-especiado",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Una tuberosa solar con pomelo y especias que la hacen menos cremosa de lo habitual. El fondo de ámbar, labdanum y cuero la lleva a un terreno cálido y algo salvaje. El «Extrait» va en el nombre, pero se vende como eau de parfum.",
  "fuentes": [
   "https://www.scento.com/perfumes/fakhar-gold-extrait-lattafa",
   "https://www.druni.es/fakhar-extrait-gold-lattafa-eau-parfum-mujer",
   "https://www.bjutip.com/lattafa-fakhar-gold-extrait-edp-u-100-ml"
  ]
 },
 {
  "nombre": "Sehr",
  "marca": "Lattafa",
  "clave": "sehr lattafa",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Pomarose",
    "normalizado": "pomarose",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "calido-especiado",
   "ambar",
   "dulce",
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
  "resumen": "Canela y almendra amarga marcan un comienzo cálido y casi licoroso. El jazmín y la Pomarose abren el centro con flor y fruta antes de una base de vainilla y tonka. Envolvente y de otoño.",
  "fuentes": [
   "https://lattafa.com/product/sehr-lattafa/",
   "https://www.lattafa-usa.com/products/sehr",
   "https://scentverdict.com/perfume/lattafa-sehr-eau-de-parfum"
  ]
 },
 {
  "nombre": "Al Nashama Caprice",
  "marca": "Lattafa",
  "clave": "al nashama caprice lattafa",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "DIA"
  ],
  "resumen": "Cítricos con jengibre y cardamomo, un punto picante y muy despiertos. La menta y la lavanda refuerzan la sensación de recién afeitado, y las maderas lo asientan. Versátil para el trabajo.",
  "fuentes": [
   "https://www.scento.com/perfumes/al-nashama-caprice-lattafa.md",
   "https://www.olfactoryfactoryllc.com/products/lattafa-al-nashama-caprice-edp"
  ]
 },
 {
  "nombre": "Hayaati",
  "marca": "Lattafa",
  "clave": "hayaati lattafa",
  "concentracion": "EDP",
  "anio": 2020,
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
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "afrutado",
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
  "resumen": "Manzana con canela sobre maderas, una combinación sencilla y reconocible. La vainilla y el almizcle le dan un final suave y algo dulce. Cómodo para el entretiempo y el frío.",
  "fuentes": [
   "https://www.fragrancenet.com/cologne/lattafa/lattafa-hayaati/eau-de-parfum",
   "https://www.notino.co.uk/lattafa/hayaati-eau-de-parfum-unisex/",
   "https://www.anabis.com/us/Lattafa-Hayaati-Black.html"
  ]
 },
 {
  "nombre": "Hayaati Florence",
  "marca": "Lattafa",
  "clave": "hayaati florence lattafa",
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Grosella roja",
    "normalizado": "grosella roja",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 8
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
  "resumen": "Lichi y grosella chispeantes que se funden con una rosa amelocotonada. El praliné y la vainilla cierran con un dulzor de bombón. Coqueto, femenino y con vocación de salir.",
  "fuentes": [
   "https://scentverdict.com/perfume/lattafa-hayaati-florence-eau-de-parfum",
   "https://perfumania.com/products/hayaati-florence-eau-de-parfum",
   "https://www.fragrancex.com/products/lattafa/lattafa-hayaati-florence-cologne"
  ]
 },
 {
  "nombre": "Oud Mood Elixir",
  "marca": "Lattafa",
  "clave": "oud mood elixir lattafa",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
   "oriental",
   "calido-especiado",
   "amaderado",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Azafrán, canela y nuez moscada calientan un oud suavizado con ante. El ámbar y la vainilla pulen las aristas y lo vuelven accesible. Un oriental de invierno, denso y nocturno.",
  "fuentes": [
   "https://www.lattafa-usa.com/products/oud-mood-elixir",
   "https://lattafa.com/product/oud-mood-elixir/",
   "https://www.scento.com/perfume-database/perfumes/lattafa-oud-mood-elixir"
  ]
 },
 {
  "nombre": "Petra",
  "marca": "Lattafa",
  "clave": "petra lattafa",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ron",
    "normalizado": "ron",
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
    "nombre": "Coco",
    "normalizado": "coco",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "gourmand",
   "floral",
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
  "resumen": "Ciruela empapada en ron que se abre a una tuberosa cremosa con coco. El praliné y la vainilla lo rematan con un dulzor espeso. Exuberante y con aire de noche larga.",
  "fuentes": [
   "https://scentverdict.com/perfume/lattafa-petra-eau-de-parfum",
   "https://www.notino.co.uk/lattafa/petra-eau-de-parfum-unisex/",
   "https://www.superdrug.com/p/mp-00260122"
  ]
 },
 {
  "nombre": "Fahad",
  "marca": "Lattafa",
  "clave": "fahad lattafa",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "aromatico",
   "fougere",
   "afrutado",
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
  "resumen": "Piña y mandarina con un golpe de pimienta negra antes de una lavanda clásica. El incienso y el ambroxán añaden humo y amplitud a un fondo de maderas. Masculino moderno que vale para casi todo.",
  "fuentes": [
   "https://www.scento.com/perfumes/fahad-lattafa.md",
   "https://arabicparfums.com/products/fahad-lattafa",
   "https://www.skroutz.gr/s/68631463/lattafa-fahad-apa-de-parfum-80ml.html"
  ]
 },
 {
  "nombre": "Fire On Ice",
  "marca": "Lattafa",
  "clave": "fire on ice lattafa",
  "concentracion": "EDP",
  "anio": 2025,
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Roble",
    "normalizado": "roble",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "calido-especiado",
   "amaderado",
   "dulce",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Coñac con canela y una frambuesa oscura, como una copa junto al fuego. El caramelo endulza el centro y el roble con mirra lo devuelve a la barrica. Licoroso y claramente de invierno.",
  "fuentes": [
   "https://www.scento.com/es/perfumes/fire-on-ice-lattafa",
   "https://arabicparfums.com/products/fire-on-ice-lattafa",
   "https://www.anabis.com/es/Lattafa-Fire-On-Ice-EdP-110ml.html"
  ]
 },
 {
  "nombre": "Musamam White Intense",
  "marca": "Lattafa",
  "clave": "musamam white intense lattafa",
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
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Mahonial",
    "normalizado": "mahonial",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "amaderado",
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
  "resumen": "Coco e ylang-ylang con textura de crema solar cara, iluminados por la naranja. El sándalo y el benjuí lo vuelven lechoso y el ambroxán le da proyección. Evoca playa, pero aguanta bien el entretiempo.",
  "fuentes": [
   "https://www.scento.com/perfumes/musamam-white-intense-lattafa",
   "https://www.parfumo.com/Perfumes/Lattafa/musamam-white-intense",
   "https://intenseoud.com/products/musamam-white-intense-edp-100ml-3-4oz-by-lattafa-perfumes"
  ]
 },
 {
  "nombre": "Teriaq Intense",
  "marca": "Lattafa",
  "clave": "teriaq intense lattafa",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "calido-especiado",
   "ambar",
   "dulce",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Licor de ciruela con canela y un azafrán que lo tiñe todo de cuero dulce. Tonka, ámbar y benjuí forman una base espesa y acaramelada. Menos raro y más oscuro que el Teriaq original.",
  "fuentes": [
   "https://www.notino.co.uk/lattafa/teriaq-intense-eau-de-parfum-unisex/",
   "https://www.anabis.com/uk/Lattafa-Teriaq-Intense-EdP-100ml.html",
   "https://www.allbeauty.com/lattafa-teriaq-intense-eau-de-parfum-spray-100ml/16501715.html"
  ]
 },
 {
  "nombre": "Qaed Al Fursan Untamed",
  "marca": "Lattafa",
  "clave": "qaed al fursan untamed lattafa",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 13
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Nada que ver con la piña del original: aquí mandan la canela y la nuez moscada sobre lavanda. Un hilo de caramelo endulza el corazón y el olíbano con vetiver pone el humo. Especiado, masculino y de clima fresco.",
  "fuentes": [
   "https://www.anabis.com/uk/Lattafa-Qaed-Al-Fursan-Untamed-EdP-90ml.html",
   "https://perfumania.com/products/qaed-al-fursan-untamed-unisex-fragrance",
   "https://lyko.com/en/lattafa/lattafa-qaed-al-fursan-untamed-edp-90-ml"
  ]
 },
 {
  "nombre": "Eternal Vanille",
  "marca": "Lattafa Pride",
  "clave": "eternal vanille lattafa pride",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Mora",
    "normalizado": "mora",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "gourmand",
   "amaderado",
   "dulce",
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
  "resumen": "Vainilla oscura con cacao y una mora ácida que abre el apetito. El cedro y el Akigalawood la secan, así que se queda más cerca de la madera que del postre. Golosa pero con porte.",
  "fuentes": [
   "https://scentverdict.com/perfume/lattafa-eternal-vanille-eau-de-parfum",
   "https://www.notino.co.uk/lattafa/pride-eternal-vanille-eau-de-parfum-unisex/",
   "https://zaoud.it/products/lattafa-eternal-vanille-edp"
  ]
 },
 {
  "nombre": "Ansaam Gold",
  "marca": "Lattafa Pride",
  "clave": "ansaam gold lattafa pride",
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
    "nombre": "Notas dulces",
    "normalizado": "notas dulces",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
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
  "resumen": "Pera y mandarina sobre un ramo de rosa y jazmín bañado en caramelo. La frambuesa reaparece al final junto a la vainilla y el almizcle. Dulce, festivo y muy femenino.",
  "fuentes": [
   "https://lyko.com/en/fragrance/unisex-perfume/lattafa-pride-ansaam-gold-edp-u-100-ml",
   "https://www.notino.co.uk/lattafa/pride-ansaam-gold-eau-de-parfum-for-women/",
   "https://www.intenseoud.com/en-gb/products/ansaam-gold-edp-eau-de-parfum-100-ml-3-4-oz-i-by-lattafa-pride"
  ]
 },
 {
  "nombre": "Ansaam Silver",
  "marca": "Lattafa Pride",
  "clave": "ansaam silver lattafa pride",
  "concentracion": "EDP",
  "anio": 2022,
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "aromatico",
   "calido-especiado",
   "ambar",
   "fougere"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Cardamomo aromático y lavanda con el matiz licoroso de la davana. El fondo de vainilla y ámbar lo endulza y el pachulí le da profundidad. Un masculino cálido, pensado para salir en meses fríos.",
  "fuentes": [
   "https://www.ferwer.com/product/14001",
   "https://perfumebox.com/collections/lattafa/products/mc-latans",
   "https://lyko.com/en/lattafa/lattafa-pride-ansaam-silver-edp-u-100-ml"
  ]
 },
 {
  "nombre": "Affection",
  "marca": "Lattafa Pride",
  "clave": "affection lattafa pride",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pistacho",
    "normalizado": "pistacho",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Avellana",
    "normalizado": "avellana",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Notas lácteas",
    "normalizado": "notas lacteas",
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
   }
  ],
  "familias": [
   "gourmand",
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
  "resumen": "Crema de pistacho y avellana con una acidez de grosella que la equilibra. Unas flores suaves y un fondo lácteo la mantienen aterciopelada hasta la vainilla. Para quien disfruta oliendo a pastelería.",
  "fuentes": [
   "https://www.fragrancenet.com/lattafa-pride-affection-perfume/Lattafa/-Fragrances/wf/en_US/48923/474177",
   "https://www.ferwer.com/product/14041",
   "https://www.boohooman.com/affection-lattafa-pride-100ml-edp/Pb0066dc9c28441249e03c63334f3b96a.html"
  ]
 },
 {
  "nombre": "Masa",
  "marca": "Lattafa Pride",
  "clave": "masa lattafa pride",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Mango",
    "normalizado": "mango",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Osmanthus",
    "normalizado": "osmanthus",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
   "floral",
   "cuero",
   "calido-especiado"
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
  "resumen": "Mango maduro con azafrán y pimienta rosa, más especiado que tropical. El osmanthus lo enlaza con un ante suave en la base, sobre pachulí y ámbar. Original y llamativo sin ser difícil.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/lattafa-pride/masa",
   "https://lyko.com/en/lattafa/lattafa-pride-masa-edp-u-100-ml",
   "https://arabicparfums.com/en/collections/frasco-original/products/masa-lattafa-pride-100ml"
  ]
 },
 {
  "nombre": "Al Areeq Silver",
  "marca": "Lattafa Pride",
  "clave": "al areeq silver lattafa pride",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "tabaco",
   "aromatico",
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
  "resumen": "Manzana y lavanda frescas que caen pronto en un corazón de tabaco y oud. El cuero manda en el fondo, suavizado por vainilla y sándalo. Con carácter, para quien busca un masculino serio.",
  "fuentes": [
   "https://www.notino.co.uk/lattafa/pride-al-areeq-silver-eau-de-parfum-unisex/",
   "https://www.superdrug.com/fragrance/unisex-perfume/lattafa-pride-al-areeq-silver-perfume-100ml-edp/p/mp-00159377"
  ]
 },
 {
  "nombre": "Tharwah Silver",
  "marca": "Lattafa Pride",
  "clave": "tharwah silver lattafa pride",
  "concentracion": "EDP",
  "anio": 2022,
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "aromatico",
   "fresco",
   "fougere",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Menta fría y bergamota sobre un corazón de lavanda y salvia esclarea. Cedro y vetiver le dan un final seco y limpio. Fresco de diario, de los que se llevan sin pensar.",
  "fuentes": [
   "https://www.superdrug.com/fragrance/unisex-perfume/lattafa-pride-tharwah-silver-100ml-edp/p/mp-00159327",
   "https://www.ferwer.com/product/14030",
   "https://www.fragrancenet.com/fragrances/lattafa/lattafa-pride-tharwah-silver/eau-de-parfum"
  ]
 },
 {
  "nombre": "Shaheen Silver",
  "marca": "Lattafa Pride",
  "clave": "shaheen silver lattafa pride",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   "chipre",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Grosella negra y bergamota con un corazón de rosa y pachulí. El musgo de roble le da el esqueleto chipre y el ámbar lo templa. Elegante y versátil, tanto para ella como para él.",
  "fuentes": [
   "https://lyko.com/en/lattafa/lattafa-pride-shaheen-silver-edp-u-100-ml",
   "https://www.fragrancenet.com/fragrances/lattafa/lattafa-pride-shaheen-silver",
   "https://www.fragrancex.com/products/lattafa/lattafa-pride-shaheen-silver-cologne"
  ]
 },
 {
  "nombre": "Marwa",
  "marca": "Arabiyat Prestige",
  "clave": "marwa arabiyat prestige",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Té negro",
    "normalizado": "te negro",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Cítricos italianos muy luminosos con neroli y un jengibre picante. El té negro y el gaiac ponen un fondo seco, algo ahumado, que evita el efecto colonia. Uno de los frescos árabes más comentados.",
  "fuentes": [
   "https://www.scento.com/perfumes/marwa-arabiyat-prestige",
   "https://www.fragrancenet.com/cologne/arabiyat/arabiyat-prestige-marwa/eau-de-parfum",
   "https://www.fragrancehub.co.uk/products/arabiyat-prestige-marwa-eau-de-parfum-100ml"
  ]
 },
 {
  "nombre": "Nyla",
  "marca": "Arabiyat Prestige",
  "clave": "nyla arabiyat prestige",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Tiaré",
    "normalizado": "tiare",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Coco y melocotón con flor de tiaré, puro ambiente de isla. El sándalo y el heliotropo lo dejan cremoso y ligeramente empolvado. Un solar dulce para el verano y las vacaciones.",
  "fuentes": [
   "https://www.fragrancehub.co.uk/products/nyla-80ml-edp-by-arabiyat-prestige",
   "https://arabicparfums.com/en/products/nyla-arabiyat-prestige-100ml",
   "https://www.fragrancenet.com/perfume/arabiyat/arabiyat-prestige-nyla/eau-de-parfum"
  ]
 },
 {
  "nombre": "Pharaoh",
  "marca": "Rayhaan",
  "clave": "pharaoh rayhaan",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Cade",
    "normalizado": "cade",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Licor",
    "normalizado": "licor",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "cuero",
   "calido-especiado",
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
  "resumen": "Ante ahumado con café y un fondo licoroso, cargado de cardamomo y azafrán. El benjuí y la vainilla lo endulzan lo justo y el gaiac mantiene el humo. Potente, opulento y de noche fría.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Rayhaan/pharaoh",
   "https://www.notino.co.uk/rayhaan/pharaoh-eau-de-parfum-unisex/",
   "https://www.justmylook.com/products/rayhaan-pharoah-eau-de-parfum-100ml"
  ]
 },
 {
  "nombre": "Terra",
  "marca": "Rayhaan",
  "clave": "terra rayhaan",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Pimienta de Sichuan",
    "normalizado": "pimienta de sichuan",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Comino",
    "normalizado": "comino",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Anís",
    "normalizado": "anis",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Ajenjo",
    "normalizado": "ajenjo",
    "nivel": "CORAZON",
    "orden": 12
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 13
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 14
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
    "nivel": "FONDO",
    "orden": 16
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 17
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 18
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 19
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 20
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 21
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 22
   },
   {
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
    "nivel": "FONDO",
    "orden": 23
   }
  ],
  "familias": [
   "especiado",
   "resinoso",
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
  "resumen": "Incienso con cítricos y pimienta de Sichuan sobre un mercado entero de especias. El corazón es complejo y algo animal por el comino, y la base de resinas y oud lo ancla durante horas. Para quien ya se maneja con los orientales.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/rayhaan/terra",
   "https://www.notino.co.uk/rayhaan/terra-eau-de-parfum-for-men/",
   "https://aromatica.one/?p=64027"
  ]
 },
 {
  "nombre": "Tonquin Giza",
  "marca": "Rayhaan",
  "clave": "tonquin giza rayhaan",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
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
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
    "nivel": "CORAZON",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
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
  "resumen": "Haba tonka de principio a fin, arropada por cacao y almendra amarga. Las especias de la salida le quitan inocencia y la vainilla lo deja cremoso. Goloso y cálido, de abrigo y bufanda.",
  "fuentes": [
   "https://arabicparfums.com/en/collections/perfumes-unisex/products/tonquin-giza-rayhaan",
   "https://zaoud.it/products/rayhaan-tonquin-giza-edp",
   "https://www.parfumo.com/Perfumes/rayhaan/tonquin-giza"
  ]
 },
 {
  "nombre": "Adonis Icarus",
  "marca": "Rayhaan",
  "clave": "adonis icarus rayhaan",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
   }
  ],
  "familias": [
   "citrico",
   "fresco-especiado",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Naranja y mandarina jugosas con un neroli alegre y un pellizco de jengibre. El ámbar gris y el vetiver lo secan con un toque mineral. Pura luz de verano, cómodo desde la mañana.",
  "fuentes": [
   "https://arabicparfums.com/en/collections/rayhaan/products/adonis-icarus-rayhaan",
   "https://scentverdict.com/perfume/rayhaan-adonis-icarus-eau-de-parfum",
   "https://www.justmylook.com/products/rayhaan-adonis-icarus-eau-de-parfum-100ml"
  ]
 },
 {
  "nombre": "Majd Al Sultan",
  "marca": "Asdaaf",
  "clave": "majd al sultan asdaaf",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Notas ahumadas",
    "normalizado": "notas ahumadas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Abeto",
    "normalizado": "abeto",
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
    "nombre": "Resinas",
    "normalizado": "resinas",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "resinoso",
   "tabaco",
   "especiado",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Humo y tabaco desde el arranque, seguidos de incienso y mirra. El azafrán y la pimienta calientan el centro y el abeto le da un aire de bosque quemado. Solemne, denso y de invierno.",
  "fuentes": [
   "https://scentverdict.com/perfume/asdaaf-majd-al-sultan-eau-de-parfum",
   "https://www.dubaiperfumeshop.ie/products/majd-al-sultan-100ml-asdaaf",
   "https://arabicparfums.com/en/collections/frasco-original/products/majd-al-sultan-asdaaf-100ml"
  ]
 },
 {
  "nombre": "Andaleeb",
  "marca": "Asdaaf",
  "clave": "andaleeb asdaaf",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "citrico",
   "chipre",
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
  "resumen": "Naranja y mandarina vivas sobre un corazón clásico de jazmín y rosa. El pachulí y el vetiver le dan un final de chipre moderno, con el sándalo suavizando. Femenino, pulido y apto para el día a día.",
  "fuentes": [
   "https://www.intenseoud.com/en-gb/products/andaleeb-for-women-edp-100ml-3-4oz-by-asdaaf",
   "https://www.notino.co.uk/asdaaf/andaleeb-eau-de-parfum-for-women/"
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
