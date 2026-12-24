-- Catalogo precargado: lote-045 (45 fichas).
-- Generado con `npm run catalogo -- lote-045` a partir de datos/catalogo/lote-045.json.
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
  "nombre": "Moonlight",
  "marca": "Ariana Grande",
  "clave": "moonlight ariana grande",
  "concentracion": "EDP",
  "anio": 2017,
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
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "dulce",
   "afrutado",
   "ambar",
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
  "resumen": "Ciruela y grosella oscuras envueltas en malvavisco. La peonía apenas asoma antes de que la vainilla y el sándalo lo vuelvan todo mullido. Golosa y tranquila, más de abrigo que de playa.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Ariana_Grande/moonlight-eau-de-parfum",
   "https://www.scento.com/perfume-database/perfumes/ariana-grande-moonlight"
  ]
 },
 {
  "nombre": "Mod Blush",
  "marca": "Ariana Grande",
  "clave": "mod blush ariana grande",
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
    "nombre": "Fruta de la pasión",
    "normalizado": "fruta de la pasion",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "VERANO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Frambuesa y maracuyá con una chispa de pimienta rosa. La magnolia y la pera la mantienen jugosa y el ambroxán le da una estela limpia. Coqueta, moderna y sin exceso de azúcar.",
  "fuentes": [
   "https://www.druni.es/mod-blush-ariana-grande-eau-parfum-mujer",
   "https://en.parfumdreams.de/Ariana-Grande/Womens-fragrances/Mod-Blush/Eau-de-Parfum-Spray/index_118936.aspx",
   "https://www.parfumo.com/Perfumes/Ariana_Grande/mod-blush-eau-de-parfum"
  ]
 },
 {
  "nombre": "R.E.M. Cherry Eclipse",
  "marca": "Ariana Grande",
  "clave": "r.e.m. cherry eclipse ariana grande",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Cereza negra",
    "normalizado": "cereza negra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Madreselva",
    "normalizado": "madreselva",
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
    "nombre": "Merengue",
    "normalizado": "merengue",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "dulce",
   "afrutado",
   "gourmand",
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
  "resumen": "Cereza negra en almíbar con madreselva azucarada. El corazón es puro merengue de malvavisco y el ámbar con almizcle le quita empalago al final. La versión más frutal y golosa de R.E.M.",
  "fuentes": [
   "https://www.theperfumeshop.com/ariana-grande/rem-cherry-eclipse/eau-de-parfum-spray/p/15650EDPJU",
   "https://www.johnlewis.com/ariana-grande-r-e-m-cherry-eclipse-eau-de-parfum-50ml/p113544175",
   "https://www.parfumo.com/Perfumes/Ariana_Grande/r-e-m-cherry-eclipse-eau-de-parfum"
  ]
 },
 {
  "nombre": "Your Turn",
  "marca": "Billie Eilish",
  "clave": "your turn billie eilish",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Agua de coco",
    "normalizado": "agua de coco",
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
    "nombre": "Iso E Super",
    "normalizado": "iso e super",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "fresco-especiado",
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
  "resumen": "Jengibre y cardamomo muy vivos sobre una madera lisa y cremosa. El melocotón se queda en la piel de la fruta, sin jugo ni azúcar, y el sándalo toma el mando pronto. Se lleva sin pensar en si es de chica o de chico.",
  "fuentes": [
   "https://theperfumeshop.com/billie-eilish/your-turn/eau-de-parfum-spray/p/12010EDPJU",
   "https://www.fragrancenet.com/perfume/billie-eilish/billie-eilish-your-turn/eau-de-parfum",
   "https://www.perfumerflavorist.com/news/fragrance/news/22932656/billie-eilish-fragrances-launches-your-turn-eau-de-parfum"
  ]
 },
 {
  "nombre": "Your Turn II",
  "marca": "Billie Eilish",
  "clave": "your turn ii billie eilish",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ciruela mirabel",
    "normalizado": "ciruela mirabel",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Hoja de grosella negra",
    "normalizado": "hoja de grosella negra",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Té negro",
    "normalizado": "te negro",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Orquídea vainilla",
    "normalizado": "orquidea vainilla",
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
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
   "amaderado",
   "afrutado",
   "resinoso",
   "verde"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Higo y té negro sobre maderas con un hilo de incienso. La ciruela de la salida es ácida y verde, y el vetiver deja un final terroso. Más sombría y otoñal que la primera Your Turn.",
  "fuentes": [
   "https://www.perfumerflavorist.com/fragrance/fine-fragrance/news/22955346/eilish-fragrances-launches-your-turn-ii",
   "https://www.lookfantastic.com/p/billie-eilish-your-turn-ii-eau-de-parfum-50ml/17686394/",
   "https://nstperfume.com/2025/11/21/billie-eilish-your-turn-ii-new-fragrance/"
  ]
 },
 {
  "nombre": "Eilish No. 3",
  "marca": "Billie Eilish",
  "clave": "eilish no. 3 billie eilish",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "amaderado",
   "ambar",
   "calido-especiado",
   "almizclado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Ámbar y maderas con azafrán, abiertos por un pomelo breve y amargo. El abeto le da aire de bosque y el musgo la seca. La menos dulce de las primeras Eilish.",
  "fuentes": [
   "https://store.billieeilish.com/products/eilish-no-3-eau-de-parfum",
   "https://www.sephora.co.uk/p/billie-eilish-eilish-no-3-eau-de-parfum",
   "https://nstperfume.com/2023/11/09/eilish-no-3-by-billie-eilish-new-fragrance/"
  ]
 },
 {
  "nombre": "Me Espresso",
  "marca": "Sabrina Carpenter",
  "clave": "me espresso sabrina carpenter",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Orquídea vainilla",
    "normalizado": "orquidea vainilla",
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
    "nombre": "Nata montada",
    "normalizado": "nata montada",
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
  "resumen": "Un capuchino con cacao y galleta al lado. El jazmín pasa de puntillas y el caramelo con nata ocupa el resto de la tarde. Divertida y muy golosa, para quien no teme oler a merienda.",
  "fuentes": [
   "https://www.perfumerflavorist.com/fragrance/fine-fragrance/news/22928195/sabrina-carpenter-announces-launch-of-me-espres",
   "https://au.lifestyle.yahoo.com/no-because-why-sabrina-carpenters-073500914.html",
   "https://www.parfumo.com/Perfumes/sabrina-carpenter/sweet-tooth-me-espresso-eau-de-parfum"
  ]
 },
 {
  "nombre": "Caramel Dream",
  "marca": "Sabrina Carpenter",
  "clave": "caramel dream sabrina carpenter",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Leche de almendras",
    "normalizado": "leche de almendras",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Chocolate negro",
    "normalizado": "chocolate negro",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
  "resumen": "Leche de almendras y chocolate oscuro con un ámbar de aire acaramelado. El azahar la aligera un momento y el pachulí le da algo de fondo adulto. Hermana más densa de Sweet Tooth.",
  "fuentes": [
   "https://au.lifestyle.yahoo.com/no-because-why-sabrina-carpenters-073500914.html",
   "https://whowhatwear.com/beauty/fragrance/sabrina-carpenter-espresso-perfume",
   "https://www.parfumo.com/Perfumes/sabrina-carpenter/sweet-tooth-caramel-dream-eau-de-parfum"
  ]
 },
 {
  "nombre": "Cherry Baby",
  "marca": "Sabrina Carpenter",
  "clave": "cherry baby sabrina carpenter",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Azúcar moreno",
    "normalizado": "azucar moreno",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Amapola",
    "normalizado": "amapola",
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
    "nombre": "Chocolate negro",
    "normalizado": "chocolate negro",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Orquídea vainilla",
    "normalizado": "orquidea vainilla",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "gourmand",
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
  "resumen": "Cóctel de cereza con manzana caramelizada y ciruela. En el centro hay flores rojas y un poco de chocolate, y el almizcle con pachulí le da cuerpo. Dulce, pero con más picardía que sus hermanas.",
  "fuentes": [
   "https://www.ulta.com/p/cherry-baby-eau-de-parfum-pimprod2055107",
   "https://www.theperfumeshop.com/sabrina-carpenter/cherry-baby/eau-de-parfum-spray/p/15430EDPJU",
   "https://www.businesswire.com/news/home/20240725513709/en"
  ]
 },
 {
  "nombre": "Cosmic",
  "marca": "Kylie Jenner",
  "clave": "cosmic kylie jenner",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Naranja sanguina",
    "normalizado": "naranja sanguina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "ambar",
   "floral",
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
  "resumen": "Jazmín solar y naranja sanguina que caen enseguida en un ámbar tibio. La peonía roja pone color y el almizcle avainillado la alisa. Cálida y fácil, más de piel que de pastelería.",
  "fuentes": [
   "https://kyliecosmetics.com/products/cosmic-by-kylie-jenner-eau-de-parfum",
   "https://www.ulta.com/p/cosmic-kylie-jenner-eau-de-parfum-pimprod2044205"
  ]
 },
 {
  "nombre": "Cosmic 2.0",
  "marca": "Kylie Jenner",
  "clave": "cosmic 2.0 kylie jenner",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Orquídea vainilla",
    "normalizado": "orquidea vainilla",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "ambar",
   "dulce",
   "afrutado",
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
  "resumen": "Pera con pimienta rosa y una vainilla floral en el centro. La lavanda la refresca lo justo y el sándalo con ámbar deja un final cremoso. Más frutal y suave que la Cosmic original.",
  "fuentes": [
   "https://kyliecosmetics.com/products/cosmic-kylie-jenner-2-0-eau-de-parfum",
   "https://www.ulta.com/p/cosmic-kylie-jenner-20-eau-de-parfum-pimprod2050799",
   "https://www.refinery29.com/en-gb/kylie-jenner-cosmic-2-fragrance-interview"
  ]
 },
 {
  "nombre": "Midnight Fantasy",
  "marca": "Britney Spears",
  "clave": "midnight fantasy britney spears",
  "concentracion": "EDP",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Cereza negra",
    "normalizado": "cereza negra",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "ambar",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Fruta negra muy madura, casi de mermelada. La orquídea y la fresia la perfuman sin restarle dulzor, y la vainilla cierra con almizcle. Nocturna y juvenil, un clásico entre los perfumes de famosas.",
  "fuentes": [
   "https://escentual.com/products/britney-spears-midnight-fantasy-eau-de-parfum-spray-30ml",
   "https://www.newegg.com/p/02B-002X-000D9",
   "https://perfumania.com/products/britney-spears-midnight-fantasy-womens-eau-de-parfum-spray"
  ]
 },
 {
  "nombre": "Rock!",
  "marca": "Shakira",
  "clave": "rock! shakira",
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
    "nombre": "Fruta de la pasión",
    "normalizado": "fruta de la pasion",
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
    "nombre": "Flor de tiaré",
    "normalizado": "flor de tiare",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "afrutado",
   "floral",
   "almizclado",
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
  "resumen": "Maracuyá y sandía sobre flores blancas de aire tropical. El pachulí le da algo de garra al final, aunque nunca llega a ponerse seria. Alegre y veraniega, en su frasco con forma de guitarra.",
  "fuentes": [
   "https://www.primor.eu/es_es/shakira-rock-eau-de-toilette-139359.html",
   "https://www.farmatodo.com.co/producto/1056246-perfume-shakira-rock",
   "https://scentadvice.com/rock-2014-shakira/"
  ]
 },
 {
  "nombre": "Rojo",
  "marca": "Shakira",
  "clave": "rojo shakira",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Narciso",
    "normalizado": "narciso",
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
    "nombre": "Notas solares",
    "normalizado": "notas solares",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "afrutado",
   "calido-especiado",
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
  "resumen": "Frambuesa y grosella que se encienden con jengibre y cardamomo. El ylang-ylang le da calor de piel al sol y el cedro la mantiene firme. Más especiada que las Dance y con mejor empaque.",
  "fuentes": [
   "https://www.druni.es/rojo-shakira-eau-parfum-mujer",
   "https://www.primor.eu/es_es/shakira-rojo-shakira-eau-de-parfum-145648.html",
   "https://www.noticiascaracol.com/entretenimiento/shakira-presento-rojo-su-nuevo-perfume-el-color-que-refleja-todas-tus-pa"
  ]
 },
 {
  "nombre": "Rojo Elixir",
  "marca": "Shakira",
  "clave": "rojo elixir shakira",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Mora",
    "normalizado": "mora",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Algodón de azúcar",
    "normalizado": "algodon de azucar",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "dulce",
   "floral",
   "calido-especiado",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Mora y especias que se funden con flores blancas carnosas. La vainilla y el algodón de azúcar la vuelven mucho más golosa que Rojo. Densa y pensada para la noche.",
  "fuentes": [
   "https://www.farmacity.com/edp-shakira-rojo-elixir-x-80-ml/p?skuId=252030",
   "https://www.primor.eu/es_es/shakira-rojo-elixir-eau-de-parfum-152858.html",
   "https://www.falabella.com/falabella-cl/product/80692354/skr-rojo-elixir-re26-edp-50ml"
  ]
 },
 {
  "nombre": "Fucsia",
  "marca": "Shakira",
  "clave": "fucsia shakira",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Macarón",
    "normalizado": "macaron",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "FONDO",
    "orden": 7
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
  "resumen": "Mandarina y sorbete de pera, frescos y chispeantes. Las flores blancas ocupan el centro y el fondo se endulza con un macarrón de frambuesa. Luminosa y golosa a partes iguales.",
  "fuentes": [
   "https://www.primor.eu/es_es/shakira-fucsia-eau-de-parfum-148068.html",
   "https://www.megatone.net/producto/fucsia-edp_MKT00UWPGM/",
   "https://www.farmacity.com/edp-shakira-fucsia-x-50-ml/p"
  ]
 },
 {
  "nombre": "Fucsia Elixir",
  "marca": "Shakira",
  "clave": "fucsia elixir shakira",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Avellana",
    "normalizado": "avellana",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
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
   "dulce",
   "gourmand",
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
  "resumen": "Manzana roja y frambuesa que derivan hacia un cacao con avellana. La peonía y el iris le dan un toque empolvado que frena el postre. Más abrigada que Fucsia, para tardes de frío.",
  "fuentes": [
   "https://www.paris.cl/perfume-shakira-fucsia-elixir-edp-mujer-80-ml-376365999.html",
   "https://www.primor.eu/es_es/shakira-fucsia-elixir-eau-de-parfum-152882.html",
   "https://www.farmacity.com/edp-shakira-fucsia-elixir-x-80-ml/p"
  ]
 },
 {
  "nombre": "Dance Midnight",
  "marca": "Shakira",
  "clave": "dance midnight shakira",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Regaliz",
    "normalizado": "regaliz",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "dulce",
   "oriental",
   "floral",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Pera y grosella con un corazón de tuberosa y regaliz. El cacao, el benjuí y la vainilla la llevan a un terreno goloso y nocturno. Mucha presencia para lo que cuesta.",
  "fuentes": [
   "https://www.primor.eu/es_es/shakira-dance-midnight-eau-de-toilette-147745.html",
   "https://simple.ripley.cl/perfume-shakira-dance-midnight-mujer-edt-50-ml-2000378719342p",
   "https://www.parfumo.com/Perfumes/Shakira"
  ]
 },
 {
  "nombre": "Dance Midnight Muse",
  "marca": "Shakira",
  "clave": "dance midnight muse shakira",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Nata montada",
    "normalizado": "nata montada",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "dulce",
   "floral",
   "atalcado",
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
  "resumen": "Pera y flores blancas con un heliotropo que recuerda a la almendra. El acorde de nata del fondo la hace esponjosa, más ligera que Dance Midnight. Dulce, amable y de uso diario.",
  "fuentes": [
   "https://www.primor.eu/es_es/shakira-dance-midnight-muse-eau-de-toilette-147746.html",
   "https://www.druni.es/shakira-dance-midnight-muse-shakira-eau-toilette-mujer",
   "https://www.parfumo.com/Perfumes/Shakira"
  ]
 },
 {
  "nombre": "Dance Red Midnight",
  "marca": "Shakira",
  "clave": "dance red midnight shakira",
  "concentracion": "EDT",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Arándano rojo",
    "normalizado": "arandano rojo",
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
    "nombre": "Pera nashi",
    "normalizado": "pera nashi",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "dulce",
   "gourmand",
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
  "resumen": "Fruta roja y pera asiática bañadas en caramelo. La tuberosa le da cuerpo floral y el pachulí evita que la vainilla se desborde. Seductora, evidente y nocturna.",
  "fuentes": [
   "https://www.farmacity.com/eau-de-toilette-shakira-dance-red-midnight-x-50-ml/p",
   "https://www.paris.cl/perfume-shakira-dance-red-midnight-2021-edt-50-ml-722760999.html",
   "https://en.wikipedia.org/wiki/Shakira_Perfumes"
  ]
 },
 {
  "nombre": "Reb'l Fleur",
  "marca": "Rihanna",
  "clave": "reb'l fleur rihanna",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Hibisco",
    "normalizado": "hibisco",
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
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "floral",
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
  "resumen": "Melocotón y ciruela con un coco muy presente. La tuberosa y el hibisco le dan acento caribeño y el pachulí la asienta. Descarada y dulce, con bastante estela.",
  "fuentes": [
   "https://www.mightyape.co.nz/product/rihanna-rebelle-perfume-edp-100ml/22942471",
   "https://www.fragrancenet.com/perfume/rihanna/rihanna-rebl-fleur/eau-de-parfum",
   "https://www.fragrancereview.com/perfume/rihanna-reb-l-fleur-eau-de-parfum/"
  ]
 },
 {
  "nombre": "Heat",
  "marca": "Beyoncé",
  "clave": "heat beyonce",
  "concentracion": "EDP",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Orquídea vainilla",
    "normalizado": "orquidea vainilla",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Madreselva",
    "normalizado": "madreselva",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Macarón",
    "normalizado": "macaron",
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
    "nombre": "Secuoya",
    "normalizado": "secuoya",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "ambar",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Melocotón y magnolia que se calientan con miel de madreselva y almendra. El ámbar con haba tonka deja un rastro denso y pegado a la piel. Sensual sin complicaciones.",
  "fuentes": [
   "https://nstperfume.com/2009/12/18/beyonce-heat-new-perfume/",
   "https://en.wikipedia.org/wiki/Heat_(perfume)",
   "https://www.notino.co.uk/beyonce/heat-eau-de-parfum-for-women/"
  ]
 },
 {
  "nombre": "Lovely",
  "marca": "Sarah Jessica Parker",
  "clave": "lovely sarah jessica parker",
  "concentracion": "EDP",
  "anio": 2005,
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
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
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
    "nombre": "Martini",
    "normalizado": "martini",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Narciso",
    "normalizado": "narciso",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Ámbar blanco",
    "normalizado": "ambar blanco",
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
    "nombre": "Maderas",
    "normalizado": "maderas",
    "nivel": "FONDO",
    "orden": 12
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
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Almizcle sedoso con lavanda y un guiño de martini de manzana. El narciso y la orquídea se quedan en voz baja sobre un pachulí muy limpio. Discreta, elegante y con edad para no gritar.",
  "fuentes": [
   "https://www.druni.es/lovely-sarah-jessica-parker-eau-parfum-mujer",
   "https://www.primor.eu/es_es/sjp-beauty-lovely-edp-111402.html",
   "https://www.parfumo.com/Perfumes/Sarah_Jessica_Parker/lovely-eau-de-parfum"
  ]
 },
 {
  "nombre": "Christina Aguilera",
  "marca": "Christina Aguilera",
  "clave": "christina aguilera christina aguilera",
  "concentracion": "EDP",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas afrutadas",
    "normalizado": "notas afrutadas",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Peonía",
    "normalizado": "peonia",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "afrutado",
   "floral",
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
  "resumen": "Grosella negra y sorbete de frutas sobre un ramo rosado de peonía. La ciruela espesa el centro y la vainilla con ámbar la hace cálida. Dulce, femenina y agradecida para el diario.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Christina_Aguilera/Christina_Aguilera_Eau_de_Parfum",
   "https://www.fragrancex.com/products/christina-aguilera/christina-aguilera-perfume"
  ]
 },
 {
  "nombre": "Bruno Banani Man",
  "marca": "Bruno Banani",
  "clave": "bruno banani man bruno banani",
  "concentracion": "EDT",
  "anio": 2000,
  "notas": [
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Anís estrellado",
    "normalizado": "anis estrellado",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Alcaravea",
    "normalizado": "alcaravea",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "aromatico",
   "calido-especiado",
   "dulce",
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
  "resumen": "Albahaca y lavanda con un anís muy marcado. El café y el clavo le dan un centro oscuro y la vainilla con haba tonka lo endulza. Masculino de su época, cálido y muy asequible.",
  "fuentes": [
   "https://en.parfumdreams.de/Bruno-Banani/Mens-fragrances/Man/Eau-de-Toilette-Spray/index_107247.aspx",
   "https://www.chemistwarehouse.com.au/buy/124279/bruno-banani-man-eau-de-toilette-100ml",
   "https://www.parfumo.com/Perfumes/Bruno_Banani/Bruno_Banani_Man_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Classic Blue",
  "marca": "David Beckham",
  "clave": "classic blue david beckham",
  "concentracion": "EDT",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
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
   "afrutado",
   "aromatico",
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
  "resumen": "Piña y pomelo con el verde de la hoja de violeta. La salvia y la manzana lo mantienen fresco y el fondo de maderas suaves apenas pesa. Sencillo y limpio, para la oficina o el gimnasio.",
  "fuentes": [
   "https://www.notino.co.uk/david-beckham/classic-blue-eau-de-toilette-for-men/",
   "https://beckham-fragrances.com/en/product/classic-blue",
   "https://nstperfume.com/2014/06/25/david-beckham-classic-blue-new-fragrance"
  ]
 },
 {
  "nombre": "Bold Instinct",
  "marca": "David Beckham",
  "clave": "bold instinct david beckham",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Turba",
    "normalizado": "turba",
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
    "nombre": "Laurel",
    "normalizado": "laurel",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "calido-especiado",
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
  "resumen": "Piña con laurel y un punto de turba que recuerda al whisky. La canela y la nuez moscada calientan el centro, y el pachulí lo cierra en madera ahumada. Más hondo de lo que se espera por su precio.",
  "fuentes": [
   "https://www.notino.co.uk/david-beckham/bold-instinct-eau-de-parfum-for-men/",
   "https://www.parfumo.com/Parfums/David_Beckham/bold-instinct-eau-de-parfum",
   "https://www.woolworths.com.au/shop/productdetails/1123724529/david-beckham-bold-instinct-75ml-edp-m-sp"
  ]
 },
 {
  "nombre": "CR7",
  "marca": "Cristiano Ronaldo",
  "clave": "cr7 cristiano ronaldo",
  "concentracion": "EDT",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "aromatico",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Lavanda y cardamomo con el amargor de la artemisa. La violeta suaviza el cedro y el sándalo deja un final templado. Correcto, versátil y muy fácil de gustar.",
  "fuentes": [
   "https://nearstore.com/es/products/fxp54reg-op",
   "https://www.parfumo.com/Perfumes/Cristiano_Ronaldo/cr7-eau-de-toilette",
   "https://www.notino.co.uk/cristiano-ronaldo/cr7-eau-de-toilette-for-men/"
  ]
 },
 {
  "nombre": "CR7 Game On",
  "marca": "Cristiano Ronaldo",
  "clave": "cr7 game on cristiano ronaldo",
  "concentracion": "EDT",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Papaya",
    "normalizado": "papaya",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "aromatico",
   "afrutado",
   "amaderado",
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
  "resumen": "Manzana y papaya heladas con una pizca de cardamomo. El enebro y la lavanda lo refrescan y la haba tonka deja un final dulzón. Juvenil y deportivo, con algo más de calor que el CR7 inicial.",
  "fuentes": [
   "https://www.superdrug.com/fragrance/fragrance-for-him/mens-aftershave/cristiano-ronaldo-cr7-game-on-eau-de-toilette-100m",
   "https://www.fragrancex.com/products/cristiano-ronaldo/cr7-game-on-cologne",
   "https://www.parfumo.com/Perfumes/Cristiano_Ronaldo/cr7-game-on"
  ]
 },
 {
  "nombre": "CR7 Fearless",
  "marca": "Cristiano Ronaldo",
  "clave": "cr7 fearless cristiano ronaldo",
  "concentracion": "EDT",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Laurel",
    "normalizado": "laurel",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Longoza",
    "normalizado": "longoza",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 12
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Manzana roja y laurel con un pomelo que chispea al principio. La nuez moscada y el geranio dan paso a un fondo dulce de vainilla y maderas ambaradas. El más goloso y nocturno de la línea.",
  "fuentes": [
   "https://www.primor.eu/es_es/cr7-cristiano-ronaldo-fearless-eau-de-toilette-135327.html",
   "https://www.woolworths.co.za/prod/_/A-507691138",
   "https://www.ferwer.com/cristiano-ronaldo-cr7-fearless-eau-de-toilette-for-men"
  ]
 },
 {
  "nombre": "CR7 Origins",
  "marca": "Cristiano Ronaldo",
  "clave": "cr7 origins cristiano ronaldo",
  "concentracion": "EDT",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Piña",
    "normalizado": "pina",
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
    "nombre": "Laurel",
    "normalizado": "laurel",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "afrutado",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Sorbete de piña y mandarina con hoja de laurel. La lavanda y la salvia lo llevan al terreno de la colonia clásica y el vetiver lo seca. Fresco e inspirado en Madeira, para el calor.",
  "fuentes": [
   "https://www.primor.eu/es_es/cr7-cristiano-ronaldo-origins-eau-de-toilette-135326.html",
   "https://en.parfumdreams.de/Cristiano-Ronaldo/Mens-fragrances/CR7-Origins/Eau-de-Toilette-Spray/index_119754.aspx",
   "https://www.notino.fr/cristiano-ronaldo/cr7-origins-eau-de-toilette-pour-homme/p-16128745/"
  ]
 },
 {
  "nombre": "Authentic Woman",
  "marca": "Abercrombie & Fitch",
  "clave": "authentic woman abercrombie & fitch",
  "concentracion": "EDP",
  "anio": 2019,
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
    "nombre": "Grosella roja",
    "normalizado": "grosella roja",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Nectarina",
    "normalizado": "nectarina",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
  "resumen": "Pera húmeda y mandarina sobre magnolia recién abierta. La nectarina la hace jugosa y el almizcle con maderas claras la deja muy pulcra. Natural y luminosa, de las que no molestan a nadie.",
  "fuentes": [
   "https://www.lookfantastic.com/p/abercrombie-fitch-authentic-for-women-eau-de-parfum-100ml/12611607/",
   "https://www.parfumo.com/Parfums/Abercrombie_Fitch/Authentic_Woman"
  ]
 },
 {
  "nombre": "First Instinct Woman",
  "marca": "Abercrombie & Fitch",
  "clave": "first instinct woman abercrombie & fitch",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Fruta de la pasión",
    "normalizado": "fruta de la pasion",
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
    "nombre": "Orquídea",
    "normalizado": "orquidea",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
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
   "floral",
   "afrutado",
   "ambar",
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
  "resumen": "Maracuyá y piel de pomelo con magnolia. El azahar la vuelve más floral y la haba tonka le deja un final cremoso y templado. Vacacional al principio, más arreglada después.",
  "fuentes": [
   "https://www.lookfantastic.com/p/abercrombie-fitch-first-instinct-for-women-eau-de-parfum-100ml/12611597",
   "https://www.parfumo.com/Perfumes/Abercrombie_Fitch/First_Instinct_Woman",
   "https://nstperfume.com/2017/02/16/abercrombie-fitch-first-instinct-for-her-new-fragrance/"
  ]
 },
 {
  "nombre": "First Instinct Blue Man",
  "marca": "Abercrombie & Fitch",
  "clave": "first instinct blue man abercrombie & fitch",
  "concentracion": "EDT",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "fougere",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Manzana helada y cardamomo sobre un fondo de lavanda. La pimienta y el romero le dan nervio y la haba tonka lo redondea sin endulzarlo mucho. Fresco, actual y apto para casi todo.",
  "fuentes": [
   "https://www.lookfantastic.com/p/abercrombie-fitch-first-instinct-blue-for-men-eau-de-toilette-100ml/12611594",
   "https://www.notino.co.uk/abercrombie-fitch/first-instinct-blue-eau-de-toilette-for-men/"
  ]
 },
 {
  "nombre": "Bombshell Intense",
  "marca": "Victoria's Secret",
  "clave": "bombshell intense victoria's secret",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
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
  "resumen": "Cereza jugosa, peonía roja y vainilla, sin más rodeos. Conserva el espíritu alegre de Bombshell pero con más dulzor y más peso. Para salir de noche y hacerse notar.",
  "fuentes": [
   "https://www.victoriassecret.com/us/vs/beauty-catalog/5000010166",
   "https://www.parfumo.com/Perfumes/Victoria_s_Secret/bombshell-intense-eau-de-parfum"
  ]
 },
 {
  "nombre": "United Dreams Aim High",
  "marca": "Benetton",
  "clave": "united dreams aim high benetton",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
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
   "citrico",
   "aromatico",
   "amaderado",
   "fougere"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Pomelo y naranja amarga con una menta muy directa. La salvia y la nuez moscada le dan aire de barbería y el vetiver lo termina en seco. Económico, limpio y cómodo para diario.",
  "fuentes": [
   "https://www.galaxus.ch/en/s6/product/benetton-united-dreams-aim-high-eau-de-toilette-100-ml-fragrances-8120805",
   "https://www.falabella.com.co/falabella-co/product/2575137/Perfume-Benetton-United-Dreams-Aim-High-Hombre-100-ml-EDT"
  ]
 },
 {
  "nombre": "Colors de Benetton Blue",
  "marca": "Benetton",
  "clave": "colors de benetton blue benetton",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Mate",
    "normalizado": "mate",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Naranja y yuzu chispeantes con un toque verde de mate. La fresia y el neroli la hacen floral sin peso, y el almizcle queda limpio. Colonia alegre para el buen tiempo.",
  "fuentes": [
   "https://makeup.uk/product/318713/",
   "https://www.fragrancenet.com/perfume/benetton/colors-de-benetton-blue/edt"
  ]
 },
 {
  "nombre": "Dynamic Pulse",
  "marca": "Adidas",
  "clave": "dynamic pulse adidas",
  "concentracion": "EDT",
  "anio": 1997,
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
    "nombre": "Anís estrellado",
    "normalizado": "anis estrellado",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Hoja de cedro",
    "normalizado": "hoja de cedro",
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
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Mango",
    "normalizado": "mango",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "aromatico",
   "fresco",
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
  "resumen": "Menta y pomelo de vestuario recién duchado. La hoja de cedro lo vuelve seco y la fruta del centro se nota poco. Un básico de supermercado que lleva décadas en las bolsas de deporte.",
  "fuentes": [
   "https://makeup.uk/product/12789",
   "https://www.walmart.com/ip/37653749",
   "https://www.parfumo.com/Perfumes/Adidas/Dynamic_Pulse_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Scuderia Ferrari Red",
  "marca": "Ferrari",
  "clave": "scuderia ferrari red ferrari",
  "concentracion": "EDT",
  "anio": 2013,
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Verbena",
    "normalizado": "verbena",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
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
   "citrico",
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
   "DIA"
  ],
  "resumen": "Naranja con menta y verbena, muy refrescante de salida. La nuez moscada y el geranio le dan cuerpo y la madera de cedro lo cierra con sencillez. Deportivo clásico para llevar a diario.",
  "fuentes": [
   "https://www.notino.ie/ferrari/scuderia-ferrari-red-eau-de-toilette-for-men",
   "https://makeup.ie/product/87857/",
   "https://www.fragrancex.com/products/ferrari/ferrari-scuderia-red-cologne"
  ]
 },
 {
  "nombre": "Man in Red",
  "marca": "Ferrari",
  "clave": "man in red ferrari",
  "concentracion": "EDT",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "dulce",
   "afrutado",
   "calido-especiado",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Manzana roja y cardamomo con una ciruela amarilla que lo endulza. La lavanda le da la parte masculina y la haba tonka lo envuelve al final. Cálido y seductor, para noches frescas.",
  "fuentes": [
   "https://parfumo.com/Perfumes/Ferrari/Man_in_Red_After_Shave_Lotion",
   "https://nstperfume.com/2015/10/07/ferrari-man-in-red-new-fragrance",
   "https://www.michael84.co.uk/ferrari-man-in-red-fragrance-review/"
  ]
 },
 {
  "nombre": "Club Black",
  "marca": "Mercedes-Benz",
  "clave": "club black mercedes-benz",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
   "ambar",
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
  "resumen": "Vainilla oscura con incienso y benjuí. La bergamota dura un suspiro y el ambroxán le da una proyección enorme. De los más celebrados de la marca, intenso y para el frío.",
  "fuentes": [
   "https://parfums.mercedes-benz.com/en/products/club-black",
   "https://www.scento.com/perfumes/club-black-mercedes-benz",
   "https://makeup.uk/product/356173"
  ]
 },
 {
  "nombre": "Classic Black",
  "marca": "Jaguar",
  "clave": "classic black jaguar",
  "concentracion": "EDT",
  "anio": 2009,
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
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Té negro",
    "normalizado": "te negro",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "amaderado",
   "fresco-especiado",
   "citrico",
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
  "resumen": "Manzana verde y mandarina sobre un té negro especiado. La nuez moscada lo calienta y el vetiver con musgo le da un final serio. Mucho perfume por muy poco dinero.",
  "fuentes": [
   "https://www.primor.eu/es_es/jaguar-classic-black-edt-51304.html",
   "https://www.druni.es/classic-black-jaguar-eau-toilette",
   "https://scentverdict.com/perfume/jaguar-jaguar-classic-black"
  ]
 },
 {
  "nombre": "To Be The King",
  "marca": "Police",
  "clave": "to be the king police",
  "concentracion": "EDT",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Laurel",
    "normalizado": "laurel",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Resinas",
    "normalizado": "resinas",
    "nivel": "FONDO",
    "orden": 12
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
  "resumen": "Cardamomo y nuez moscada con un limón que se apaga pronto. La lavanda y la artemisa lo hacen aromático y la haba tonka lo endulza un poco. Especiado y accesible, en el frasco de la calavera.",
  "fuentes": [
   "https://www.fragrancedirect.co.uk/p/police-to-be-the-king-eau-de-toilette-spray-40ml/14577500",
   "https://www.notino.fr/police/to-be-the-king-eau-de-toilette-pour-homme/p-449421/",
   "https://scentverdict.com/perfume/police-to-be-the-king-eau-de-toilette"
  ]
 },
 {
  "nombre": "Potion for Him",
  "marca": "Police",
  "clave": "potion for him police",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Avellana",
    "normalizado": "avellana",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Cannabis",
    "normalizado": "cannabis",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "amaderado",
   "fresco-especiado",
   "verde",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Pimienta y ruibarbo con un acorde de cannabis verde y seco. La avellana y el incienso lo vuelven raro para bien, y el cedro lo ordena. Con más personalidad de la que sugiere el precio.",
  "fuentes": [
   "https://makeup.uk/product/703645/",
   "https://lyko.com/en/man/fragrance/perfume/police-potion-for-him-eau-de-parfum-50-ml",
   "https://scentadvice.com/potion-for-him-2022-police/"
  ]
 },
 {
  "nombre": "Voyage N-83",
  "marca": "Nautica",
  "clave": "voyage n-83 nautica",
  "concentracion": "EDT",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "marino",
   "aromatico",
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
  "resumen": "Menta y brisa marina con el amargor del petit grain. El cardamomo y la lavanda le dan más nervio que al Voyage clásico, y el fondo es de madera ligera. Refrescante y barato para el verano.",
  "fuentes": [
   "https://www.fragrancex.com/products/nautica/nautica-voyage-n-83-cologne",
   "https://scentverdict.com/perfume/nautica-nautica-voyage-n-83-eau-de-toilette",
   "https://nstperfume.com/2013/11/23/nautica-voyage-n-83-new-fragrance/"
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
