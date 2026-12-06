-- Catalogo precargado: las fichas que se cargan de `datos/catalogo` traen
-- estacion y momento sugeridos (los de cada frasco siguen en sus tablas), un
-- resumen propio y sus fuentes. `de_catalogo` separa esas fichas de las dadas
-- de alta a mano, para que recargar el catalogo no toque nunca las segundas.
ALTER TABLE "ficha" ADD COLUMN "estaciones_sugeridas" "estacion"[];--> statement-breakpoint
ALTER TABLE "ficha" ADD COLUMN "momentos_sugeridos" "momento"[];--> statement-breakpoint
ALTER TABLE "ficha" ADD COLUMN "resumen" text;--> statement-breakpoint
ALTER TABLE "ficha" ADD COLUMN "fuentes" text[];--> statement-breakpoint
ALTER TABLE "ficha" ADD COLUMN "de_catalogo" boolean DEFAULT false NOT NULL;