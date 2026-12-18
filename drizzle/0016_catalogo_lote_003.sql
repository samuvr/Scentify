-- Catalogo precargado: lote-003 (44 fichas).
-- Generado con `npm run catalogo -- lote-003` a partir de datos/catalogo/lote-003.json.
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
  "nombre": "Pour Homme Oud Noir",
  "marca": "Versace",
  "clave": "pour homme oud noir versace",
  "concentracion": "EDP",
  "anio": 2013,
  "notas": [
   {
    "nombre": "Naranja amarga",
    "normalizado": "naranja amarga",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Olíbano",
    "normalizado": "olibano",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "amaderado",
   "oriental",
   "especiado",
   "cuero"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un oud oscuro que arranca con un destello de naranja amarga y pimienta antes de hundirse en especias cálidas e incienso. El fondo de oud, pachulí y cuero le da un aire seco y sombrío, pensado para noches frías.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/versace-pour-homme-oud-noir/composition",
   "https://www.jomashop.com/versace-perfume-vonmes34.html"
  ]
 },
 {
  "nombre": "Spicebomb",
  "marca": "Viktor&Rolf",
  "clave": "spicebomb viktor&rolf",
  "concentracion": "EDT",
  "anio": 2012,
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Pimentón",
    "normalizado": "pimenton",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "calido-especiado",
   "tabaco",
   "cuero",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Una explosión de especias calientes sobre un breve chispazo cítrico. La canela, el azafrán y el pimentón desembocan en un fondo de tabaco y cuero que lo hace denso y envolvente, ideal para el frío.",
  "fuentes": [
   "https://www.osmoz.com/perfumes/viktor-rolf/2657/spicebomb",
   "https://www.decantx.com/products/viktor-rolf-spicebomb-eau-de-toilette-for-men",
   "https://bestthingsinbeauty.blogspot.com/2012/03/viktor-rolf-spicebomb-eau-de-toilette.html"
  ]
 },
 {
  "nombre": "Spicebomb Infrared",
  "marca": "Viktor&Rolf",
  "clave": "spicebomb infrared viktor&rolf",
  "concentracion": "EDT",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Pimiento rojo",
    "normalizado": "pimiento rojo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
   "tabaco",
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
  "resumen": "Versión más ardiente y frutal de Spicebomb: los frutos rojos y el azafrán abren paso a un corazón de canela y pimiento picante. El tabaco y el benjuí le dejan una estela dulce y cálida.",
  "fuentes": [
   "https://theperfumespot.com/spicebomb-infrared-by-viktor-rolf-3-04-oz-edt-spray-for-men/",
   "https://perfumeparadise.com/products/viktor-rolf-spicebomb-infrared-3-04",
   "https://www.selfridges.com/US/en/product/viktor-rolf-spicebomb-infrared-eau-de-toilette_R03766368/"
  ]
 },
 {
  "nombre": "Spicebomb Night Vision",
  "marca": "Viktor&Rolf",
  "clave": "spicebomb night vision viktor&rolf",
  "concentracion": "EDT",
  "anio": 2019,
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Chile",
    "normalizado": "chile",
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
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 9
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "fresco-especiado",
   "aromatico",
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
  "resumen": "Abre fresco y jugoso, con manzana verde, cítricos y cardamomo, antes de pasar a un corazón de especias secas. La almendra tostada y el haba tonka redondean un fondo suave y algo goloso.",
  "fuentes": [
   "https://basenotes.com/fragrances/spicebomb-night-vision-eau-de-toilette-by-viktor-rolf.26157944",
   "https://decantboutique.com/product/viktor-rolf-spicebomb-night-vision-edt/",
   "https://www.fragrancex.com/products/viktor-and-rolf/spicebomb-night-vision-cologne"
  ]
 },
 {
  "nombre": "Born in Roma Uomo Intense",
  "marca": "Valentino",
  "clave": "born in roma uomo intense valentino",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "dulce",
   "aromatico",
   "amaderado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Una composición sencilla y muy legible: vainilla cremosa unida a lavanda, con un fondo de vetiver ahumado que la seca. Resulta cálida y envolvente, más de meses fríos que de calor.",
  "fuentes": [
   "https://www.valentino-beauty.us/fragrances/fragrances-men/born-in-roma-uomo-intense/born-in-roma-uomo-eau-de-parfum-inte",
   "https://www.ulta.com/p/uomo-born-in-roma-intense-eau-de-parfum-pimprod2037333?sku=2607782"
  ]
 },
 {
  "nombre": "Born in Roma Uomo Coral Fantasy",
  "marca": "Valentino",
  "clave": "born in roma uomo coral fantasy valentino",
  "concentracion": "EDT",
  "anio": 2022,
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
   }
  ],
  "familias": [
   "afrutado",
   "aromatico",
   "amaderado",
   "tabaco"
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
  "resumen": "La manzana roja marca la salida, con un toque de cardamomo y bergamota. Debajo, un corazón aromático de geranio y lavanda se asienta sobre hoja de tabaco y vetiver, dando un conjunto frutal pero con cuerpo.",
  "fuentes": [
   "https://www.jomashop.com/valentino-mens-uomo-born-in-roma-coral-fantasy-edt-spray-3-4-oz-fragrances-3614273672412.html",
   "https://www.decantx.com/products/valentino-uomo-born-in-roma-coral-fantasy-eau-de-toilette-for-men",
   "https://www.ulta.com/p/uomo-born-in-roma-coral-fantasy-eau-de-toilette-pimprod2032199?sku=2595268"
  ]
 },
 {
  "nombre": "Uomo",
  "marca": "Valentino",
  "clave": "uomo valentino",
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
    "nombre": "Mirto",
    "normalizado": "mirto",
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
    "nombre": "Gianduja",
    "normalizado": "gianduja",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "gourmand",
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
  "resumen": "Un gourmand masculino y elegante, con café tostado y crema de avellana y chocolate en el centro. La bergamota lo aligera al principio y el cuero con cedro le da un final pulido.",
  "fuentes": [
   "https://www.sugapash.com.au/products/valentino-uomo-eau-de-toilette-spray-100ml",
   "https://perfumeheadquarters.com/products/valentino-uomo-eau-de-toilette-fragrance-mens",
   "https://nstperfume.com/2014/03/12/valentino-uomo-fragrance-review/"
  ]
 },
 {
  "nombre": "Uomo Intense",
  "marca": "Valentino",
  "clave": "uomo intense valentino",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "dulce",
   "atalcado",
   "cuero",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Iris empolvado y haba tonka forman un corazón suave y almendrado. La vainilla y el cuero del fondo lo vuelven cálido y sensual, con una salida breve de mandarina y salvia.",
  "fuentes": [
   "https://valenciaperfumes.com/products/uomo-intense-by-valentino",
   "https://perfumeloftstore.com/products/valentino-uomo-intense-eau-de-parfum-spray",
   "https://www.parfumo.com/Perfumes/Valentino/valentino-uomo-intense-2016"
  ]
 },
 {
  "nombre": "Luna Rossa Carbon",
  "marca": "Prada",
  "clave": "luna rossa carbon prada",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Notas metálicas",
    "normalizado": "notas metalicas",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "aromatico",
   "fougere",
   "fresco",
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
  "resumen": "Una fougère moderna de aire limpio y algo metálico, con lavanda en primer plano. El ambroxán y el pachulí del fondo le dan una estela mineral y seca muy versátil.",
  "fuentes": [
   "https://basenotes.com/fragrances/luna-rossa-carbon-by-prada.26151965",
   "https://www.boots.com/prada-luna-rossa-carbon-eau-de-toilette-50ml-10228721",
   "https://www.decantx.com/products/prada-luna-rossa-carbon-eau-de-toilette-for-men"
  ]
 },
 {
  "nombre": "Luna Rossa Black",
  "marca": "Prada",
  "clave": "luna rossa black prada",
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
    "nombre": "Angélica",
    "normalizado": "angelica",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
   "ambar",
   "amaderado",
   "almizclado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un ámbar amaderado de piel, suave y discreto. La bergamota y la angélica dan paso a pachulí y cumarina, que terminan en un fondo cálido y almizclado muy próximo al cuerpo.",
  "fuentes": [
   "https://www.prada-beauty.com/fragrance/luna-rossa/luna-rossa-black-eau-de-parfum/MPL01369.html",
   "https://www.fragrancenet.com/cologne/prada/prada-luna-rossa-black/eau-de-parfum"
  ]
 },
 {
  "nombre": "Luna Rossa Ocean",
  "marca": "Prada",
  "clave": "luna rossa ocean prada",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Artemisa",
    "normalizado": "artemisa",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
   }
  ],
  "familias": [
   "aromatico",
   "fresco",
   "atalcado",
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
  "resumen": "Fresco y luminoso, con bergamota y artemisa en la salida. El corazón de lavanda e iris, con un roce de gamuza, le da un acabado limpio y elegante sobre vetiver y almizcle.",
  "fuentes": [
   "https://www.prada.com/us/en/p/luna-rossa-ocean-edt-100-ml/2A1156_2D00_F0Z99_P_ML100",
   "https://www.decantx.com/products/prada-luna-rossa-ocean-eau-de-toilette-for-men",
   "https://fragrancemarket.com/products/prada-luna-rossa-ocean-eau-de-toilette-for-men"
  ]
 },
 {
  "nombre": "L'Homme",
  "marca": "Prada",
  "clave": "l'homme prada",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Neroli",
    "normalizado": "neroli",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
   }
  ],
  "familias": [
   "atalcado",
   "floral",
   "ambar",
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
  "resumen": "Un iris limpio, como de jabón fino y camisa recién planchada. El neroli y la pimienta lo abren con luz y el cedro con pachulí le dan una base sobria y muy llevable.",
  "fuentes": [
   "https://www.prada-beauty.com/fragrance/lhomme-prada/lhomme-prada-eau-de-toilette/MPL01352.html",
   "https://www.sweetcare.com/us/prada-lhomme-prada-eau-toilette-p-013250pa?st=02&country=il",
   "https://www.decantx.com/products/prada-lhomme-eau-de-toilette-for-men"
  ]
 },
 {
  "nombre": "Paradigme",
  "marca": "Prada",
  "clave": "paradigme prada",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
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
    "nombre": "Bálsamo de Perú",
    "normalizado": "balsamo de peru",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "ambar",
   "amaderado",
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
  "resumen": "Construido como una pirámide invertida, pone el peso en un fondo ambarado de bálsamo, benjuí y madera de gaiac. El geranio verde y rosado del corazón y la bergamota almizclada le aportan frescor.",
  "fuentes": [
   "https://www.prada-beauty.com/fragrance/paradigme/paradigme-eau-de-parfum/MPL01826.html",
   "https://fragrancemarket.com/products/paradigme-eau-de-parfum",
   "https://basenotes.com/fragrances/paradigme-by-prada.26283816"
  ]
 },
 {
  "nombre": "Bad Boy",
  "marca": "Carolina Herrera",
  "clave": "bad boy carolina herrera",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Pimienta blanca",
    "normalizado": "pimienta blanca",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "calido-especiado",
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
  "resumen": "Contraste entre pimientas chispeantes y un fondo dulce de cacao y haba tonka. El cedro y la salvia hacen de puente y el resultado es cálido y seductor.",
  "fuentes": [
   "https://www.carolinaherrera.com/us/en/editorial/fragrances-bad-boy",
   "https://www.lookfantastic.com/p/carolina-herrera-bad-boy-eau-de-toilette-100ml/12449369/"
  ]
 },
 {
  "nombre": "Bad Boy Cobalt",
  "marca": "Carolina Herrera",
  "clave": "bad boy cobalt carolina herrera",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Trufa",
    "normalizado": "trufa",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
   "aromatico",
   "amaderado",
   "mineral",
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
  "resumen": "Más fresco que el Bad Boy original: lavanda y pimienta rosa abren con energía y la ciruela negra pone un matiz frutal. El fondo de trufa y vetiver le da un tono terroso y mineral.",
  "fuentes": [
   "https://www.carolinaherrera.com/ww/en/editorial/fragrance-bad-boy-cobalt",
   "https://www.carolinaherrera.com/us/en/p-fragrance/badboy-cobalt",
   "https://www.nordstrom.com/s/bad-boy-cobalt-eau-de-parfum-electrique/6928708"
  ]
 },
 {
  "nombre": "212 VIP Men",
  "marca": "Carolina Herrera",
  "clave": "212 vip men carolina herrera",
  "concentracion": "EDT",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Fruta de la pasión",
    "normalizado": "fruta de la pasion",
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Vodka",
    "normalizado": "vodka",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Ginebra",
    "normalizado": "ginebra",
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
    "nombre": "Especias",
    "normalizado": "especias",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "fresco-especiado",
   "afrutado",
   "ambar",
   "amaderado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Pensado para salir de fiesta: fruta de la pasión, lima y jengibre con un acorde de cóctel helado de vodka y menta. Termina en un fondo ambarado y algo cuero.",
  "fuentes": [
   "https://vipfragrances.net/products/212-vip-men-by-carolina-herrera",
   "https://www.perfumeplusoutlet.com/products/212-vip-for-men-by-carolina-herrera-eau-de-toilette-spray-3-4-oz",
   "https://www.decantx.com/products/carolina-herrera-212-vip-men-eau-de-toilette-for-men"
  ]
 },
 {
  "nombre": "212 Men",
  "marca": "Carolina Herrera",
  "clave": "212 men carolina herrera",
  "concentracion": "EDT",
  "anio": 1999,
  "notas": [
   {
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Especias",
    "normalizado": "especias",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Pimienta verde",
    "normalizado": "pimienta verde",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
    "nivel": "CORAZON",
    "orden": 8
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 14
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "aromatico",
   "verde",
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
  "resumen": "Fresco, verde y urbano, con cítricos y lavanda en la salida y un corazón de jengibre y flores ligeras. Se asienta en un fondo limpio de almizcle y maderas.",
  "fuentes": [
   "http://www.theperfumegirl.com/perfumes/fragrances/carolina-herrera/212-men-carolina-herrera/",
   "https://www.osmoz.com/perfumes/carolina-herrera/1602/212-men",
   "https://basenotes.net/ID26120021.html"
  ]
 },
 {
  "nombre": "CH Men",
  "marca": "Carolina Herrera",
  "clave": "ch men carolina herrera",
  "concentracion": "EDT",
  "anio": 2009,
  "notas": [
   {
    "nombre": "Hierba",
    "normalizado": "hierba",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Violeta",
    "normalizado": "violeta",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Azúcar",
    "normalizado": "azucar",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Cuero de gamuza",
    "normalizado": "cuero de gamuza",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 12
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 15
   }
  ],
  "familias": [
   "cuero",
   "amaderado",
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
  "resumen": "Empieza con hierba fresca y cítricos y gira hacia especias como el azafrán y la nuez moscada. El fondo, de cuero azucarado, gamuza y vainilla, es su seña de identidad.",
  "fuentes": [
   "https://www.sabina.com/en/mens-perfumes/77-ch-men-carolina-herrera.html",
   "https://www.decantx.com/products/carolina-herrera-ch-men-eau-de-toilette-for-men",
   "https://www.perfumesclub.co.uk/en/carolina-herrera/ch-men-eau-de-toilette-spray/p_5091/"
  ]
 },
 {
  "nombre": "CH Men Privé",
  "marca": "Carolina Herrera",
  "clave": "ch men prive carolina herrera",
  "concentracion": "EDT",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Whisky",
    "normalizado": "whisky",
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
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Tomillo",
    "normalizado": "tomillo",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "cuero",
   "aromatico",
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
  "resumen": "Un cuero con aire de club: pomelo y un toque de whisky al inicio, hierbas aromáticas en el corazón. El benjuí y el haba tonka suavizan el cuero del fondo con un matiz dulce.",
  "fuentes": [
   "https://www.decantx.com/products/carolina-herrera-ch-men-prive-eau-de-toilette-for-men",
   "https://www.maxaroma.com/fragrance/men/carolina-herrera-ch-men-prive-for-men/pid/14717/3",
   "https://bestmenscolognes.com/ch-men-prive-herrera-review/"
  ]
 },
 {
  "nombre": "Boss Bottled",
  "marca": "Hugo Boss",
  "clave": "boss bottled hugo boss",
  "concentracion": "EDT",
  "anio": 1998,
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
    "nombre": "Ciruela",
    "normalizado": "ciruela",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Madera de olivo",
    "normalizado": "madera de olivo",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "calido-especiado",
   "amaderado",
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
  "resumen": "Un clásico de manzana y canela, fácil de llevar a diario. Tras la salida frutal, el geranio y el clavo dan paso a un fondo amaderado y ligeramente avainillado.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/boss-bottled/composition",
   "https://basenotes.com/fragrances/boss-bottled-by-hugo-boss.26120240",
   "https://www.decantx.com/products/hugo-boss-bottled-eau-de-toilette-for-men"
  ]
 },
 {
  "nombre": "Boss Bottled",
  "marca": "Hugo Boss",
  "clave": "boss bottled hugo boss",
  "concentracion": "PARFUM",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 4
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "amaderado",
   "cuero",
   "atalcado"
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
  "resumen": "Más seco y sobrio que el Bottled clásico, sin la manzana dulce. Mandarina e incienso abren paso a un corazón de iris y raíz de higo, y el cedro con cuero vegetal cierra con elegancia.",
  "fuentes": [
   "https://www.macys.com/shop/product/hugo-boss-mens-boss-bottled-parfum-fragrance-collection?ID=14543283",
   "https://www.olfastory.com/en/perfume/boss-bottled-parfum-dhugo-boss",
   "https://www.parfumo.com/Perfumes/Hugo_Boss/boss-bottled-parfum"
  ]
 },
 {
  "nombre": "Boss Bottled Elixir",
  "marca": "Hugo Boss",
  "clave": "boss bottled elixir hugo boss",
  "concentracion": "PARFUM",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "amaderado",
   "resinoso",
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
  "resumen": "Un amaderado intenso y resinoso, con incienso y cardamomo desde el primer momento. El vetiver y el pachulí le dan profundidad terrosa y el cedro con labdanum una estela larga y oscura.",
  "fuentes": [
   "https://www.sephora.fr/p/boss-bottled-elixir---parfum-intense-P1000202443.html",
   "https://www.belk.com/p/hugo-boss-bottled-elixir-parfum-intense-for-men/590003999350181568.html",
   "https://www.dillards.com/p/hugo-boss-boss-bottled-elixir-parfum-intense-for-him/517287822"
  ]
 },
 {
  "nombre": "Boss Bottled Infinite",
  "marca": "Hugo Boss",
  "clave": "boss bottled infinite hugo boss",
  "concentracion": "EDP",
  "anio": 2019,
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Madera de olivo",
    "normalizado": "madera de olivo",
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
   "aromatico",
   "afrutado",
   "amaderado",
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
  "resumen": "Recupera la manzana y la canela de la línea Bottled, pero con un giro más aromático de lavanda y romero. Las maderas de olivo y sándalo le dan un fondo cálido y cómodo.",
  "fuentes": [
   "https://escentual.com/products/hugo-boss-boss-bottled-infinite-eau-de-parfum-spray",
   "https://www.jomashop.com/hugo-boss-men-s-boss-bottled-infinite-eau-de-parfum-3614228220897.html",
   "https://www.theperfumeshop.com/hugo-boss/boss-bottled-infinite/eau-de-parfum-spray/p/75120EDPJU?varSel=1229207"
  ]
 },
 {
  "nombre": "The Scent",
  "marca": "Hugo Boss",
  "clave": "the scent hugo boss",
  "concentracion": "EDT",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Maninka",
    "normalizado": "maninka",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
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
   "calido-especiado",
   "cuero",
   "afrutado",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "El jengibre picante abre paso a la fruta maninka, de matiz exótico entre ron y fruta de la pasión. Un cuero suave y cálido cierra este perfume claramente nocturno.",
  "fuentes": [
   "https://www.hugoboss.com/us/boss-the-scent-eau-de-toilette-100-ml-%E2%80%93-3.4-fl-oz/hbna58228609_999.html",
   "https://www.nordstrom.com/s/the-scent-eau-de-toilette/4127430",
   "https://www.amazon.co.uk/Hugo-Boss-Scent-Eau-Toilette/dp/B012NOWOAO"
  ]
 },
 {
  "nombre": "Hugo Man",
  "marca": "Hugo Boss",
  "clave": "hugo man hugo boss",
  "concentracion": "EDT",
  "anio": 1995,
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
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Clavel",
    "normalizado": "clavel",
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
    "nombre": "Abeto",
    "normalizado": "abeto",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "verde",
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
  "resumen": "Manzana verde crujiente y hierbas aromáticas para un frescor muy noventero. El bálsamo de abeto le pone un fondo resinoso y algo ahumado que lo distingue.",
  "fuentes": [
   "https://www.hugoboss.com/us/hugo-man-eau-de-toilette-125-ml/hbna58097774_999.html",
   "https://perfumecity.com/products/hugo-cologne-by-hugo-boss",
   "https://www.caretobeauty.com/us/hugo-boss-hugo-man-eau-de-toilette-75ml/"
  ]
 },
 {
  "nombre": "Boss Bottled Night",
  "marca": "Hugo Boss",
  "clave": "boss bottled night hugo boss",
  "concentracion": "EDT",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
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
    "nombre": "Louro amarelo",
    "normalizado": "louro amarelo",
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
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
   "almizclado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un amaderado suave y discreto, con lavanda y hojas de abedul al principio. La violeta y el cardamomo aportan un matiz floral y especiado antes de un fondo cremoso de maderas y almizcle.",
  "fuentes": [
   "https://www.fragranceoutlet.com/products/hugo-boss-bottled-night-mens-eau-de-toilette-spray",
   "https://www.caretobeauty.com/us/hugo-boss-boss-bottled-night-eau-de-toilette-50ml/",
   "https://shop.frankfurt-airport.com/en-US/product/boss-bottled-night-eau-de-toilette-200-ml_107381e0186d7f9c"
  ]
 },
 {
  "nombre": "Light Blue pour Homme",
  "marca": "Dolce&Gabbana",
  "clave": "light blue pour homme dolce&gabbana",
  "concentracion": "EDT",
  "anio": 2007,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Romero",
    "normalizado": "romero",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Pimienta de Sichuan",
    "normalizado": "pimienta de sichuan",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
   "citrico",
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
  "resumen": "Un cítrico mediterráneo muy luminoso, con mandarina y pomelo helado. El romero y la pimienta de Sichuan le dan chispa y el fondo de almizcle e incienso lo mantiene limpio.",
  "fuentes": [
   "https://basenotes.com/fragrances/light-blue-pour-homme-by-dolce-gabbana.26126902",
   "https://southbeachperfumes.com/blogs/the-fragrance-encyclopedia-by-south-beach-perfumes/light-blue-pour-homme-by-dolce-g"
  ]
 },
 {
  "nombre": "Light Blue Eau Intense pour Homme",
  "marca": "Dolce&Gabbana",
  "clave": "light blue eau intense pour homme dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2017,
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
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
   "marino",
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
  "resumen": "Más salino y persistente que el original: cítricos jugosos sobre un acorde de agua de mar y enebro. Las maderas ambaradas y el almizcle le dan un fondo limpio y duradero.",
  "fuentes": [
   "https://perfumania.com/products/light-blue-eau-intense-by-dolce-and-gabbana-for-men-eau-de-parfum-spray",
   "https://www.decantx.com/products/dolce-gabbana-light-blue-eau-intense-pour-homme-eau-de-parfum-for-men"
  ]
 },
 {
  "nombre": "The One for Men",
  "marca": "Dolce&Gabbana",
  "clave": "the one for men dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
   "tabaco",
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
  "resumen": "Versión más densa del The One clásico, con especias suaves y azahar en el corazón. El tabaco y el ámbar del fondo le dan un carácter cálido y elegante para la noche.",
  "fuentes": [
   "https://www.jomashop.com/dolce-and-gabbana-perfume-thomes34-a.html",
   "https://basenotes.com/fragrances/the-one-for-men-eau-de-parfum-by-dolce-gabbana.26147634",
   "https://www.decantx.com/products/dolce-gabbana-the-one-for-men-eau-de-parfum-for-men"
  ]
 },
 {
  "nombre": "The One for Men",
  "marca": "Dolce&Gabbana",
  "clave": "the one for men dolce&gabbana",
  "concentracion": "EDT",
  "anio": 2008,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "tabaco",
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
  "resumen": "Un especiado oriental de tabaco refinado, con salida de pomelo y hierbas. El cardamomo y el jengibre lo calientan y el fondo ambarado y amaderado lo hace suave y pulido.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Dolce_Gabbana/The_One_for_Men",
   "https://basenotes.com/fragrances/the-one-for-men-by-dolce-gabbana.26122674",
   "https://www.fragrancenet.com/cologne/dolce-and-gabbana/the-one/edt"
  ]
 },
 {
  "nombre": "K by Dolce&Gabbana",
  "marca": "Dolce&Gabbana",
  "clave": "k by dolce&gabbana dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Naranja sanguina",
    "normalizado": "naranja sanguina",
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
    "nombre": "Enebro",
    "normalizado": "enebro",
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
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Higo",
    "normalizado": "higo",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Nagarmotha",
    "normalizado": "nagarmotha",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "aromatico",
   "citrico",
   "amaderado",
   "especiado"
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
  "resumen": "Cítricos sicilianos y enebro en la salida, con un corazón aromático de lavanda, salvia y leche de higo. El fondo de cedro, vetiver y pachulí lo vuelve más profundo y amaderado.",
  "fuentes": [
   "https://www.perfumerflavorist.com/fragrance/fine-fragrance/news/21874144/dolce-gabbana-launches-k-by-dolce-gabbana-eau-d",
   "https://escentual.com/blogs/editorial/dolce-gabbana-k-eau-de-parfum-review",
   "https://www.johnlewis.com/dolce-gabbana-k-by-dolce-gabbana-eau-de-parfum/p5089217"
  ]
 },
 {
  "nombre": "The One Mysterious Night",
  "marca": "Dolce&Gabbana",
  "clave": "the one mysterious night dolce&gabbana",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Azafrán",
    "normalizado": "azafran",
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
    "nombre": "Rosa",
    "normalizado": "rosa",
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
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
    "nombre": "Maderas preciosas",
    "normalizado": "maderas preciosas",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "oriental",
   "ambar",
   "amaderado",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Un oriental oscuro de azafrán, rosa y oud, lejos del tono tabaco del The One. El ámbar, el labdanum y el haba tonka le dan un fondo resinoso y cálido para ocasiones especiales.",
  "fuentes": [
   "https://www.decanthouse.com/dolce-gabbana-the-one-mysterious-night-samples",
   "https://www.maxaroma.com/fragrance/men/dolce-gabbana-the-one-mysterious-night/pid/26742/3",
   "https://decantboutique.com/product/dolce-gabbana-the-one-mysterious-night-edp/"
  ]
 },
 {
  "nombre": "Gentleman",
  "marca": "Givenchy",
  "clave": "gentleman givenchy",
  "concentracion": "EDP",
  "anio": 2018,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Bálsamo de Tolú",
    "normalizado": "balsamo de tolu",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
   "dulce",
   "atalcado",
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
  "resumen": "Pimienta negra y lavanda abren paso a un iris empolvado con especias cálidas. Con las horas manda la vainilla negra, arropada por bálsamos y pachulí.",
  "fuentes": [
   "https://basenotes.com/fragrances/gentleman-eau-de-parfum-by-givenchy.26157517",
   "https://www.parfumo.com/Perfumes/Givenchy/Gentleman_Givenchy_Eau_de_Parfum",
   "https://www.olfastory.com/en/perfume/gentleman-eau-de-parfum"
  ]
 },
 {
  "nombre": "Gentleman Réserve Privée",
  "marca": "Givenchy",
  "clave": "gentleman reserve privee givenchy",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Whisky",
    "normalizado": "whisky",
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
    "nombre": "Iris",
    "normalizado": "iris",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "atalcado",
   "amaderado",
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
  "resumen": "Iris y whisky se dan la mano en un perfume de aire licoroso y empolvado. La castaña y el benjuí le aportan dulzor tostado sobre un fondo de cedro y vetiver.",
  "fuentes": [
   "https://www.dillards.com/p/givenchy-gentleman-eau-de-parfum-reserve-privee/514320761",
   "https://www.ulta.com/p/gentleman-eau-de-parfum-reserve-privee-pimprod2031535?sku=2595940",
   "https://www.sephora.com/product/givenchy-gentleman-eau-de-parfum-reserve-privee-P481707"
  ]
 },
 {
  "nombre": "Gentleman Society",
  "marca": "Givenchy",
  "clave": "gentleman society givenchy",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Narciso",
    "normalizado": "narciso",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "amaderado",
   "floral",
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
  "resumen": "Un amaderado floral poco habitual en perfumería masculina, con el narciso como protagonista junto a varios vetiveres. La salvia lo abre fresco y la vainilla suaviza el fondo de maderas.",
  "fuentes": [
   "https://www.givenchybeauty.com/int/en/p/gentleman-society-F10100192.html",
   "https://www.notino.co.uk/givenchy/gentleman-society-eau-de-parfum-for-men/"
  ]
 },
 {
  "nombre": "Gentleman Society Ambrée",
  "marca": "Givenchy",
  "clave": "gentleman society ambree givenchy",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Nuez moscada",
    "normalizado": "nuez moscada",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Narciso",
    "normalizado": "narciso",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Bálsamo de Perú",
    "normalizado": "balsamo de peru",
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
   }
  ],
  "familias": [
   "ambar",
   "amaderado",
   "tabaco",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "La versión ambarada de Gentleman Society conserva el narciso y el vetiver, pero los envuelve en tabaco, bálsamo y vainilla. Es más cálida y densa, pensada para el invierno.",
  "fuentes": [
   "https://www.givenchybeauty.com/us/p/gentleman-society-ambree-F10100219.html",
   "https://www.ulta.com/p/gentleman-society-ambree-eau-de-parfum-pimprod2050477?sku=2634921",
   "https://www.sephora.com/product/gentleman-society-ambree-eau-de-parfum-P516000"
  ]
 },
 {
  "nombre": "Pi",
  "marca": "Givenchy",
  "clave": "pi givenchy",
  "concentracion": "EDT",
  "anio": 1998,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Estragón",
    "normalizado": "estragon",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Geranio",
    "normalizado": "geranio",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Almendra",
    "normalizado": "almendra",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 11
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 12
   }
  ],
  "familias": [
   "dulce",
   "ambar",
   "aromatico",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Hierbas aromáticas y anís dan paso a un fondo muy avainillado y almendrado. Es un clásico dulce y envolvente que funciona mejor con frío.",
  "fuentes": [
   "https://southbeachperfumes.com/blogs/the-fragrance-encyclopedia-by-south-beach-perfumes/pi-by-givenchy-notes-longevity-r",
   "https://www.sabina.com/en/mens-perfumes/391-pi-eau-de-toilette-de-givenchy.html",
   "https://www.osmoz.com/perfumes/givenchy/866/pi"
  ]
 },
 {
  "nombre": "Hero",
  "marca": "Burberry",
  "clave": "hero burberry",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "FONDO",
    "orden": 2
   },
   {
    "nombre": "Enebro",
    "normalizado": "enebro",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "amaderado",
   "aromatico",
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
  "resumen": "Un amaderado fresco y sencillo, construido sobre un trío de cedros. La bergamota le da luz y la pimienta negra con enebro un acabado limpio y vivo.",
  "fuentes": [
   "https://www.sephora.com/product/burberry-hero-eau-de-toilette-P475076",
   "https://www.nordstrom.com/s/hero-eau-de-toilette/6478130",
   "https://perfumecity.com/products/burberry-hero-cologne"
  ]
 },
 {
  "nombre": "Hero",
  "marca": "Burberry",
  "clave": "hero burberry",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Pino",
    "normalizado": "pino",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Incienso",
    "normalizado": "incienso",
    "nivel": "CORAZON",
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
   "resinoso",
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
  "resumen": "Parte de los mismos cedros que el Hero en eau de toilette, pero los oscurece con agujas de pino, incienso y benjuí. Resulta más resinoso y cálido, con aire de bosque en invierno.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/burberry-hero-eau-de-parfum/composition",
   "https://decantjo.com/burberry-hero-edp/",
   "https://www.decantx.com/products/burberry-hero-eau-de-parfum-for-men"
  ]
 },
 {
  "nombre": "London for Men",
  "marca": "Burberry",
  "clave": "london for men burberry",
  "concentracion": "EDT",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Canela",
    "normalizado": "canela",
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
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Mimosa",
    "normalizado": "mimosa",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Tabaco",
    "normalizado": "tabaco",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Opopónaco",
    "normalizado": "opoponaco",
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
   "tabaco",
   "calido-especiado",
   "cuero",
   "aromatico"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Lavanda y canela abren un perfume con aire de abrigo de lana y chimenea. El cuero y la hoja de tabaco dominan el desarrollo, con un fondo resinoso de opopónaco y musgo.",
  "fuentes": [
   "https://leparfumier.com/en/products/burberry-london-for-men-eau-de-toilette",
   "https://thecollectionperfumes.com/products/burberry-london-3-4-oz-edt-for-men",
   "https://www.lesparfumsspecialties.com/product/london-eau-de-toilette-burberry-for-men/5330"
  ]
 },
 {
  "nombre": "Mr. Burberry",
  "marca": "Burberry",
  "clave": "mr. burberry burberry",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Estragón",
    "normalizado": "estragon",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Abedul",
    "normalizado": "abedul",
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
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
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
   "aromatico",
   "amaderado",
   "verde",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un amaderado aromático de estilo clásico, con pomelo y estragón dando un arranque verde. El fondo de vetiver, gaiac y sándalo lo hace sobrio y adecuado para el día a día.",
  "fuentes": [
   "http://www.thehappysloths.com/2016/06/mr-burberry-eau-de-toilette-review.html",
   "https://surrendertochance.com/burberry-mr-burberry-edt/"
  ]
 },
 {
  "nombre": "Explorer",
  "marca": "Montblanc",
  "clave": "explorer montblanc",
  "concentracion": "EDP",
  "anio": 2019,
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
    "nombre": "Salvia esclarea",
    "normalizado": "salvia esclarea",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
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
    "nombre": "Ambroxán",
    "normalizado": "ambroxan",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
    "nombre": "Cacao",
    "normalizado": "cacao",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "aromatico",
   "amaderado",
   "cuero"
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
  "resumen": "Amaderado aromático versátil, con bergamota y pimienta rosa al inicio. El vetiver y un toque de cuero llevan a un fondo seco de pachulí y ambroxán que dura bastante.",
  "fuentes": [
   "https://www.theperfumegirl.com/perfumes/fragrances/montblanc/montblanc-explorer/",
   "https://www.escentual.com/blog/2019/10/16/montblanc-explorer-eau-de-parfum-review/",
   "https://basenotes.com/fragrances/explorer-by-montblanc.26158161"
  ]
 },
 {
  "nombre": "Legend",
  "marca": "Montblanc",
  "clave": "legend montblanc",
  "concentracion": "EDT",
  "anio": 2011,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Hoja de piña",
    "normalizado": "hoja de pina",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 9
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
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Una fougère fresca y amable, con lavanda y un matiz frutal en la salida. El fondo de sándalo, musgo y haba tonka la hace cómoda para cualquier día.",
  "fuentes": [
   "https://www.montblanc.com/en-us/legend-eau-de-toilette-100-ml-MB107460.html",
   "https://www.dillards.com/p/Mont-Blanc-Legend-Eau-de-Toilette-Spray/503089736",
   "https://www.decantx.com/products/montblanc-legend-eau-de-toilette-for-men"
  ]
 },
 {
  "nombre": "Legend Spirit",
  "marca": "Montblanc",
  "clave": "legend spirit montblanc",
  "concentracion": "EDT",
  "anio": 2016,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Maderas blancas",
    "normalizado": "maderas blancas",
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
    "nombre": "Musgo de roble",
    "normalizado": "musgo de roble",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "fresco",
   "aromatico",
   "almizclado",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Ligero y transparente, con pomelo y pimienta rosa sobre un corazón acuático de lavanda. El almizcle blanco y las maderas claras le dan un acabado limpio, ideal para el calor.",
  "fuentes": [
   "https://www.montblanc-boutique-cannes.com/en/products/montblanc-legend-spirit-eau-de-toilette-100-ml",
   "https://www.decantx.com/products/montblanc-legend-spirit-eau-de-toilette-for-men",
   "http://www.thehappysloths.com/2016/04/montblanc-legend-spirit-eau-de-toilette-review.html"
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
