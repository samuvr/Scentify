-- Catalogo precargado: lote-050 (45 fichas).
-- Generado con `npm run catalogo -- lote-050` a partir de datos/catalogo/lote-050.json.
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
  "nombre": "L'Aventure Knight",
  "marca": "Al Haramain",
  "clave": "l'aventure knight al haramain",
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
    "nombre": "Té",
    "normalizado": "te",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Verbena",
    "normalizado": "verbena",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Notas atalcadas",
    "normalizado": "notas atalcadas",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "citrico",
   "atalcado",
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
  "resumen": "El más pulcro de la familia L'Aventure: verbena y té en lugar de fruta. El iris y la hoja de violeta le dan un aire de camisa planchada, y el fondo es suave y almizclado. Muy cómodo para la oficina.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Al_Haramain/L_Aventure_Knight",
   "https://www.notino.co.uk/al-haramain/laventure-knight-eau-de-parfum-for-men/",
   "https://www.anabis.com/uk/Al-Haramain-LAventure-Knight-EdP-100ml.html?currency=CZK"
  ]
 },
 {
  "nombre": "L'Aventure Gold",
  "marca": "Al Haramain",
  "clave": "l'aventure gold al haramain",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
  "resumen": "Femenino y luminoso, con grosella negra ácida sobre un ramo muy poblado. La ciruela le da jugo y la vainilla redondea el final sin volverlo postre. Fácil de regalar y de llevar a diario.",
  "fuentes": [
   "https://perfumania.com/products/laventure-gold-eau-de-parfum",
   "https://www.notino.co.uk/-/pd/AHR03291",
   "https://makeupstore.com/product/750839"
  ]
 },
 {
  "nombre": "Signature Rose Gold",
  "marca": "Al Haramain",
  "clave": "signature rose gold al haramain",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Frutas desecadas",
    "normalizado": "frutas desecadas",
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
   "floral",
   "afrutado",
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
  "resumen": "Melocotón y grosella con flores cremosas, en la línea de los femeninos afrutados clásicos. El iris le pone un velo empolvado y el ámbar con vainilla lo calienta. Presumido sin resultar pesado.",
  "fuentes": [
   "https://scentverdict.com/perfume/al-haramain-perfumes-haramain-signature-rose-gold-eau-de-parfum",
   "https://mydrxm.com/products/al-haramain-signature-rose-gold-eau-de-parfum-100-ml"
  ]
 },
 {
  "nombre": "Signature Blue",
  "marca": "Al Haramain",
  "clave": "signature blue al haramain",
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
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
   "citrico",
   "aromatico",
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
  "resumen": "Azul de manual: cítricos amargos, geranio y maderas secas. El vetiver y el pachulí le dan más seriedad de la que promete el frasco. Un comodín de diario para casi todo el año.",
  "fuentes": [
   "https://www.notino.co.uk/al-haramain/signature-blue-eau-de-parfum-for-men/",
   "https://tripletraders.com/collections/al-haramain/products/signature-eau-de-parfum-by-al-haramain-100ml-3-33-fl-oz",
   "https://www.superdrug.com/fragrance/unisex-perfume/al-haramain-signature-blue-eau-de-parfum-100ml/p/mp-00294307"
  ]
 },
 {
  "nombre": "Junoon Noir",
  "marca": "Al Haramain",
  "clave": "junoon noir al haramain",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Lima",
    "normalizado": "lima",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Kumquat",
    "normalizado": "kumquat",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "atalcado",
   "amaderado",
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
  "resumen": "Pese al nombre no es oscuro: abre con lima y kumquat y enseguida se vuelve empolvado, de violeta e iris. La vainilla y el sándalo lo dejan suave y algo cremoso. Elegante y discreto.",
  "fuentes": [
   "https://www.notino.co.uk/al-haramain/junoon-noir-eau-de-parfum-for-women/",
   "https://www.fragrancenet.com/fragrances/al-haramain/al-haramain-junoon-noir",
   "https://theislamshop.com/perfumes/al-haramain/junoon-noir-75ml-edp-eau-de-parfum-by-al-haramain-perfumes"
  ]
 },
 {
  "nombre": "Junoon Rose",
  "marca": "Al Haramain",
  "clave": "junoon rose al haramain",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Flor de cerezo",
    "normalizado": "flor de cerezo",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Notas atalcadas",
    "normalizado": "notas atalcadas",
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
    "nombre": "Amaretto",
    "normalizado": "amaretto",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "atalcado",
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
  "resumen": "Rosa empolvada con un chorrito de amaretto que le da su gracia. El heliotropo refuerza la almendra y el ante del fondo la vuelve aterciopelada. Dulce, romántico y de tarde fría.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Al_Haramain/Junoon_Rose",
   "https://www.anabis.com/us/Al-Haramain-Junoon-Rose.html",
   "https://www.fragrancex.com/products/al-haramain/al-haramain-junoon-rose-perfume"
  ]
 },
 {
  "nombre": "Hawas Chrome",
  "marca": "Rasasi",
  "clave": "hawas chrome rasasi",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Frutas amarillas",
    "normalizado": "frutas amarillas",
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
    "nombre": "Mango",
    "normalizado": "mango",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Fruta de la pasión",
    "normalizado": "fruta de la pasion",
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
  "resumen": "El Hawas más tropical: mango, maracuyá y melocotón con un punto de agua que los refresca. La vainilla y el almizcle endulzan el secado. Desenfadado, de terraza y vacaciones.",
  "fuentes": [
   "https://www.scento.com/perfumes/hawas-chrome-rasasi",
   "https://www.kruidvat.nl/rasasi-hawas-chrome-100-ml/p/mp-00066348",
   "https://www.notino.co.uk/rasasi/hawas-chrome-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "Hawas Thunder",
  "marca": "Rasasi",
  "clave": "hawas thunder rasasi",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Notas especiadas",
    "normalizado": "notas especiadas",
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
   "fresco-especiado",
   "amaderado",
   "ambar",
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
  "resumen": "Cambia el mar de Hawas por especias: jengibre picante con manzana crujiente. El fondo es seco, de maderas y ámbar, sin complicaciones. Enérgico y versátil, funciona de día y de noche.",
  "fuentes": [
   "https://www.scento.com/perfumes/hawas-thunder-rasasi",
   "https://matelier.homura.it.com/fragrances/rasasi-hawas-thunder",
   "https://www.notino.co.uk/rasasi/hawas-thunder-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "Hawas Gold Digger",
  "marca": "Rasasi",
  "clave": "hawas gold digger rasasi",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "aromatico",
   "calido-especiado",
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
  "resumen": "Un Hawas de otoño, con pera y menta sobre lavanda de barbería. La canela y la vainilla lo calientan y el pachulí le da cuerpo. Seductor, pensado para salir por la noche.",
  "fuentes": [
   "https://www.notino.co.uk/rasasi/hawas-gold-digger-eau-de-parfum-for-men/",
   "https://arabicparfums.com/en/collections/all/products/hawas-gold-digger-rasasi",
   "https://www.gulftoday.ae/business/2026/08/23/rasasi-expands-hawas-collection-with-new-gold-digger-fragrance"
  ]
 },
 {
  "nombre": "Egra for Men",
  "marca": "Rasasi",
  "clave": "egra for men rasasi",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Abeto",
    "normalizado": "abeto",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Agujas de abeto",
    "normalizado": "agujas de abeto",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Gálbano",
    "normalizado": "galbano",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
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
   }
  ],
  "familias": [
   "verde",
   "aromatico",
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
  "resumen": "Bosque de coníferas después de la lluvia: enebro, abeto y hoja de violeta. El gálbano lo mantiene verde y amargo hasta que llegan el musgo y el sándalo. Sobrio y distinto a lo habitual en la casa.",
  "fuentes": [
   "https://parfumo.com/Perfumes/Rasasi/Egra_for_Men",
   "https://www.notino.co.uk/rasasi/egra-for-men-eau-de-parfum-for-men/",
   "https://www.fragrancex.com/products/rasasi/rasasi-egra-cologne"
  ]
 },
 {
  "nombre": "Egra for Women",
  "marca": "Rasasi",
  "clave": "egra for women rasasi",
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
    "nombre": "Nenúfar",
    "normalizado": "nenufar",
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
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
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Flores claras y acuáticas con una pizca de pimienta que las despierta. La ciruela aporta un dulzor discreto y el sándalo lo asienta. Femenino de corte clásico, apropiado para trabajar.",
  "fuentes": [
   "https://www.fragrancenet.com/perfume/rasasi/rasasi-egra/eau-de-parfum",
   "https://rasasistore.com/products/egra-for-women-edp-100-ml"
  ]
 },
 {
  "nombre": "Rumz Al Rasasi 9325 pour Elle",
  "marca": "Rasasi",
  "clave": "rumz al rasasi 9325 pour elle rasasi",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
   "amaderado",
   "atalcado",
   "especiado",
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
  "resumen": "Violeta y clavo abren un perfume de maderas empolvadas con el iris bien presente. El fondo mezcla pachulí, ámbar y vainilla con buen equilibrio. Con personalidad, más cerca de lo unisex que de lo floral.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Rasasi/Rumz_Al_Rasasi_9325_pour_Elle",
   "https://www.nahdionline.com/en-sa/rasasi-rumz-al-rasasi-9325-zebra-pour-elle-eau-de-parfum-for-women-50-ml/pdp/103425546",
   "https://rasasistore.com/products/rumz-al-rasasi-9325-zebra-pour-elle-for-women"
  ]
 },
 {
  "nombre": "Shuhrah pour Femme",
  "marca": "Rasasi",
  "clave": "shuhrah pour femme rasasi",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "amaderado",
   "almizclado",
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
  "resumen": "Limón y salvia dan una entrada fresca y casi de hierbas a un corazón de iris y flores blancas. El pachulí y un oud contenido le añaden profundidad. Serio y elegante, para quien huye del azúcar.",
  "fuentes": [
   "https://www.anabis.com/uk/Rasasi-Shuhrah-Pour-Femme.html",
   "https://perfumania.com/products/shuhrah-pour-femme-eau-de-parfum",
   "https://www.fragrancenet.com/perfume/rasasi/rasasi-shuhrah-pour-femme/eau-de-parfum"
  ]
 },
 {
  "nombre": "Evoke Midnight Edition for Him",
  "marca": "Ajmal",
  "clave": "evoke midnight edition for him ajmal",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
   "especiado",
   "afrutado",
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
  "resumen": "Frambuesa oscura y pimienta rosa sobre un corazón especiado de azafrán y cardamomo. La violeta lo suaviza y el pachulí con haba tonka marca el rastro. Nocturno y con gancho.",
  "fuentes": [
   "https://in.ajmal.com/products/evoke-midnight-edition-eau-de-parfum-him-90-ml-1/",
   "https://www.parfumo.com/Perfumes/Ajmal/evoke-midnight-edition",
   "https://www.notino.co.uk/ajmal/evoke-midnight-edition-him-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "Aristocrat for Her",
  "marca": "Ajmal",
  "clave": "aristocrat for her ajmal",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Tagete",
    "normalizado": "tagete",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Azúcar",
    "normalizado": "azucar",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "ambar",
   "floral",
   "dulce",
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
  "resumen": "Jazmín azucarado con azafrán, en un registro cálido y envolvente. La tagete le da una entrada algo amarga y el musgo de roble evita que el dulzor se dispare. Vistoso, de noche y ocasión.",
  "fuentes": [
   "https://in.ajmal.com/collections/women/products/aristocrat-femme-eau-de-parfum-perfume-75ml-for-women",
   "https://www.tjhughes.co.uk/products/ajmal-aristocrat-for-her-eau-de-parfum-75ml",
   "https://scentverdict.com/perfume/ajmal-aristocrat-for-her-eau-de-parfum"
  ]
 },
 {
  "nombre": "Raindrops",
  "marca": "Ajmal",
  "clave": "raindrops ajmal",
  "concentracion": "EDP",
  "anio": 2006,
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Estoraque",
    "normalizado": "estoraque",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "citrico",
   "ambar",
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
  "resumen": "Un clásico femenino de Ajmal: naranja y azahar que dan paso a rosa y jazmín. El fondo de ámbar y estoraque es cálido y ligeramente resinoso. Pulido, reconocible y fácil de llevar.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/ajmal-raindrops",
   "https://www.notino.co.uk/ajmal/raindrops-eau-de-parfum-for-women/",
   "https://www.parfumo.com/Perfumes/Ajmal/Raindrops_Eau_de_Parfum"
  ]
 },
 {
  "nombre": "Shaghaf Oud Elixir",
  "marca": "Swiss Arabian",
  "clave": "shaghaf oud elixir swiss arabian",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Praliné",
    "normalizado": "praline",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
   "oriental",
   "dulce",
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
  "resumen": "La receta de Shaghaf Oud, más densa y con un pellizco de pimienta rosa. La salvia airea el praliné y la rosa, y el fondo de oud con vainilla dura horas. De noche y con frío.",
  "fuentes": [
   "https://www.notino.co.uk/swiss-arabian/shaghaf-oud-elixir-eau-de-parfum-unisex/p-16274729/",
   "https://theperfumespot.com/shaghaf-oud-elixir-by-swiss-arabian-2-5-oz-edp-spray-for-unisex/",
   "https://www.tjhughes.co.uk/products/swiss-arabian-shaghaf-oud-elixir-eau-de-parfum-75ml"
  ]
 },
 {
  "nombre": "Shaghaf Oud Royale",
  "marca": "Swiss Arabian",
  "clave": "shaghaf oud royale swiss arabian",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "amaderado",
   "especiado",
   "aromatico",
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
  "resumen": "El Shaghaf seco: aquí no hay praliné ni rosa, sino lavanda y azafrán sobre oud con nuez moscada. El pachulí y el almizcle lo cierran limpio y sobrio. El más masculino y formal de la serie.",
  "fuentes": [
   "https://zaoud.it/products/swiss-arabian-shaghaf-oud-royale",
   "https://www.notino.fr/swiss-arabian/shaghaf-oud-royale-eau-de-parfum-mixte/",
   "https://www.tjhughes.co.uk/collections/fragrance/products/swiss-arabian-shaghaf-oud-royale-eau-de-parfum-75ml"
  ]
 },
 {
  "nombre": "Ana Al Awwal for Women",
  "marca": "Nusuk",
  "clave": "ana al awwal for women nusuk",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Melón",
    "normalizado": "melon",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Madera de guayabo",
    "normalizado": "madera de guayabo",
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
   "afrutado",
   "floral",
   "amaderado",
   "especiado"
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
  "resumen": "Fruta fresca y dulce que se va volviendo rosa especiada con azafrán. El fondo de maderas y oud es ligero y limpio, más moderno que tradicional. Alegre y con buena presencia.",
  "fuentes": [
   "https://www.perfume.com/nusuk/ana-al-awwal/women-perfume",
   "https://www.ecosmetics.com/product/ana-al-awwal-eau-de-parfum-2/"
  ]
 },
 {
  "nombre": "Ajwaa Roses",
  "marca": "Nusuk",
  "clave": "ajwaa roses nusuk",
  "concentracion": "EDP",
  "anio": null,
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
    "nombre": "Orquídea vainilla",
    "normalizado": "orquidea vainilla",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Loto",
    "normalizado": "loto",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
  "resumen": "Rosa fresca con lichi y el toque ácido del ruibarbo. La vainilla es apenas un velo y la madera de cachemira la deja suave sobre la piel. Bonito, limpio y muy de primavera.",
  "fuentes": [
   "https://www.bjutip.com/nusuk-ajwaa-roses-edp-w-100-ml",
   "https://www.justmylook.com/products/nusuk-ajwaa-roses-eau-de-parfum-100ml",
   "https://arabicparfums.com/en/products/ajwaa-roses-nusuk-100ml"
  ]
 },
 {
  "nombre": "Ajwaa Concentrated",
  "marca": "Nusuk",
  "clave": "ajwaa concentrated nusuk",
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
    "nombre": "Ruibarbo",
    "normalizado": "ruibarbo",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Avellana",
    "normalizado": "avellana",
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
   "afrutado",
   "floral",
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
  "resumen": "Pera y grosella negra con el filo del ruibarbo, sobre un corazón de tuberosa y azahar. La avellana del fondo le da un matiz tostado poco visto. Frutal pero con cuerpo.",
  "fuentes": [
   "https://www.justmylook.com/products/nusuk-ajwaa-concentrated-eau-de-parfum-100ml",
   "https://www.ecosmetics.com/product/ajwaa-concentrated-eau-de-parfum/"
  ]
 },
 {
  "nombre": "Pista Kunafa",
  "marca": "Risala",
  "clave": "pista kunafa risala",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Kunafa",
    "normalizado": "kunafa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Pistacho",
    "normalizado": "pistacho",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Café",
    "normalizado": "cafe",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Avellana",
    "normalizado": "avellana",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Pudin",
    "normalizado": "pudin",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Azúcar moreno",
    "normalizado": "azucar moreno",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 10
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
  "resumen": "El postre de moda convertido en perfume: masa crujiente, pistacho y praliné con un golpe de café. La avellana y el azúcar moreno lo hacen todavía más goloso. Solo para quien quiera oler a pastelería.",
  "fuentes": [
   "https://www.notino.co.uk/risala/pista-kunafa-eau-de-parfum-unisex/",
   "https://www.intenseoud.com/products/pista-kunafa-eau-de-parfum-spray-100ml-3-4-oz-by-risala-sweet-nutty-utterly-addictiv",
   "https://www.bjutip.com/store-catalog/risala-pista-kunafa-edp-u-100-ml",
   "https://www.target.com/p/risala-pista-kunafa-eau-de-parfum-for-everyone-n-a-3-4-oz/-/A-1006857621"
  ]
 },
 {
  "nombre": "Candelicious",
  "marca": "Risala",
  "clave": "candelicious risala",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Flor de nectarina",
    "normalizado": "flor de nectarina",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Crema de coco",
    "normalizado": "crema de coco",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Fresa",
    "normalizado": "fresa",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "gourmand",
   "afrutado",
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
  "resumen": "Chuchería de fresa y nube con una entrada fresca de manzana y limón. La crema de coco lo vuelve untuoso y la frambuesa lo mantiene afrutado hasta el final. Juguetón y muy dulce.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/risala/candelicious",
   "https://www.notino.fr/risala/candelicious-eau-de-parfum-pour-femme/",
   "https://filledwithbarakah.com/fi/products/candelicious-risala-eau-de-parfum-100ml-by-sterling-perfumes"
  ]
 },
 {
  "nombre": "Kefi Frappe",
  "marca": "Risala",
  "clave": "kefi frappe risala",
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
    "nombre": "Café",
    "normalizado": "cafe",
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
    "nombre": "Frutos secos",
    "normalizado": "frutos secos",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 7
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
  "resumen": "Café con caramelo y miel, más cercano al batido que al espresso. Los frutos secos le dan un punto tostado y la vainilla con sándalo lo deja cremoso. Reconfortante, para tardes de frío.",
  "fuentes": [
   "https://klinq.com/en/risala-kefi-frappe-edp.html",
   "https://www.intenseoud.com/products/kefi-frappe-eau-de-parfum-spray-100ml-3-4-oz-by-elite-risala-sweet-roasted-irresisti",
   "https://stylerule.com/products/elite-kefi-frappe"
  ]
 },
 {
  "nombre": "Sweet Like Candy",
  "marca": "Gulf Orchid",
  "clave": "sweet like candy gulf orchid",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Ron",
    "normalizado": "ron",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Crème brûlée",
    "normalizado": "creme brulee",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Azúcar moreno",
    "normalizado": "azucar moreno",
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
    "nombre": "Azúcar",
    "normalizado": "azucar",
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
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "oriental",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Más adulto de lo que sugiere el nombre: ron, crema quemada y vainilla con cuero de por medio. El pachulí y el oud oscurecen todo ese azúcar. Denso y nocturno, con poco basta.",
  "fuentes": [
   "https://www.notino.co.uk/gulf-orchid/sweet-like-candy-eau-de-parfum-unisex/",
   "https://www.notino.fr/gulf-orchid/sweet-like-candy-eau-de-parfum-mixte/",
   "https://scentverdict.com/perfume/gulf-orchid-sweet-like-candy-eau-de-parfum",
   "https://www.ferwer.com/product/19176"
  ]
 },
 {
  "nombre": "Baklava Bite",
  "marca": "Gulf Orchid",
  "clave": "baklava bite gulf orchid",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Pistacho",
    "normalizado": "pistacho",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Bizcocho",
    "normalizado": "bizcocho",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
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
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "afrutado",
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
  "resumen": "Miel y pistacho como en el dulce que le da nombre, con un bizcocho lácteo en el centro. El melocotón aligera el conjunto y las maderas lo sujetan al secar. Goloso y acogedor.",
  "fuentes": [
   "https://www.orientfragance.com/products/gulf-orchid-baklava-bite-100ml-eau-de-parfum-perfume-femenino",
   "https://www.notino.fr/gulf-orchid/baklava-bite-eau-de-parfum-mixte/",
   "https://scentverdict.com/perfume/gulf-orchid-baklava-bite-eau-de-parfum",
   "https://arabicparfums.com/en/products/baklava-bite-gulf-orchid"
  ]
 },
 {
  "nombre": "Candy Bite",
  "marca": "Gulf Orchid",
  "clave": "candy bite gulf orchid",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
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
    "nombre": "Algodón de azúcar",
    "normalizado": "algodon de azucar",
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
    "nombre": "Albaricoque",
    "normalizado": "albaricoque",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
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
  "resumen": "Nube de azúcar con pera y albaricoque, puro escaparate de golosinas. El jazmín apenas asoma y el sándalo pone el único freno. Juvenil, simpático y dulce de principio a fin.",
  "fuentes": [
   "https://fraganty.ai/perfume/candy-bite",
   "https://www.orientfragance.com/en/products/gulf-orchid-candy-bite-100ml-eau-de-parfum-perfume-femenino",
   "https://scentadvice.com/candy-bite-2025-gulf-orchid/"
  ]
 },
 {
  "nombre": "Crème Caramel",
  "marca": "Gulf Orchid",
  "clave": "creme caramel gulf orchid",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
   "citrico",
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
  "resumen": "Un flan servido con ralladura de cítricos. El pomelo y el limón refrescan la entrada y el caramelo gana terreno poco a poco sobre cedro y vainilla. El gourmand más ligero de la marca.",
  "fuentes": [
   "https://www.notino.co.uk/gulf-orchid/creme-caramel-eau-de-parfum-unisex/",
   "https://www.notino.co.uk/gulf-orchid/creme-caramel-eau-de-parfum-unisex/p-16379448/"
  ]
 },
 {
  "nombre": "Cotton Candy",
  "marca": "Gulf Orchid",
  "clave": "cotton candy gulf orchid",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Algodón de azúcar",
    "normalizado": "algodon de azucar",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Malvavisco",
    "normalizado": "malvavisco",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Leche",
    "normalizado": "leche",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Notas atalcadas",
    "normalizado": "notas atalcadas",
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
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "atalcado",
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
  "resumen": "Algodón de azúcar entre flores blancas, con más almizcle y talco que caramelo. La leche del fondo le da un tacto suave, casi de piel. Tierno y limpio dentro de lo dulce.",
  "fuentes": [
   "https://scentverdict.com/perfume/gulf-orchid-cotton-candy-eau-de-parfum",
   "https://emiratesoud.co.uk/products/cotton-candy-gulf-orchid",
   "https://www.parfumo.com/Perfumes/gulf-orchid/cotton-candy-eau-de-parfum"
  ]
 },
 {
  "nombre": "Pina Colada",
  "marca": "Gulf Orchid",
  "clave": "pina colada gulf orchid",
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
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "afrutado",
   "dulce",
   "almizclado",
   "fresco"
  ],
  "estaciones": [
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Piña y coco sin rodeos, con mandarina para darle chispa. Las flores quedan en segundo plano y el fondo es de almizcle y vainilla. Verano, playa y buen humor.",
  "fuentes": [
   "https://scentverdict.com/perfume/gulf-orchid-pina-colada-eau-de-parfum",
   "https://www.parfumo.com/Perfumes/gulf-orchid/pina-colada-eau-de-parfum"
  ]
 },
 {
  "nombre": "Toffee",
  "marca": "Gulf Orchid",
  "clave": "toffee gulf orchid",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Chocolate",
    "normalizado": "chocolate",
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
    "nombre": "Leche",
    "normalizado": "leche",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
  "resumen": "Caramelo de toffee con leche y un poco de chocolate, tal cual. La rosa aporta un contraste suave y el ámbar con vainilla lo alarga. Sencillo, cálido y muy goloso.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/gulf-orchid/toffee-eau-de-parfum",
   "https://zaoud.it/products/gulf-orchid-toffee"
  ]
 },
 {
  "nombre": "Nyla Suede",
  "marca": "Arabiyat Prestige",
  "clave": "nyla suede arabiyat prestige",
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
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
    "nombre": "Leche",
    "normalizado": "leche",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "gourmand",
   "dulce",
   "cuero",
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
  "resumen": "Ante suave bañado en coco, caramelo y leche. El ylang-ylang le da un aire solar y el cuero del fondo quita inocencia a tanta crema. Envolvente, de los que se huelen al pasar.",
  "fuentes": [
   "https://www.intenseoud.com/en-gb/products/arabiyat-prestige-nyla-suede-eau-de-parfum-spray-80ml-2-7-oz-by-arabiyat",
   "https://emiratesoud.co.uk/products/nyla-suede-arabiyat-prestige",
   "https://www.notino.fr/arabiyat-prestige/nyla-suede-eau-de-parfum-mixte/",
   "https://www.notino.pl/arabiyat-prestige/nyla-suede-woda-perfumowana-unisex/"
  ]
 },
 {
  "nombre": "Aariz",
  "marca": "Arabiyat Prestige",
  "clave": "aariz arabiyat prestige",
  "concentracion": "EDP",
  "anio": 2024,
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
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Notas herbales",
    "normalizado": "notas herbales",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Notas atalcadas",
    "normalizado": "notas atalcadas",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
    "nivel": "FONDO",
    "orden": 13
   },
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 14
   }
  ],
  "familias": [
   "atalcado",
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
  "resumen": "Pomelo y jengibre abren un perfume que pronto se vuelve suave y empolvado por el heliotropo. El fondo de maderas y almizcle es largo y muy pulido. Unisex de verdad y fácil de llevar.",
  "fuentes": [
   "https://www.bjutip.com/arabiyat-prestige-aariz-edp-u-100-ml",
   "https://www.nahdionline.com/en-sa/arabiyat-prestige-aariz-eau-de-parfum-unisex-100-ml/pdp/103953787",
   "https://www.ferwer.com/product/15704"
  ]
 },
 {
  "nombre": "Aariz Intense",
  "marca": "Arabiyat Prestige",
  "clave": "aariz intense arabiyat prestige",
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
    "nombre": "Hoja de higuera",
    "normalizado": "hoja de higuera",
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
    "nombre": "Notas lácteas",
    "normalizado": "notas lacteas",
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
   "calido-especiado",
   "amaderado",
   "dulce",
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
  "resumen": "Cardamomo y hoja de higuera sobre un cedro cremoso, casi lechoso. La haba tonka y la vainilla lo endulzan sin empalagar. Corto de notas, pero muy bien enfocado para el frío.",
  "fuentes": [
   "https://www.notino.co.uk/arabiyat-prestige/aariz-intense-eau-de-parfum-unisex/",
   "https://www.nahdionline.com/en-sa/arabiyat-prestige-aariz-intense-eau-de-parfum-unisex-100-ml/pdp/103953921",
   "https://www.fragrancehub.co.uk/products/aariz-intense-100ml-edp-by-arabiyat-prestige",
   "https://scentverdict.com/perfume/arabiyat-prestige-aariz-intense-eau-de-parfum"
  ]
 },
 {
  "nombre": "Lutfah First Love",
  "marca": "Arabiyat Prestige",
  "clave": "lutfah first love arabiyat prestige",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Heliotropo",
    "normalizado": "heliotropo",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "afrutado",
   "gourmand",
   "floral",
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
  "resumen": "Melocotón cremoso con flores y un fondo de vainilla y caramelo. El ciprés y el limón le dan algo de aire al principio, antes de que se imponga la parte láctea. Dulce, femenino y persistente.",
  "fuentes": [
   "https://arabicparfums.com/en/collections/arabiyat/products/lutfah-first-love-arabiyat-prestige",
   "https://www.parfumo.com/Perfumes/arabiyat-prestige/first-love",
   "https://www.orientfragance.com/en/products/arabiyat-prestige-lutfah-first-love-80ml-eau-de-parfum-perfume-unisex"
  ]
 },
 {
  "nombre": "Laathani",
  "marca": "Ahmed Al Maghribi",
  "clave": "laathani ahmed al maghribi",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Notas frescas",
    "normalizado": "notas frescas",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Frutas confitadas",
    "normalizado": "frutas confitadas",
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
    "nombre": "Oud",
    "normalizado": "oud",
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
    "nombre": "Bakhoor",
    "normalizado": "bakhoor",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Ámbar blanco",
    "normalizado": "ambar blanco",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "amaderado",
   "cuero",
   "especiado",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oud ahumado con una entrada inesperada de fruta confitada y pimienta rosa. El romero lo afila y el cuero con bakhoor le da ese aire de casa árabe. Uno de los más queridos de la marca, y con motivo.",
  "fuentes": [
   "https://www.fridaycharm.com/collections/bestsellers/products/ahmed-al-maghribi-laathani-eau-de-parfum-for-unisex",
   "https://www.centrepointstores.com/ae/en/buy-ahmed-al-maghribi-lathani-eau-de-parfum-80-ml/p/167371322",
   "https://arabicparfums.com/en/collections/top-ventas/products/laathani-ahmed-al-maghribi"
  ]
 },
 {
  "nombre": "Ignite Oud",
  "marca": "Ahmed Al Maghribi",
  "clave": "ignite oud ahmed al maghribi",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
   "cuero",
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
  "resumen": "Cuero y geranio desde el primer segundo, con un carácter seco y algo fiero. El pachulí y el cedro lo mantienen oscuro y el ámbar del fondo lo templa. Para quien ya se mueve a gusto entre maderas.",
  "fuentes": [
   "https://arabicparfums.com/en/collections/frascos-premium/products/ignite-oud-ahmed-al-maghribi",
   "https://www.notino.co.uk/ahmed-al-maghribi/ignite-oud-eau-de-parfum-unisex/",
   "https://www.nahdionline.com/en-sa/ahmed-al-maghribi-perfumes-ignite-oud-60-ml/pdp/103297775",
   "https://whatscent.app/perfume/ignite-oud"
  ]
 },
 {
  "nombre": "Noble",
  "marca": "Orientica",
  "clave": "noble orientica",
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
    "nombre": "Pera",
    "normalizado": "pera",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Bálsamo de Perú",
    "normalizado": "balsamo de peru",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
   "afrutado",
   "floral",
   "resinoso",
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
  "resumen": "Pera y mandarina con el cosquilleo del jengibre, en la vena afrutada que mejor se le da a la casa. Las flores son luminosas y el bálsamo de Perú le pone un final cálido. Vistoso sin ser empalagoso.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Orientica/noble",
   "https://www.notino.co.uk/orientica/royal-collection-noble-eau-de-parfum-unisex/",
   "https://www.ecosmetics.com/product/royal-collection-noble-eau-de-parfum/?sku=51076180"
  ]
 },
 {
  "nombre": "Amber Noir",
  "marca": "Orientica",
  "clave": "amber noir orientica",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Elemí",
    "normalizado": "elemi",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Higo",
    "normalizado": "higo",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Zanahoria",
    "normalizado": "zanahoria",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "amaderado",
   "resinoso",
   "almizclado",
   "verde"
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
  "resumen": "Mucho menos ámbar y mucho más madera de lo que anuncia la etiqueta. El elemí y la zanahoria dan una salida terrosa y original, con el higo endulzando. Seco, limpio y poco visto en la marca.",
  "fuentes": [
   "https://www.notino.co.uk/orientica/amber-noir-eau-de-parfum-unisex/",
   "https://www.ecosmetics.com/product/amber-noir-eau-de-parfum-3/?sku=51073503"
  ]
 },
 {
  "nombre": "Kalemat Amber",
  "marca": "Arabian Oud",
  "clave": "kalemat amber arabian oud",
  "concentracion": "ACEITE",
  "anio": null,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Mirra",
    "normalizado": "mirra",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "ambar",
   "resinoso",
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
  "resumen": "Aceite de ámbar espeso y dorado, con azafrán en la entrada y mirra en el centro. El cedro y el vetiver lo secan lo justo. Potente y lujoso: una gota da para todo el día.",
  "fuentes": [
   "https://kafkaesqueblog.com/2015/03/23/arabian-oud-kalemat-amber-molten-magnificence/",
   "https://www.parfumo.com/Perfumes/Arabian_Oud/Kalemat__Amber"
  ]
 },
 {
  "nombre": "Nocturno",
  "marca": "Rayhaan",
  "clave": "nocturno rayhaan",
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "aromatico",
   "fresco-especiado",
   "amaderado",
   "fougere"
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
  "resumen": "Fougère moderno con menta y pimienta en la salida y lavanda en el centro. El fondo de maderas ambaradas es seco y proyecta bien. Masculino, limpio y todoterreno pese a su nombre.",
  "fuentes": [
   "https://www.justmylook.com/products/rayhaan-nocturno-pour-homme-eau-de-parfum-100ml",
   "https://klinq.com/en/rayhaan-nocturno-pour-homme-edp.html",
   "https://emiratesoud.co.uk/products/rayhaan-nocturno"
  ]
 },
 {
  "nombre": "Ocean Rush",
  "marca": "Rayhaan",
  "clave": "ocean rush rayhaan",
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
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Lentisco",
    "normalizado": "lentisco",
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
    "nombre": "Ciprés",
    "normalizado": "cipres",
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
  "resumen": "Mar y monte bajo mediterráneo: cítricos salinos con romero, lentisco y ciprés. El fondo mineral y de almizcle lo mantiene limpio. Ideal para el calor y para ir a trabajar.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/rayhaan/ocean-rush",
   "https://www.justmylook.com/products/rayhaan-ocean-rush-eau-de-parfum-100ml",
   "https://vperfumes.com/ae-en/product/rayhaan-ocean-rush-edp-for-men-100ml"
  ]
 },
 {
  "nombre": "Imperia",
  "marca": "Rayhaan",
  "clave": "imperia rayhaan",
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
    "nombre": "Manzana",
    "normalizado": "manzana",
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
    "nombre": "Elemí",
    "normalizado": "elemi",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "chipre",
   "amaderado",
   "aromatico",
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
  "resumen": "Manzana y menta frescas sobre una base de musgo, cedro y pachulí. El elemí le da un toque resinoso que lo separa del montón. Masculino, arreglado y con aire de traje.",
  "fuentes": [
   "https://www.justmylook.com/products/rayhaan-imperia-eau-de-parfum-100ml",
   "https://www.notino.co.uk/rayhaan/imperia-eau-de-parfum-for-men/",
   "https://arabicparfums.com/en/collections/top-ventas/products/imperia-rayhaan"
  ]
 },
 {
  "nombre": "Imperial Rouge",
  "marca": "Riiffs",
  "clave": "imperial rouge riiffs",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Rosa con vainilla y grosella negra, un trío femenino que siempre funciona. El pachulí le da algo de peso y el ámbar lo deja cálido. Directo, coqueto y para lucir de noche.",
  "fuentes": [
   "https://www.fragrancex.com/products/riiffs/riiffs-imperial-rouge-perfume",
   "https://tirabeauty.com/product/riiffs-imperial-rouge-eau-de-parfum-100ml-dfcptb3f0ajb",
   "https://www.bjutip.com/riiffs/riiffs-imperial-rouge-edp-w-100-ml"
  ]
 },
 {
  "nombre": "Full",
  "marca": "Al Rehab",
  "clave": "full al rehab",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 3
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 4
   }
  ],
  "familias": [
   "ambar",
   "especiado",
   "floral",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Azafrán y ámbar con jazmín y rosa, en una fórmula corta y muy reconocible. El oud apenas se nota y todo gira en torno a un dulzor luminoso. Barato y con una proyección sorprendente.",
  "fuentes": [
   "https://www.intenseoud.com/en-gb/products/full-edp-50ml-1-7-oz-by-al-rehab",
   "https://www.desertcart.lk/products/509624050-full-eau-de-perfume-perfume-spray-50-ml-1-65"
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
