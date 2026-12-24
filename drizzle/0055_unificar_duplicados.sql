-- Une fichas dadas de alta a mano con la misma del catalogo precargado.
-- La carga no las reconocio: les falta la concentracion o la marca esta escrita
-- de otra forma («Lattafa Perfumes»), y el buscador las enseñaba dos veces.
--
-- Queda la del catalogo. Los frascos y los deseos pasan a ella, y hereda la
-- foto, la direccion de Fragrantica, los parecidos y el año si no los tenia.
-- Lo de cada frasco (valoracion, usos, estaciones, foto propia) no se toca.
-- Si falta cualquiera de las dos fichas de una pareja, esa pareja se salta.
DO $unificar$
DECLARE
  p record;
  vieja ficha%ROWTYPE;
  buena uuid;
BEGIN
  FOR p IN SELECT * FROM (VALUES
    -- marca y nombre a mano, concentracion a mano, marca, nombre y concentracion que quedan
    ('Afnan', '9pm', NULL, 'Afnan', '9pm', 'EDP'),
    ('Afnan', 'Supremacy Collector s Edition Pour Homme', NULL, 'Afnan', 'Supremacy Collector''s Edition', 'EDP'),
    ('Al Haramain Perfumes', 'Amber Oud Gold Edition', NULL, 'Al Haramain', 'Amber Oud Gold Edition', 'EDP'),
    ('Armaf', 'Club De Nuit Urban Elixir', 'EDP', 'Armaf', 'Club de Nuit Urban Man Elixir', 'EDP'),
    ('Armaf', 'Odyssey Homme', NULL, 'Armaf', 'Odyssey Homme', 'EDP'),
    ('Azzaro', 'The Most Wanted Parfum', NULL, 'Azzaro', 'The Most Wanted', 'PARFUM'),
    ('Britney Spears', 'Fantasy', NULL, 'Britney Spears', 'Fantasy', 'EDP'),
    ('Burberry', 'Hero Eau de Parfum', NULL, 'Burberry', 'Hero', 'EDP'),
    ('Calvin Klein', 'Eternity For Men', NULL, 'Calvin Klein', 'Eternity for Men', 'EDT'),
    ('Carolina Herrera', '212 VIP Rose', NULL, 'Carolina Herrera', '212 VIP Rosé', 'EDP'),
    ('Carolina Herrera', 'Bad Boy', NULL, 'Carolina Herrera', 'Bad Boy', 'EDT'),
    ('Carolina Herrera', 'Good Girl', NULL, 'Carolina Herrera', 'Good Girl', 'EDP'),
    ('Davidoff', 'Cool Water', NULL, 'Davidoff', 'Cool Water', 'EDT'),
    ('Dior', 'Miss Dior Eau de Parfum 2021', NULL, 'Dior', 'Miss Dior', 'EDP'),
    ('Dior', 'Sauvage', NULL, 'Dior', 'Sauvage', 'EDT'),
    ('Dior', 'Sauvage Parfum', NULL, 'Dior', 'Sauvage', 'PARFUM'),
    ('Dolce Gabbana', 'Light Blue', NULL, 'Dolce&Gabbana', 'Light Blue', 'EDT'),
    ('Dolce Gabbana', 'Light Blue Eau de Toilette', NULL, 'Dolce&Gabbana', 'Light Blue', 'EDT'),
    ('French Avenue', 'Liquid Brun', NULL, 'French Avenue', 'Liquid Brun', 'EDP'),
    ('Givenchy', 'L Interdit Eau de Parfum', NULL, 'Givenchy', 'L''Interdit', 'EDP'),
    ('Givenchy', 'L Interdit Eau de Parfum Rouge', NULL, 'Givenchy', 'L''Interdit Rouge', 'EDP'),
    ('Gucci', 'Flora by Gucci Gorgeous Gardenia', NULL, 'Gucci', 'Flora Gorgeous Gardenia', 'EDP'),
    ('Guerlain', 'L Homme Ideal Eau de Parfum', NULL, 'Guerlain', 'L''Homme Idéal', 'EDP'),
    ('Hermes', 'Terre d Hermes Eau Givree', NULL, 'Hermès', 'Terre d''Hermès Eau Givrée', 'EDP'),
    ('Issey Miyake', 'L Eau d Issey Pour Homme', NULL, 'Issey Miyake', 'L''Eau d''Issey pour Homme', 'EDT'),
    ('Jean Paul Gaultier', 'Le Beau Le Parfum', NULL, 'Jean Paul Gaultier', 'Le Beau Le Parfum', 'EDP'),
    ('Lancome', 'Idole', NULL, 'Lancôme', 'Idôle', 'EDP'),
    ('Lancome', 'La Vie Est Belle', NULL, 'Lancôme', 'La Vie Est Belle', 'EDP'),
    ('Lattafa Perfumes', 'Art Of Universe', 'EDP', 'Lattafa Pride', 'Art of Universe', 'EDP'),
    ('Lattafa Perfumes', 'Fakhar Black', 'EDP', 'Lattafa', 'Fakhar Black', 'EDP'),
    ('Lattafa Perfumes', 'Fakhar Rose', NULL, 'Lattafa', 'Fakhar Rose', 'EDP'),
    ('Lattafa Perfumes', 'Khamrah Qahwa', NULL, 'Lattafa', 'Khamrah Qahwa', 'EDP'),
    ('Lattafa Perfumes', 'Yara', NULL, 'Lattafa', 'Yara', 'EDP'),
    ('Lattafa Perfumes', 'Yara Moi', NULL, 'Lattafa', 'Yara Moi', 'EDP'),
    ('Lattafa Perfumes', 'Yara Tous', NULL, 'Lattafa', 'Yara Tous', 'EDP'),
    ('Loewe', 'Loewe 001 Woman', NULL, 'Loewe', '001 Woman', 'EDP'),
    ('Mugler', 'Alien', NULL, 'Mugler', 'Alien', 'EDP'),
    ('Nautica', 'Nautica Voyage', 'EDT', 'Nautica', 'Voyage', 'EDT'),
    ('Prada', 'Prada Paradoxe', NULL, 'Prada', 'Paradoxe', 'EDP'),
    ('Rabanne', 'Olympea', NULL, 'Rabanne', 'Olympéa', 'EDP'),
    ('Rasasi', 'Hawas Ice', NULL, 'Rasasi', 'Hawas Ice', 'EDP'),
    ('Rasasi', 'Hawas for Him', NULL, 'Rasasi', 'Hawas for Him', 'EDP'),
    ('Tous', 'LoveMe', NULL, 'Tous', 'LoveMe', 'EDP'),
    ('Valentino', 'Valentino Uomo Born In Roma Intense', NULL, 'Valentino', 'Born in Roma Uomo Intense', 'EDP'),
    ('Yves Saint Laurent', 'Black Opium', NULL, 'Yves Saint Laurent', 'Black Opium', 'EDP'),
    ('Yves Saint Laurent', 'Libre', NULL, 'Yves Saint Laurent', 'Libre', 'EDP'),
    ('Yves Saint Laurent', 'MYSLF Eau de Parfum', NULL, 'Yves Saint Laurent', 'MYSLF', 'EDP'),
    ('Zara', 'Orchid', NULL, 'Zara', 'Orchid', 'EDP'),
    ('Zara', 'Wonder Rose', NULL, 'Zara', 'Wonder Rose', 'EDT')
  ) AS t(marca, nombre, conc, marca_ok, nombre_ok, conc_ok) LOOP
    SELECT * INTO vieja FROM ficha
     WHERE marca = p.marca AND nombre = p.nombre
       AND concentracion IS NOT DISTINCT FROM p.conc::concentracion
       AND NOT de_catalogo;
    CONTINUE WHEN NOT FOUND;
    -- Sin exigir `de_catalogo`: si alguien la dio de alta bien escrita antes de
    -- la carga (Liquid Brun EDP), la buena es esa.
    SELECT id INTO buena FROM ficha
     WHERE marca = p.marca_ok AND nombre = p.nombre_ok
       AND concentracion = p.conc_ok::concentracion
       AND id <> vieja.id;
    CONTINUE WHEN NOT FOUND;

    UPDATE perfume SET ficha_id = buena WHERE ficha_id = vieja.id;
    UPDATE wishlist SET ficha_id = buena WHERE ficha_id = vieja.id;
    UPDATE ficha SET
      foto = CASE WHEN foto_en IS NULL THEN vieja.foto ELSE foto END,
      foto_en = coalesce(foto_en, vieja.foto_en),
      fragrantica_url = coalesce(fragrantica_url, vieja.fragrantica_url),
      parecidos = coalesce(parecidos, vieja.parecidos),
      anio_lanzamiento = coalesce(anio_lanzamiento, vieja.anio_lanzamiento)
    WHERE id = buena;
    DELETE FROM ficha WHERE id = vieja.id;
  END LOOP;
END
$unificar$;
