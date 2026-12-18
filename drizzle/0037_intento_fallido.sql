CREATE TABLE IF NOT EXISTS "intento_fallido" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"clave" text NOT NULL,
	"creado_en" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE INDEX IF NOT EXISTS "idx_intento_fallido_clave" ON "intento_fallido" USING btree ("clave","creado_en");