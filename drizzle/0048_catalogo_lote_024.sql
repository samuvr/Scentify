-- Catalogo precargado: lote-024 (41 fichas).
-- Generado con `npm run catalogo -- lote-024` a partir de datos/catalogo/lote-024.json.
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
  "nombre": "Azur",
  "marca": "Puig",
  "clave": "azur puig",
  "concentracion": "EDT",
  "anio": 1969,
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
    "nombre": "Tomillo",
    "normalizado": "tomillo",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "chipre",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Clásico femenino español que junta cítricos y tomillo en una salida muy mediterránea. El corazón de jazmín y lirio de los valles es discreto, y el musgo de roble con pachulí le da un fondo de chipre a la antigua. Fresco y sencillo para diario.",
  "fuentes": [
   "https://www.primor.eu/es_es/puig-azur-edt-51225.html",
   "https://nottier.com/perfumes/antonio-puig/azur-de-puig",
   "https://kiwla.com/products/Puig-AZUR-Eau-de-Toilette-spray-for-woman"
  ]
 },
 {
  "nombre": "Maja",
  "marca": "Myrurgia",
  "clave": "maja myrurgia",
  "concentracion": "EDT",
  "anio": 1921,
  "notas": [
   {
    "nombre": "Notas cítricas",
    "normalizado": "notas citricas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Clavel",
    "normalizado": "clavel",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "especiado",
   "oriental",
   "floral",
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
  "resumen": "Oriental especiado de los años veinte dominado por el clavel y el clavo. Lavanda, rosa y un toque de cuero arropan las especias, y el fondo de benjuí, musgo y pachulí lo hace cálido y envolvente. Tiene un carácter clásico y muy reconocible.",
  "fuentes": [
   "https://fragplace.com/en/fragrances/13888/myrurgia/maja",
   "https://myrurgia.blogspot.com/2014/03/maja-by-myrurgia-c1921.html",
   "https://www.parfum-centrum.com/myrurgia-maja-eau-de-toilette-100-ml-woman_z696882"
  ]
 },
 {
  "nombre": "Agua de Colonia Concentrada",
  "marca": "Álvarez Gómez",
  "clave": "agua de colonia concentrada alvarez gomez",
  "concentracion": "EDC",
  "anio": 1912,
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
    "nombre": "Eucalipto",
    "normalizado": "eucalipto",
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
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Tomillo",
    "normalizado": "tomillo",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Colonia madrileña de toda la vida, con un limón vivo que manda desde el primer momento. Lavanda, geranio y hierbas mediterráneas como el romero y el tomillo la llevan a un terreno verde y limpio. Muy fresca y fácil de usar a cualquier hora del día.",
  "fuentes": [
   "https://nstperfume.com/2011/08/04/alvarez-gomez-agua-de-colonia-concentrada-fragrance-review/",
   "https://www.parfumo.com/Perfumes/Alvarez_Gmez/Agua_de_Colonia_Concentrada",
   "https://makeup.ie/product/310591/"
  ]
 },
 {
  "nombre": "Heno de Pravia",
  "marca": "Heno de Pravia",
  "clave": "heno de pravia heno de pravia",
  "concentracion": "EDC",
  "anio": null,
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "verde",
   "aromatico",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Colonia familiar inspirada en el heno recién segado de Asturias. La lavanda y el geranio dan una impresión verde y jabonosa, apoyada en un fondo suave de musgo y maderas. Huele a limpio y se usa sin pensarlo.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Perfumeria_Gal/Heno_de_Pravia",
   "https://farma2go.com/en/products/heno-de-pravia-original-eau-de-cologne-780ml-en"
  ]
 },
 {
  "nombre": "Nº1 Azahar Radiante",
  "marca": "Victorio & Lucchino",
  "clave": "nº1 azahar radiante victorio & lucchino",
  "concentracion": "EDT",
  "anio": 2015,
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
    "nombre": "Petit grain",
    "normalizado": "petit grain",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Tiaré",
    "normalizado": "tiare",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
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
  "resumen": "El azahar es el centro de esta agua femenina, acompañado de rosa y tiaré. La bergamota, el petit grain y la pimienta rosa le dan chispa al principio, y el almizcle deja un final limpio. Alegre y ligera para los meses de sol.",
  "fuentes": [
   "https://www.druni.es/agua-n1-victorio-lucchino-eau-toilette-mujer",
   "https://fragplace.com/en/fragrances/27840/victorio-lucchino/n-1-azahar-radiante",
   "https://makeup.ie/product/340103/"
  ]
 },
 {
  "nombre": "Nº4 Peonía Imperial",
  "marca": "Victorio & Lucchino",
  "clave": "nº4 peonia imperial victorio & lucchino",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
  "resumen": "Agua floral que arranca con manzana roja, grosella y frambuesa jugosas. La peonía ocupa el centro junto a rosa y jazmín, y un fondo suave de sándalo y almizcle la redondea. Femenina, luminosa y sin complicaciones.",
  "fuentes": [
   "https://www.fragrancex.com/products/victorio-and-lucchino/no4-peonia-imperial-perfume",
   "https://www.parfumo.com/Perfumes/Victorio__Lucchino/Aguas_de_Victorio__Lucchino__N4_Peonia_Imperial",
   "https://www.druni.es/agua-n4-victorio-lucchino-eau-toilette-mujer"
  ]
 },
 {
  "nombre": "In Black",
  "marca": "Massimo Dutti",
  "clave": "in black massimo dutti",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Notas ahumadas",
    "normalizado": "notas ahumadas",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "especiado",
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
  "resumen": "Masculino especiado con una salida verde de hoja de violeta y bergamota. El cardamomo y la nuez moscada lo calientan antes de un fondo de maderas ahumadas, cuero y vainilla. Sobrio y elegante, mejor para la noche.",
  "fuentes": [
   "https://www.beautyscene.net/fragrances-for-men/massimo-dutti-in-black/amp/",
   "https://www.parfumo.com/Perfumes/Massimo_Dutti/Massimo_Dutti_In_Black",
   "https://thefashionisto.com/a-dynamic-oriol-elcacho-stars-in-massimo-duttis-in-black-fragrance-commercial"
  ]
 },
 {
  "nombre": "The Golden Secret",
  "marca": "Antonio Banderas",
  "clave": "the golden secret antonio banderas",
  "concentracion": "EDT",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Comino",
    "normalizado": "comino",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "fresco-especiado",
   "amaderado",
   "cuero",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Manzana licorosa y menta marcan un comienzo fresco y algo dulce. Pimienta, nuez moscada y comino le dan calor en el corazón, y el cedro y el cuero lo asientan. Un masculino versátil y con desparpajo.",
  "fuentes": [
   "https://nstperfume.com/2011/07/14/antonio-banderas-the-golden-secret-new-fragrance/",
   "https://www.ferwer.com/product/16212",
   "https://www.fragrancex.com/products/antonio-banderas/the-golden-secret-cologne"
  ]
 },
 {
  "nombre": "King of Seduction",
  "marca": "Antonio Banderas",
  "clave": "king of seduction antonio banderas",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Melón",
    "normalizado": "melon",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
   "afrutado",
   "marino",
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
  "resumen": "Fresco y afrutado, con pomelo, piña y manzana verde muy presentes en la salida. Un acorde marino con neroli y cardamomo lo mantiene ligero hasta un fondo limpio de maderas y almizcle. Pensado para el buen tiempo y el uso diario.",
  "fuentes": [
   "https://www.tendance-parfums.com/es/king-of-seduction-eau-de-toilette-antonio-banderas.html",
   "https://nstperfume.com/2014/07/10/antonio-banderas-king-of-seduction-new-fragrance/",
   "https://www.fragrancex.com/products/antonio-banderas/king-of-seduction-cologne"
  ]
 },
 {
  "nombre": "Her Golden Secret",
  "marca": "Antonio Banderas",
  "clave": "her golden secret antonio banderas",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
   "afrutado",
   "floral",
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
  "resumen": "La pareja femenina de The Golden Secret cambia las especias por melocotón y manzana. Gardenia y azahar forman un corazón cremoso, y la vainilla con haba tonka lo endulza sin exceso. Cálida, amable y fácil de llevar.",
  "fuentes": [
   "https://makeup.uk/product/66645",
   "https://nstperfume.com/2013/07/02/antonio-banderas-her-golden-secret-new-fragrance/",
   "https://www.fragrancex.com/products/antonio-banderas/her-golden-secret-perfume"
  ]
 },
 {
  "nombre": "Agua Lavanda",
  "marca": "Puig",
  "clave": "agua lavanda puig",
  "concentracion": "EDC",
  "anio": 1940,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   "aromatico",
   "fougere",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Lavanda mediterránea sin adornos, realzada por romero y bergamota. El geranio y una pizca de nuez moscada llevan a un fondo de musgo de roble, cedro y haba tonka con aire de barbería clásica. Limpia y atemporal.",
  "fuentes": [
   "https://fragplace.com/fragrances/64759/antonio-puig/agua-lavanda",
   "https://www.puig.com/en/colonias-absolutas-puig/"
  ]
 },
 {
  "nombre": "212 Heroes",
  "marca": "Carolina Herrera",
  "clave": "212 heroes carolina herrera",
  "concentracion": "EDT",
  "anio": 2021,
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "afrutado",
   "aromatico",
   "almizclado",
   "cuero"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Pera madura con un punto de jengibre, en clave juvenil y desenfadada. El geranio y la salvia aportan frescor aromático, y el fondo mezcla almizcle con un acorde de cuero suave que recuerda a la piel. Informal y de uso diario.",
  "fuentes": [
   "https://www.carolinaherrera.com/ww/en/p-fragrance/212-heroes",
   "https://makeup.uk/product/542222/",
   "https://nstperfume.com/2021/03/22/carolina-herrera-212-men-heroes-new-fragrance/"
  ]
 },
 {
  "nombre": "Bad Boy Le Parfum",
  "marca": "Carolina Herrera",
  "clave": "bad boy le parfum carolina herrera",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Cannabis",
    "normalizado": "cannabis",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "amaderado",
   "cuero",
   "especiado",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Versión más seca y oscura de Bad Boy, con un acorde de cannabis y pomelo en la salida. La pimienta negra y el geranio le dan filo, y el fondo se apoya en cuero y vetiver. Menos dulce que el original y con más carácter.",
  "fuentes": [
   "https://www.theperfumeshop.com/carolina-herrera/bad-boy-le-parfum/eau-de-parfum-spray/p/75660EDPJU",
   "https://www.scentsangel.com/products/carolina-herrera-bad-boy-le-parfum-eau-de-parfum",
   "https://www.fragrancex.com/products/carolina-herrera/bad-boy-le-parfum-cologne"
  ]
 },
 {
  "nombre": "Bad Boy Extreme",
  "marca": "Carolina Herrera",
  "clave": "bad boy extreme carolina herrera",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "gourmand",
   "amaderado",
   "calido-especiado",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El lado más goloso de Bad Boy, construido sobre cacao y vetiver. El jengibre y la salvia abren con un toque picante, y el pachulí con haba tonka deja un rastro denso y cálido. Hecho para noches de frío.",
  "fuentes": [
   "https://www.carolinaherrera.com/fr/en/p-fragrance/badboy-extreme",
   "https://johnlewis.com/carolina-herrera-bad-boy-eau-de-parfum-extreme/p110879269",
   "https://www.lookfantastic.com/p/carolina-herrera-bad-boy-extreme-eau-de-parfum-100ml/14887098"
  ]
 },
 {
  "nombre": "Very Good Girl Glam",
  "marca": "Carolina Herrera",
  "clave": "very good girl glam carolina herrera",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Cereza negra",
    "normalizado": "cereza negra",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "afrutado",
   "dulce",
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
  "resumen": "Cereza negra y almendra amarga dan una salida licorosa y muy llamativa. La rosa la mantiene en terreno floral, y la vainilla se equilibra con un vetiver que le quita empalago. Sensual y pensada para arreglarse.",
  "fuentes": [
   "https://www.lookfantastic.com/p/carolina-herrera-very-good-girl-glam-eau-de-parfum-80ml/14242501",
   "https://www.johnlewis.com/carolina-herrera-very-good-girl-glam-eau-de-parfum/p109248780",
   "https://www.carolinaherrera.com/de/en/p-fragrance/very-good-girl-glam"
  ]
 },
 {
  "nombre": "212 VIP Black",
  "marca": "Carolina Herrera",
  "clave": "212 vip black carolina herrera",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Absenta",
    "normalizado": "absenta",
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
    "nombre": "Hinojo",
    "normalizado": "hinojo",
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
   }
  ],
  "familias": [
   "aromatico",
   "dulce",
   "fougere",
   "almizclado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Anís, hinojo y absenta crean una salida fría y con aire de licor. La lavanda hace de puente hacia una vainilla oscura con almizcle, dulce pero no pesada. Un perfume de fiesta, directo y con presencia.",
  "fuentes": [
   "https://www.carolinaherrera.com/ww/en/p-fragrance/212-vip-black",
   "https://www.debenhams.ie/product/carolina-herrera-212-vip-black-100ml-eau-de-parfum_p-3936609f-a2a0-49fd-b48c-b3ef52a9e1",
   "https://www.fragrancenet.com/cologne/carolina-herrera/212-vip-black/eau-de-parfum"
  ]
 },
 {
  "nombre": "Le Beau Paradise Garden",
  "marca": "Jean Paul Gaultier",
  "clave": "le beau paradise garden jean paul gaultier",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Agua de coco",
    "normalizado": "agua de coco",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Higo",
    "normalizado": "higo",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "verde",
   "fresco",
   "amaderado",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Le Beau trasladado a un jardín tropical, con agua de coco e higo verde como protagonistas. La menta y el jengibre refrescan la salida, y el sándalo con haba tonka conserva la cremosidad de la línea. Veraniego y fácil de disfrutar.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/ww/en/fragrances/range-le-beau/le-beau-paradise-garden-eau-de-parfum",
   "https://www.adorebeauty.com.au/p/jean-paul-gaultier/jean-paul-gaultier-le-beau-paradise-garden-eau-de-parfum-75ml.html",
   "https://www.scento.com/perfumes/le-beau-paradise-garden-jean-paul-gaultier.md",
   "https://www.theperfumeshop.com/jean-paul-gaultier/le-beau-paradise-garden/eau-de-parfum-spray/p/63080EDPJU"
  ]
 },
 {
  "nombre": "Divine Elixir",
  "marca": "Jean Paul Gaultier",
  "clave": "divine elixir jean paul gaultier",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Sal",
    "normalizado": "sal",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "floral",
   "dulce",
   "oriental",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Divine en versión concentrada, con una tuberosa carnosa en primer plano. La nota salada de la línea contrasta con un fondo dulce de haba tonka y vainilla. Opulenta y con mucha presencia, para la noche.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/ww/en/p/range-gaultier-divine/gaultier-divine-elixir-parfum-000000000065216983",
   "https://www.scento.com/perfumes/gaultier-divine-elixir-jean-paul-gaultier.md",
   "https://nstperfume.com/2025/05/15/jean-paul-gaultier-divine-elixir-new-perfume/"
  ]
 },
 {
  "nombre": "Scandal Absolu",
  "marca": "Jean Paul Gaultier",
  "clave": "scandal absolu jean paul gaultier",
  "concentracion": "PARFUM",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Higo",
    "normalizado": "higo",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Higo negro maduro y tuberosa en una fórmula corta y rotunda. El sándalo pone un fondo cremoso que alarga la flor blanca sin aligerarla. Es la lectura más densa y nocturna de Scandal.",
  "fuentes": [
   "https://www.jeanpaulgaultier.com/ww/en/p/range-scandal/scandal-absolu-parfum-concentre-000000000065189842",
   "https://www.theperfumeshop.com/jean-paul-gaultier/scandal-absolu/eau-de-parfum-refillable-spray/p/18420PRFJU"
  ]
 },
 {
  "nombre": "Le Male Lover",
  "marca": "Jean Paul Gaultier",
  "clave": "le male lover jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pimienta blanca",
    "normalizado": "pimienta blanca",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
   "fresco-especiado",
   "ambar",
   "marino",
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
  "resumen": "Edición limitada que lleva Le Male a la playa. La pimienta blanca abre con chispa, el ámbar gris aporta un aire salino de piel al sol y la vainilla mantiene el lazo con el original. Cálido, pero apto para el verano.",
  "fuentes": [
   "https://theperfumeshop.com/jean-paul-gaultier/le-male-lover/eau-de-parfum-spray/p/75720EDPJU",
   "https://nstperfume.com/2024/01/26/jean-paul-gaultier-le-male-lover-new-fragrance",
   "https://www.jeanpaulgaultier.com/ww/en/fragrances/range-le-male/le-male-lover-eau-de-parfum"
  ]
 },
 {
  "nombre": "Million Gold for Her",
  "marca": "Rabanne",
  "clave": "million gold for her rabanne",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Flores blancas",
    "normalizado": "flores blancas",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Notas minerales",
    "normalizado": "notas minerales",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "floral",
   "almizclado",
   "mineral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Rosa de brillo metálico sobre un ramo de flores blancas. El almizcle mineral, con un punto salado, le quita dulzor y la hace más moderna que otras de la familia Million. Limpia, luminosa y versátil.",
  "fuentes": [
   "https://www.sephora.com/product/1-million-for-her-eau-de-parfum-P514732",
   "https://www.woolworths.co.za/prod/_/A-509142174",
   "https://www.ulta.com/p/million-gold-her-eau-de-parfum-pimprod2049534?cps=skino",
   "https://rabanne.com/ww/en/the-rabanne-edition/article/fragrance/million-gold-for-her-new-feminine-signature"
  ]
 },
 {
  "nombre": "Million Gold",
  "marca": "Rabanne",
  "clave": "million gold rabanne",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
   "amaderado",
   "calido-especiado",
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
  "resumen": "El sándalo cremoso lleva el peso de este Million, más amaderado que dulce. Mandarina y cardamomo iluminan la salida, y la canela con cedro deja una estela cálida. Elegante y con buena presencia en meses fríos.",
  "fuentes": [
   "https://www.sephora.fr/p/million-gold---eau-de-parfum-intense-boisee-epicee-ambree-P1000203532.html",
   "https://www.sephora.com/product/paco-rabanne-million-gold-eau-de-parfum-intense-P513258",
   "https://www.bosshunting.com.au/style/grooming/rabanne-million-gold-edp-intense"
  ]
 },
 {
  "nombre": "Invictus Parfum",
  "marca": "Rabanne",
  "clave": "invictus parfum rabanne",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Jabón",
    "normalizado": "jabon",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Mirto",
    "normalizado": "mirto",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "aromatico",
   "marino",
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
  "resumen": "Invictus más limpio y adulto, con lavanda y bruma marina en la salida. El acorde de jabón negro y la hoja de violeta dan sensación de recién duchado, y el sándalo con cashmeran lo hace suave y duradero. Vale casi para todo.",
  "fuentes": [
   "https://www.scento.com/perfumes/invictus-parfum-rabanne.md",
   "https://www.brownthomas.com/beauty/fragrance/men/invictus-parfum/2000775199.html",
   "https://www.theperfumeshop.com/rabanne/invictus-parfum/parfum-spray/p/75880PRFJU"
  ]
 },
 {
  "nombre": "Eros Najim",
  "marca": "Versace",
  "clave": "eros najim versace",
  "concentracion": "PARFUM",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "oriental",
   "amaderado",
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
  "resumen": "Eros con acento oriental, donde el oud se funde con caramelo. Mandarina, azafrán y cardamomo abren con brillo especiado, y el incienso con pachulí oscurece el fondo. Dulce, potente y claramente nocturno.",
  "fuentes": [
   "https://www.versace.com/sk/en/men/accessories/fragrances-body-care/eros-najim-parfum-200-ml/R740311-R200MLS_RNUL.html",
   "https://www.lookfantastic.com/p/versace-eros-najim-parfum-100ml/16718358/",
   "https://www.scento.com/perfumes/eros-najim-versace.md"
  ]
 },
 {
  "nombre": "Pour Femme Dylan Blue",
  "marca": "Versace",
  "clave": "pour femme dylan blue versace",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Trébol",
    "normalizado": "trebol",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Nomeolvides",
    "normalizado": "nomeolvides",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Shiso",
    "normalizado": "shiso",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Estoraque",
    "normalizado": "estoraque",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Maderas blancas",
    "normalizado": "maderas blancas",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 11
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
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Manzana verde y grosella negra dan un comienzo jugoso, con matices verdes de shiso y trébol. Rosa, jazmín y melocotón forman el corazón, y el pachulí con almizcle le da cuerpo. Femenino, fresco y con más fondo de lo que parece.",
  "fuentes": [
   "https://www.notino.co.uk/-/pd/VER04862",
   "https://www.theperfumeshop.com/versace/pour-femme-dylan-blue/eau-de-parfum-spray/p/13860EDPJU",
   "https://nstperfume.com/2017/10/16/versace-pour-femme-dylan-blue-new-perfume"
  ]
 },
 {
  "nombre": "Yellow Diamond",
  "marca": "Versace",
  "clave": "yellow diamond versace",
  "concentracion": "EDT",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Cidra",
    "normalizado": "cidra",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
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
    "nombre": "Palo santo",
    "normalizado": "palo santo",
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
  "resumen": "Floral solar que empieza como un sorbete de pera y cidra. Fresia, mimosa y nenúfar mantienen un corazón aéreo, y el fondo de almizcle con palo santo apenas pesa. Alegre y muy cómodo en primavera.",
  "fuentes": [
   "https://www.theperfumeshop.com/versace/yellow-diamond/eau-de-toilette-spray/p/1231909",
   "https://nstperfume.com/2011/08/02/versace-yellow-diamond-new-perfume",
   "https://www.independent.com.mt/articles/2011-12-11/news/yellow-diamond-by-versace-302925"
  ]
 },
 {
  "nombre": "Born in Roma Uomo Extradose",
  "marca": "Valentino",
  "clave": "born in roma uomo extradose valentino",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Especias",
    "normalizado": "especias",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "fougere",
   "especiado",
   "amaderado",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La versión más intensa de Born in Roma Uomo sube el volumen de las especias. La lavanda conserva el esqueleto de fougère, y el vetiver con madera de gaiac lo vuelve más seco y profundo. Para salir de noche.",
  "fuentes": [
   "https://www.dillards.com/p/valentino-born-in-roma-uomo-extradose-parfum-mens-fragrance/519835362",
   "https://www.next.co.uk/style/su726158/h15722",
   "https://escentual.com/blogs/editorial/valentino-born-in-roma-uomo-extradose-parfum-review"
  ]
 },
 {
  "nombre": "Born in Roma Donna Extradose",
  "marca": "Valentino",
  "clave": "born in roma donna extradose valentino",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ron",
    "normalizado": "ron",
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
   "gourmand",
   "afrutado",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Born in Roma Donna en clave licorosa, con un acorde de ron en el centro. La grosella negra pone la chispa afrutada y la vainilla cierra con un fondo dulce y envolvente. Golosa e intensa, para noches frías.",
  "fuentes": [
   "https://escentual.com/blogs/editorial/valentino-born-in-roma-donna-extradose-parfum-review",
   "https://lookfantastic.com/p/valentino-born-in-roma-extradose-donna-parfum-100ml/15789066",
   "https://www.parfumo.com/Perfumes/Valentino/valentino-donna-born-in-roma-extradose"
  ]
 },
 {
  "nombre": "Born in Roma Donna Green Stravaganza",
  "marca": "Valentino",
  "clave": "born in roma donna green stravaganza valentino",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Té negro",
    "normalizado": "te negro",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas ahumadas",
    "normalizado": "notas ahumadas",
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
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "ambar",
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
  "resumen": "Un té lapsang souchong, negro y ahumado, da a esta Born in Roma una salida poco habitual. El jazmín suaviza el conjunto y la vainilla lo lleva al terreno cálido de la línea. Original sin dejar de ser fácil de llevar.",
  "fuentes": [
   "https://www.lookfantastic.com/p/valentino-born-in-roma-donna-green-stravaganza-eau-de-parfum-100ml/14991033",
   "https://www.dillards.com/p/valentino-born-in-roma-donna-green-stravaganza-eau-de-parfum/518152281",
   "https://niceonesa.com/en/valentino-born-in-roma-donna-green-stravaganza-eau-de-toilette-n29670"
  ]
 },
 {
  "nombre": "Luna Rossa Carbon",
  "marca": "Prada",
  "clave": "luna rossa carbon prada",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Regaliz",
    "normalizado": "regaliz",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "aromatico",
   "fougere",
   "amaderado",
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
  "resumen": "La lavanda de Luna Rossa Carbon gana cuerpo en esta concentración gracias a un acorde de regaliz. El ciprés aporta un final amaderado y seco que compensa el dulzor. Limpio, oscuro y con aire contemporáneo.",
  "fuentes": [
   "https://www.prada.com/ca/en/p/luna-rossa-carbon-edp-100-ml/2A1159_B008_F0Z99_P_ML100",
   "https://escentual.com/products/prada-luna-rossa-carbon-eau-de-parfum",
   "https://theperfumeshop.com/prada/luna-rossa-carbon/eau-de-parfum-spray/p/76380EDPJU"
  ]
 },
 {
  "nombre": "Paradoxe Virtual Flower",
  "marca": "Prada",
  "clave": "paradoxe virtual flower prada",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "floral",
   "almizclado",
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
  "resumen": "Jazmín de trazo transparente, recreado por Prada con ayuda de inteligencia artificial. La bergamota y el neroli lo mantienen fresco, y el almizcle con ambreta deja un efecto de piel limpia. La opción más ligera de Paradoxe.",
  "fuentes": [
   "https://www.prada-beauty.com/fragrance/paradoxe/paradoxe-virtual-flower-eau-de-parfum/MPL01718.html",
   "https://www.theperfumeshop.com/prada/paradoxe-virtual-flower/eau-de-parfum-spray/p/14400EDPJU",
   "https://www.tendance-parfums.com/en/marque/prada/parfum-femme/paradoxe"
  ]
 },
 {
  "nombre": "L'Interdit",
  "marca": "Givenchy",
  "clave": "l'interdit givenchy",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Pera nashi",
    "normalizado": "pera nashi",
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
    "nombre": "Almendra amarga",
    "normalizado": "almendra amarga",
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
    "nombre": "Mimosa",
    "normalizado": "mimosa",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "floral",
   "resinoso",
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
  "resumen": "El ramo blanco de L'Interdit se vuelve más denso con la mimosa y un fondo de bálsamos. Pera, jengibre y almendra amarga animan la salida, y el pachulí con vetiver conserva el contraste oscuro de la línea. Lujosa y de noche.",
  "fuentes": [
   "https://www.givenchybeauty.com/ca/en/p/linterdit-parfum-F10100342.html",
   "https://www.theperfumeshop.com/givenchy/linterdit/parfum-spray/p/20130PRFJU",
   "https://www.dillards.com/p/givenchy-linterdit-parfum/520732722"
  ]
 },
 {
  "nombre": "Idôle Power",
  "marca": "Lancôme",
  "clave": "idole power lancome",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pomarose",
    "normalizado": "pomarose",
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
    "nombre": "Yuzu",
    "normalizado": "yuzu",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "afrutado",
   "floral",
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
  "resumen": "Idôle en versión intensa, con una salida frutal que recuerda a la manzana caramelizada. La rosa sigue siendo el centro, ahora más dulce y redonda, sobre un sándalo cremoso con almizcle. Moderna y con buena estela.",
  "fuentes": [
   "https://en.parfumdreams.de/Lancome/Womens-fragrances/Idole/Eau-de-Parfum-Spray-Intense/index_135561.aspx",
   "https://nstperfume.com/2024/12/27/lancome-idole-power-new-perfume",
   "https://www.dillards.com/p/lancome-idole-power-eau-de-parfum-intense/519588777"
  ]
 },
 {
  "nombre": "Y Intense",
  "marca": "Yves Saint Laurent",
  "clave": "y intense yves saint laurent",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "aromatico",
   "fougere",
   "amaderado",
   "fresco-especiado"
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
  "resumen": "Un Y más seco y oscuro, con el enebro y el jengibre en primera línea. Lavanda, geranio y salvia sostienen el corazón de fougère, y el pachulí con vetiver le da profundidad. Sirve igual para la oficina que para salir.",
  "fuentes": [
   "https://www.scento.com/perfumes/y-eau-de-parfum-intense-yves-saint-laurent.md",
   "https://www.fragplace.com/fragrances/23558/yves-saint-laurent/y-eau-de-parfum-intense",
   "https://www.theperfumeshop.com/yves-saint-laurent/y-intense/eau-de-parfum-spray/p/77250EDPJU"
  ]
 },
 {
  "nombre": "L'Homme Le Parfum",
  "marca": "Yves Saint Laurent",
  "clave": "l'homme le parfum yves saint laurent",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "citrico",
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
  "resumen": "L'Homme con más madera y menos azúcar. Limón, cardamomo y albahaca abren con frescura especiada, la hoja de violeta aporta un matiz verde y el cedro con vetiver marca el final. Pulido y muy fácil de combinar.",
  "fuentes": [
   "https://en.parfumdreams.de/Yves-Saint-Laurent/Mens-fragrances/LHomme/Le-Parfum/index_91489.aspx",
   "https://www.notino.ie/yves-saint-laurent/lhomme-le-parfum-eau-de-parfum-for-men/",
   "https://www.scento.com/perfumes/lhomme-le-parfum-yves-saint-laurent.md"
  ]
 },
 {
  "nombre": "Black Opium Intense",
  "marca": "Yves Saint Laurent",
  "clave": "black opium intense yves saint laurent",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Absenta",
    "normalizado": "absenta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Mora",
    "normalizado": "mora",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Regaliz",
    "normalizado": "regaliz",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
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
   "gourmand",
   "dulce",
   "oriental",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un Black Opium más nocturno, con absenta y mora en lugar de la salida clara del original. El regaliz oscurece las flores blancas, y el café con vainilla sigue siendo la firma del fondo. Dulce, con un filo amargo.",
  "fuentes": [
   "https://www.yslbeauty.com/int/fragrance/fragrance-for-her/black-opium/black-opium-eau-de-parfum-intense/WW-50291YSL.html",
   "https://www.johnlewis.com/yves-saint-laurent-black-opium-eau-de-parfum-intense/p3971400?size=30ml",
   "https://www.fragrancex.com/products/yves-saint-laurent/black-opium-intense-perfume"
  ]
 },
 {
  "nombre": "Miss Dior Essence",
  "marca": "Dior",
  "clave": "miss dior essence dior",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Mora",
    "normalizado": "mora",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Flor de saúco",
    "normalizado": "flor de sauco",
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
    "nombre": "Madera de roble",
    "normalizado": "madera de roble",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "afrutado",
   "floral",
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
  "resumen": "Miss Dior reinterpretada por Francis Kurkdjian con una mora casi en mermelada. La flor de saúco la aligera, el jazmín aporta sensualidad y la madera de roble deja un final oscuro y compacto. Más carnal que las demás de la línea.",
  "fuentes": [
   "https://www.dior.com/en_int/beauty/products/miss-dior-essence-Y0000088.html",
   "https://diormagazine.dior.com/dior-magazine-en/dior-magazine-51/beauty/the-essence-of-miss-dior",
   "https://nstperfume.com/2025/08/20/christian-dior-miss-dior-essence-new-perfume/"
  ]
 },
 {
  "nombre": "Fahrenheit",
  "marca": "Dior",
  "clave": "fahrenheit dior",
  "concentracion": "PARFUM",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "cuero",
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
  "resumen": "El cuero y la violeta de Fahrenheit se vuelven aquí más cálidos y licorosos. El ron y el comino engordan el corazón, y una vainilla profunda sustituye la aspereza del original. Denso y elegante, para el frío.",
  "fuentes": [
   "https://dior.com/en_gb/beauty/products/Y0866230-",
   "https://www.scento.com/perfumes/fahrenheit-le-parfum-dior.md",
   "https://scentverdict.com/perfume/dior-fahrenheit-parfum"
  ]
 },
 {
  "nombre": "Bleu de Chanel L'Exclusif",
  "marca": "Chanel",
  "clave": "bleu de chanel l'exclusif chanel",
  "concentracion": "PARFUM",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "CORAZON",
    "orden": 0
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
   "amaderado",
   "ambar",
   "resinoso",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El Bleu más profundo, con el sándalo por delante de la frescura habitual de la línea. El labdanum aporta un matiz resinoso que roza el cuero y lo hace más misterioso. Intenso y reposado, para ocasiones especiales.",
  "fuentes": [
   "https://www.chanel.com/us/fragrance/p/107210/bleu-de-chanel-lexclusif-parfum-spray/",
   "https://manforhimself.com/products/bleu-de-chanel-lexclusif-review/",
   "https://www.realmenrealstyle.com/bleu-de-chanel-lexclusif/",
   "https://vogue.sg/bleu-de-chanel-lexclusif/"
  ]
 },
 {
  "nombre": "Chance Eau Splendide",
  "marca": "Chanel",
  "clave": "chance eau splendide chanel",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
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
  "resumen": "Una Chance chispeante que empieza con frambuesa ácida. El geranio rosado y un velo de iris forman un corazón luminoso, y el cedro con almizcle blanco lo deja limpio y suave. Alegre y muy ponible de día.",
  "fuentes": [
   "https://www.chanel.com/us/fragrance/p/136210/chance-eau-splendide-eau-de-parfum-spray/",
   "https://moodiedavittreport.com/?p=444605",
   "https://www.journalduluxe.fr/fr/beaute/chanel-nouveau-parfum-chance-eau-splendide"
  ]
 },
 {
  "nombre": "Sì Intense",
  "marca": "Giorgio Armani",
  "clave": "si intense giorgio armani",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Davana",
    "normalizado": "davana",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Té negro",
    "normalizado": "te negro",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "chipre",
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
  "resumen": "La grosella negra de Sì, más concentrada y con una rosa de tono licoroso gracias a la davana. El té negro añade un matiz ahumado que equilibra la vainilla y el pachulí del fondo. Segura, cálida y con mucha duración.",
  "fuentes": [
   "https://www.parfumo.com/Parfums/Giorgio_Armani/si-2023-eau-de-parfum-intense",
   "https://www.boots.com/giorgio-armani-si-eau-de-parfum-intense-30ml-10333295",
   "https://www.johnlewis.com/giorgio-armani-si-eau-de-parfum-intense-refillable/p110752233",
   "https://www.sephora.me/ae-en/p/s%C3%AC-eau-de-parfum-intense/P10052761"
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
