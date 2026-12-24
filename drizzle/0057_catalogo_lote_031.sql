-- Catalogo precargado: lote-031 (32 fichas).
-- Generado con `npm run catalogo -- lote-031` a partir de datos/catalogo/lote-031.json.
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
  "nombre": "Como Tú Fuerza",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu fuerza deliplus (mercadona)",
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
    "nombre": "Cardamomo",
    "normalizado": "cardamomo",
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
   "aromatico",
   "ambar",
   "calido-especiado",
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
  "resumen": "Lavanda de barbería con cardamomo sobre un fondo ambarado y algo dulce. Tiene un aire clásico y reconocible que encaja mejor cuando refresca. Vale tanto para diario como para salir.",
  "fuentes": [
   "https://miarevista.okdiario.com/belleza/cofre-perfumes-hombre-mercadona-navidad.html",
   "https://www.fragrantica.com/perfume/Mercadona/Como-Tu-Fuerza-133106.html",
   "https://tienda.mercadona.es/product/60667/eau-parfum-hombre-fuerza-frasco"
  ]
 },
 {
  "nombre": "Como Tú Viento",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu viento deliplus (mercadona)",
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
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Hedione",
    "normalizado": "hedione",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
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
    "nombre": "Almizcle blanco",
    "normalizado": "almizcle blanco",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "marino",
   "citrico",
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
  "resumen": "Brisa marina y bergamota con una base de musgo y maderas claras. Es limpio, ligero y sin complicaciones, muy de camisa blanca. Rinde mejor en días de calor.",
  "fuentes": [
   "https://miarevista.okdiario.com/belleza/cofre-perfumes-hombre-mercadona-navidad.html",
   "https://www.fragrantica.com/perfume/Mercadona/Como-Tu-Viento-133107.html",
   "https://tienda.mercadona.es/product/60668/eau-parfum-hombre-viento-frasco"
  ]
 },
 {
  "nombre": "Como Tú Rebel",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu rebel deliplus (mercadona)",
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
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "especiado",
   "amaderado",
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
  "resumen": "Arranca con un picor de pimienta rosa y sigue con el verde algo metálico de la hoja de violeta. El cedro lo deja seco y amaderado. Un perfume juvenil para el día a día y las primeras copas.",
  "fuentes": [
   "https://miarevista.okdiario.com/belleza/cofre-perfumes-hombre-mercadona-navidad.html",
   "https://www.fragrantica.com/perfume/Mercadona/Rebel-Como-Tu-128456.html",
   "https://www.parfumo.com/Perfumes/Mercadona/rebel",
   "https://tienda.mercadona.es/product/60669/eau-parfum-hombre-rebel-frasco"
  ]
 },
 {
  "nombre": "Como Tú Audaz",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu audaz deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "calido-especiado",
   "ambar",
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
  "resumen": "Pimienta y jengibre al frente, con un benjuí cálido y ligeramente avainillado que redondea el final. Abriga sin llegar a cansar. Muy cómodo en otoño, de la oficina a la cena.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Mercadona/Como-tu-Audaz-133305.html",
   "https://miarevista.okdiario.com/belleza/perfume-mercadona-elegante-8-euros.html",
   "https://tienda.mercadona.es/product/16384/eau-parfum-hombre-audaz-frasco"
  ]
 },
 {
  "nombre": "Como Tú Enciende for Him",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu enciende for him deliplus (mercadona)",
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
    "nombre": "Canela",
    "normalizado": "canela",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "gourmand",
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
  "resumen": "La lima abre fresca, pero enseguida mandan la canela y un dulzor goloso. El pachulí le da cuerpo en el fondo. Es la opción nocturna y desenfadada de la línea Como Tú.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/Enciende_for_Him",
   "https://tienda.mercadona.es/product/60664/eau-parfum-hombre-enciende-frasco"
  ]
 },
 {
  "nombre": "Como Tú Labuan",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu labuan deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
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
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "fougere",
   "aromatico",
   "gourmand"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA",
   "NOCHE"
  ],
  "resumen": "Una salvia aromática que se encuentra con el amargor del cacao. El haba tonka lo suaviza y deja un rastro cremoso. Moderno, cálido y con más carácter de lo habitual en su gama.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/labuan",
   "https://tienda.mercadona.es/product/19953/eau-parfum-hombre-labuan-frasco"
  ]
 },
 {
  "nombre": "Como Tú Extratime A Day for Him",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu extratime a day for him deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2019,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Chocolate negro",
    "normalizado": "chocolate negro",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "gourmand",
   "especiado",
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
  "resumen": "Jengibre picante y albahaca verde sobre una base de chocolate. El contraste entre lo fresco y lo goloso es su gracia. Pide temperaturas bajas y planes informales.",
  "fuentes": [
   "https://parfumo.com/Perfumes/Mercadona/extra-time-for-him",
   "https://tienda.mercadona.es/product/60665/eau-parfum-hombre-extratime-day-frasco"
  ]
 },
 {
  "nombre": "Como Tú Extratime Likes for Him",
  "marca": "Deliplus (Mercadona)",
  "clave": "como tu extratime likes for him deliplus (mercadona)",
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
    "nombre": "Albahaca",
    "normalizado": "albahaca",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "especiado",
   "aromatico",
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
  "resumen": "Cardamomo aromático y albahaca fresca que terminan en un haba tonka suave y dulce. Es especiado, pero ligero de llevar. Se adapta bien al entretiempo.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/extratime-for-him-i-have-a-lot-of-likes-but-not-yours",
   "https://tienda.mercadona.es/product/60666/eau-parfum-hombre-extratime-likes-frasco"
  ]
 },
 {
  "nombre": "Ikiru Homme",
  "marca": "Deliplus (Mercadona)",
  "clave": "ikiru homme deliplus (mercadona)",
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
    "nombre": "Sandía",
    "normalizado": "sandia",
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
    "nombre": "Notas acuáticas",
    "normalizado": "notas acuaticas",
    "nivel": "SALIDA",
    "orden": 3
   },
   {
    "nombre": "Notas verdes",
    "normalizado": "notas verdes",
    "nivel": "CORAZON",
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
   "marino",
   "citrico",
   "fresco",
   "verde"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Agua fresca, cítricos y un toque jugoso de sandía. El fondo de maderas y almizcle es discreto y limpio. De los que se agradecen en pleno verano o al salir de la ducha.",
  "fuentes": [
   "https://okdiario.com/curiosidades/mercadona-mejores-colonias-regalar-san-valentin-6787533",
   "https://www.parfumo.com/Perfumes/Mercadona/Ikiru_Homme",
   "https://finditapp.es/product/19576/eau-de-toilette-hombre-ikiru"
  ]
 },
 {
  "nombre": "My Soul Él",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul el deliplus (mercadona)",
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
    "nombre": "Artemisa",
    "normalizado": "artemisa",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Madera de cade",
    "normalizado": "madera de cade",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "especiado",
   "aromatico",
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
  "resumen": "Pimienta rosa chispeante, artemisa herbal y un fondo de madera de cade con un punto ahumado. Seco y elegante, sin apenas dulzor. Funciona tanto con traje como con vaqueros.",
  "fuentes": [
   "https://miarevista.okdiario.com/belleza/cofre-perfumes-hombre-mercadona-navidad.html",
   "https://talent24h.okdiario.com/vuelven-las-minifragancias-de-mercadona-que-arrasan-cada-ano-vuelan-por-su-precio-y-prese",
   "https://tienda.mercadona.es/product/17631/eau-parfum-hombre-my-soul-frasco"
  ]
 },
 {
  "nombre": "My Soul Supreme for Him",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul supreme for him deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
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
   "amaderado",
   "citrico",
   "ambar",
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
  "resumen": "El pomelo le da una salida luminosa y algo amarga antes de que entren el cedro y las maderas. El ámbar aporta calidez y un leve dulzor. Un amaderado fácil para casi todo el año.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Mercadona/My-Soul-Supreme-for-Him-128455.html",
   "https://www.parfumo.com/Perfumes/Mercadona/my-soul-supreme-for-him",
   "https://miarevista.okdiario.com/belleza/cofre-perfumes-hombre-mercadona-navidad.html",
   "https://tienda.mercadona.es/product/13437/eau-parfum-hombre-my-soul-supreme-for-him-frasco"
  ]
 },
 {
  "nombre": "My Soul Borealia for Him",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul borealia for him deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2020,
  "notas": [
   {
    "nombre": "Lima",
    "normalizado": "lima",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Iris",
    "normalizado": "iris",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Madera de cade",
    "normalizado": "madera de cade",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "citrico",
   "atalcado",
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
  "resumen": "Lima brillante que da paso a un iris suave y empolvado. La madera de cade seca el conjunto y le da profundidad. Durante años fue de los masculinos más buscados del supermercado.",
  "fuentes": [
   "https://okdiario.com/economia/cliente-pregunta-colonia-mas-famosa-mercadona-supermercado-responde-volveremos-14882703",
   "https://miarevista.okdiario.com/belleza/cofre-perfumes-hombre-mercadona-navidad.html",
   "https://www.parfumo.com/Perfumes/Mercadona/borealia-shine-for-him",
   "https://tienda.mercadona.es/product/18247/eau-parfum-hombre-borealia-my-soul-frasco"
  ]
 },
 {
  "nombre": "My Soul Glacier for Him",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul glacier for him deliplus (mercadona)",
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
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Maderas ambaradas",
    "normalizado": "maderas ambaradas",
    "nivel": "FONDO",
    "orden": 5
   },
   {
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "FONDO",
    "orden": 6
   }
  ],
  "familias": [
   "dulce",
   "afrutado",
   "aromatico",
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
  "resumen": "Cítricos y pera helada con una lavanda cremosa en el centro. El cedro y las maderas ambaradas alargan un final dulce y moderno. Gusta a quien busca algo juvenil para salir.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/my-soul-glacier-for-him",
   "https://www.ebay.com/itm/387412719248",
   "https://tienda.mercadona.es/product/18248/eau-parfum-hombre-my-soul-glacier-frasco"
  ]
 },
 {
  "nombre": "My Soul Soirée for Him",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul soiree for him deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2023,
  "notas": [
   {
    "nombre": "Grosella roja",
    "normalizado": "grosella roja",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "especiado",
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
  "resumen": "Una grosella roja ácida abre paso a un geranio aromático con matiz rosado. El cedro sostiene un fondo cálido y resinoso. Tiene aire de noche, como sugiere su nombre.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/my-soul-soiree-for-him",
   "https://tienda.mercadona.es/product/52567/eau-parfum-hombre-my-soul-soiree-for-him-frasco"
  ]
 },
 {
  "nombre": "My Soul Enchanted for Him",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul enchanted for him deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2021,
  "notas": [
   {
    "nombre": "Cilantro",
    "normalizado": "cilantro",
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
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
    "nivel": "SALIDA",
    "orden": 2
   },
   {
    "nombre": "Benjuí",
    "normalizado": "benjui",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 8
   }
  ],
  "familias": [
   "calido-especiado",
   "amaderado",
   "ambar",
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
  "resumen": "Limón y especias frescas al principio, con la lavanda y el benjuí suavizando el centro. Termina en maderas cremosas y ámbar. Equilibrado y envolvente, pensado para los meses fríos.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/my-soul-enchanted-for-him",
   "https://finditapp.es/product/35977/eau-de-parfum-hombre-my-soul-enchanted"
  ]
 },
 {
  "nombre": "My Soul Quartz for Him",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul quartz for him deliplus (mercadona)",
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
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "amaderado",
   "oriental",
   "calido-especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Cardamomo, oud y haba tonka: tres notas y un perfil oriental muy directo. La madera oscura queda suavizada por el dulzor de la tonka. Para noches de frío.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/my-soul-quartz",
   "https://tienda.mercadona.es/product/19952/eau-parfum-hombre-my-soul-quartz-frasco"
  ]
 },
 {
  "nombre": "My Soul Noite",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul noite deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Guayaba",
    "normalizado": "guayaba",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Oud",
    "normalizado": "oud",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "amaderado",
   "afrutado",
   "floral"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Rosa y oud con un giro tropical de guayaba que le quita solemnidad. Resulta frutal al principio y más oscuro al secar. Una propuesta masculina poco común para la noche.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/my-soul-noite",
   "https://tienda.mercadona.es/product/18257/eau-parfum-hombre-my-soul-noite-frasco"
  ]
 },
 {
  "nombre": "My Soul Virent",
  "marca": "Deliplus (Mercadona)",
  "clave": "my soul virent deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2026,
  "notas": [
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Vetiver",
    "normalizado": "vetiver",
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Almizcle",
    "normalizado": "almizcle",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "fresco-especiado",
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
  "resumen": "Jengibre vibrante y vetiver terroso sobre un almizcle limpio. Es fresco, pulido y aguanta bien el calor sin caer en lo marino. Muy apto para la oficina.",
  "fuentes": [
   "https://www.esdiario.com/chismografo/tendencias/260616/190557/nadie-esperaba-esto-mercadona-perfume-my-soul-virent-viral",
   "https://tienda.mercadona.es/product/24062/eau-parfum-hombre-virent-my-soul-frasco"
  ]
 },
 {
  "nombre": "Cosmic Shine for Him",
  "marca": "Deliplus (Mercadona)",
  "clave": "cosmic shine for him deliplus (mercadona)",
  "concentracion": "EDP",
  "anio": 2021,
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
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Jengibre",
    "normalizado": "jengibre",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
    "nivel": "SALIDA",
    "orden": 6
   },
   {
    "nombre": "Ámbar gris",
    "normalizado": "ambar gris",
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
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 9
   },
   {
    "nombre": "Cedro",
    "normalizado": "cedro",
    "nivel": "FONDO",
    "orden": 10
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Una salida muy viva de cítricos, menta y manzana verde con el picor del jengibre y la pimienta. El fondo reúne maderas, vetiver y un toque de ámbar gris. Fresco y versátil, de los que sirven para todo.",
  "fuentes": [
   "https://okdiario.com/economia/llega-mercadona-perfume-mas-deseado-va-convertir-tu-favorito-11048896",
   "https://www.parfumo.com/Perfumes/Mercadona/cosmic-shine-for-him",
   "https://www.ebay.com/itm/387674139246"
  ]
 },
 {
  "nombre": "Velour",
  "marca": "Deliplus (Mercadona)",
  "clave": "velour deliplus (mercadona)",
  "concentracion": "EXTRAIT",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Ámbar",
    "normalizado": "ambar",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "ambar",
   "resinoso",
   "especiado"
  ],
  "estaciones": [
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "NOCHE"
  ],
  "resumen": "Pimienta seca, incienso y un ámbar denso y masculino. Es sobrio, con un aire casi de iglesia al principio que se vuelve cálido con las horas. Mejor en frío y con mano ligera.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/velour",
   "https://madridinforma.eldiario.es/?p=33563"
  ]
 },
 {
  "nombre": "Cuir",
  "marca": "Deliplus (Mercadona)",
  "clave": "cuir deliplus (mercadona)",
  "concentracion": "EXTRAIT",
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
    "nivel": "CORAZON",
    "orden": 1
   },
   {
    "nombre": "Cuero",
    "normalizado": "cuero",
    "nivel": "FONDO",
    "orden": 2
   }
  ],
  "familias": [
   "cuero",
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
  "resumen": "Azafrán y oud que desembocan en un cuero intenso. Oscuro y con mucha presencia, está pensado para quien no quiere pasar desapercibido. Basta con poca cantidad.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/cuir",
   "https://finditapp.es/product/7436519/extrait-de-parfum-hombre-cuir",
   "https://www.neo2.com/?p=504752"
  ]
 },
 {
  "nombre": "Metal",
  "marca": "Deliplus (Mercadona)",
  "clave": "metal deliplus (mercadona)",
  "concentracion": "EXTRAIT",
  "anio": 2024,
  "notas": [
   {
    "nombre": "Pimienta rosa",
    "normalizado": "pimienta rosa",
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
    "nombre": "Grosella negra",
    "normalizado": "grosella negra",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Akigalawood",
    "normalizado": "akigalawood",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "afrutado",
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
  "resumen": "La grosella negra domina de principio a fin, con pimienta rosa en la apertura. El Akigalawood deja un fondo amaderado y ligeramente picante. Es el extracto más fresco de su colección.",
  "fuentes": [
   "https://www.parfumo.com/Perfumes/Mercadona/metal",
   "https://finditapp.es/product/7436567/extrait-de-parfum-hombre-metal",
   "https://miarevista.okdiario.com/belleza/24217.html"
  ]
 },
 {
  "nombre": "Gesto",
  "marca": "Deliplus (Mercadona)",
  "clave": "gesto deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": 2009,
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
    "nombre": "Geranio",
    "normalizado": "geranio",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Clavo",
    "normalizado": "clavo",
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
    "nombre": "Musgo",
    "normalizado": "musgo",
    "nivel": "CORAZON",
    "orden": 5
   }
  ],
  "familias": [
   "afrutado",
   "calido-especiado",
   "aromatico"
  ],
  "estaciones": [
   "PRIMAVERA",
   "OTONO",
   "INVIERNO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Manzana jugosa con canela y clavo, una mezcla afrutada y especiada muy reconocible. El geranio y el musgo le dan el toque masculino clásico. Correcto para el trabajo y el diario.",
  "fuentes": [
   "https://www.ecrater.com/p/45003887/gesto-eau-de-toilette-100ml",
   "https://www.parfumo.com/Perfumes/Mercadona/Gesto",
   "https://tienda.mercadona.es/product/13435/eau-toilette-hombre-gesto-frasco"
  ]
 },
 {
  "nombre": "9.60 Sport Water",
  "marca": "Deliplus (Mercadona)",
  "clave": "9.60 sport water deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": 2006,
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
   }
  ],
  "familias": [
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
  "resumen": "Un cóctel de cítricos de efecto agua, sencillo y muy refrescante. No busca durar, sino animar después del deporte o de la ducha. Frasco grande para usar sin miramientos.",
  "fuentes": [
   "https://www.trendencias.com/belleza/perfumes-citricos-mercadona-para-oler-al-mediterraneo-todo-ano-tener-mejor-animo",
   "https://www.parfumo.com/Perfumes/Mercadona/9_60_Sport_Water",
   "https://tienda.mercadona.es/product/74500/eau-toilette-hombre-960-sport-water-frasco"
  ]
 },
 {
  "nombre": "Capítulo Marino",
  "marca": "Deliplus (Mercadona)",
  "clave": "capitulo marino deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": 2019,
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
    "nombre": "Pimienta negra",
    "normalizado": "pimienta negra",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "citrico",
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
  "resumen": "Mandarina y pomelo helado sobre un corazón acuático con una pizca de pimienta. Las maderas del fondo apenas asoman. Alegre y muy veraniego.",
  "fuentes": [
   "https://www.merca2.es/2024/03/01/mercadona-perfume-masculino-1596207/",
   "https://www.parfumo.com/Perfumes/Mercadona/capitulo-marino",
   "https://finditapp.es/product/19910/eau-de-toilette-hombre-capitulo-marino"
  ]
 },
 {
  "nombre": "Aqua Royale Vitae",
  "marca": "Deliplus (Mercadona)",
  "clave": "aqua royale vitae deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": null,
  "notas": [
   {
    "nombre": "Limón",
    "normalizado": "limon",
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
    "nombre": "Lavanda",
    "normalizado": "lavanda",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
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
    "nombre": "Pachulí",
    "normalizado": "pachuli",
    "nivel": "FONDO",
    "orden": 5
   }
  ],
  "familias": [
   "marino",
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
  "resumen": "Limón y naranja amarga sobre un fondo marino, con lavanda para darle un aire de barbería. El pachulí y las maderas suaves lo sostienen al secar. Muy de verano y de diario.",
  "fuentes": [
   "https://www.trendencias.com/hombres/mercadona-tiene-perfume-para-hombre-definitivo-para-verano-oda-al-mar-masculinidad-m",
   "https://www.ecrater.com/p/48744627/vitae-aqua-royale-200ml-eau",
   "https://tienda.mercadona.es/product/21766/eau-toilette-hombre-aqua-royale-vitae-frasco"
  ]
 },
 {
  "nombre": "DjMariio",
  "marca": "Deliplus (Mercadona)",
  "clave": "djmariio deliplus (mercadona)",
  "concentracion": "EDT",
  "anio": 2022,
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
    "nombre": "Coco",
    "normalizado": "coco",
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
    "nombre": "Menta",
    "normalizado": "menta",
    "nivel": "SALIDA",
    "orden": 4
   },
   {
    "nombre": "Piña",
    "normalizado": "pina",
    "nivel": "SALIDA",
    "orden": 5
   },
   {
    "nombre": "Lirio de los valles",
    "normalizado": "lirio de los valles",
    "nivel": "CORAZON",
    "orden": 6
   },
   {
    "nombre": "Ciclamen",
    "normalizado": "ciclamen",
    "nivel": "CORAZON",
    "orden": 7
   },
   {
    "nombre": "Haba tonka",
    "normalizado": "haba tonka",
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
    "nombre": "Etil maltol",
    "normalizado": "etil maltol",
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
   "dulce",
   "aromatico",
   "afrutado",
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
  "resumen": "Lavanda y menta con un lado playero de coco y piña. El fondo es dulce y cremoso, con haba tonka y cedro. Una colaboración juvenil con un creador de contenido, de tono informal.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Mercadona/DjMariio-Eau-de-Toilette-133177.html",
   "https://www.parfumo.com/Perfumes/Mercadona/dj-mariio"
  ]
 },
 {
  "nombre": "Eau de IlloJuan",
  "marca": "Deliplus (Mercadona)",
  "clave": "eau de illojuan deliplus (mercadona)",
  "concentracion": null,
  "anio": 2024,
  "notas": [
   {
    "nombre": "Hoja de violeta",
    "normalizado": "hoja de violeta",
    "nivel": "SALIDA",
    "orden": 0
   },
   {
    "nombre": "Notas marinas",
    "normalizado": "notas marinas",
    "nivel": "SALIDA",
    "orden": 1
   },
   {
    "nombre": "Salvia",
    "normalizado": "salvia",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Sándalo",
    "normalizado": "sandalo",
    "nivel": "FONDO",
    "orden": 3
   }
  ],
  "familias": [
   "aromatico",
   "marino",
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
  "resumen": "Hoja de violeta y aire marino en la salida, con salvia aromática en el centro. El sándalo cierra de forma suave y cremosa. Nació de una colaboración entre el streamer y el supermercado.",
  "fuentes": [
   "https://www.fragrantica.com/perfume/Mercadona/Eau-de-IlloJuan-133189.html",
   "https://www.3djuegos.com/eventos/noticias/bustamante-aparta-hippie-nuevo-proyecto-illojuan-mercadona-viene-intenciones-a"
  ]
 },
 {
  "nombre": "Colonia Fresca",
  "marca": "Deliplus (Mercadona)",
  "clave": "colonia fresca deliplus (mercadona)",
  "concentracion": "EDC",
  "anio": null,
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
    "nombre": "Pomelo",
    "normalizado": "pomelo",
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
    "nombre": "Notas amaderadas",
    "normalizado": "notas amaderadas",
    "nivel": "FONDO",
    "orden": 7
   }
  ],
  "familias": [
   "citrico",
   "fresco",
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
  "resumen": "La colonia familiar de olor a limpio: cítricos al abrir, flores blancas en el centro y un almizcle suave. Se usa a chorro después del baño y sirve para toda la casa. Dura poco, pero refresca mucho.",
  "fuentes": [
   "https://www.marie-claire.es/belleza/69410.html",
   "https://miarevista.okdiario.com/belleza/23813.html",
   "https://www.cronista.com/espana/actualidad-es/el-exito-en-ventas-de-mercadona-es-una-colonia-de-265-euros-su-aroma-es-du"
  ]
 },
 {
  "nombre": "Colonia Lavanda",
  "marca": "Deliplus (Mercadona)",
  "clave": "colonia lavanda deliplus (mercadona)",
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
    "nombre": "Romero",
    "normalizado": "romero",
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
    "nombre": "Cedro",
    "normalizado": "cedro",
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
   "VERANO",
   "OTONO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Lavanda en primer plano, refrescada con eucalipto y bergamota. Romero y geranio refuerzan su lado de campo y el fondo es suave y amaderado. Relaja después de la ducha o antes de dormir.",
  "fuentes": [
   "https://www.trendencias.com/belleza/mercadona-tiene-colonia-relajante-que-incluso-puede-ayudarte-a-dormir-mejor",
   "https://www.marie-claire.es/belleza/64639.html"
  ]
 },
 {
  "nombre": "Citrus Classic",
  "marca": "Deliplus (Mercadona)",
  "clave": "citrus classic deliplus (mercadona)",
  "concentracion": "EDC",
  "anio": 2025,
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
    "nombre": "Naranja",
    "normalizado": "naranja",
    "nivel": "SALIDA",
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
  "resumen": "Limón, bergamota y naranja en formato familiar, al estilo de las aguas de colonia de siempre. Deja un rastro ligerísimo de madera. Para refrescarse varias veces al día en verano.",
  "fuentes": [
   "https://miarevista.okdiario.com/belleza/mercadona-colonias-nuevas-fresquitas-flores-limones.html",
   "https://www.trendencias.com/belleza/mercadona-tiene-dos-colonias-nuevas-lavanda-limon-que-fresquito-para-ponerse-a-diari",
   "https://www.moncloa.com/2025/07/22/mercadona-lanza-perfume-familia-3249506/",
   "https://tienda.mercadona.es/product/14391/agua-colonia-deliplus-citrus-classic-botella"
  ]
 },
 {
  "nombre": "Floral Infusion",
  "marca": "Deliplus (Mercadona)",
  "clave": "floral infusion deliplus (mercadona)",
  "concentracion": "EDC",
  "anio": 2025,
  "notas": [
   {
    "nombre": "Lavanda",
    "normalizado": "lavanda",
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
    "nombre": "Peonía",
    "normalizado": "peonia",
    "nivel": "CORAZON",
    "orden": 2
   },
   {
    "nombre": "Rosa",
    "normalizado": "rosa",
    "nivel": "CORAZON",
    "orden": 3
   }
  ],
  "familias": [
   "floral",
   "aromatico",
   "atalcado"
  ],
  "estaciones": [
   "PRIMAVERA",
   "VERANO"
  ],
  "momentos": [
   "DIA"
  ],
  "resumen": "Un ramo ligero de rosa, jazmín y peonía con lavanda de fondo. Es suave, algo empolvada y nada empalagosa. Colonia de botella grande para después del baño.",
  "fuentes": [
   "https://www.trendencias.com/belleza/mercadona-tiene-dos-colonias-nuevas-lavanda-limon-que-fresquito-para-ponerse-a-diari",
   "https://www.moncloa.com/2025/07/22/mercadona-lanza-perfume-familia-3249506/",
   "https://tienda.mercadona.es/product/14390/agua-colonia-deliplus-floral-infusion-botella"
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
