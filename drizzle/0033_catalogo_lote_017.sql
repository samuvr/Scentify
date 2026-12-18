-- Catalogo precargado: lote-017 (36 fichas).
-- Generado con `npm run catalogo -- lote-017` a partir de datos/catalogo/lote-017.json.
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
  "nombre": "Loverdose",
  "marca": "Diesel",
  "clave": "loverdose diesel",
  "concentracion": "EDP",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Regaliz",
    "normalizado": "regaliz",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "oriental",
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
  "resumen": "Oriental floral de corte goloso en el que el anís y el regaliz dan un aire de caramelo especiado sobre un fondo de vainilla. Es dulce, envolvente y bastante seductor, más pensado para salir que para la oficina.",
  "fuentes": [
   "https://mengotticouture.com/product/diesel-loverdose-75ml-edp/",
   "https://www.osmoz.com/perfumes/diesel/3125/loverdose",
   "https://www.tendance-parfums.com/en/loverdose-eau-de-parfum-diesel.html"
  ]
 },
 {
  "nombre": "Cherry in the Air",
  "marca": "Escada",
  "clave": "cherry in the air escada",
  "concentracion": "EDT",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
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
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Roble",
    "normalizado": "roble",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Edición limitada frutal y alegre, con cereza y frambuesa jugosas que se endulzan con un toque de malvavisco. El fondo de sándalo y ante le da algo de cuerpo, pero sigue siendo ligero y desenfadado.",
  "fuentes": [
   "https://www.theperfumegirl.com/perfumes/fragrances/escada/escada-cherry-in-the-air/",
   "https://www.osmoz.com/perfumes/escada/6971/cherry-in-the-air",
   "https://www.strawberrynet.com/en-US/escada-cherry-in-the-air-eau-de-toilette-spray-limited-edition-50ml-1-6oz/153253"
  ]
 },
 {
  "nombre": "Bottega Veneta",
  "marca": "Bottega Veneta",
  "clave": "bottega veneta bottega veneta",
  "concentracion": "EDP",
  "anio": 2011,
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "chipre",
   "cuero",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Chipre de cuero suave en el que el jazmín y la ciruela se apoyan sobre pachulí y musgo de roble. Resulta elegante y discreto, con una sensación de piel fina más que de cuero rudo.",
  "fuentes": [
   "https://basenotes.com/fragrances/bottega-veneta-by-bottega-veneta.26132563",
   "https://www.parfumo.com/Perfumes/Bottega_Veneta/Bottega_Veneta",
   "https://thenotice.net/2011/10/bottega-veneta-eau-de-parfum-review-photos/"
  ]
 },
 {
  "nombre": "Outcast Blue",
  "marca": "Ex Nihilo",
  "clave": "outcast blue ex nihilo",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "especiado",
   "tabaco"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Amaderado especiado que abre con azafrán y pimientas y se asienta en cedro, vetiver y un toque de tabaco. Es seco y pulido, con un fondo terroso de pachulí y musgo.",
  "fuentes": [
   "https://www.us.ex-nihilo-paris.com/shop/perfumes/iconoclaste/outcast-blue/",
   "https://www.fragrancenet.com/fragrances/ex-nihilo/ex-nihilo-outcast-blue/eau-de-parfum",
   "https://www.decantx.com/products/ex-nihilo-outcast-blue-eau-de-parfum-unisex"
  ]
 },
 {
  "nombre": "Blue Talisman",
  "marca": "Ex Nihilo",
  "clave": "blue talisman ex nihilo",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Georgywood",
    "normalizado": "georgywood",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "fresco",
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
  "resumen": "Fresco y luminoso, con pera y cítricos chispeantes que se suavizan con azahar. El fondo de maderas modernas y ambroxán le da una estela limpia y bastante persistente.",
  "fuentes": [
   "https://www.bloomingdales.com/shop/product/ex-nihilo-blue-talisman-eau-de-parfum?ID=4902418",
   "https://basenotes.com/fragrances/blue-talisman-by-ex-nihilo.26265068",
   "https://www.nordstrom.com/s/ex-nihilo-blue-talisman-eau-de-parfum/8138407"
  ]
 },
 {
  "nombre": "Musc Invisible",
  "marca": "Juliette Has a Gun",
  "clave": "musc invisible juliette has a gun",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Flor de algodón",
    "normalizado": "flor de algodon",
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
   "floral",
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
  "resumen": "Almizcle limpio y cercano a la piel, con un jazmín muy tenue y un aire de algodón recién lavado. Es discreto y cómodo, ideal para quien busca un aroma de piel limpia.",
  "fuentes": [
   "https://www.juliettehasagun.com/en/products/musc-invisible",
   "https://www.perfumerflavorist.com/fragrance/fine-fragrance/news/21874348/juliette-has-a-gun-launches-musc-invisible-eau-",
   "https://www.luckyscent.com/product/40136/musc-invisible-by-juliette-has-a-gun"
  ]
 },
 {
  "nombre": "Vanilla Vibes",
  "marca": "Juliette Has a Gun",
  "clave": "vanilla vibes juliette has a gun",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Sal",
    "normalizado": "sal",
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
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Vainilla cremosa con un contrapunto salado que evita que resulte empalagosa. El sándalo y el benjuí le dan un fondo cálido y suave, muy fácil de llevar.",
  "fuentes": [
   "https://www.beautyhabit.com/products/juliette-has-a-gun-vanilla-vibes-eau-de-parfum",
   "https://www.ozhairandbeauty.com/products/juliette-has-a-gun-vanilla-vibes-100ml",
   "https://www.juliettehasagun.com/en/collections/tous-les-formats/products/vanilla-vibes"
  ]
 },
 {
  "nombre": "Lady Vengeance",
  "marca": "Juliette Has a Gun",
  "clave": "lady vengeance juliette has a gun",
  "concentracion": "EDP",
  "anio": 2006,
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
    "nombre": "Iso E Super",
    "normalizado": "iso e super",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "chipre",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Rosa oscura y con carácter, enmarcada por pachulí y un fondo de vainilla y ambroxán. Tiene un aire dramático y algo retro, de rosa intensa para la noche.",
  "fuentes": [
   "https://www.lamaisonduparfum.com/en-us/products/lady-vengeance",
   "https://www.decantx.com/products/juliette-has-a-gun-lady-vengeance-eau-de-parfum-for-women",
   "https://basenotes.net/ID26126549.html"
  ]
 },
 {
  "nombre": "Mad Madame",
  "marca": "Juliette Has a Gun",
  "clave": "mad madame juliette has a gun",
  "concentracion": "EDP",
  "anio": 2012,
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Hedione",
    "normalizado": "hedione",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Castóreo",
    "normalizado": "castoreo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "chipre",
   "floral",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Chipre floral verde con una rosa de matiz metálico y el punto ácido de la grosella. El fondo animal y balsámico le da profundidad y un carácter un tanto excéntrico.",
  "fuentes": [
   "https://www.jomashop.com/juliette-has-a-gun-mad-madame-eau-de-parfum-spray-100ml-3-4oz-3770000002294.html",
   "https://www.selfridges.com/US/en/product/juliette-has-a-gun-mad-madame-eau-de-parfum-100ml_496-83022651-MADMADAME/",
   "https://thecandyperfumeboy.com/2012/10/17/whos-that-girl-juliette-has-a-gun-mad-madame-perfume-review/"
  ]
 },
 {
  "nombre": "Escentric 01",
  "marca": "Escentric Molecules",
  "clave": "escentric 01 escentric molecules",
  "concentracion": "EDT",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Lima",
    "normalizado": "lima",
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
    "nombre": "Iso E Super",
    "normalizado": "iso e super",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Notas balsámicas",
    "normalizado": "notas balsamicas",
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
   "amaderado",
   "almizclado",
   "fresco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Construido alrededor de una molécula amaderada y aterciopelada, con un toque cítrico y de pimienta al principio. Es transparente y de piel, más una sensación que un perfume clásico.",
  "fuentes": [
   "https://vmagazine.com/article/escentric-molecules-celebrates-20-years-of-shifting-fragrance-culture/",
   "https://babassu.nl/en/inspiration/simply-iconic-escentric-molecules/"
  ]
 },
 {
  "nombre": "Escentric 02",
  "marca": "Escentric Molecules",
  "clave": "escentric 02 escentric molecules",
  "concentracion": "EDT",
  "anio": 2008,
  "notas": [
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Lima",
    "normalizado": "lima",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "ambar",
   "amaderado",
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
  "resumen": "Gira en torno al ambroxán, con una salida chispeante de enebro y cítricos y un corazón aromático de jengibre y salvia. Queda limpio, mineral y con una estela cálida y salada.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Escentric_Molecules/Escentric_02",
   "https://www.escentric.com/en-us/blogs/news/the-line-up",
   "https://scentbeeusa.com/products/escentric-02"
  ]
 },
 {
  "nombre": "Vanilla 28",
  "marca": "Kayali",
  "clave": "vanilla 28 kayali",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Azúcar moreno",
    "normalizado": "azucar moreno",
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
  "resumen": "Vainilla golosa y ambarada con un punto de azúcar moreno y un fondo de pachulí. Es cálida, densa y muy dulce, de las que dejan estela.",
  "fuentes": [
   "https://basenotes.com/fragrances/vanilla-28-by-kayali.26158063",
   "https://www.olfastory.com/en/perfume/vanilla-28-eau-de-parfum/composition",
   "https://palette21.com/products/kayali-vanilla-28-perfume"
  ]
 },
 {
  "nombre": "Yum Pistachio Gelato 33",
  "marca": "Kayali",
  "clave": "yum pistachio gelato 33 kayali",
  "concentracion": "EDP",
  "anio": 2023,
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
    "nombre": "Ron",
    "normalizado": "ron",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Nata montada",
    "normalizado": "nata montada",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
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
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Postre helado de pistacho y avellana con nata y malvavisco, aligerado por un corazón de frutas y flores. Es juguetón y muy goloso, con una duración moderada.",
  "fuentes": [
   "https://basenotes.com/fragrances/yum-pistachio-gelato-33-by-kayali.26251846",
   "https://theparfums.com/products/yum-pistachio-gelato-33",
   "https://www.notino.co.uk/kayali/yum-pistachio-gelato-33-eau-de-parfum/"
  ]
 },
 {
  "nombre": "Lovefest Burning Cherry 48",
  "marca": "Kayali",
  "clave": "lovefest burning cherry 48 kayali",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Cereza",
    "normalizado": "cereza",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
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
    "nombre": "Palo santo",
    "normalizado": "palo santo",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Bálsamo de Perú",
    "normalizado": "balsamo de peru",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "afrutado",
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
  "resumen": "Cereza oscura y almendrada con praliné y rosa sobre un fondo humeante de palo santo y gaiac. Es dulce pero con un matiz tostado que le da más carácter que un frutal al uso.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Kayali/lovefest-burning-cherry-48-eau-de-parfum-1",
   "https://www.scentsevent.com/product/lovefest-burning-cherry-48",
   "https://www.kohls.com/product/prd-6840657/kayali-lovefest-burning-cherry-48-eau-de-parfum.jsp"
  ]
 },
 {
  "nombre": "Eden Juicy Apple 01",
  "marca": "Kayali",
  "clave": "eden juicy apple 01 kayali",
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
    "nombre": "Lichi",
    "normalizado": "lichi",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Frutos del bosque",
    "normalizado": "frutos del bosque",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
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
   "afrutado",
   "floral",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Manzana roja crujiente con bayas y lichi, suavizada por rosa y jazmín. El fondo de vainilla y almizcle lo hace dulce y cómodo, muy de diario.",
  "fuentes": [
   "https://www.sephora.com/product/kayali-eden-juicy-apple-01-P479717",
   "https://www.olfastory.com/en/perfume/kayali-eden-juicy-apple-01/composition",
   "https://www.asos.com/kayali/kayali-eden-juicy-apple-01-edp-50ml/prd/201575753"
  ]
 },
 {
  "nombre": "Utopia Vanilla Coco 21",
  "marca": "Kayali",
  "clave": "utopia vanilla coco 21 kayali",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Madreselva",
    "normalizado": "madreselva",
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Ambreta",
    "normalizado": "ambreta",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "dulce",
   "floral",
   "gourmand"
  ],
  "estaciones": [
   "VERANO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Coco y vainilla con flores blancas solares que evocan crema bronceadora y vacaciones. Es cremoso, cálido y alegre, perfecto para el buen tiempo.",
  "fuentes": [
   "https://www.harrods.com/en-us/p/kayali-utopia-vanilla-coco-21-eau-de-parfum-10ml-000000000007601287",
   "https://www.asos.com/kayali/kayali-utopia-vanilla-coco-21-edp-10ml/prd/200894033",
   "https://www.sephora.com/product/kayali-utopia-vanilla-coco-21-P473710"
  ]
 },
 {
  "nombre": "Halfeti",
  "marca": "Penhaligon's",
  "clave": "halfeti penhaligon's",
  "concentracion": "EDP",
  "anio": 2015,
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 15
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 16
   }
  ],
  "familias": [
   "oriental",
   "amaderado",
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
  "resumen": "Oriental rico que mezcla especias, rosa y oud sobre un fondo de cuero, ámbar y vainilla. Es opulento y envolvente, con una estela notable.",
  "fuentes": [
   "https://www.nordstrom.com/s/penhaligons-halfeti-eau-de-parfum/6088814",
   "https://www.olfastory.com/en/perfume/penhaligons-halfeti",
   "https://www.jomashop.com/penhaligons-halfeti-eau-de-parfum-3-4-oz-100-ml-793675974751.html"
  ]
 },
 {
  "nombre": "The Tragedy of Lord George",
  "marca": "Penhaligon's",
  "clave": "the tragedy of lord george penhaligon's",
  "concentracion": "EDP",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "aromatico",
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
  "resumen": "Lavanda y ron con un aire de jabón de afeitar clásico, endulzado por haba tonka. El fondo de ambroxán y maderas lo deja limpio y masculino.",
  "fuentes": [
   "https://www.nordstrom.com/s/penhaligons-the-tragedy-of-lord-george-eau-de-parfum/6088829",
   "https://www.parfumo.com/Perfumes/Penhaligons/the-tragedy-of-lord-george-eau-de-parfum",
   "https://www.olfastory.com/en/perfume/penhaligons-the-tragedy-of-lord-george"
  ]
 },
 {
  "nombre": "Endymion",
  "marca": "Penhaligon's",
  "clave": "endymion penhaligon's",
  "concentracion": "EDC",
  "anio": 2003,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Mirra",
    "normalizado": "mirra",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "aromatico",
   "especiado",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Aromático de lavanda y salvia con un inesperado corazón de café y un fondo especiado de incienso y maderas. Es cálido y elegante, con un aire de caballero clásico.",
  "fuentes": [
   "https://basenotes.com/fragrances/endymion-by-penhaligons.26122741",
   "https://www.olfastory.com/en/perfume/penhaligons-endymion/composition",
   "https://branddecant.com/product/penhaligons-endymion-eau-de-cologne-for-men/"
  ]
 },
 {
  "nombre": "The Coveted Duchess Rose",
  "marca": "Penhaligon's",
  "clave": "the coveted duchess rose penhaligon's",
  "concentracion": "EDP",
  "anio": 2016,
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
  "resumen": "Rosa fresca y luminosa realzada por mandarina, con un fondo suave de almizcle y maderas. Es sencilla y romántica, una rosa fácil de llevar de día.",
  "fuentes": [
   "https://www.thefirstscent.com/en/collections/new-arrival/products/penhaligons-the-coveted-duchess-rose-w-edp-75ml",
   "https://www.parfumo.com/Perfumes/Penhaligons/the-coveted-duchess-rose",
   "https://www.jomashop.com/penhaligons-the-coveted-duchess-rose-eau-de-perfume-spray-2-5-oz-75ml-5056245021251.html"
  ]
 },
 {
  "nombre": "Luna",
  "marca": "Penhaligon's",
  "clave": "luna penhaligon's",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Abeto",
    "normalizado": "abeto",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Floral fresco que arranca con cítricos brillantes y pasa a una rosa ligera con un toque de enebro. El fondo de ámbar gris y almizcle lo mantiene limpio y aireado.",
  "fuentes": [
   "https://nstperfume.com/2016/08/25/penhaligons-luna-fragrance-review/",
   "https://www.fragrancenet.com/fragrances/penhaligons/penhaligons-luna/edt",
   "https://www.fragindex.com/fragrance/penhaligons-luna"
  ]
 },
 {
  "nombre": "Orange Sanguine",
  "marca": "Atelier Cologne",
  "clave": "orange sanguine atelier cologne",
  "concentracion": "EDC",
  "anio": 2011,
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "citrico",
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
  "resumen": "Naranja sanguina jugosa y casi comestible, con un toque de pimienta y geranio. El fondo de sándalo y haba tonka le da algo más de duración que una colonia clásica.",
  "fuentes": [
   "https://perfumenez.com/blogs/perfume-comparison/atelier-cologne-orange-sanguine-vs-clementine-california/",
   "https://www.scendira.com/products/atelier-cologne-clementine-california-eau-de-parfum-edition-limitee"
  ]
 },
 {
  "nombre": "Clémentine California",
  "marca": "Atelier Cologne",
  "clave": "clementine california atelier cologne",
  "concentracion": "EDC",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Clementina",
    "normalizado": "clementina",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Cítrico soleado de clementina con un giro aromático de albahaca y anís. El fondo de ciprés y vetiver lo hace más seco y verde de lo que sugiere la salida.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/clementine-california",
   "https://www.decantx.com/products/atelier-cologne-clementine-california-cologne-absolue-unisex",
   "https://perfumenez.com/blogs/perfume-comparison/atelier-cologne-orange-sanguine-vs-clementine-california/"
  ]
 },
 {
  "nombre": "Colonia",
  "marca": "Acqua di Parma",
  "clave": "colonia acqua di parma",
  "concentracion": "EDC",
  "anio": 1916,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Verbena",
    "normalizado": "verbena",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
  "resumen": "Colonia clásica italiana de cítricos brillantes y un corazón aromático de lavanda y romero. Es elegante, limpia y atemporal, aunque de duración corta.",
  "fuentes": [
   "https://www.acquadiparma.com/default/en/colonia/COLONIAEDCRP.html",
   "https://basenotes.com/fragrances/acqua-di-parma-colonia-by-acqua-di-parma.26120042"
  ]
 },
 {
  "nombre": "Colonia Essenza",
  "marca": "Acqua di Parma",
  "clave": "colonia essenza acqua di parma",
  "concentracion": "EDC",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 10
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "CORAZON",
    "orden": 11
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Versión más rica y redonda de la colonia de la casa, con muchos cítricos y un corazón floral con un punto de clavo. El fondo de vetiver y almizcle le da más presencia y algo de calidez.",
  "fuentes": [
   "https://www.acquadiparma.com/en/us/colonia-essenza/ESSENZAEDCRP.html",
   "https://www.osmoz.com/perfumes/acqua-di-parma/4202/colonia-essenza",
   "https://bigelowchemists.com/products/colonia-essenza-eau-de-cologne-spray-3-4-fl-oz-100-ml"
  ]
 },
 {
  "nombre": "Blu Mediterraneo Fico di Amalfi",
  "marca": "Acqua di Parma",
  "clave": "blu mediterraneo fico di amalfi acqua di parma",
  "concentracion": "EDT",
  "anio": 2006,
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Madera de higuera",
    "normalizado": "madera de higuera",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "verde",
   "afrutado",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Higo verde y lechoso con cítricos italianos y un toque de pimienta rosa. Evoca la costa mediterránea en verano, fresco y ligeramente amaderado.",
  "fuentes": [
   "https://www.acquadiparma.com/en/us/fico-di-amalfi/FICOEDTSPRAY.html",
   "https://basenotes.com/fragrances/blu-mediterraneo-fico-di-amalfi-by-acqua-di-parma.26125356",
   "http://www.theperfumegirl.com/perfumes/fragrances/acqua-di-parma/acqua-di-parma-blu-mediterraneo-fico-di-amalfi/"
  ]
 },
 {
  "nombre": "Blu Mediterraneo Mirto di Panarea",
  "marca": "Acqua di Parma",
  "clave": "blu mediterraneo mirto di panarea acqua di parma",
  "concentracion": "EDT",
  "anio": 2008,
  "notas": [
   {
    "nombre": "Mirto",
    "normalizado": "mirto",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Lentisco",
    "normalizado": "lentisco",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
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
   "marino"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Aromático mediterráneo de mirto y albahaca con brisa marina. Huele a matorral costero bajo el sol, fresco y herbal.",
  "fuentes": [
   "https://www.acquadiparma.com/default/en/mirto-di-panarea/MIRTOEDTSPRAY.html",
   "http://www.basenotes.net/ID26130289.html",
   "https://www.decantx.com/products/acqua-di-parma-blu-mediterraneo-mirto-di-panarea-eau-de-toilette-unisex"
  ]
 },
 {
  "nombre": "Blu Mediterraneo Arancia di Capri",
  "marca": "Acqua di Parma",
  "clave": "blu mediterraneo arancia di capri acqua di parma",
  "concentracion": "EDT",
  "anio": 1999,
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
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Petit grain",
    "normalizado": "petit grain",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
   "citrico",
   "afrutado",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Naranja dulce y luminosa con un leve toque de cardamomo y un fondo acaramelado. Es alegre y veraniego, un cítrico más redondo que ácido.",
  "fuentes": [
   "https://www.acquadiparma.com/default/en/arancia-di-capri/ARANCIAEDTSPRAY.html",
   "https://www.fragrancex.com/products/acqua-di-parma/blu-mediterraneo-arancia-di-capri-perfume",
   "https://undina.com/2024/07/30/arancia-di-capri-acqua-di-parma-review/"
  ]
 },
 {
  "nombre": "Oud",
  "marca": "Acqua di Parma",
  "clave": "oud acqua di parma",
  "concentracion": "EDP",
  "anio": 2019,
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Amyris",
    "normalizado": "amyris",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "amaderado",
   "cuero",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oud pulido a la italiana, con una salida cítrica que suaviza la madera y un fondo de cuero y sándalo. Es sobrio y elegante, menos agresivo que muchos ouds.",
  "fuentes": [
   "https://www.perfumesclub.us/en/acqua-di-parma/colonia-oud-eau-de-parfum-spray/p_10527/",
   "https://www.fragrancex.com/products/acqua-di-parma/acqua-di-parma-oud-cologne",
   "https://basenotes.com/fragrances/oud-by-acqua-di-parma.26164057"
  ]
 },
 {
  "nombre": "Colonia Intensa",
  "marca": "Acqua di Parma",
  "clave": "colonia intensa acqua di parma",
  "concentracion": "EDC",
  "anio": 2007,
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
    "nombre": "Mirto",
    "normalizado": "mirto",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "aromatico",
   "citrico",
   "cuero"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Colonia más oscura que la original, con jengibre y cardamomo en la salida y un fondo de cuero y maderas. Mantiene la frescura cítrica pero con más cuerpo y madurez.",
  "fuentes": [
   "https://www.acquadiparma.com/en/us/colonia-intensa/INTENSAEDCRP.html",
   "https://basenotes.com/fragrances/colonia-intensa-by-acqua-di-parma.26128517",
   "https://www.fragrancenet.com/cologne/acqua-di-parma/acqua-di-parma-colonia-intensa/cologne"
  ]
 },
 {
  "nombre": "Imagination",
  "marca": "Louis Vuitton",
  "clave": "imagination louis vuitton",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Cidra",
    "normalizado": "cidra",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Té negro",
    "normalizado": "te negro",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "citrico",
   "aromatico",
   "ambar"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Cítrico luminoso que se calienta con jengibre y canela y se asienta en té negro y ambroxán. Es fresco pero con profundidad, muy versátil.",
  "fuentes": [
   "https://www.chaosfragrances.com/products/louis-vuitton-imagination",
   "https://parfumistas.us/perfume/imagination-louis-vuitton/",
   "https://www.olfastory.com/en/perfume/imagination-louis-vuitton/composition"
  ]
 },
 {
  "nombre": "Ombre Nomade",
  "marca": "Louis Vuitton",
  "clave": "ombre nomade louis vuitton",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "amaderado",
   "resinoso",
   "oriental"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oud ahumado y resinoso con un toque de frambuesa y rosa que lo hace más amable. Es denso y potente, de los que se notan a distancia.",
  "fuentes": [
   "https://thefragranceworld.co.uk/blog/louis-vuitton-ombre-nomade-uk-guide/",
   "https://www.scento.com/perfumes/ombre-nomade-louis-vuitton",
   "https://scentverdict.com/perfume/louis-vuitton-ombre-nomade-eau-de-parfum"
  ]
 },
 {
  "nombre": "L'Immensité",
  "marca": "Louis Vuitton",
  "clave": "l'immensite louis vuitton",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "fresco",
   "citrico",
   "ambar"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Fresco de pomelo y jengibre con hierbas aromáticas y un toque acuático. El fondo de ambroxán y labdanum le da un final ambarado y duradero.",
  "fuentes": [
   "https://perfumeview.com/en/perfumes/l-immensite",
   "https://www.scento.com/perfumes/limmensite-louis-vuitton",
   "https://www.olfastory.com/en/perfume/louis-vuitton-malletier-l-immensite"
  ]
 },
 {
  "nombre": "Pacific Chill",
  "marca": "Louis Vuitton",
  "clave": "pacific chill louis vuitton",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Cidra",
    "normalizado": "cidra",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Semilla de zanahoria",
    "normalizado": "semilla de zanahoria",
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
   }
  ],
  "familias": [
   "citrico",
   "verde",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Cítrico verde y herbal con menta y albahaca, suavizado por albaricoque y un fondo de higo y dátil. Es refrescante y algo frutal, pensado para el calor.",
  "fuentes": [
   "https://thescentbase.com/perfumes/louis-vuitton/pacific-chill",
   "https://www.fragindex.com/fragrance/louis-vuitton-pacific-chill",
   "https://perfuum.com/products/louis-vuitton-pacific-chill"
  ]
 },
 {
  "nombre": "Météore",
  "marca": "Louis Vuitton",
  "clave": "meteore louis vuitton",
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
    "nombre": "Neroli",
    "normalizado": "neroli",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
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
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Cítricos chispeantes con un corazón de neroli y pimientas que terminan en vetiver seco. Es pulcro y versátil, un fresco especiado de oficina.",
  "fuentes": [
   "https://www.europeanperfumes.com/meteore.html",
   "https://www.olfastory.com/en/perfume/meteore/composition",
   "https://perfumeland.store/louis-vuitton-meteore-edp"
  ]
 },
 {
  "nombre": "Attrape-Rêves",
  "marca": "Louis Vuitton",
  "clave": "attrape-reves louis vuitton",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Floral afrutado de lichi y peonía con un matiz de cacao que lo vuelve suave y algo goloso. El pachulí del fondo le da cuerpo sin oscurecerlo.",
  "fuentes": [
   "https://parfum1.com/perfume/attrape-reves-by-louis-vuitton",
   "https://www.olfastory.com/en/perfume/louis-vuitton-malletier-attrape-reves",
   "https://avhparfume.com/products/attrape-reves-sample-vial"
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
