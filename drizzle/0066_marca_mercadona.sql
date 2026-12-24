-- Las fichas de Mercadona dadas de alta a mano («Deliplus», «Mercadona»,
-- «Mercadona 9.60») pasan a la marca del catalogo, «Deliplus (Mercadona)»,
-- para que salgan todas juntas buscando cualquiera de las dos palabras.
--
-- Solo cambian la marca y la clave de busqueda; la linea «9.60» pasa al nombre.
-- Si ya hay una ficha con la clave y la concentracion nuevas, se deja como esta.
DO $marca$
DECLARE
  f record;
  nombre_nuevo text;
  clave_nueva text;
BEGIN
  FOR f IN
    SELECT id, nombre, marca, concentracion, busqueda_normalizada AS clave FROM ficha
     WHERE lower(marca) IN ('deliplus', 'mercadona', 'mercadona 9.60')
       AND NOT de_catalogo
       AND right(busqueda_normalizada, length(marca)) = lower(marca)
     ORDER BY id
  LOOP
    nombre_nuevo := f.nombre;
    clave_nueva := left(f.clave, -length(f.marca)) || 'deliplus (mercadona)';
    IF lower(f.marca) = 'mercadona 9.60' THEN
      nombre_nuevo := '9.60 ' || nombre_nuevo;
      clave_nueva := '9.60 ' || clave_nueva;
    END IF;
    CONTINUE WHEN EXISTS (
      SELECT 1 FROM ficha
       WHERE busqueda_normalizada = clave_nueva
         AND concentracion IS NOT DISTINCT FROM f.concentracion
         AND id <> f.id
    );
    UPDATE ficha
       SET nombre = nombre_nuevo, marca = 'Deliplus (Mercadona)', busqueda_normalizada = clave_nueva
     WHERE id = f.id;
  END LOOP;
END
$marca$;
