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

### Antes de cargar un lote: cruzarlo con lo dado de alta a mano

La carga solo reconoce una ficha si nombre, marca y concentración coinciden
letra a letra. Para no duplicar las que alguien escribió de otra forma, se saca
la lista en Neon:

```sql
SELECT marca || ' | ' || nombre || ' | ' || coalesce(concentracion::text, '-')
FROM ficha WHERE NOT de_catalogo ORDER BY 1;
```

se guarda en un fichero y se cruza con `npm run catalogo:cruzar -- lista.txt lote-NNN`.
Las que de verdad coincidan se quitan del lote.

## De dónde salen los datos

- **Notas, año y concentración**: lo que publican la marca y las tiendas
  (web oficial, Sephora, Douglas, Notino, El Corte Inglés, Nordstrom…), y
  también Fragrantica. Son datos objetivos y se repiten en todas partes; si se
  contradicen, manda la marca.
- **Familias, estaciones y momento**: deducidos de las notas y del carácter
  del perfume, con criterio propio.
- **Resumen**: dos o tres frases escritas aquí, nunca copiadas de otra web.
- **De Fragrantica, solo los datos** (notas, año y concentración), citándola en
  `fuentes`. Sus votos, textos y fotos no se copian.

## Formato de cada ficha

```json
{
  "nombre": "Sauvage",
  "marca": "Dior",
  "concentracion": "EDT",
  "anio": 2015,
  "notas": {
    "salida": ["Bergamota", "Pimienta de Sichuan"],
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
- `fuentes`: al menos una URL.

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

Una variante de origen o de calidad se escribe como la nota base: «Bergamota
de Calabria» es «Bergamota», «Jazmín sambac» es «Jazmín», «Vainilla Bourbon»
es «Vainilla», «Rosa de mayo» es «Rosa». Así el parecido por notas y la
estadística no se parten en mil variantes. Solo se deja aparte una nota que
huele distinto («Rosa de Taif», «Almizcle blanco»). `npm run catalogo -- lote-NNN`
lista las notas nuevas de cada lote para revisarlas.
