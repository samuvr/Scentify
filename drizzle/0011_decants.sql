-- Decants: lo que se tiene en pequeño (un decant, una muestra que se
-- conserva, el probador de una tienda) deja de ser «probado sin tenerlo» y
-- pasa a ser algo que se tiene. Se recomienda como un frasco, en su propia
-- pestaña de la coleccion, y al gastarse pasa a DECANT_GASTADO: sale de las
-- sugerencias pero conserva su historial.
--
-- Todas las muestras que habia pasan a ser decants: el concepto desaparece.
ALTER TYPE "public"."estado_perfume" RENAME VALUE 'MUESTRA' TO 'DECANT';--> statement-breakpoint
ALTER TYPE "public"."estado_perfume" ADD VALUE IF NOT EXISTS 'DECANT_GASTADO';
