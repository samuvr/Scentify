ALTER TABLE "perfume" ADD COLUMN "foto_en" timestamp with time zone;--> statement-breakpoint
CREATE INDEX IF NOT EXISTS "idx_llamada_ia_creado" ON "llamada_ia" USING btree ("creado_en");--> statement-breakpoint
-- La direccion de las fotos que ya hay no cambia: llevaba esta misma fecha.
UPDATE "perfume" SET "foto_en" = "actualizado_en" WHERE "foto" IS NOT NULL;--> statement-breakpoint
-- El enlace de la ficha se pinta como enlace: fuera lo que no sea http(s).
UPDATE "ficha" SET "fragrantica_url" = NULL WHERE "fragrantica_url" !~* '^https?://';--> statement-breakpoint
UPDATE "wishlist" SET "fragrantica_url" = NULL WHERE "fragrantica_url" !~* '^https?://';
