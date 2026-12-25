-- Catalogo precargado: lote-054 (9 fichas).
-- Generado con `npm run catalogo -- lote-054` a partir de datos/catalogo/lote-054.json.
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
  "nombre": "Boss Bottled Tonic",
  "marca": "Hugo Boss",
  "clave": "boss bottled tonic hugo boss",
  "concentracion": "EDT",
  "anio": 2017,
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
   "amaderado",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "El Bottled de los días de calor: la manzana y la canela siguen, pero mandan el pomelo y la naranja amarga. El jengibre le da un aire efervescente y el vetiver lo deja seco. Fresco, correcto y muy de oficina.",
  "fuentes": [
   "https://theperfumeshop.com/hugo-boss/boss-bottled-tonic/eau-de-toilette-spray/p/75240EDTJU",
   "https://www.parfumo.com/Perfumes/Hugo_Boss/Boss_Bottled_Tonic",
   "https://well.co.uk/hugo-boss-bottle-tonic-eau-de-toilette-30ml/",
   "https://www.lookfantastic.com/p/hugo-boss-boss-bottled-tonic-eau-de-toilette-50ml/11858162"
  ]
 },
 {
  "nombre": "Boss in Motion",
  "marca": "Hugo Boss",
  "clave": "boss in motion hugo boss",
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
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "SALIDA",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "especiado",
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
   "DIA"
  ],
  "resumen": "Naranja burbujeante con hojas verdes que enseguida se llena de canela, cardamomo y nuez moscada. El almizcle y el sándalo suavizan un final limpio. Un especiado ligero y animado de los primeros dos mil.",
  "fuentes": [
   "https://www.notino.fr/hugo-boss/boss-in-motion-eau-de-toilette-pour-homme/",
   "https://www.mightyape.co.nz/product/hugo-boss-boss-in-motion-edt-100ml/35641894",
   "https://scentverdict.com/perfume/hugo-boss-boss-in-motion-eau-de-toilette",
   "https://www.parfumo.com/Perfumes/Hugo_Boss/Boss_in_Motion_Eau_de_Toilette"
  ]
 },
 {
  "nombre": "Hugo Woman",
  "marca": "Hugo Boss",
  "clave": "hugo woman hugo boss",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Mora de Boysen",
    "normalizado": "mora de boysen",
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
    "nombre": "Hierba",
    "normalizado": "hierba",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Té negro",
    "normalizado": "te negro",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "floral",
   "amaderado",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Frutos oscuros y hierba fresca en un femenino con maneras de masculino. El té negro y el iris le quitan dulzor, y el cedro con sándalo lo asienta. Práctico, moderno y poco cursi.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Hugo_Boss/Hugo_Woman_Eau_de_Parfum",
   "https://johnlewis.com/hugo-boss-hugo-woman-eau-de-parfum/p3118024",
   "https://www.lookfantastic.com/p/hugo-boss-hugo-woman-eau-de-parfum-spray-50ml/11858221"
  ]
 },
 {
  "nombre": "Hugo Deep Red",
  "marca": "Hugo Boss",
  "clave": "hugo deep red hugo boss",
  "concentracion": "EDP",
  "anio": 2001,
  "notas": [
   {
    "nombre": "Clementina",
    "normalizado": "clementina",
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
    "nombre": "Naranja sanguina",
    "normalizado": "naranja sanguina",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Hibisco",
    "normalizado": "hibisco",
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
   "floral",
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
  "resumen": "Grosella y naranja sanguina jugosas sobre un ramo de tuberosa y fresia. El jengibre le pone algo de picante y la vainilla con sándalo lo vuelve cálido. Un afrutado con cuerpo que sigue encajando en las noches de frío.",
  "fuentes": [
   "https://escentual.com/products/hugo-boss-hugo-deep-red-eau-de-parfum-spray",
   "https://www.notino.co.uk/hugo-boss/deep-red-eau-de-parfum-for-women/",
   "https://www.parfumo.com/Parfums/Hugo_Boss/Hugo_Deep_Red"
  ]
 },
 {
  "nombre": "CK Free",
  "marca": "Calvin Klein",
  "clave": "ck free calvin klein",
  "concentracion": "EDT",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Absenta",
    "normalizado": "absenta",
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
    "nombre": "Anís estrellado",
    "normalizado": "anis estrellado",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Yaca",
    "normalizado": "yaca",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Buchú",
    "normalizado": "buchu",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Roble",
    "normalizado": "roble",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Palo de hierro",
    "normalizado": "palo de hierro",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "especiado",
   "tabaco"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Absenta y enebro con un fondo de café y tabaco muy suavizados por el ante. Las maderas secas dominan el final y le dan un aire relajado, de camisa por fuera. Más aromático que dulce.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Calvin_Klein/CK_Free_Eau_de_Toilette",
   "https://www.theperfumeshop.com/calvin-klein/ck-free/eau-de-toilette-spray/p/72000EDTJU",
   "https://www.notino.co.uk/calvin-klein/ck-free-eau-de-toilette-for-men/"
  ]
 },
 {
  "nombre": "CK IN2U Him",
  "marca": "Calvin Klein",
  "clave": "ck in2u him calvin klein",
  "concentracion": "EDT",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Tangelo",
    "normalizado": "tangelo",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Hoja de tomate",
    "normalizado": "hoja de tomate",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Shiso",
    "normalizado": "shiso",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "fresco",
   "citrico",
   "especiado",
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
  "resumen": "Cítrico con hoja de tomate, un verde ácido poco visto en un masculino juvenil. El cacao asoma seco, sin llegar a goloso, y el almizcle blanco deja olor a limpio. Informal y fácil.",
  "fuentes": [
   "https://nstperfume.com/2007/03/06/calvin-klein-ck-in2u-new-fragrances/",
   "https://escentual.com/products/calvin-klein-ckin2u-him-eau-de-toilette-spray",
   "https://scentverdict.com/perfume/calvin-klein-ck-in2u-for-him-eau-de-toilette"
  ]
 },
 {
  "nombre": "The Only One",
  "marca": "Dolce&Gabbana",
  "clave": "the only one dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Café",
    "normalizado": "cafe",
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
   "floral",
   "gourmand",
   "atalcado",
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
  "resumen": "Violeta empolvada con un café suave, una pareja que la separa del resto de la línea The One. El iris la hace elegante y la vainilla la endulza sin exagerar. Femenina, cremosa y con aire de tarde de otoño.",
  "fuentes": [
   "https://nstperfume.com/2018/08/24/dolce-gabbana-the-only-one-new-perfume",
   "https://johnlewis.com/dolce-gabbana-the-only-one-eau-de-parfum/p3593616",
   "https://www.lookfantastic.com/p/dolce-gabbana-the-only-one-eau-de-parfum-50ml/11883163",
   "https://dolcegabbana.com/en-my/beauty/perfumes-for-her/the-only-one-eau-de-parfum---VP000BVP0009V000.html"
  ]
 },
 {
  "nombre": "L'Homme Intense",
  "marca": "Lacoste",
  "clave": "l'homme intense lacoste",
  "concentracion": "EDT",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Membrillo",
    "normalizado": "membrillo",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Cipriol",
    "normalizado": "cipriol",
    "nivel": "FONDO",
    "orden": 13
   }
  ],
  "familias": [
   "amaderado",
   "especiado",
   "ambar",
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
  "resumen": "Parte de la misma idea que L'Homme, con membrillo y ruibarbo especiados, y le añade peso en el fondo. El vetiver y el cipriol lo vuelven más oscuro y terroso. La opción de la pareja para el frío y la noche.",
  "fuentes": [
   "https://nstperfume.com/2018/09/25/lhomme-lacoste-intense-new-fragrance/",
   "https://www.lookfantastic.com/p/lacoste-l-homme-intense-eau-de-toilette-100ml/11903257",
   "https://www.notino.co.uk/lacoste/lhomme-lacoste-intense-eau-de-toilette-for-men/",
   "https://scentverdict.com/perfume/lacoste-lhomme-lacoste-intense-eau-de-toilette"
  ]
 },
 {
  "nombre": "Challenge",
  "marca": "Lacoste",
  "clave": "challenge lacoste",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Madera de teca",
    "normalizado": "madera de teca",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ébano",
    "normalizado": "ebano",
    "nivel": "FONDO",
    "orden": 7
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
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Cítricos vivos con jengibre, pensados para después del deporte. La lavanda y la hoja de violeta lo mantienen verde y limpio, y las maderas de teca y ébano dan un cierre seco. Sencillo, fresco y de diario.",
  "fuentes": [
   "https://nstperfume.com/2009/04/01/lacoste-challenge-new-fragrance/",
   "https://www.parfumo.com/Perfumes/Lacoste/Challenge_Eau_de_Toilette",
   "https://gush.com/f/challenge",
   "https://www.mightyape.co.nz/product/lacoste-challenge-fragrance-edt-90ml/31125363"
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
