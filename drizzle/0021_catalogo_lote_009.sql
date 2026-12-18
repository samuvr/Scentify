-- Catalogo precargado: lote-009 (41 fichas).
-- Generado con `npm run catalogo -- lote-009` a partir de datos/catalogo/lote-009.json.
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
  "nombre": "My Way",
  "marca": "Giorgio Armani",
  "clave": "my way giorgio armani",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "almizclado",
   "dulce"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Floral blanco luminoso en el que el azahar y la tuberosa se apoyan en una base cremosa de vainilla y almizcle. Es amable y versátil, pensado para llevar a diario sin resultar pesado.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/my-way",
   "https://www.fragrancenet.com/perfume/giorgio-armani/armani-my-way/eau-de-parfum",
   "https://www.decantx.com/products/giorgio-armani-my-way-eau-de-parfum-for-women"
  ]
 },
 {
  "nombre": "My Way Intense",
  "marca": "Giorgio Armani",
  "clave": "my way intense giorgio armani",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
   "floral",
   "dulce",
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
  "resumen": "Versión más densa de My Way: la tuberosa gana protagonismo y el fondo se vuelve cremoso con sándalo y vainilla. Funciona mejor en tiempo fresco y por la tarde.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/my-way-intense/composition",
   "https://www.fragrancex.com/products/giorgio-armani/giorgio-armani-my-way-intense-perfume",
   "https://escentual.com/products/giorgio-armani-my-way-intense-eau-de-parfum-refillable-spray"
  ]
 },
 {
  "nombre": "Acqua di Gioia",
  "marca": "Giorgio Armani",
  "clave": "acqua di gioia giorgio armani",
  "concentracion": "EDP",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Menta",
    "normalizado": "menta",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Labdanum",
    "normalizado": "labdanum",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Azúcar moreno",
    "normalizado": "azucar moreno",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "fresco",
   "citrico",
   "floral",
   "marino"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Fresco acuático de menta y limón que se suaviza con un jazmín transparente. El fondo de cedro y azúcar moreno le da un punto cálido sin quitarle ligereza; ideal para el calor.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/acqua-di-gioia",
   "https://www.parfumo.com/Perfumes/Giorgio_Armani/Acqua_di_Gioia",
   "https://basenotes.com/fragrances/acqua-di-gioia-by-giorgio-armani.26131620"
  ]
 },
 {
  "nombre": "Because It's You",
  "marca": "Giorgio Armani",
  "clave": "because it's you giorgio armani",
  "concentracion": "EDP",
  "anio": 2017,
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
    "nombre": "Neroli",
    "normalizado": "neroli",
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
  "resumen": "Afrutado floral alegre en el que la frambuesa abre paso a una rosa jugosa. El fondo de vainilla y almizcle lo deja dulce y envolvente, con un aire juvenil.",
  "fuentes": [
   "https://www.armanibeauty.co.uk/perfume/womens-perfumes/emporio-armani-for-her/emporio-armani-because-its-you/ww-00085-ar",
   "https://www.olfastory.com/en/perfume/because-its-you/composition"
  ]
 },
 {
  "nombre": "Born in Roma Donna",
  "marca": "Valentino",
  "clave": "born in roma donna valentino",
  "concentracion": "EDP",
  "anio": 2019,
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
    "nombre": "Té verde",
    "normalizado": "te verde",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 6
   },
   {
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "floral",
   "dulce",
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
  "resumen": "Un triple jazmín sostenido por vainilla y maderas suaves, con un arranque afrutado de grosella. Resulta moderno, dulce y con buena estela.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/donna-born-roma",
   "https://basenotes.com/fragrances/valentino-donna-born-in-roma-by-valentino.26159217",
   "https://fragrancelord.com/products/valentino-valentino-donna-born-in-roma-eau-de-parfum-spray"
  ]
 },
 {
  "nombre": "Born in Roma Donna Intense",
  "marca": "Valentino",
  "clave": "born in roma donna intense valentino",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "ambar",
   "dulce",
   "floral",
   "resinoso"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Una vuelta más oscura y golosa de Donna Born in Roma: vainilla y ámbar dominan desde el principio y el jazmín queda envuelto en resina de benjuí. Es cálido y pensado para la noche.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/born-roma-intense-donna",
   "https://scentverdict.com/perfume/valentino-donna-born-in-roma-intense-eau-de-parfum",
   "https://fragplace.com/en/fragrances/21990/valentino/valentino-donna-born-in-roma-intense"
  ]
 },
 {
  "nombre": "Voce Viva",
  "marca": "Valentino",
  "clave": "voce viva valentino",
  "concentracion": "EDP",
  "anio": 2020,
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "citrico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Floral de azahar y gardenia con un comienzo cítrico y un toque de jengibre. El fondo de vainilla y musgo le da cuerpo suave y elegante para el día.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/voce-viva",
   "https://www.fragrancex.com/products/valentino/voce-viva-perfume",
   "https://www.lookfantastic.com/p/valentino-voce-viva-eau-de-parfum-for-women-30ml/12737271/"
  ]
 },
 {
  "nombre": "Lady Million",
  "marca": "Rabanne",
  "clave": "lady million rabanne",
  "concentracion": "EDP",
  "anio": 2010,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
    "nombre": "Miel",
    "normalizado": "miel",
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
   "floral",
   "dulce",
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
  "resumen": "Floral blanco opulento con chispa de frambuesa y un fondo meloso de miel y pachulí. Es llamativo y de mucha presencia, más de noche que de oficina.",
  "fuentes": [
   "https://www.fragrancex.com/products/paco-rabanne/lady-million-perfume",
   "https://www.osmoz.com/perfumes/paco-rabanne/1328/lady-million",
   "https://www.sabina.com/en/women-s-perfumes/570-lady-million-eau-de-parfum-de-paco-rabanne.html"
  ]
 },
 {
  "nombre": "Olympéa",
  "marca": "Rabanne",
  "clave": "olympea rabanne",
  "concentracion": "EDP",
  "anio": 2015,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Sal",
    "normalizado": "sal",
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
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
    "nivel": "FONDO",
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
   }
  ],
  "familias": [
   "dulce",
   "ambar",
   "floral",
   "marino"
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
  "resumen": "Vainilla salada sobre un jazmín acuático, con un fondo ambarado y amaderado. El contraste dulce-salado lo hace adictivo y fácil de reconocer.",
  "fuentes": [
   "https://perfumeparadise.com/products/paco-rabanne-olympea-2-7-edp-w",
   "https://www.fragrancex.com/products/paco-rabanne/olympea-perfume",
   "http://www.basenotes.net/ID26146053.html"
  ]
 },
 {
  "nombre": "Fame",
  "marca": "Rabanne",
  "clave": "fame rabanne",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Mango",
    "normalizado": "mango",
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
    "nombre": "Incienso",
    "normalizado": "incienso",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "floral",
   "afrutado",
   "dulce",
   "resinoso"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Jazmín jugoso con mango en la salida y un velo de incienso que le da un aire limpio y ligeramente místico. Termina cremoso con sándalo y vainilla.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/fame-eau-de-parfum",
   "https://basenotes.com/fragrances/fame-by-paco-rabanne.26189765",
   "https://www.fragrancenet.com/perfume/paco-rabanne/paco-rabanne-fame/eau-de-parfum"
  ]
 },
 {
  "nombre": "Lady Million Royal",
  "marca": "Rabanne",
  "clave": "lady million royal rabanne",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Granada",
    "normalizado": "granada",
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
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
   }
  ],
  "familias": [
   "floral",
   "afrutado",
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
  "resumen": "Floral blanco con un toque ácido de granada y mandarina que lo aligera frente al Lady Million original. El fondo de cashmeran y almizcle lo deja suave y amaderado.",
  "fuentes": [
   "https://www.johnlewis.com/rabanne-lady-million-royal-eau-de-parfum/p110345228",
   "https://gordonsdirect.com/products/paco-rabanne-lady-million-royal-eau-de-parfum-various-sizes",
   "https://www.perfumery.com.au/lady-million-royal-by-rabanne-edp-spray-50ml-for-w"
  ]
 },
 {
  "nombre": "Alien",
  "marca": "Mugler",
  "clave": "alien mugler",
  "concentracion": "EDP",
  "anio": 2005,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Jazmín solar y potente sobre maderas de cashmeran y un ámbar blanco. Es intenso, de gran proyección y con un carácter casi hipnótico.",
  "fuentes": [
   "https://www.sephora.com/product/alien-P196516",
   "https://www.mugler.co.uk/mugler-world/mugler-mag/the-secrets-of-alien.html",
   "https://nstperfume.com/2005/09/16/perfume-review-thierry-mugler-alien/"
  ]
 },
 {
  "nombre": "Angel",
  "marca": "Mugler",
  "clave": "angel mugler",
  "concentracion": "EDP",
  "anio": 1992,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Praliné",
    "normalizado": "praline",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "gourmand",
   "oriental",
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
  "resumen": "Pionero del estilo gourmand: un praliné acaramelado choca con un pachulí terroso y profundo. Es muy dulce, potente y polarizante, de los que se notan al entrar en una sala.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/angel",
   "https://en.wikipedia.org/wiki/Angel_(perfume)"
  ]
 },
 {
  "nombre": "Alien Goddess",
  "marca": "Mugler",
  "clave": "alien goddess mugler",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Bergamota",
    "normalizado": "bergamota",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Agua de coco",
    "normalizado": "agua de coco",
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
    "nombre": "Cashmeran",
    "normalizado": "cashmeran",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "dulce",
   "floral",
   "ambar"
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
  "resumen": "Vainilla luminosa con un jazmín soleado y un guiño de coco en la salida. Más cálido y goloso que Alien, con un fondo suave de maderas.",
  "fuentes": [
   "https://www.lookfantastic.com/p/mugler-alien-goddess-eau-de-parfum-60ml/13035924/",
   "https://www.decantx.com/products/mugler-alien-goddess-eau-de-parfum-for-women",
   "https://scentverdict.com/perfume/mugler-alien-goddess-eau-de-parfum"
  ]
 },
 {
  "nombre": "Angel Nova",
  "marca": "Mugler",
  "clave": "angel nova mugler",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Frambuesa",
    "normalizado": "frambuesa",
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
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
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
  "resumen": "Rosa afrutada con frambuesa y lichi chispeantes, sobre un fondo amaderado y especiado. Comparte el dulzor de la familia Angel pero en un registro mucho más ligero.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/angel-nova/composition",
   "https://basenotes.com/fragrances/angel-nova-by-thierry-mugler.26161170",
   "https://www.thebeautyinformer.com/2020/10/mugler-angel-nova-review.html"
  ]
 },
 {
  "nombre": "Aura",
  "marca": "Mugler",
  "clave": "aura mugler",
  "concentracion": "EDP",
  "anio": 2017,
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
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "verde",
   "floral",
   "dulce",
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
  "resumen": "Contraste entre una salida verde y ácida de ruibarbo y un fondo de vainilla y maderas ambarinas. Tiene algo de jungla vegetal y a la vez resulta sensual.",
  "fuentes": [
   "https://www.fragrancenet.com/perfume/thierry-mugler/aura-mugler/eau-de-parfum",
   "https://www.olfastory.com/en/perfume/mugler-aura",
   "https://southbeachperfumes.com/products/aura-mugler"
  ]
 },
 {
  "nombre": "Scandal",
  "marca": "Jean Paul Gaultier",
  "clave": "scandal jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2017,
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
    "nombre": "Miel",
    "normalizado": "miel",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Melocotón",
    "normalizado": "melocoton",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Cera de abejas",
    "normalizado": "cera de abejas",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
    "nombre": "Regaliz",
    "normalizado": "regaliz",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "dulce",
   "gourmand",
   "floral",
   "chipre"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Gardenia empapada en miel con un fondo de pachulí y cera de abejas. Es dulce, denso y descarado, para noches de otoño e invierno.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Jean_Paul_Gaultier/Scandal",
   "https://whiffscope.com/perfumes/Jean-Paul-Gaultier/Scandal",
   "https://basenotes.com/fragrances/scandal-by-jean-paul-gaultier.26153504"
  ]
 },
 {
  "nombre": "La Belle",
  "marca": "Jean Paul Gaultier",
  "clave": "la belle jean paul gaultier",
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
    "nombre": "Notas florales",
    "normalizado": "notas florales",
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
   "dulce",
   "gourmand",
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
  "resumen": "Pera jugosa sobre una vainilla cremosa con un trazo de vetiver que evita que se vuelva empalagoso. Goloso y cómodo, ideal para el frío.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/la-belle/composition",
   "https://thescentbase.com/perfumes/jean-paul-gaultier/la-belle",
   "https://www.fragrancex.com/products/jean-paul-gaultier/jean-paul-gaultier-la-belle-perfume"
  ]
 },
 {
  "nombre": "Classique",
  "marca": "Jean Paul Gaultier",
  "clave": "classique jean paul gaultier",
  "concentracion": "EDT",
  "anio": 1993,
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
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "oriental",
   "floral",
   "atalcado",
   "dulce"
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
  "resumen": "Floral oriental clásico con un aire empolvado y especiado, de jengibre y azahar sobre vainilla y ámbar. Recuerda a un tocador antiguo, femenino y envolvente.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/classique",
   "https://perfumeparadise.com/products/jean-paul-gaultier-classique-eau-de-toilette-for-women",
   "https://en.wikipedia.org/wiki/Classique_(fragrance)"
  ]
 },
 {
  "nombre": "Divine",
  "marca": "Jean Paul Gaultier",
  "clave": "divine jean paul gaultier",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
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
    "nombre": "Ylang-ylang",
    "normalizado": "ylang-ylang",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Merengue",
    "normalizado": "merengue",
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
   "gourmand",
   "marino",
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
  "resumen": "Flores blancas con brisa marina y un fondo de merengue azucarado. Juega con el contraste salado-dulce de forma luminosa y fácil de llevar.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/divine",
   "https://escentual.com/products/jean-paul-gaultier-gaultier-divine-eau-de-parfum-spray",
   "https://thoushaltnotcovet.net/2023/09/14/jean-paul-gaultier-divine-fragrance-review/"
  ]
 },
 {
  "nombre": "La Belle Le Parfum",
  "marca": "Jean Paul Gaultier",
  "clave": "la belle le parfum jean paul gaultier",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
   "NOCHE"
  ],
  "resumen": "Versión intensa de La Belle: la pera se funde con haba tonka y una vainilla espesa. Más rica y sensual que el original, pensada para el frío y la noche.",
  "fuentes": [
   "https://www.decantx.com/products/jean-paul-gaultier-la-belle-le-parfum-eau-de-perfume-intense-for-women",
   "https://www.fragranceoutlet.com/products/la-belle-le-parfum-eau-de-parfum-intense",
   "https://colognecurators.com/products/jean-paul-gaultier-la-belle-le-parfum-edp-intense-1"
  ]
 },
 {
  "nombre": "Bright Crystal",
  "marca": "Versace",
  "clave": "bright crystal versace",
  "concentracion": "EDT",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Yuzu",
    "normalizado": "yuzu",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Granada",
    "normalizado": "granada",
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
    "nombre": "Loto",
    "normalizado": "loto",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Caoba",
    "normalizado": "caoba",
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
  "resumen": "Floral acuoso y transparente con granada y yuzu en la apertura. Ligero, limpio y fácil de llevar en primavera y verano.",
  "fuentes": [
   "https://basenotes.com/fragrances/bright-crystal-by-versace.26125225",
   "https://www.fragrancex.com/products/versace/bright-crystal-perfume",
   "https://www.olfastory.com/en/perfume/bright-crystal/composition"
  ]
 },
 {
  "nombre": "Crystal Noir",
  "marca": "Versace",
  "clave": "crystal noir versace",
  "concentracion": "EDT",
  "anio": 2004,
  "notas": [
   {
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Gardenia",
    "normalizado": "gardenia",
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
   "oriental",
   "floral",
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
  "resumen": "Floral oscuro de gardenia con una salida especiada de cardamomo y pimienta. El fondo ambarado y amaderado lo hace misterioso y nocturno.",
  "fuentes": [
   "https://www.samsclub.com/ip/Versace-Crystal-Noir-Eau-de-Toilette-3-0-fl-oz/13632105924",
   "https://southbeachperfumes.com/blogs/the-fragrance-encyclopedia-by-south-beach-perfumes/versace-crystal-noir-notes-longe"
  ]
 },
 {
  "nombre": "Eros pour Femme",
  "marca": "Versace",
  "clave": "eros pour femme versace",
  "concentracion": "EDP",
  "anio": 2014,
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
    "nombre": "Granada",
    "normalizado": "granada",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Flor de limonero",
    "normalizado": "flor de limonero",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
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
   },
   {
    "nombre": "Maderas secas",
    "normalizado": "maderas secas",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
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
   "DIA",
   "NOCHE"
  ],
  "resumen": "Jazmín radiante abierto con cítricos chispeantes y granada. El fondo de sándalo y almizcle aporta calidez y una estela sensual.",
  "fuentes": [
   "https://www.versace.com/us/en/eros-pour-femme-edp-100-ml-gold/R750032-R100MLS_RTU_TU_RNUL__.html",
   "https://basenotes.com/fragrances/eros-pour-femme-by-versace.26146993",
   "https://www.osmoz.com/perfumes/versace/8011/eros-pour-femme"
  ]
 },
 {
  "nombre": "Dylan Purple",
  "marca": "Versace",
  "clave": "dylan purple versace",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Pomarose",
    "normalizado": "pomarose",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Mahonial",
    "normalizado": "mahonial",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Iso E Super",
    "normalizado": "iso e super",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "afrutado",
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
  "resumen": "Afrutado floral moderno de pera y cítricos con un corazón de fresia. El fondo de moléculas amaderadas y almizcladas le da un acabado limpio y luminoso.",
  "fuentes": [
   "https://www.versace.com/us/en/women/accessories/fragrances-body-care/dylan-purple/dylan-purple-edp-100-ml-purple/R702232",
   "https://www.fragrancenet.com/perfume/gianni-versace/versace-dylan-purple/eau-de-parfum",
   "https://www.decantx.com/products/versace-pour-femme-dylan-purple-eau-de-parfum-for-women"
  ]
 },
 {
  "nombre": "Versense",
  "marca": "Versace",
  "clave": "versense versace",
  "concentracion": "EDT",
  "anio": 2009,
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
    "nombre": "Higo",
    "normalizado": "higo",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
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
    "nombre": "Narciso",
    "normalizado": "narciso",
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
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Olivo",
    "normalizado": "olivo",
    "nivel": "FONDO",
    "orden": 10
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 11
   }
  ],
  "familias": [
   "fresco",
   "citrico",
   "floral",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Fresco mediterráneo con cítricos verdes e higo, un corazón floral ligeramente especiado y fondo de madera de olivo. Sereno y luminoso para el calor.",
  "fuentes": [
   "https://www.scento.com/perfume-database/perfumes/versace-versense",
   "https://www.fragranceoutlet.com/products/versace-versense-womens-eau-de-toilette-spray",
   "http://www.mimifroufrou.com/scentedsalamander/2011/02/versace_versense_2009_fragranc_1.html"
  ]
 },
 {
  "nombre": "Flowerbomb",
  "marca": "Viktor&Rolf",
  "clave": "flowerbomb viktor&rolf",
  "concentracion": "EDP",
  "anio": 2005,
  "notas": [
   {
    "nombre": "Té",
    "normalizado": "te",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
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
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "floral",
   "dulce",
   "oriental"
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
  "resumen": "Explosión floral dulce de rosa, jazmín y orquídea sobre pachulí y ámbar. Es femenino, envolvente y de mucha presencia.",
  "fuentes": [
   "https://www.olfastory.com/en/perfume/flowerbomb/composition",
   "https://basenotes.com/fragrances/flowerbomb-by-viktor-rolf.26123723"
  ]
 },
 {
  "nombre": "Bonbon",
  "marca": "Viktor&Rolf",
  "clave": "bonbon viktor&rolf",
  "concentracion": "EDP",
  "anio": 2014,
  "notas": [
   {
    "nombre": "Mandarina",
    "normalizado": "mandarina",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Madera de gaiac",
    "normalizado": "madera de gaiac",
    "nivel": "FONDO",
    "orden": 7
   },
   {
    "nombre": "Caramelo",
    "normalizado": "caramelo",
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
  "resumen": "Caramelo con cítricos jugosos y melocotón, apoyado en maderas que le dan algo de estructura. Goloso y juguetón, para quien busca un dulce evidente.",
  "fuentes": [
   "https://www.boots.com/viktor-and-rolf-bonbon-eau-de-parfum-50ml-10176818",
   "https://www.viktor-rolf.com/en-gb/products/bonbon-eau-de-parfum-50ml",
   "https://www.olfastory.com/en/perfume/bonbon/composition"
  ]
 },
 {
  "nombre": "Good Fortune",
  "marca": "Viktor&Rolf",
  "clave": "good fortune viktor&rolf",
  "concentracion": "EDP",
  "anio": 2022,
  "notas": [
   {
    "nombre": "Hinojo",
    "normalizado": "hinojo",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Genciana",
    "normalizado": "genciana",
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
   "dulce",
   "floral",
   "aromatico"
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
  "resumen": "Vainilla y jazmín con un giro anisado y amargo de hinojo y genciana. El resultado es dulce pero con un punto herbal que lo diferencia.",
  "fuentes": [
   "https://intl.viktor-rolf-fragrances.com/int/good_fortune/eau_de_parfum",
   "https://www.olfastory.com/en/perfume/good-fortune",
   "https://www.fragranceoutlet.com/products/good-fortune-eau-de-parfum-for-women-by-viktor-rolf"
  ]
 },
 {
  "nombre": "L'Interdit",
  "marca": "Givenchy",
  "clave": "l'interdit givenchy",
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
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Tuberosa",
    "normalizado": "tuberosa",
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
   }
  ],
  "familias": [
   "floral",
   "amaderado",
   "chipre"
  ],
  "estaciones": [
   "OTONO",
   "PRIMAVERA",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Flores blancas luminosas que se oscurecen con un fondo terroso de pachulí y vetiver. Elegante con un lado rebelde.",
  "fuentes": [
   "https://www.givenchybeauty.com/us/p/l-interdit-F10100099.html",
   "https://parfumistas.us/perfume/linterdit-eau-de-parfum-givenchy/"
  ]
 },
 {
  "nombre": "L'Interdit Rouge",
  "marca": "Givenchy",
  "clave": "l'interdit rouge givenchy",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Naranja",
    "normalizado": "naranja",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Pimienta de Jamaica",
    "normalizado": "pimienta de jamaica",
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
   }
  ],
  "familias": [
   "floral",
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
  "resumen": "Variante especiada de L'Interdit: naranja sanguina y jengibre encienden las flores blancas, y el fondo de pachulí y sándalo lo hace cálido. Más intenso y nocturno.",
  "fuentes": [
   "https://www.givenchybeauty.com/us/p/l-interdit-rouge-F10100152.html",
   "https://www.olfastory.com/en/perfume/linterdit-eau-de-parfum-rouge/composition"
  ]
 },
 {
  "nombre": "Irresistible",
  "marca": "Givenchy",
  "clave": "irresistible givenchy",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Pera",
    "normalizado": "pera",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Ambreta",
    "normalizado": "ambreta",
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
    "nombre": "Maderas claras",
    "normalizado": "maderas claras",
    "nivel": "FONDO",
    "orden": 5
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
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Rosa afrutada con pera y un toque almizclado de ambreta, sobre maderas claras. Luminoso y limpio, pensado para el día.",
  "fuentes": [
   "https://www.givenchybeauty.com/us/p/irresistible-F10100128.html",
   "https://www.olfastory.com/en/perfume/irresistible"
  ]
 },
 {
  "nombre": "Ange ou Démon",
  "marca": "Givenchy",
  "clave": "ange ou demon givenchy",
  "concentracion": "EDP",
  "anio": 2006,
  "notas": [
   {
    "nombre": "Tomillo",
    "normalizado": "tomillo",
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
    "nombre": "Azafrán",
    "normalizado": "azafran",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Lirio",
    "normalizado": "lirio",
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
    "nombre": "Orquídea",
    "normalizado": "orquidea",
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
    "nombre": "Roble",
    "normalizado": "roble",
    "nivel": "FONDO",
    "orden": 8
   },
   {
    "nombre": "Palo de rosa",
    "normalizado": "palo de rosa",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "oriental",
   "floral",
   "dulce",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Oriental floral con un arranque herbal de tomillo y azafrán y flores blancas en el centro. El fondo de vainilla, haba tonka y madera de roble es cálido y misterioso.",
  "fuentes": [
   "https://www.givenchybeauty.com/us/p/ange-ou-demon-F10100001.html",
   "https://basenotes.com/fragrances/ange-ou-demon-by-givenchy.26125697",
   "https://escentual.com/products/givenchy-ange-ou-demon-eau-de-parfum-spray"
  ]
 },
 {
  "nombre": "Very Irrésistible",
  "marca": "Givenchy",
  "clave": "very irresistible givenchy",
  "concentracion": "EDT",
  "anio": 2003,
  "notas": [
   {
    "nombre": "Casia",
    "normalizado": "casia",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Verbena",
    "normalizado": "verbena",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Anís",
    "normalizado": "anis",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 4
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
    "nivel": "CORAZON",
    "orden": 5
   },
   {
    "nombre": "Rosa de Taif",
    "normalizado": "rosa de taif",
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
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "floral",
   "fresco",
   "especiado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Retrato de la rosa en varias facetas, avivado por verbena y anís. Fresco, verde y luminoso, una rosa moderna para el día.",
  "fuentes": [
   "https://www.fragrancex.com/products/givenchy/very-irresistible-perfume",
   "https://perfumania.com/products/givenchy-very-irresistible-womens-eau-de-toilette-spray",
   "https://basenotes.com/fragrances/very-irresistible-eau-de-toilette-by-givenchy.10211557"
  ]
 },
 {
  "nombre": "Bloom",
  "marca": "Gucci",
  "clave": "bloom gucci",
  "concentracion": "EDP",
  "anio": 2017,
  "notas": [
   {
    "nombre": "Jazmín",
    "normalizado": "jazmin",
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
    "nombre": "Enredadera de Rangún",
    "normalizado": "enredadera de rangun",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "floral"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un ramo de flores blancas denso y natural, centrado en tuberosa y jazmín. Muy floral, sin apenas dulzor, con un toque verde.",
  "fuentes": [
   "https://www.sephora.com/product/bloom-eau-de-parfum-for-her-P422093?skuId=1964840",
   "https://www.kohls.com/product/prd-5082952/gucci-bloom-eau-de-parfum-with-tuberose-and-jasmine.jsp",
   "https://basenotes.com/fragrances/gucci-bloom-by-gucci.26153448"
  ]
 },
 {
  "nombre": "Flora Gorgeous Gardenia",
  "marca": "Gucci",
  "clave": "flora gorgeous gardenia gucci",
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
    "nombre": "Frutos rojos",
    "normalizado": "frutos rojos",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Frangipani",
    "normalizado": "frangipani",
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
    "nombre": "Azúcar moreno",
    "normalizado": "azucar moreno",
    "nivel": "FONDO",
    "orden": 6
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
   "DIA"
  ],
  "resumen": "Gardenia cremosa con un toque de frutos rojos y un fondo de azúcar moreno. Alegre, dulce y luminosa, muy de primavera.",
  "fuentes": [
   "https://www.gucci.com/us/en/pr/beauty/fragrances/fragrances-for-women/gucci-flora-gorgeous-gardenia-100ml-eau-de-parfum-",
   "https://www.olfastory.com/en/perfume/flora-gorgeous-gardenia"
  ]
 },
 {
  "nombre": "Flora Gorgeous Jasmine",
  "marca": "Gucci",
  "clave": "flora gorgeous jasmine gucci",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Jazmín",
    "normalizado": "jazmin",
    "nivel": "CORAZON",
    "orden": 3
   },
   {
    "nombre": "Magnolia",
    "normalizado": "magnolia",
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
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
  "resumen": "Jazmín luminoso realzado con mandarina y una pizca de pimienta. El fondo de sándalo y benjuí le da cuerpo suave y elegante.",
  "fuentes": [
   "https://basenotes.com/fragrances/gucci-flora-gorgeous-jasmine-by-gucci.26189830",
   "https://www.olfastory.com/en/perfume/flora-gorgeous-jasmine/composition",
   "https://houseoffragrancesusa.com/products/floral-33-oz-edp-w"
  ]
 },
 {
  "nombre": "Guilty pour Femme",
  "marca": "Gucci",
  "clave": "guilty pour femme gucci",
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
    "nombre": "Bergamota",
    "normalizado": "bergamota",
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
    "nombre": "Lila",
    "normalizado": "lila",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
   "floral",
   "chipre",
   "ambar"
  ],
  "estaciones": [
   "OTONO",
   "PRIMAVERA",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Lila y rosa con un toque de pimienta rosa, sobre un fondo de pachulí ambarado. Versión más rica del Guilty femenino.",
  "fuentes": [
   "https://www.gucci.com/us/en/pr/beauty/fragrances/fragrances-for-women/gucci-guilty/gucci-guilty-pour-femme-90ml-eau-de-p",
   "https://www.leparfumier.com/en/gucci-guilty-for-women-eau-de-parfum.html",
   "https://www.nordstrom.com/s/gucci-guilty-pour-femme-eau-de-parfum/5261520"
  ]
 },
 {
  "nombre": "Rush",
  "marca": "Gucci",
  "clave": "rush gucci",
  "concentracion": "EDT",
  "anio": 1999,
  "notas": [
   {
    "nombre": "Melocotón",
    "normalizado": "melocoton",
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
    "nombre": "Fresia",
    "normalizado": "fresia",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Vainilla",
    "normalizado": "vainilla",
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
   "NOCHE"
  ],
  "resumen": "Chipre afrutado de melocotón y gardenia con un toque especiado de cilantro. El fondo de pachulí y vainilla lo hace sensual y muy reconocible.",
  "fuentes": [
   "https://basenotes.com/fragrances/rush-by-gucci.10211592",
   "https://skinsociety.me/products/gucci-rush-eau-de-toilette",
   "https://www.tjhughes.co.uk/products/gucci-rush-eau-de-toilette-75ml"
  ]
 },
 {
  "nombre": "Gucci by Gucci",
  "marca": "Gucci",
  "clave": "gucci by gucci gucci",
  "concentracion": "EDP",
  "anio": null,
  "notas": [
   {
    "nombre": "Guayaba",
    "normalizado": "guayaba",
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
    "nombre": "Tiaré",
    "normalizado": "tiare",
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
    "nombre": "Azahar",
    "normalizado": "azahar",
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
    "nombre": "Miel",
    "normalizado": "miel",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "chipre",
   "floral",
   "afrutado"
  ],
  "estaciones": [
   "OTONO",
   "PRIMAVERA"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Chipre floral moderno con frutas tropicales en la salida y flor de tiaré en el corazón. El fondo de pachulí y miel le da un acabado sofisticado.",
  "fuentes": [
   "https://www.notino.co.uk/gucci/by-gucci-eau-de-parfum-for-women/",
   "https://perfumeparadise.com/products/gucci-by-gucci-eau-de-parfum-women"
  ]
 },
 {
  "nombre": "Light Blue",
  "marca": "Dolce&Gabbana",
  "clave": "light blue dolce&gabbana",
  "concentracion": "EDT",
  "anio": 2001,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Campanilla",
    "normalizado": "campanilla",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Bambú",
    "normalizado": "bambu",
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
   },
   {
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 9
   }
  ],
  "familias": [
   "citrico",
   "fresco",
   "afrutado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Cítrico mediterráneo de limón y manzana verde con un corazón floral ligero. Fresco y sencillo, un clásico del verano.",
  "fuentes": [
   "https://basenotes.com/fragrances/light-blue-by-dolce-gabbana.10211214",
   "https://houseoffragrancesusa.com/products/light-blue-33oz-w-edt",
   "https://southbeachperfumes.com/blogs/the-fragrance-encyclopedia-by-south-beach-perfumes/light-blue-by-dolce-gabbana-note"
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
