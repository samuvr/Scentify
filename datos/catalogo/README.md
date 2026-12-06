# Catálogo precargado

Fichas que aparecen en el buscador del alta sin que nadie las haya dado de alta
antes. Cada `lote-NNN.json` es una lista de fichas; `npm run catalogo -- lote-NNN`
la valida y escribe su migración en `drizzle/`, y el despliegue de producción
la carga como cualquier otra migración.

```bash
npm run catalogo -- lote-001   # valida el lote y (re)escribe su migración
npm run catalogo               # valida todos y comprueba que las migraciones están al día
```

Para corregir una ficha ya cargada se corrige el JSON y se vuelve a generar
la migración de su lote. Como las migraciones aplicadas no se repiten, la
corrección necesita un lote nuevo con esa ficha (al recargarla se reescribe
entera) o se mueve la ficha a otro lote. Las fichas dadas de alta a mano
nunca se tocan: solo se les rellenan las sugerencias que les falten.

## De dónde salen los datos

- **Notas, año y concentración**: lo que publican la marca y las tiendas
  (web oficial, Sephora, Douglas, Notino, El Corte Inglés, Nordstrom…). Son
  datos objetivos y se repiten en todas partes.
- **Familias, estaciones y momento**: deducidos de las notas y del carácter
  del perfume, con criterio propio.
- **Resumen**: dos o tres frases escritas aquí, nunca copiadas de otra web.
- **Nunca de Fragrantica**: ni como fuente ni sus votos, acordes, textos o
  fotos. El validador rechaza una ficha que la cite.

## Formato de cada ficha

```json
{
  "nombre": "Sauvage",
  "marca": "Dior",
  "concentracion": "EDT",
  "anio": 2015,
  "notas": {
    "salida": ["Bergamota de Calabria", "Pimienta"],
    "corazon": ["Pimienta de Sichuan", "Lavanda", "Pimienta rosa", "Vetiver", "Pachulí", "Geranio", "Elemí"],
    "fondo": ["Ambroxán", "Cedro", "Labdanum"]
  },
  "acordes": ["fresco especiado", "aromático", "amaderado"],
  "familias": ["fresco-especiado", "aromatico", "amaderado"],
  "estaciones": ["PRIMAVERA", "VERANO", "OTONO"],
  "momentos": ["DIA", "NOCHE"],
  "resumen": "Dos o tres frases propias sobre su carácter.",
  "fuentes": ["https://www.dior.com/…"]
}
```

Reglas (las comprueba el validador):

- `nombre` sin la marca ni la concentración; `marca` como la escribe la marca.
- `concentracion`: EDC, EDT, EDP, EXTRAIT, PARFUM o ACEITE. Cada
  concentración es una ficha distinta.
- `notas`: al menos 3, en castellano, con mayúscula inicial. Si la marca da
  una lista plana, se reparten por volatilidad.
- `familias`: 1 a 4 identificadores de esta lista, del más fuerte al más débil:
  amaderado, oriental, ambar, cuero, marino, aromatico, especiado, citrico,
  floral, gourmand, fougere, chipre, almizclado, atalcado, afrutado, verde,
  resinoso, tabaco, dulce, mineral, fresco, fresco-especiado, calido-especiado.
- `estaciones`: PRIMAVERA, VERANO, OTONO, INVIERNO. `momentos`: DIA, NOCHE.
- `fuentes`: al menos una URL, y ninguna de Fragrantica.

### Vocabulario de notas

Antes de inventar una grafía, usar la que ya existe si es la misma nota:

Bergamota, Limón, Naranja, Mandarina, Pomelo, Lima, Petit grain, Notas marinas,
Notas acuáticas, Sal, Cardamomo, Pimienta negra, Pimienta rosa, Azafrán,
Canela, Clavo, Nuez moscada, Jengibre, Comino, Anís, Lavanda, Menta, Albahaca,
Romero, Salvia, Salvia esclarea, Té verde, Notas verdes, Manzana, Piña, Melón,
Pera, Ciruela, Dátil, Higo, Frambuesa, Grosella negra, Melocotón, Rosa, Rosa de
Taif, Jazmín, Azahar, Neroli, Ylang-ylang, Violeta, Iris, Geranio, Lirio de los
valles, Magnolia, Tuberosa, Osmanthus, Oud, Sándalo, Cedro, Vetiver, Pachulí,
Madera de gaiac, Abedul, Cashmeran, Maderas secas, Bambú, Ámbar, Ambroxán,
Ámbar gris, Incienso, Olíbano, Mirra, Benjuí, Labdanum, Bálsamo de Perú, Elemí,
Cuero, Almizcle, Almizcle blanco, Castóreo, Tabaco, Vainilla, Haba tonka,
Caramelo, Miel, Cacao, Café, Praliné, Coco, Musgo de roble, Pólvora, Cuero de
gamuza.

Una nota más concreta que la de la marca se deja como la da la marca
(«Bergamota de Calabria», «Vainilla de Madagascar»); `npm run catalogo`
lista las notas nuevas de cada lote para revisarlas.
